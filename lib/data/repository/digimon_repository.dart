import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import '../db/app_database.dart';
import 'package:flutter/foundation.dart';

List<Map<String, dynamic>> parseDigimonJson(String jsonStr) {
  final List data = json.decode(jsonStr) as List;
  return data.cast<Map<String, dynamic>>();
} 

class DigimonRepository {
  final AppDatabase db;
  DigimonRepository(this.db);

  Future<void> seedFromAssetsIfEmpty() async {
    final existing = await db.countDigimons();
    if (existing > 0) return;

    final jsonStr = await rootBundle.loadString('assets/data/digimons.json');
    final List<Map<String, dynamic>> data = await compute(
      parseDigimonJson,
      jsonStr,
    );

    // 1) Insere todos os Digimon (linhas básicas)
    final toInsert = <DigimonCompanion>[];
    for (final raw in data) {
      final name =
          _readString(raw, 'name') ??
          _guessNameFromImage(_readString(raw, 'image_url'));
      if (name == null || name.isEmpty) continue;

      final basic = (raw['basic_info'] as Map?) ?? const {};
      final imageUrl = _readString(raw, 'image_url');
      final wikiUrl = _readString(raw, 'wiki_url');

      toInsert.add(
        DigimonCompanion.insert(
          name: name,
          description: Value(_readString(raw, 'description')),
          descriptionPt: Value(_readString(raw, 'description_pt')),
          fieldGuide: const Value(null),
          imageUrl: Value(imageUrl),
          wikiUrl: Value(wikiUrl),
          attribute: Value(_readString(basic, 'Attribute')),
          attributePt: Value(_readString(basic, 'Attribute_pt')),
          generation: Value(_readString(basic, 'Generation')),
          generationPt: Value(_readString(basic, 'Generation_pt')),
          type: Value(_readString(basic, 'Type')),
          typePt: Value(_readString(basic, 'Type_pt')),
          basePersonality: Value(_readString(basic, 'Base Personality')),
          basePersonalityPt: Value(_readString(basic, 'Base Personality_pt')),
        ),
      );
    }
    await db.insertDigimonsBatch(toInsert);

    // 2) Mapa nome -> id (para relações)
    final all = await db.listAll();
    final nameToId = <String, int>{for (final d in all) d.name: d.id};

    // 3) Insere relacionamentos e detalhes em lotes menores
    const batchSize = 200;
    for (var i = 0; i < data.length; i += batchSize) {
      final chunk = data.sublist(i, (i + batchSize).clamp(0, data.length));

      final attrRows = <AttributeResistanceCompanion>[];
      final elemRows = <ElementalResistanceCompanion>[];
      final statsRows = <StatsCompanion>[];
      final evoRows = <EvolutionsCompanion>[];
      final deRows = <DeDigivolutionsCompanion>[];
      final reqRows = <EvolutionRequirementsCompanion>[];

      for (final raw in chunk) {
        final digimonName =
            _readString(raw, 'name') ??
            _guessNameFromImage(_readString(raw, 'image_url'));
        if (digimonName == null) continue;
        final selfId = nameToId[digimonName];
        if (selfId == null) continue;

        // Resistências por atributo
        final attrRes = (raw['attribute_resistances'] as Map?) ?? const {};
        attrRes.forEach((key, value) {
          final valueText = value?.toString() ?? '1x damage';
          attrRows.add(
            AttributeResistanceCompanion.insert(
              digimonId: selfId,
              attribute: key.toString(),
              valueText: valueText,
              multiplier: Value(_parseMultiplier(valueText)),
            ),
          );
        });

        // Resistências elementais
        final elemRes = (raw['elemental_resistances'] as Map?) ?? const {};
        elemRes.forEach((key, value) {
          final valueText = value?.toString() ?? '1x damage';
          elemRows.add(
            ElementalResistanceCompanion.insert(
              digimonId: selfId,
              element: key.toString(),
              valueText: valueText,
              multiplier: Value(_parseMultiplier(valueText)),
            ),
          );
        });

        // Stats lv1 e lv99 (insere só o que tiver)
        final lv1 = (raw['stats_lv1'] as Map?) ?? const {};
        final lv99 = (raw['stats_lv99'] as Map?) ?? const {};
        if (lv1.isNotEmpty) {
          statsRows.add(_statsFromMap(selfId, 1, lv1));
        }
        if (lv99.isNotEmpty) {
          statsRows.add(_statsFromMap(selfId, 99, lv99));
        }

        final reqs = (raw['evolution_requirements'] as List?) ?? const [];
        for (final req in reqs) {
          if (req is! Map) continue;
          final targetName = _readString(req, 'digivolution');
          final targetId = targetName != null ? nameToId[targetName] : null;

          final parsed = req['requirements_parsed'] as List?;
          if (parsed != null && parsed.isNotEmpty) {
            for (final p in parsed) {
              final rawText = _readString(p, 'raw');
              final rawTextPt = _readString(p, 'raw_pt');
              if (rawText == null) continue;
              if (rawTextPt == null) continue;
              reqRows.add(
                EvolutionRequirementsCompanion.insert(
                  digimonId: selfId,
                  targetId: Value(targetId),
                  rawText: rawText,
                  rawTextPt: rawTextPt,
                ),
              );
            }
          }
        }

        // Evoluções (edges)
        final evolutions = (raw['evolutions'] as List?) ?? const [];
        for (final e in evolutions) {
          if (e is! Map) continue;
          final targetName = _readString(e, 'digivolution');
          if (targetName == null) continue;
          final targetId = nameToId[targetName];
          if (targetId == null) continue;

          // 1. Popula Evolutions (edge)
          evoRows.add(
            EvolutionsCompanion.insert(sourceId: selfId, targetId: targetId),
          );

          // 2. Popula EvolutionRequirements para cada requisito da evolução
          final parsed = e['requirements_parsed'] as List?;
          if (parsed != null && parsed.isNotEmpty) {
            for (final p in parsed) {
              final rawText = _readString(p, 'raw');
              final rawTextPt = _readString(p, 'raw_pt');
              if (rawText == null) continue;
              if (rawTextPt == null) continue;
              reqRows.add(
                EvolutionRequirementsCompanion.insert(
                  digimonId: selfId,
                  targetId: Value(targetId),
                  rawText: rawText,
                  rawTextPt: rawTextPt,
                ),
              );
            }
          }
        }

        // De-digivoluções (edges)
        final deList = (raw['de_digivolutions'] as List?) ?? const [];
        for (final e in deList) {
          final targetName = e?.toString();
          if (targetName == null) continue;
          final targetId = nameToId[targetName];
          if (targetId == null) continue;
          deRows.add(
            DeDigivolutionsCompanion.insert(
              sourceId: selfId,
              targetId: targetId,
            ),
          );
        }
      }
      // Inserções em lote (ignora duplicatas)
      await db.batch((b) {
        if (attrRows.isNotEmpty) {
          b.insertAllOnConflictUpdate(db.attributeResistance, attrRows);
        }
        if (elemRows.isNotEmpty) {
          b.insertAllOnConflictUpdate(db.elementalResistance, elemRows);
        }
        if (statsRows.isNotEmpty) {
          b.insertAll(db.stats, statsRows, mode: InsertMode.insertOrReplace);
        }
        if (evoRows.isNotEmpty) {
          b.insertAll(db.evolutions, evoRows, mode: InsertMode.insertOrIgnore);
        }
        if (deRows.isNotEmpty) {
          b.insertAll(
            db.deDigivolutions,
            deRows,
            mode: InsertMode.insertOrIgnore,
          );
        }
        if (reqRows.isNotEmpty) {
          b.insertAll(
            db.evolutionRequirements,
            reqRows,
            mode: InsertMode.insertOrIgnore,
          );
        }
      });
    }
  }

