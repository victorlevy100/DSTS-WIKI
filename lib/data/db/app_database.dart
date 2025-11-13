import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

// Tabela principal (MVP). Expanda conforme precisar.
class Digimon extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
  TextColumn get description => text().nullable()();
  TextColumn get descriptionPt =>
      text().nullable()(); // <-- Adicione este campo
  TextColumn get fieldGuide => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  TextColumn get wikiUrl => text().nullable()();
  TextColumn get attribute => text().nullable()();
  TextColumn get attributePt => text().nullable()(); // <-- Adicione este campo
  TextColumn get generation => text().nullable()();
  TextColumn get generationPt => text().nullable()(); // <-- Adicione este campo
  TextColumn get type => text().nullable()();
  TextColumn get typePt => text().nullable()(); // <-- Adicione este campo
  TextColumn get basePersonality => text().nullable()();
  TextColumn get basePersonalityPt =>
      text().nullable()(); // <-- Adicione este campo
}

class AttributeResistance extends Table {
  IntColumn get digimonId =>
      integer().references(Digimon, #id, onDelete: KeyAction.cascade)();
  // PK exige NOT NULL
  TextColumn get attribute => text()();
  // No script é NOT NULL
  TextColumn get valueText => text()();
  // No script é NOT NULL (pode ter default 1.0)
  RealColumn get multiplier => real().withDefault(const Constant(1.0))();

  @override
  Set<Column> get primaryKey => {digimonId, attribute};
}

class ElementalResistance extends Table {
  IntColumn get digimonId =>
      integer().references(Digimon, #id, onDelete: KeyAction.cascade)();
  TextColumn get element => text()();
  TextColumn get valueText => text()();
  RealColumn get multiplier => real().withDefault(const Constant(1.0))();

  @override
  Set<Column> get primaryKey => {digimonId, element};
}

class EvolutionRequirements extends Table {
  IntColumn get id => integer().autoIncrement()();
  @ReferenceName('digimon_id_evolution_requirement')
  IntColumn get digimonId =>
      integer().references(Digimon, #id, onDelete: KeyAction.cascade)();
  // No script é opcional (NULL)
  @ReferenceName('target_id_evolution_requirement')
  IntColumn get targetId => integer().nullable().references(
    Digimon,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get rawText => text()();
  TextColumn get rawTextPt => text()();
}

class Evolutions extends Table {
  IntColumn get id => integer().autoIncrement()();
  @ReferenceName('source_id_evolutions')
  IntColumn get sourceId =>
      integer().references(Digimon, #id, onDelete: KeyAction.cascade)();
  @ReferenceName('target_id_evolutions')
  IntColumn get targetId =>
      integer().references(Digimon, #id, onDelete: KeyAction.cascade)();
}

class DeDigivolutions extends Table {
  @ReferenceName('source_id_dedigivolutions')
  IntColumn get sourceId =>
      integer().references(Digimon, #id, onDelete: KeyAction.cascade)();
  @ReferenceName('target_id_dedigivolutions')
  IntColumn get targetId =>
      integer().references(Digimon, #id, onDelete: KeyAction.cascade)();
  @override
  Set<Column> get primaryKey => {sourceId, targetId};
}

class Stats extends Table {
  IntColumn get digimonId =>
      integer().references(Digimon, #id, onDelete: KeyAction.cascade)();
  // CHECK(level IN (1,99)) como no script
  IntColumn get level => integer()();
  IntColumn get hp => integer().nullable()();
  IntColumn get sp => integer().nullable()();
  IntColumn get atk => integer().nullable()();
  IntColumn get def => integer().nullable()();
  // Nome interno pode ser int;
  IntColumn get intStat => integer().nullable()();
  IntColumn get spi => integer().nullable()();
  IntColumn get spd => integer().nullable()();

  @override
  Set<Column> get primaryKey => {digimonId, level};

   @override
  List<String> get customConstraints => const ['CHECK (level IN (1, 99))'];
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'digimon.db'));
    return NativeDatabase.createInBackground(file);
  });
}

// Inclua todas as tabelas que quer usar no DB gerado
@DriftDatabase(
  tables: [
    Digimon,
    AttributeResistance,
    ElementalResistance,
    EvolutionRequirements,
    Evolutions,
    DeDigivolutions,
    Stats,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Count correto (rápido e sem carregar linhas)
  Future<int> countDigimons() async {
    final c = digimon.id.count();
    final q = selectOnly(digimon)..addColumns([c]);
    final row = await q.getSingle();
    return row.read(c) ?? 0;
  }

  Future<void> insertDigimonsBatch(List<DigimonCompanion> rows) async {
    await batch(
      (b) => b.insertAll(digimon, rows, mode: InsertMode.insertOrIgnore),
    );
  }

  Future<void> upsertStat(StatsCompanion row) async {
    await into(stats).insertOnConflictUpdate(row);
  }

  Future<List<DigimonData>> listAll() => select(digimon).get();

  Future<List<DigimonData>> searchByName(String q) {
    final like = '%${q.trim()}%';
    // Busca case-insensitive garantida
    return (select(digimon)
          ..where((t) => t.name.collate(Collate.noCase).like(like))
          ..limit(50))
        .get();
  }
}