  // Listagens
  Future<List<DigimonData>> listAll() => db.listAll();
  Future<List<DigimonData>> search(String q) => db.searchByName(q);
  Future<DigimonData?> getDigimonById(int id) async {
    return await (db.select(
      db.digimon,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<List<AttributeResistanceData>> getAttributeResistances(
    int digimonId,
  ) async {
    return await (db.select(
      db.attributeResistance,
    )..where((tbl) => tbl.digimonId.equals(digimonId))).get();
  }

  Future<List<ElementalResistanceData>> getElementalResistances(
    int digimonId,
  ) async {
    return await (db.select(
      db.elementalResistance,
    )..where((tbl) => tbl.digimonId.equals(digimonId))).get();
  }

  Future<List<EvolutionRequirement>> getEvolutionRequirements(
    int digimonId,
  ) async {
    return await (db.select(
      db.evolutionRequirements,
    )..where((tbl) => tbl.digimonId.equals(digimonId))).get();
  }

  Future<List<Evolution>> getEvolutions(
    int digimonId,
  ) async {
    return await (db.select(
      db.evolutions,
    )..where((tbl) => tbl.sourceId.equals(digimonId))).get();
  }

  Future<List<DeDigivolution>> getDeDigivolutions(int digimonId) async {
    return await (db.select(
      db.deDigivolutions,
    )..where((tbl) => tbl.sourceId.equals(digimonId))).get();
  }

  Future<Stat?> getStats(int digimonId, int level) async {
    return await (db.select(db.stats)..where(
          (tbl) => tbl.digimonId.equals(digimonId) & tbl.level.equals(level),
        ))
        .getSingleOrNull();
  }

  Future<List<DigimonData>> getByIds(List<int> ids) async {
    if (ids.isEmpty) return [];
    final result = await (db.select(
      db.digimon,
    )..where((tbl) => tbl.id.isIn(ids))).get();
    // Garante a ordem dos IDs recebidos
    final map = {for (final d in result) d.id: d};
    return ids.map((id) => map[id]).whereType<DigimonData>().toList();
  }

}

// Helpers ----------------------------------------------------------

String? _readString(Map? map, String key) {
  if (map == null) return null;
  final v = map[key];
  if (v == null) return null;
  final s = v.toString().trim();
  return s.isEmpty ? null : s;
}

String? _guessNameFromImage(String? path) {
  if (path == null || path.isEmpty) return null;
  final base = p.basenameWithoutExtension(path);
  final words = base.replaceAll('_', ' ').replaceAll('-', ' ').split(' ');
  return words
      .where((w) => w.isNotEmpty)
      .map((w) => w[0].toUpperCase() + w.substring(1))
      .join(' ');
}

double _parseMultiplier(String text) {
  final s = text.toLowerCase().trim();
  if (s.contains('no effect')) return 0.0;
  final match = RegExp(r'(\d+(\.\d+)?)x').firstMatch(s);
  if (match != null) {
    return double.tryParse(match.group(1)!) ?? 1.0;
  }
  return 1.0; // fallback
}

int? _toInt(Object? v) {
  if (v == null) return null;
  final s = v.toString().replaceAll(RegExp(r'[^0-9\-]'), '');
  if (s.isEmpty) return null;
  return int.tryParse(s);
}

StatsCompanion _statsFromMap(int digimonId, int level, Map raw) {
  // Mapeia chaves possíveis do dataset (maiúsculas)
  return StatsCompanion.insert(
    digimonId: digimonId,
    level: level,
    hp: Value(_toInt(raw['HP'] ?? raw['hp'])),
    sp: Value(_toInt(raw['SP'] ?? raw['sp'])),
    atk: Value(_toInt(raw['ATK'] ?? raw['atk'])),
    def: Value(_toInt(raw['DEF'] ?? raw['def'])),
    intStat: Value(
      _toInt(raw['INT'] ?? raw['int'] ?? raw['INT_STAT'] ?? raw['int_stat']),
    ),
    spi: Value(_toInt(raw['SPI'] ?? raw['spi'])),
    spd: Value(_toInt(raw['SPD'] ?? raw['spd'])),
  );
}
