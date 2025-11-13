// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DigimonTable extends Digimon with TableInfo<$DigimonTable, DigimonData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DigimonTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionPtMeta = const VerificationMeta(
    'descriptionPt',
  );
  @override
  late final GeneratedColumn<String> descriptionPt = GeneratedColumn<String>(
    'description_pt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fieldGuideMeta = const VerificationMeta(
    'fieldGuide',
  );
  @override
  late final GeneratedColumn<String> fieldGuide = GeneratedColumn<String>(
    'field_guide',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wikiUrlMeta = const VerificationMeta(
    'wikiUrl',
  );
  @override
  late final GeneratedColumn<String> wikiUrl = GeneratedColumn<String>(
    'wiki_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributeMeta = const VerificationMeta(
    'attribute',
  );
  @override
  late final GeneratedColumn<String> attribute = GeneratedColumn<String>(
    'attribute',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributePtMeta = const VerificationMeta(
    'attributePt',
  );
  @override
  late final GeneratedColumn<String> attributePt = GeneratedColumn<String>(
    'attribute_pt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _generationMeta = const VerificationMeta(
    'generation',
  );
  @override
  late final GeneratedColumn<String> generation = GeneratedColumn<String>(
    'generation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _generationPtMeta = const VerificationMeta(
    'generationPt',
  );
  @override
  late final GeneratedColumn<String> generationPt = GeneratedColumn<String>(
    'generation_pt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typePtMeta = const VerificationMeta('typePt');
  @override
  late final GeneratedColumn<String> typePt = GeneratedColumn<String>(
    'type_pt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _basePersonalityMeta = const VerificationMeta(
    'basePersonality',
  );
  @override
  late final GeneratedColumn<String> basePersonality = GeneratedColumn<String>(
    'base_personality',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _basePersonalityPtMeta = const VerificationMeta(
    'basePersonalityPt',
  );
  @override
  late final GeneratedColumn<String> basePersonalityPt =
      GeneratedColumn<String>(
        'base_personality_pt',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    descriptionPt,
    fieldGuide,
    imageUrl,
    wikiUrl,
    attribute,
    attributePt,
    generation,
    generationPt,
    type,
    typePt,
    basePersonality,
    basePersonalityPt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'digimon';
  @override
  VerificationContext validateIntegrity(
    Insertable<DigimonData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('description_pt')) {
      context.handle(
        _descriptionPtMeta,
        descriptionPt.isAcceptableOrUnknown(
          data['description_pt']!,
          _descriptionPtMeta,
        ),
      );
    }
    if (data.containsKey('field_guide')) {
      context.handle(
        _fieldGuideMeta,
        fieldGuide.isAcceptableOrUnknown(data['field_guide']!, _fieldGuideMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('wiki_url')) {
      context.handle(
        _wikiUrlMeta,
        wikiUrl.isAcceptableOrUnknown(data['wiki_url']!, _wikiUrlMeta),
      );
    }
    if (data.containsKey('attribute')) {
      context.handle(
        _attributeMeta,
        attribute.isAcceptableOrUnknown(data['attribute']!, _attributeMeta),
      );
    }
    if (data.containsKey('attribute_pt')) {
      context.handle(
        _attributePtMeta,
        attributePt.isAcceptableOrUnknown(
          data['attribute_pt']!,
          _attributePtMeta,
        ),
      );
    }
    if (data.containsKey('generation')) {
      context.handle(
        _generationMeta,
        generation.isAcceptableOrUnknown(data['generation']!, _generationMeta),
      );
    }
    if (data.containsKey('generation_pt')) {
      context.handle(
        _generationPtMeta,
        generationPt.isAcceptableOrUnknown(
          data['generation_pt']!,
          _generationPtMeta,
        ),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('type_pt')) {
      context.handle(
        _typePtMeta,
        typePt.isAcceptableOrUnknown(data['type_pt']!, _typePtMeta),
      );
    }
    if (data.containsKey('base_personality')) {
      context.handle(
        _basePersonalityMeta,
        basePersonality.isAcceptableOrUnknown(
          data['base_personality']!,
          _basePersonalityMeta,
        ),
      );
    }
    if (data.containsKey('base_personality_pt')) {
      context.handle(
        _basePersonalityPtMeta,
        basePersonalityPt.isAcceptableOrUnknown(
          data['base_personality_pt']!,
          _basePersonalityPtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DigimonData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DigimonData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      descriptionPt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_pt'],
      ),
      fieldGuide: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_guide'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      wikiUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wiki_url'],
      ),
      attribute: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribute'],
      ),
      attributePt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribute_pt'],
      ),
      generation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generation'],
      ),
      generationPt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generation_pt'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      ),
      typePt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_pt'],
      ),
      basePersonality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_personality'],
      ),
      basePersonalityPt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}base_personality_pt'],
      ),
    );
  }

  @override
  $DigimonTable createAlias(String alias) {
    return $DigimonTable(attachedDatabase, alias);
  }
}

class DigimonData extends DataClass implements Insertable<DigimonData> {
  final int id;
  final String name;
  final String? description;
  final String? descriptionPt;
  final String? fieldGuide;
  final String? imageUrl;
  final String? wikiUrl;
  final String? attribute;
  final String? attributePt;
  final String? generation;
  final String? generationPt;
  final String? type;
  final String? typePt;
  final String? basePersonality;
  final String? basePersonalityPt;
  const DigimonData({
    required this.id,
    required this.name,
    this.description,
    this.descriptionPt,
    this.fieldGuide,
    this.imageUrl,
    this.wikiUrl,
    this.attribute,
    this.attributePt,
    this.generation,
    this.generationPt,
    this.type,
    this.typePt,
    this.basePersonality,
    this.basePersonalityPt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || descriptionPt != null) {
      map['description_pt'] = Variable<String>(descriptionPt);
    }
    if (!nullToAbsent || fieldGuide != null) {
      map['field_guide'] = Variable<String>(fieldGuide);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || wikiUrl != null) {
      map['wiki_url'] = Variable<String>(wikiUrl);
    }
    if (!nullToAbsent || attribute != null) {
      map['attribute'] = Variable<String>(attribute);
    }
    if (!nullToAbsent || attributePt != null) {
      map['attribute_pt'] = Variable<String>(attributePt);
    }
    if (!nullToAbsent || generation != null) {
      map['generation'] = Variable<String>(generation);
    }
    if (!nullToAbsent || generationPt != null) {
      map['generation_pt'] = Variable<String>(generationPt);
    }
    if (!nullToAbsent || type != null) {
      map['type'] = Variable<String>(type);
    }
    if (!nullToAbsent || typePt != null) {
      map['type_pt'] = Variable<String>(typePt);
    }
    if (!nullToAbsent || basePersonality != null) {
      map['base_personality'] = Variable<String>(basePersonality);
    }
    if (!nullToAbsent || basePersonalityPt != null) {
      map['base_personality_pt'] = Variable<String>(basePersonalityPt);
    }
    return map;
  }

  DigimonCompanion toCompanion(bool nullToAbsent) {
    return DigimonCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      descriptionPt: descriptionPt == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionPt),
      fieldGuide: fieldGuide == null && nullToAbsent
          ? const Value.absent()
          : Value(fieldGuide),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      wikiUrl: wikiUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(wikiUrl),
      attribute: attribute == null && nullToAbsent
          ? const Value.absent()
          : Value(attribute),
      attributePt: attributePt == null && nullToAbsent
          ? const Value.absent()
          : Value(attributePt),
      generation: generation == null && nullToAbsent
          ? const Value.absent()
          : Value(generation),
      generationPt: generationPt == null && nullToAbsent
          ? const Value.absent()
          : Value(generationPt),
      type: type == null && nullToAbsent ? const Value.absent() : Value(type),
      typePt: typePt == null && nullToAbsent
          ? const Value.absent()
          : Value(typePt),
      basePersonality: basePersonality == null && nullToAbsent
          ? const Value.absent()
          : Value(basePersonality),
      basePersonalityPt: basePersonalityPt == null && nullToAbsent
          ? const Value.absent()
          : Value(basePersonalityPt),
    );
  }

  factory DigimonData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DigimonData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      descriptionPt: serializer.fromJson<String?>(json['descriptionPt']),
      fieldGuide: serializer.fromJson<String?>(json['fieldGuide']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      wikiUrl: serializer.fromJson<String?>(json['wikiUrl']),
      attribute: serializer.fromJson<String?>(json['attribute']),
      attributePt: serializer.fromJson<String?>(json['attributePt']),
      generation: serializer.fromJson<String?>(json['generation']),
      generationPt: serializer.fromJson<String?>(json['generationPt']),
      type: serializer.fromJson<String?>(json['type']),
      typePt: serializer.fromJson<String?>(json['typePt']),
      basePersonality: serializer.fromJson<String?>(json['basePersonality']),
      basePersonalityPt: serializer.fromJson<String?>(
        json['basePersonalityPt'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'descriptionPt': serializer.toJson<String?>(descriptionPt),
      'fieldGuide': serializer.toJson<String?>(fieldGuide),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'wikiUrl': serializer.toJson<String?>(wikiUrl),
      'attribute': serializer.toJson<String?>(attribute),
      'attributePt': serializer.toJson<String?>(attributePt),
      'generation': serializer.toJson<String?>(generation),
      'generationPt': serializer.toJson<String?>(generationPt),
      'type': serializer.toJson<String?>(type),
      'typePt': serializer.toJson<String?>(typePt),
      'basePersonality': serializer.toJson<String?>(basePersonality),
      'basePersonalityPt': serializer.toJson<String?>(basePersonalityPt),
    };
  }

  DigimonData copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    Value<String?> descriptionPt = const Value.absent(),
    Value<String?> fieldGuide = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    Value<String?> wikiUrl = const Value.absent(),
    Value<String?> attribute = const Value.absent(),
    Value<String?> attributePt = const Value.absent(),
    Value<String?> generation = const Value.absent(),
    Value<String?> generationPt = const Value.absent(),
    Value<String?> type = const Value.absent(),
    Value<String?> typePt = const Value.absent(),
    Value<String?> basePersonality = const Value.absent(),
    Value<String?> basePersonalityPt = const Value.absent(),
  }) => DigimonData(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    descriptionPt: descriptionPt.present
        ? descriptionPt.value
        : this.descriptionPt,
    fieldGuide: fieldGuide.present ? fieldGuide.value : this.fieldGuide,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    wikiUrl: wikiUrl.present ? wikiUrl.value : this.wikiUrl,
    attribute: attribute.present ? attribute.value : this.attribute,
    attributePt: attributePt.present ? attributePt.value : this.attributePt,
    generation: generation.present ? generation.value : this.generation,
    generationPt: generationPt.present ? generationPt.value : this.generationPt,
    type: type.present ? type.value : this.type,
    typePt: typePt.present ? typePt.value : this.typePt,
    basePersonality: basePersonality.present
        ? basePersonality.value
        : this.basePersonality,
    basePersonalityPt: basePersonalityPt.present
        ? basePersonalityPt.value
        : this.basePersonalityPt,
  );
  DigimonData copyWithCompanion(DigimonCompanion data) {
    return DigimonData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      descriptionPt: data.descriptionPt.present
          ? data.descriptionPt.value
          : this.descriptionPt,
      fieldGuide: data.fieldGuide.present
          ? data.fieldGuide.value
          : this.fieldGuide,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      wikiUrl: data.wikiUrl.present ? data.wikiUrl.value : this.wikiUrl,
      attribute: data.attribute.present ? data.attribute.value : this.attribute,
      attributePt: data.attributePt.present
          ? data.attributePt.value
          : this.attributePt,
      generation: data.generation.present
          ? data.generation.value
          : this.generation,
      generationPt: data.generationPt.present
          ? data.generationPt.value
          : this.generationPt,
      type: data.type.present ? data.type.value : this.type,
      typePt: data.typePt.present ? data.typePt.value : this.typePt,
      basePersonality: data.basePersonality.present
          ? data.basePersonality.value
          : this.basePersonality,
      basePersonalityPt: data.basePersonalityPt.present
          ? data.basePersonalityPt.value
          : this.basePersonalityPt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DigimonData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('descriptionPt: $descriptionPt, ')
          ..write('fieldGuide: $fieldGuide, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('wikiUrl: $wikiUrl, ')
          ..write('attribute: $attribute, ')
          ..write('attributePt: $attributePt, ')
          ..write('generation: $generation, ')
          ..write('generationPt: $generationPt, ')
          ..write('type: $type, ')
          ..write('typePt: $typePt, ')
          ..write('basePersonality: $basePersonality, ')
          ..write('basePersonalityPt: $basePersonalityPt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    descriptionPt,
    fieldGuide,
    imageUrl,
    wikiUrl,
    attribute,
    attributePt,
    generation,
    generationPt,
    type,
    typePt,
    basePersonality,
    basePersonalityPt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DigimonData &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.descriptionPt == this.descriptionPt &&
          other.fieldGuide == this.fieldGuide &&
          other.imageUrl == this.imageUrl &&
          other.wikiUrl == this.wikiUrl &&
          other.attribute == this.attribute &&
          other.attributePt == this.attributePt &&
          other.generation == this.generation &&
          other.generationPt == this.generationPt &&
          other.type == this.type &&
          other.typePt == this.typePt &&
          other.basePersonality == this.basePersonality &&
          other.basePersonalityPt == this.basePersonalityPt);
}

class DigimonCompanion extends UpdateCompanion<DigimonData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String?> descriptionPt;
  final Value<String?> fieldGuide;
  final Value<String?> imageUrl;
  final Value<String?> wikiUrl;
  final Value<String?> attribute;
  final Value<String?> attributePt;
  final Value<String?> generation;
  final Value<String?> generationPt;
  final Value<String?> type;
  final Value<String?> typePt;
  final Value<String?> basePersonality;
  final Value<String?> basePersonalityPt;
  const DigimonCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.descriptionPt = const Value.absent(),
    this.fieldGuide = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.wikiUrl = const Value.absent(),
    this.attribute = const Value.absent(),
    this.attributePt = const Value.absent(),
    this.generation = const Value.absent(),
    this.generationPt = const Value.absent(),
    this.type = const Value.absent(),
    this.typePt = const Value.absent(),
    this.basePersonality = const Value.absent(),
    this.basePersonalityPt = const Value.absent(),
  });
  DigimonCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.descriptionPt = const Value.absent(),
    this.fieldGuide = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.wikiUrl = const Value.absent(),
    this.attribute = const Value.absent(),
    this.attributePt = const Value.absent(),
    this.generation = const Value.absent(),
    this.generationPt = const Value.absent(),
    this.type = const Value.absent(),
    this.typePt = const Value.absent(),
    this.basePersonality = const Value.absent(),
    this.basePersonalityPt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<DigimonData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? descriptionPt,
    Expression<String>? fieldGuide,
    Expression<String>? imageUrl,
    Expression<String>? wikiUrl,
    Expression<String>? attribute,
    Expression<String>? attributePt,
    Expression<String>? generation,
    Expression<String>? generationPt,
    Expression<String>? type,
    Expression<String>? typePt,
    Expression<String>? basePersonality,
    Expression<String>? basePersonalityPt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (descriptionPt != null) 'description_pt': descriptionPt,
      if (fieldGuide != null) 'field_guide': fieldGuide,
      if (imageUrl != null) 'image_url': imageUrl,
      if (wikiUrl != null) 'wiki_url': wikiUrl,
      if (attribute != null) 'attribute': attribute,
      if (attributePt != null) 'attribute_pt': attributePt,
      if (generation != null) 'generation': generation,
      if (generationPt != null) 'generation_pt': generationPt,
      if (type != null) 'type': type,
      if (typePt != null) 'type_pt': typePt,
      if (basePersonality != null) 'base_personality': basePersonality,
      if (basePersonalityPt != null) 'base_personality_pt': basePersonalityPt,
    });
  }

  DigimonCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String?>? descriptionPt,
    Value<String?>? fieldGuide,
    Value<String?>? imageUrl,
    Value<String?>? wikiUrl,
    Value<String?>? attribute,
    Value<String?>? attributePt,
    Value<String?>? generation,
    Value<String?>? generationPt,
    Value<String?>? type,
    Value<String?>? typePt,
    Value<String?>? basePersonality,
    Value<String?>? basePersonalityPt,
  }) {
    return DigimonCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      descriptionPt: descriptionPt ?? this.descriptionPt,
      fieldGuide: fieldGuide ?? this.fieldGuide,
      imageUrl: imageUrl ?? this.imageUrl,
      wikiUrl: wikiUrl ?? this.wikiUrl,
      attribute: attribute ?? this.attribute,
      attributePt: attributePt ?? this.attributePt,
      generation: generation ?? this.generation,
      generationPt: generationPt ?? this.generationPt,
      type: type ?? this.type,
      typePt: typePt ?? this.typePt,
      basePersonality: basePersonality ?? this.basePersonality,
      basePersonalityPt: basePersonalityPt ?? this.basePersonalityPt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (descriptionPt.present) {
      map['description_pt'] = Variable<String>(descriptionPt.value);
    }
    if (fieldGuide.present) {
      map['field_guide'] = Variable<String>(fieldGuide.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (wikiUrl.present) {
      map['wiki_url'] = Variable<String>(wikiUrl.value);
    }
    if (attribute.present) {
      map['attribute'] = Variable<String>(attribute.value);
    }
    if (attributePt.present) {
      map['attribute_pt'] = Variable<String>(attributePt.value);
    }
    if (generation.present) {
      map['generation'] = Variable<String>(generation.value);
    }
    if (generationPt.present) {
      map['generation_pt'] = Variable<String>(generationPt.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (typePt.present) {
      map['type_pt'] = Variable<String>(typePt.value);
    }
    if (basePersonality.present) {
      map['base_personality'] = Variable<String>(basePersonality.value);
    }
    if (basePersonalityPt.present) {
      map['base_personality_pt'] = Variable<String>(basePersonalityPt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DigimonCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('descriptionPt: $descriptionPt, ')
          ..write('fieldGuide: $fieldGuide, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('wikiUrl: $wikiUrl, ')
          ..write('attribute: $attribute, ')
          ..write('attributePt: $attributePt, ')
          ..write('generation: $generation, ')
          ..write('generationPt: $generationPt, ')
          ..write('type: $type, ')
          ..write('typePt: $typePt, ')
          ..write('basePersonality: $basePersonality, ')
          ..write('basePersonalityPt: $basePersonalityPt')
          ..write(')'))
        .toString();
  }
}

class $AttributeResistanceTable extends AttributeResistance
    with TableInfo<$AttributeResistanceTable, AttributeResistanceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttributeResistanceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _digimonIdMeta = const VerificationMeta(
    'digimonId',
  );
  @override
  late final GeneratedColumn<int> digimonId = GeneratedColumn<int>(
    'digimon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _attributeMeta = const VerificationMeta(
    'attribute',
  );
  @override
  late final GeneratedColumn<String> attribute = GeneratedColumn<String>(
    'attribute',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueTextMeta = const VerificationMeta(
    'valueText',
  );
  @override
  late final GeneratedColumn<String> valueText = GeneratedColumn<String>(
    'value_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _multiplierMeta = const VerificationMeta(
    'multiplier',
  );
  @override
  late final GeneratedColumn<double> multiplier = GeneratedColumn<double>(
    'multiplier',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    digimonId,
    attribute,
    valueText,
    multiplier,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attribute_resistance';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttributeResistanceData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('digimon_id')) {
      context.handle(
        _digimonIdMeta,
        digimonId.isAcceptableOrUnknown(data['digimon_id']!, _digimonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_digimonIdMeta);
    }
    if (data.containsKey('attribute')) {
      context.handle(
        _attributeMeta,
        attribute.isAcceptableOrUnknown(data['attribute']!, _attributeMeta),
      );
    } else if (isInserting) {
      context.missing(_attributeMeta);
    }
    if (data.containsKey('value_text')) {
      context.handle(
        _valueTextMeta,
        valueText.isAcceptableOrUnknown(data['value_text']!, _valueTextMeta),
      );
    } else if (isInserting) {
      context.missing(_valueTextMeta);
    }
    if (data.containsKey('multiplier')) {
      context.handle(
        _multiplierMeta,
        multiplier.isAcceptableOrUnknown(data['multiplier']!, _multiplierMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {digimonId, attribute};
  @override
  AttributeResistanceData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttributeResistanceData(
      digimonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}digimon_id'],
      )!,
      attribute: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribute'],
      )!,
      valueText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_text'],
      )!,
      multiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}multiplier'],
      )!,
    );
  }

  @override
  $AttributeResistanceTable createAlias(String alias) {
    return $AttributeResistanceTable(attachedDatabase, alias);
  }
}

class AttributeResistanceData extends DataClass
    implements Insertable<AttributeResistanceData> {
  final int digimonId;
  final String attribute;
  final String valueText;
  final double multiplier;
  const AttributeResistanceData({
    required this.digimonId,
    required this.attribute,
    required this.valueText,
    required this.multiplier,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['digimon_id'] = Variable<int>(digimonId);
    map['attribute'] = Variable<String>(attribute);
    map['value_text'] = Variable<String>(valueText);
    map['multiplier'] = Variable<double>(multiplier);
    return map;
  }

  AttributeResistanceCompanion toCompanion(bool nullToAbsent) {
    return AttributeResistanceCompanion(
      digimonId: Value(digimonId),
      attribute: Value(attribute),
      valueText: Value(valueText),
      multiplier: Value(multiplier),
    );
  }

  factory AttributeResistanceData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttributeResistanceData(
      digimonId: serializer.fromJson<int>(json['digimonId']),
      attribute: serializer.fromJson<String>(json['attribute']),
      valueText: serializer.fromJson<String>(json['valueText']),
      multiplier: serializer.fromJson<double>(json['multiplier']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'digimonId': serializer.toJson<int>(digimonId),
      'attribute': serializer.toJson<String>(attribute),
      'valueText': serializer.toJson<String>(valueText),
      'multiplier': serializer.toJson<double>(multiplier),
    };
  }

  AttributeResistanceData copyWith({
    int? digimonId,
    String? attribute,
    String? valueText,
    double? multiplier,
  }) => AttributeResistanceData(
    digimonId: digimonId ?? this.digimonId,
    attribute: attribute ?? this.attribute,
    valueText: valueText ?? this.valueText,
    multiplier: multiplier ?? this.multiplier,
  );
  AttributeResistanceData copyWithCompanion(AttributeResistanceCompanion data) {
    return AttributeResistanceData(
      digimonId: data.digimonId.present ? data.digimonId.value : this.digimonId,
      attribute: data.attribute.present ? data.attribute.value : this.attribute,
      valueText: data.valueText.present ? data.valueText.value : this.valueText,
      multiplier: data.multiplier.present
          ? data.multiplier.value
          : this.multiplier,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttributeResistanceData(')
          ..write('digimonId: $digimonId, ')
          ..write('attribute: $attribute, ')
          ..write('valueText: $valueText, ')
          ..write('multiplier: $multiplier')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(digimonId, attribute, valueText, multiplier);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttributeResistanceData &&
          other.digimonId == this.digimonId &&
          other.attribute == this.attribute &&
          other.valueText == this.valueText &&
          other.multiplier == this.multiplier);
}

class AttributeResistanceCompanion
    extends UpdateCompanion<AttributeResistanceData> {
  final Value<int> digimonId;
  final Value<String> attribute;
  final Value<String> valueText;
  final Value<double> multiplier;
  final Value<int> rowid;
  const AttributeResistanceCompanion({
    this.digimonId = const Value.absent(),
    this.attribute = const Value.absent(),
    this.valueText = const Value.absent(),
    this.multiplier = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttributeResistanceCompanion.insert({
    required int digimonId,
    required String attribute,
    required String valueText,
    this.multiplier = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : digimonId = Value(digimonId),
       attribute = Value(attribute),
       valueText = Value(valueText);
  static Insertable<AttributeResistanceData> custom({
    Expression<int>? digimonId,
    Expression<String>? attribute,
    Expression<String>? valueText,
    Expression<double>? multiplier,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (digimonId != null) 'digimon_id': digimonId,
      if (attribute != null) 'attribute': attribute,
      if (valueText != null) 'value_text': valueText,
      if (multiplier != null) 'multiplier': multiplier,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttributeResistanceCompanion copyWith({
    Value<int>? digimonId,
    Value<String>? attribute,
    Value<String>? valueText,
    Value<double>? multiplier,
    Value<int>? rowid,
  }) {
    return AttributeResistanceCompanion(
      digimonId: digimonId ?? this.digimonId,
      attribute: attribute ?? this.attribute,
      valueText: valueText ?? this.valueText,
      multiplier: multiplier ?? this.multiplier,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (digimonId.present) {
      map['digimon_id'] = Variable<int>(digimonId.value);
    }
    if (attribute.present) {
      map['attribute'] = Variable<String>(attribute.value);
    }
    if (valueText.present) {
      map['value_text'] = Variable<String>(valueText.value);
    }
    if (multiplier.present) {
      map['multiplier'] = Variable<double>(multiplier.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttributeResistanceCompanion(')
          ..write('digimonId: $digimonId, ')
          ..write('attribute: $attribute, ')
          ..write('valueText: $valueText, ')
          ..write('multiplier: $multiplier, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ElementalResistanceTable extends ElementalResistance
    with TableInfo<$ElementalResistanceTable, ElementalResistanceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ElementalResistanceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _digimonIdMeta = const VerificationMeta(
    'digimonId',
  );
  @override
  late final GeneratedColumn<int> digimonId = GeneratedColumn<int>(
    'digimon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _elementMeta = const VerificationMeta(
    'element',
  );
  @override
  late final GeneratedColumn<String> element = GeneratedColumn<String>(
    'element',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueTextMeta = const VerificationMeta(
    'valueText',
  );
  @override
  late final GeneratedColumn<String> valueText = GeneratedColumn<String>(
    'value_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _multiplierMeta = const VerificationMeta(
    'multiplier',
  );
  @override
  late final GeneratedColumn<double> multiplier = GeneratedColumn<double>(
    'multiplier',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    digimonId,
    element,
    valueText,
    multiplier,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'elemental_resistance';
  @override
  VerificationContext validateIntegrity(
    Insertable<ElementalResistanceData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('digimon_id')) {
      context.handle(
        _digimonIdMeta,
        digimonId.isAcceptableOrUnknown(data['digimon_id']!, _digimonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_digimonIdMeta);
    }
    if (data.containsKey('element')) {
      context.handle(
        _elementMeta,
        element.isAcceptableOrUnknown(data['element']!, _elementMeta),
      );
    } else if (isInserting) {
      context.missing(_elementMeta);
    }
    if (data.containsKey('value_text')) {
      context.handle(
        _valueTextMeta,
        valueText.isAcceptableOrUnknown(data['value_text']!, _valueTextMeta),
      );
    } else if (isInserting) {
      context.missing(_valueTextMeta);
    }
    if (data.containsKey('multiplier')) {
      context.handle(
        _multiplierMeta,
        multiplier.isAcceptableOrUnknown(data['multiplier']!, _multiplierMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {digimonId, element};
  @override
  ElementalResistanceData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ElementalResistanceData(
      digimonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}digimon_id'],
      )!,
      element: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}element'],
      )!,
      valueText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_text'],
      )!,
      multiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}multiplier'],
      )!,
    );
  }

  @override
  $ElementalResistanceTable createAlias(String alias) {
    return $ElementalResistanceTable(attachedDatabase, alias);
  }
}

class ElementalResistanceData extends DataClass
    implements Insertable<ElementalResistanceData> {
  final int digimonId;
  final String element;
  final String valueText;
  final double multiplier;
  const ElementalResistanceData({
    required this.digimonId,
    required this.element,
    required this.valueText,
    required this.multiplier,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['digimon_id'] = Variable<int>(digimonId);
    map['element'] = Variable<String>(element);
    map['value_text'] = Variable<String>(valueText);
    map['multiplier'] = Variable<double>(multiplier);
    return map;
  }

  ElementalResistanceCompanion toCompanion(bool nullToAbsent) {
    return ElementalResistanceCompanion(
      digimonId: Value(digimonId),
      element: Value(element),
      valueText: Value(valueText),
      multiplier: Value(multiplier),
    );
  }

  factory ElementalResistanceData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ElementalResistanceData(
      digimonId: serializer.fromJson<int>(json['digimonId']),
      element: serializer.fromJson<String>(json['element']),
      valueText: serializer.fromJson<String>(json['valueText']),
      multiplier: serializer.fromJson<double>(json['multiplier']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'digimonId': serializer.toJson<int>(digimonId),
      'element': serializer.toJson<String>(element),
      'valueText': serializer.toJson<String>(valueText),
      'multiplier': serializer.toJson<double>(multiplier),
    };
  }

  ElementalResistanceData copyWith({
    int? digimonId,
    String? element,
    String? valueText,
    double? multiplier,
  }) => ElementalResistanceData(
    digimonId: digimonId ?? this.digimonId,
    element: element ?? this.element,
    valueText: valueText ?? this.valueText,
    multiplier: multiplier ?? this.multiplier,
  );
  ElementalResistanceData copyWithCompanion(ElementalResistanceCompanion data) {
    return ElementalResistanceData(
      digimonId: data.digimonId.present ? data.digimonId.value : this.digimonId,
      element: data.element.present ? data.element.value : this.element,
      valueText: data.valueText.present ? data.valueText.value : this.valueText,
      multiplier: data.multiplier.present
          ? data.multiplier.value
          : this.multiplier,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ElementalResistanceData(')
          ..write('digimonId: $digimonId, ')
          ..write('element: $element, ')
          ..write('valueText: $valueText, ')
          ..write('multiplier: $multiplier')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(digimonId, element, valueText, multiplier);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElementalResistanceData &&
          other.digimonId == this.digimonId &&
          other.element == this.element &&
          other.valueText == this.valueText &&
          other.multiplier == this.multiplier);
}

class ElementalResistanceCompanion
    extends UpdateCompanion<ElementalResistanceData> {
  final Value<int> digimonId;
  final Value<String> element;
  final Value<String> valueText;
  final Value<double> multiplier;
  final Value<int> rowid;
  const ElementalResistanceCompanion({
    this.digimonId = const Value.absent(),
    this.element = const Value.absent(),
    this.valueText = const Value.absent(),
    this.multiplier = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ElementalResistanceCompanion.insert({
    required int digimonId,
    required String element,
    required String valueText,
    this.multiplier = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : digimonId = Value(digimonId),
       element = Value(element),
       valueText = Value(valueText);
  static Insertable<ElementalResistanceData> custom({
    Expression<int>? digimonId,
    Expression<String>? element,
    Expression<String>? valueText,
    Expression<double>? multiplier,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (digimonId != null) 'digimon_id': digimonId,
      if (element != null) 'element': element,
      if (valueText != null) 'value_text': valueText,
      if (multiplier != null) 'multiplier': multiplier,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ElementalResistanceCompanion copyWith({
    Value<int>? digimonId,
    Value<String>? element,
    Value<String>? valueText,
    Value<double>? multiplier,
    Value<int>? rowid,
  }) {
    return ElementalResistanceCompanion(
      digimonId: digimonId ?? this.digimonId,
      element: element ?? this.element,
      valueText: valueText ?? this.valueText,
      multiplier: multiplier ?? this.multiplier,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (digimonId.present) {
      map['digimon_id'] = Variable<int>(digimonId.value);
    }
    if (element.present) {
      map['element'] = Variable<String>(element.value);
    }
    if (valueText.present) {
      map['value_text'] = Variable<String>(valueText.value);
    }
    if (multiplier.present) {
      map['multiplier'] = Variable<double>(multiplier.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ElementalResistanceCompanion(')
          ..write('digimonId: $digimonId, ')
          ..write('element: $element, ')
          ..write('valueText: $valueText, ')
          ..write('multiplier: $multiplier, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EvolutionRequirementsTable extends EvolutionRequirements
    with TableInfo<$EvolutionRequirementsTable, EvolutionRequirement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvolutionRequirementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _digimonIdMeta = const VerificationMeta(
    'digimonId',
  );
  @override
  late final GeneratedColumn<int> digimonId = GeneratedColumn<int>(
    'digimon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<int> targetId = GeneratedColumn<int>(
    'target_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _rawTextMeta = const VerificationMeta(
    'rawText',
  );
  @override
  late final GeneratedColumn<String> rawText = GeneratedColumn<String>(
    'raw_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rawTextPtMeta = const VerificationMeta(
    'rawTextPt',
  );
  @override
  late final GeneratedColumn<String> rawTextPt = GeneratedColumn<String>(
    'raw_text_pt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    digimonId,
    targetId,
    rawText,
    rawTextPt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evolution_requirements';
  @override
  VerificationContext validateIntegrity(
    Insertable<EvolutionRequirement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('digimon_id')) {
      context.handle(
        _digimonIdMeta,
        digimonId.isAcceptableOrUnknown(data['digimon_id']!, _digimonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_digimonIdMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    }
    if (data.containsKey('raw_text')) {
      context.handle(
        _rawTextMeta,
        rawText.isAcceptableOrUnknown(data['raw_text']!, _rawTextMeta),
      );
    } else if (isInserting) {
      context.missing(_rawTextMeta);
    }
    if (data.containsKey('raw_text_pt')) {
      context.handle(
        _rawTextPtMeta,
        rawTextPt.isAcceptableOrUnknown(data['raw_text_pt']!, _rawTextPtMeta),
      );
    } else if (isInserting) {
      context.missing(_rawTextPtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EvolutionRequirement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EvolutionRequirement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      digimonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}digimon_id'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_id'],
      ),
      rawText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_text'],
      )!,
      rawTextPt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_text_pt'],
      )!,
    );
  }

  @override
  $EvolutionRequirementsTable createAlias(String alias) {
    return $EvolutionRequirementsTable(attachedDatabase, alias);
  }
}

class EvolutionRequirement extends DataClass
    implements Insertable<EvolutionRequirement> {
  final int id;
  final int digimonId;
  final int? targetId;
  final String rawText;
  final String rawTextPt;
  const EvolutionRequirement({
    required this.id,
    required this.digimonId,
    this.targetId,
    required this.rawText,
    required this.rawTextPt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['digimon_id'] = Variable<int>(digimonId);
    if (!nullToAbsent || targetId != null) {
      map['target_id'] = Variable<int>(targetId);
    }
    map['raw_text'] = Variable<String>(rawText);
    map['raw_text_pt'] = Variable<String>(rawTextPt);
    return map;
  }

  EvolutionRequirementsCompanion toCompanion(bool nullToAbsent) {
    return EvolutionRequirementsCompanion(
      id: Value(id),
      digimonId: Value(digimonId),
      targetId: targetId == null && nullToAbsent
          ? const Value.absent()
          : Value(targetId),
      rawText: Value(rawText),
      rawTextPt: Value(rawTextPt),
    );
  }

  factory EvolutionRequirement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EvolutionRequirement(
      id: serializer.fromJson<int>(json['id']),
      digimonId: serializer.fromJson<int>(json['digimonId']),
      targetId: serializer.fromJson<int?>(json['targetId']),
      rawText: serializer.fromJson<String>(json['rawText']),
      rawTextPt: serializer.fromJson<String>(json['rawTextPt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'digimonId': serializer.toJson<int>(digimonId),
      'targetId': serializer.toJson<int?>(targetId),
      'rawText': serializer.toJson<String>(rawText),
      'rawTextPt': serializer.toJson<String>(rawTextPt),
    };
  }

  EvolutionRequirement copyWith({
    int? id,
    int? digimonId,
    Value<int?> targetId = const Value.absent(),
    String? rawText,
    String? rawTextPt,
  }) => EvolutionRequirement(
    id: id ?? this.id,
    digimonId: digimonId ?? this.digimonId,
    targetId: targetId.present ? targetId.value : this.targetId,
    rawText: rawText ?? this.rawText,
    rawTextPt: rawTextPt ?? this.rawTextPt,
  );
  EvolutionRequirement copyWithCompanion(EvolutionRequirementsCompanion data) {
    return EvolutionRequirement(
      id: data.id.present ? data.id.value : this.id,
      digimonId: data.digimonId.present ? data.digimonId.value : this.digimonId,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      rawText: data.rawText.present ? data.rawText.value : this.rawText,
      rawTextPt: data.rawTextPt.present ? data.rawTextPt.value : this.rawTextPt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EvolutionRequirement(')
          ..write('id: $id, ')
          ..write('digimonId: $digimonId, ')
          ..write('targetId: $targetId, ')
          ..write('rawText: $rawText, ')
          ..write('rawTextPt: $rawTextPt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, digimonId, targetId, rawText, rawTextPt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EvolutionRequirement &&
          other.id == this.id &&
          other.digimonId == this.digimonId &&
          other.targetId == this.targetId &&
          other.rawText == this.rawText &&
          other.rawTextPt == this.rawTextPt);
}

class EvolutionRequirementsCompanion
    extends UpdateCompanion<EvolutionRequirement> {
  final Value<int> id;
  final Value<int> digimonId;
  final Value<int?> targetId;
  final Value<String> rawText;
  final Value<String> rawTextPt;
  const EvolutionRequirementsCompanion({
    this.id = const Value.absent(),
    this.digimonId = const Value.absent(),
    this.targetId = const Value.absent(),
    this.rawText = const Value.absent(),
    this.rawTextPt = const Value.absent(),
  });
  EvolutionRequirementsCompanion.insert({
    this.id = const Value.absent(),
    required int digimonId,
    this.targetId = const Value.absent(),
    required String rawText,
    required String rawTextPt,
  }) : digimonId = Value(digimonId),
       rawText = Value(rawText),
       rawTextPt = Value(rawTextPt);
  static Insertable<EvolutionRequirement> custom({
    Expression<int>? id,
    Expression<int>? digimonId,
    Expression<int>? targetId,
    Expression<String>? rawText,
    Expression<String>? rawTextPt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (digimonId != null) 'digimon_id': digimonId,
      if (targetId != null) 'target_id': targetId,
      if (rawText != null) 'raw_text': rawText,
      if (rawTextPt != null) 'raw_text_pt': rawTextPt,
    });
  }

  EvolutionRequirementsCompanion copyWith({
    Value<int>? id,
    Value<int>? digimonId,
    Value<int?>? targetId,
    Value<String>? rawText,
    Value<String>? rawTextPt,
  }) {
    return EvolutionRequirementsCompanion(
      id: id ?? this.id,
      digimonId: digimonId ?? this.digimonId,
      targetId: targetId ?? this.targetId,
      rawText: rawText ?? this.rawText,
      rawTextPt: rawTextPt ?? this.rawTextPt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (digimonId.present) {
      map['digimon_id'] = Variable<int>(digimonId.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<int>(targetId.value);
    }
    if (rawText.present) {
      map['raw_text'] = Variable<String>(rawText.value);
    }
    if (rawTextPt.present) {
      map['raw_text_pt'] = Variable<String>(rawTextPt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvolutionRequirementsCompanion(')
          ..write('id: $id, ')
          ..write('digimonId: $digimonId, ')
          ..write('targetId: $targetId, ')
          ..write('rawText: $rawText, ')
          ..write('rawTextPt: $rawTextPt')
          ..write(')'))
        .toString();
  }
}

class $EvolutionsTable extends Evolutions
    with TableInfo<$EvolutionsTable, Evolution> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvolutionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<int> targetId = GeneratedColumn<int>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, sourceId, targetId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evolutions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Evolution> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Evolution map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Evolution(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_id'],
      )!,
    );
  }

  @override
  $EvolutionsTable createAlias(String alias) {
    return $EvolutionsTable(attachedDatabase, alias);
  }
}

class Evolution extends DataClass implements Insertable<Evolution> {
  final int id;
  final int sourceId;
  final int targetId;
  const Evolution({
    required this.id,
    required this.sourceId,
    required this.targetId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['source_id'] = Variable<int>(sourceId);
    map['target_id'] = Variable<int>(targetId);
    return map;
  }

  EvolutionsCompanion toCompanion(bool nullToAbsent) {
    return EvolutionsCompanion(
      id: Value(id),
      sourceId: Value(sourceId),
      targetId: Value(targetId),
    );
  }

  factory Evolution.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Evolution(
      id: serializer.fromJson<int>(json['id']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
      targetId: serializer.fromJson<int>(json['targetId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sourceId': serializer.toJson<int>(sourceId),
      'targetId': serializer.toJson<int>(targetId),
    };
  }

  Evolution copyWith({int? id, int? sourceId, int? targetId}) => Evolution(
    id: id ?? this.id,
    sourceId: sourceId ?? this.sourceId,
    targetId: targetId ?? this.targetId,
  );
  Evolution copyWithCompanion(EvolutionsCompanion data) {
    return Evolution(
      id: data.id.present ? data.id.value : this.id,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Evolution(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('targetId: $targetId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sourceId, targetId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Evolution &&
          other.id == this.id &&
          other.sourceId == this.sourceId &&
          other.targetId == this.targetId);
}

class EvolutionsCompanion extends UpdateCompanion<Evolution> {
  final Value<int> id;
  final Value<int> sourceId;
  final Value<int> targetId;
  const EvolutionsCompanion({
    this.id = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.targetId = const Value.absent(),
  });
  EvolutionsCompanion.insert({
    this.id = const Value.absent(),
    required int sourceId,
    required int targetId,
  }) : sourceId = Value(sourceId),
       targetId = Value(targetId);
  static Insertable<Evolution> custom({
    Expression<int>? id,
    Expression<int>? sourceId,
    Expression<int>? targetId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceId != null) 'source_id': sourceId,
      if (targetId != null) 'target_id': targetId,
    });
  }

  EvolutionsCompanion copyWith({
    Value<int>? id,
    Value<int>? sourceId,
    Value<int>? targetId,
  }) {
    return EvolutionsCompanion(
      id: id ?? this.id,
      sourceId: sourceId ?? this.sourceId,
      targetId: targetId ?? this.targetId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<int>(targetId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvolutionsCompanion(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('targetId: $targetId')
          ..write(')'))
        .toString();
  }
}

class $DeDigivolutionsTable extends DeDigivolutions
    with TableInfo<$DeDigivolutionsTable, DeDigivolution> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeDigivolutionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<int> targetId = GeneratedColumn<int>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [sourceId, targetId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'de_digivolutions';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeDigivolution> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sourceId, targetId};
  @override
  DeDigivolution map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeDigivolution(
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_id'],
      )!,
    );
  }

  @override
  $DeDigivolutionsTable createAlias(String alias) {
    return $DeDigivolutionsTable(attachedDatabase, alias);
  }
}

class DeDigivolution extends DataClass implements Insertable<DeDigivolution> {
  final int sourceId;
  final int targetId;
  const DeDigivolution({required this.sourceId, required this.targetId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['source_id'] = Variable<int>(sourceId);
    map['target_id'] = Variable<int>(targetId);
    return map;
  }

  DeDigivolutionsCompanion toCompanion(bool nullToAbsent) {
    return DeDigivolutionsCompanion(
      sourceId: Value(sourceId),
      targetId: Value(targetId),
    );
  }

  factory DeDigivolution.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeDigivolution(
      sourceId: serializer.fromJson<int>(json['sourceId']),
      targetId: serializer.fromJson<int>(json['targetId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sourceId': serializer.toJson<int>(sourceId),
      'targetId': serializer.toJson<int>(targetId),
    };
  }

  DeDigivolution copyWith({int? sourceId, int? targetId}) => DeDigivolution(
    sourceId: sourceId ?? this.sourceId,
    targetId: targetId ?? this.targetId,
  );
  DeDigivolution copyWithCompanion(DeDigivolutionsCompanion data) {
    return DeDigivolution(
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeDigivolution(')
          ..write('sourceId: $sourceId, ')
          ..write('targetId: $targetId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(sourceId, targetId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeDigivolution &&
          other.sourceId == this.sourceId &&
          other.targetId == this.targetId);
}

class DeDigivolutionsCompanion extends UpdateCompanion<DeDigivolution> {
  final Value<int> sourceId;
  final Value<int> targetId;
  final Value<int> rowid;
  const DeDigivolutionsCompanion({
    this.sourceId = const Value.absent(),
    this.targetId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeDigivolutionsCompanion.insert({
    required int sourceId,
    required int targetId,
    this.rowid = const Value.absent(),
  }) : sourceId = Value(sourceId),
       targetId = Value(targetId);
  static Insertable<DeDigivolution> custom({
    Expression<int>? sourceId,
    Expression<int>? targetId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sourceId != null) 'source_id': sourceId,
      if (targetId != null) 'target_id': targetId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeDigivolutionsCompanion copyWith({
    Value<int>? sourceId,
    Value<int>? targetId,
    Value<int>? rowid,
  }) {
    return DeDigivolutionsCompanion(
      sourceId: sourceId ?? this.sourceId,
      targetId: targetId ?? this.targetId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<int>(targetId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeDigivolutionsCompanion(')
          ..write('sourceId: $sourceId, ')
          ..write('targetId: $targetId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StatsTable extends Stats with TableInfo<$StatsTable, Stat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _digimonIdMeta = const VerificationMeta(
    'digimonId',
  );
  @override
  late final GeneratedColumn<int> digimonId = GeneratedColumn<int>(
    'digimon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES digimon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hpMeta = const VerificationMeta('hp');
  @override
  late final GeneratedColumn<int> hp = GeneratedColumn<int>(
    'hp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _spMeta = const VerificationMeta('sp');
  @override
  late final GeneratedColumn<int> sp = GeneratedColumn<int>(
    'sp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atkMeta = const VerificationMeta('atk');
  @override
  late final GeneratedColumn<int> atk = GeneratedColumn<int>(
    'atk',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defMeta = const VerificationMeta('def');
  @override
  late final GeneratedColumn<int> def = GeneratedColumn<int>(
    'def',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intStatMeta = const VerificationMeta(
    'intStat',
  );
  @override
  late final GeneratedColumn<int> intStat = GeneratedColumn<int>(
    'int_stat',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _spiMeta = const VerificationMeta('spi');
  @override
  late final GeneratedColumn<int> spi = GeneratedColumn<int>(
    'spi',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _spdMeta = const VerificationMeta('spd');
  @override
  late final GeneratedColumn<int> spd = GeneratedColumn<int>(
    'spd',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    digimonId,
    level,
    hp,
    sp,
    atk,
    def,
    intStat,
    spi,
    spd,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stats';
  @override
  VerificationContext validateIntegrity(
    Insertable<Stat> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('digimon_id')) {
      context.handle(
        _digimonIdMeta,
        digimonId.isAcceptableOrUnknown(data['digimon_id']!, _digimonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_digimonIdMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('hp')) {
      context.handle(_hpMeta, hp.isAcceptableOrUnknown(data['hp']!, _hpMeta));
    }
    if (data.containsKey('sp')) {
      context.handle(_spMeta, sp.isAcceptableOrUnknown(data['sp']!, _spMeta));
    }
    if (data.containsKey('atk')) {
      context.handle(
        _atkMeta,
        atk.isAcceptableOrUnknown(data['atk']!, _atkMeta),
      );
    }
    if (data.containsKey('def')) {
      context.handle(
        _defMeta,
        def.isAcceptableOrUnknown(data['def']!, _defMeta),
      );
    }
    if (data.containsKey('int_stat')) {
      context.handle(
        _intStatMeta,
        intStat.isAcceptableOrUnknown(data['int_stat']!, _intStatMeta),
      );
    }
    if (data.containsKey('spi')) {
      context.handle(
        _spiMeta,
        spi.isAcceptableOrUnknown(data['spi']!, _spiMeta),
      );
    }
    if (data.containsKey('spd')) {
      context.handle(
        _spdMeta,
        spd.isAcceptableOrUnknown(data['spd']!, _spdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {digimonId, level};
  @override
  Stat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Stat(
      digimonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}digimon_id'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      hp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hp'],
      ),
      sp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sp'],
      ),
      atk: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}atk'],
      ),
      def: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}def'],
      ),
      intStat: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}int_stat'],
      ),
      spi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}spi'],
      ),
      spd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}spd'],
      ),
    );
  }

  @override
  $StatsTable createAlias(String alias) {
    return $StatsTable(attachedDatabase, alias);
  }
}

class Stat extends DataClass implements Insertable<Stat> {
  final int digimonId;
  final int level;
  final int? hp;
  final int? sp;
  final int? atk;
  final int? def;
  final int? intStat;
  final int? spi;
  final int? spd;
  const Stat({
    required this.digimonId,
    required this.level,
    this.hp,
    this.sp,
    this.atk,
    this.def,
    this.intStat,
    this.spi,
    this.spd,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['digimon_id'] = Variable<int>(digimonId);
    map['level'] = Variable<int>(level);
    if (!nullToAbsent || hp != null) {
      map['hp'] = Variable<int>(hp);
    }
    if (!nullToAbsent || sp != null) {
      map['sp'] = Variable<int>(sp);
    }
    if (!nullToAbsent || atk != null) {
      map['atk'] = Variable<int>(atk);
    }
    if (!nullToAbsent || def != null) {
      map['def'] = Variable<int>(def);
    }
    if (!nullToAbsent || intStat != null) {
      map['int_stat'] = Variable<int>(intStat);
    }
    if (!nullToAbsent || spi != null) {
      map['spi'] = Variable<int>(spi);
    }
    if (!nullToAbsent || spd != null) {
      map['spd'] = Variable<int>(spd);
    }
    return map;
  }

  StatsCompanion toCompanion(bool nullToAbsent) {
    return StatsCompanion(
      digimonId: Value(digimonId),
      level: Value(level),
      hp: hp == null && nullToAbsent ? const Value.absent() : Value(hp),
      sp: sp == null && nullToAbsent ? const Value.absent() : Value(sp),
      atk: atk == null && nullToAbsent ? const Value.absent() : Value(atk),
      def: def == null && nullToAbsent ? const Value.absent() : Value(def),
      intStat: intStat == null && nullToAbsent
          ? const Value.absent()
          : Value(intStat),
      spi: spi == null && nullToAbsent ? const Value.absent() : Value(spi),
      spd: spd == null && nullToAbsent ? const Value.absent() : Value(spd),
    );
  }

  factory Stat.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Stat(
      digimonId: serializer.fromJson<int>(json['digimonId']),
      level: serializer.fromJson<int>(json['level']),
      hp: serializer.fromJson<int?>(json['hp']),
      sp: serializer.fromJson<int?>(json['sp']),
      atk: serializer.fromJson<int?>(json['atk']),
      def: serializer.fromJson<int?>(json['def']),
      intStat: serializer.fromJson<int?>(json['intStat']),
      spi: serializer.fromJson<int?>(json['spi']),
      spd: serializer.fromJson<int?>(json['spd']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'digimonId': serializer.toJson<int>(digimonId),
      'level': serializer.toJson<int>(level),
      'hp': serializer.toJson<int?>(hp),
      'sp': serializer.toJson<int?>(sp),
      'atk': serializer.toJson<int?>(atk),
      'def': serializer.toJson<int?>(def),
      'intStat': serializer.toJson<int?>(intStat),
      'spi': serializer.toJson<int?>(spi),
      'spd': serializer.toJson<int?>(spd),
    };
  }

  Stat copyWith({
    int? digimonId,
    int? level,
    Value<int?> hp = const Value.absent(),
    Value<int?> sp = const Value.absent(),
    Value<int?> atk = const Value.absent(),
    Value<int?> def = const Value.absent(),
    Value<int?> intStat = const Value.absent(),
    Value<int?> spi = const Value.absent(),
    Value<int?> spd = const Value.absent(),
  }) => Stat(
    digimonId: digimonId ?? this.digimonId,
    level: level ?? this.level,
    hp: hp.present ? hp.value : this.hp,
    sp: sp.present ? sp.value : this.sp,
    atk: atk.present ? atk.value : this.atk,
    def: def.present ? def.value : this.def,
    intStat: intStat.present ? intStat.value : this.intStat,
    spi: spi.present ? spi.value : this.spi,
    spd: spd.present ? spd.value : this.spd,
  );
  Stat copyWithCompanion(StatsCompanion data) {
    return Stat(
      digimonId: data.digimonId.present ? data.digimonId.value : this.digimonId,
      level: data.level.present ? data.level.value : this.level,
      hp: data.hp.present ? data.hp.value : this.hp,
      sp: data.sp.present ? data.sp.value : this.sp,
      atk: data.atk.present ? data.atk.value : this.atk,
      def: data.def.present ? data.def.value : this.def,
      intStat: data.intStat.present ? data.intStat.value : this.intStat,
      spi: data.spi.present ? data.spi.value : this.spi,
      spd: data.spd.present ? data.spd.value : this.spd,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Stat(')
          ..write('digimonId: $digimonId, ')
          ..write('level: $level, ')
          ..write('hp: $hp, ')
          ..write('sp: $sp, ')
          ..write('atk: $atk, ')
          ..write('def: $def, ')
          ..write('intStat: $intStat, ')
          ..write('spi: $spi, ')
          ..write('spd: $spd')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(digimonId, level, hp, sp, atk, def, intStat, spi, spd);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Stat &&
          other.digimonId == this.digimonId &&
          other.level == this.level &&
          other.hp == this.hp &&
          other.sp == this.sp &&
          other.atk == this.atk &&
          other.def == this.def &&
          other.intStat == this.intStat &&
          other.spi == this.spi &&
          other.spd == this.spd);
}

class StatsCompanion extends UpdateCompanion<Stat> {
  final Value<int> digimonId;
  final Value<int> level;
  final Value<int?> hp;
  final Value<int?> sp;
  final Value<int?> atk;
  final Value<int?> def;
  final Value<int?> intStat;
  final Value<int?> spi;
  final Value<int?> spd;
  final Value<int> rowid;
  const StatsCompanion({
    this.digimonId = const Value.absent(),
    this.level = const Value.absent(),
    this.hp = const Value.absent(),
    this.sp = const Value.absent(),
    this.atk = const Value.absent(),
    this.def = const Value.absent(),
    this.intStat = const Value.absent(),
    this.spi = const Value.absent(),
    this.spd = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StatsCompanion.insert({
    required int digimonId,
    required int level,
    this.hp = const Value.absent(),
    this.sp = const Value.absent(),
    this.atk = const Value.absent(),
    this.def = const Value.absent(),
    this.intStat = const Value.absent(),
    this.spi = const Value.absent(),
    this.spd = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : digimonId = Value(digimonId),
       level = Value(level);
  static Insertable<Stat> custom({
    Expression<int>? digimonId,
    Expression<int>? level,
    Expression<int>? hp,
    Expression<int>? sp,
    Expression<int>? atk,
    Expression<int>? def,
    Expression<int>? intStat,
    Expression<int>? spi,
    Expression<int>? spd,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (digimonId != null) 'digimon_id': digimonId,
      if (level != null) 'level': level,
      if (hp != null) 'hp': hp,
      if (sp != null) 'sp': sp,
      if (atk != null) 'atk': atk,
      if (def != null) 'def': def,
      if (intStat != null) 'int_stat': intStat,
      if (spi != null) 'spi': spi,
      if (spd != null) 'spd': spd,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StatsCompanion copyWith({
    Value<int>? digimonId,
    Value<int>? level,
    Value<int?>? hp,
    Value<int?>? sp,
    Value<int?>? atk,
    Value<int?>? def,
    Value<int?>? intStat,
    Value<int?>? spi,
    Value<int?>? spd,
    Value<int>? rowid,
  }) {
    return StatsCompanion(
      digimonId: digimonId ?? this.digimonId,
      level: level ?? this.level,
      hp: hp ?? this.hp,
      sp: sp ?? this.sp,
      atk: atk ?? this.atk,
      def: def ?? this.def,
      intStat: intStat ?? this.intStat,
      spi: spi ?? this.spi,
      spd: spd ?? this.spd,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (digimonId.present) {
      map['digimon_id'] = Variable<int>(digimonId.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (hp.present) {
      map['hp'] = Variable<int>(hp.value);
    }
    if (sp.present) {
      map['sp'] = Variable<int>(sp.value);
    }
    if (atk.present) {
      map['atk'] = Variable<int>(atk.value);
    }
    if (def.present) {
      map['def'] = Variable<int>(def.value);
    }
    if (intStat.present) {
      map['int_stat'] = Variable<int>(intStat.value);
    }
    if (spi.present) {
      map['spi'] = Variable<int>(spi.value);
    }
    if (spd.present) {
      map['spd'] = Variable<int>(spd.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StatsCompanion(')
          ..write('digimonId: $digimonId, ')
          ..write('level: $level, ')
          ..write('hp: $hp, ')
          ..write('sp: $sp, ')
          ..write('atk: $atk, ')
          ..write('def: $def, ')
          ..write('intStat: $intStat, ')
          ..write('spi: $spi, ')
          ..write('spd: $spd, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DigimonTable digimon = $DigimonTable(this);
  late final $AttributeResistanceTable attributeResistance =
      $AttributeResistanceTable(this);
  late final $ElementalResistanceTable elementalResistance =
      $ElementalResistanceTable(this);
  late final $EvolutionRequirementsTable evolutionRequirements =
      $EvolutionRequirementsTable(this);
  late final $EvolutionsTable evolutions = $EvolutionsTable(this);
  late final $DeDigivolutionsTable deDigivolutions = $DeDigivolutionsTable(
    this,
  );
  late final $StatsTable stats = $StatsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    digimon,
    attributeResistance,
    elementalResistance,
    evolutionRequirements,
    evolutions,
    deDigivolutions,
    stats,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('attribute_resistance', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('elemental_resistance', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('evolution_requirements', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('evolution_requirements', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('evolutions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('evolutions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('de_digivolutions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('de_digivolutions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'digimon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('stats', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$DigimonTableCreateCompanionBuilder =
    DigimonCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<String?> descriptionPt,
      Value<String?> fieldGuide,
      Value<String?> imageUrl,
      Value<String?> wikiUrl,
      Value<String?> attribute,
      Value<String?> attributePt,
      Value<String?> generation,
      Value<String?> generationPt,
      Value<String?> type,
      Value<String?> typePt,
      Value<String?> basePersonality,
      Value<String?> basePersonalityPt,
    });
typedef $$DigimonTableUpdateCompanionBuilder =
    DigimonCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
      Value<String?> descriptionPt,
      Value<String?> fieldGuide,
      Value<String?> imageUrl,
      Value<String?> wikiUrl,
      Value<String?> attribute,
      Value<String?> attributePt,
      Value<String?> generation,
      Value<String?> generationPt,
      Value<String?> type,
      Value<String?> typePt,
      Value<String?> basePersonality,
      Value<String?> basePersonalityPt,
    });

final class $$DigimonTableReferences
    extends BaseReferences<_$AppDatabase, $DigimonTable, DigimonData> {
  $$DigimonTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $AttributeResistanceTable,
    List<AttributeResistanceData>
  >
  _attributeResistanceRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.attributeResistance,
        aliasName: $_aliasNameGenerator(
          db.digimon.id,
          db.attributeResistance.digimonId,
        ),
      );

  $$AttributeResistanceTableProcessedTableManager get attributeResistanceRefs {
    final manager = $$AttributeResistanceTableTableManager(
      $_db,
      $_db.attributeResistance,
    ).filter((f) => f.digimonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _attributeResistanceRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ElementalResistanceTable,
    List<ElementalResistanceData>
  >
  _elementalResistanceRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.elementalResistance,
        aliasName: $_aliasNameGenerator(
          db.digimon.id,
          db.elementalResistance.digimonId,
        ),
      );

  $$ElementalResistanceTableProcessedTableManager get elementalResistanceRefs {
    final manager = $$ElementalResistanceTableTableManager(
      $_db,
      $_db.elementalResistance,
    ).filter((f) => f.digimonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _elementalResistanceRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EvolutionRequirementsTable,
    List<EvolutionRequirement>
  >
  _digimon_id_evolution_requirementTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.evolutionRequirements,
        aliasName: $_aliasNameGenerator(
          db.digimon.id,
          db.evolutionRequirements.digimonId,
        ),
      );

  $$EvolutionRequirementsTableProcessedTableManager
  get digimon_id_evolution_requirement {
    final manager = $$EvolutionRequirementsTableTableManager(
      $_db,
      $_db.evolutionRequirements,
    ).filter((f) => f.digimonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _digimon_id_evolution_requirementTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EvolutionRequirementsTable,
    List<EvolutionRequirement>
  >
  _target_id_evolution_requirementTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.evolutionRequirements,
        aliasName: $_aliasNameGenerator(
          db.digimon.id,
          db.evolutionRequirements.targetId,
        ),
      );

  $$EvolutionRequirementsTableProcessedTableManager
  get target_id_evolution_requirement {
    final manager = $$EvolutionRequirementsTableTableManager(
      $_db,
      $_db.evolutionRequirements,
    ).filter((f) => f.targetId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _target_id_evolution_requirementTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EvolutionsTable, List<Evolution>>
  _source_id_evolutionsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.evolutions,
    aliasName: $_aliasNameGenerator(db.digimon.id, db.evolutions.sourceId),
  );

  $$EvolutionsTableProcessedTableManager get source_id_evolutions {
    final manager = $$EvolutionsTableTableManager(
      $_db,
      $_db.evolutions,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _source_id_evolutionsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EvolutionsTable, List<Evolution>>
  _target_id_evolutionsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.evolutions,
    aliasName: $_aliasNameGenerator(db.digimon.id, db.evolutions.targetId),
  );

  $$EvolutionsTableProcessedTableManager get target_id_evolutions {
    final manager = $$EvolutionsTableTableManager(
      $_db,
      $_db.evolutions,
    ).filter((f) => f.targetId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _target_id_evolutionsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DeDigivolutionsTable, List<DeDigivolution>>
  _source_id_dedigivolutionsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.deDigivolutions,
        aliasName: $_aliasNameGenerator(
          db.digimon.id,
          db.deDigivolutions.sourceId,
        ),
      );

  $$DeDigivolutionsTableProcessedTableManager get source_id_dedigivolutions {
    final manager = $$DeDigivolutionsTableTableManager(
      $_db,
      $_db.deDigivolutions,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _source_id_dedigivolutionsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DeDigivolutionsTable, List<DeDigivolution>>
  _target_id_dedigivolutionsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.deDigivolutions,
        aliasName: $_aliasNameGenerator(
          db.digimon.id,
          db.deDigivolutions.targetId,
        ),
      );

  $$DeDigivolutionsTableProcessedTableManager get target_id_dedigivolutions {
    final manager = $$DeDigivolutionsTableTableManager(
      $_db,
      $_db.deDigivolutions,
    ).filter((f) => f.targetId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _target_id_dedigivolutionsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StatsTable, List<Stat>> _statsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.stats,
    aliasName: $_aliasNameGenerator(db.digimon.id, db.stats.digimonId),
  );

  $$StatsTableProcessedTableManager get statsRefs {
    final manager = $$StatsTableTableManager(
      $_db,
      $_db.stats,
    ).filter((f) => f.digimonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_statsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DigimonTableFilterComposer
    extends Composer<_$AppDatabase, $DigimonTable> {
  $$DigimonTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionPt => $composableBuilder(
    column: $table.descriptionPt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldGuide => $composableBuilder(
    column: $table.fieldGuide,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wikiUrl => $composableBuilder(
    column: $table.wikiUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attribute => $composableBuilder(
    column: $table.attribute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributePt => $composableBuilder(
    column: $table.attributePt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get generation => $composableBuilder(
    column: $table.generation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get generationPt => $composableBuilder(
    column: $table.generationPt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typePt => $composableBuilder(
    column: $table.typePt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basePersonality => $composableBuilder(
    column: $table.basePersonality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basePersonalityPt => $composableBuilder(
    column: $table.basePersonalityPt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> attributeResistanceRefs(
    Expression<bool> Function($$AttributeResistanceTableFilterComposer f) f,
  ) {
    final $$AttributeResistanceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attributeResistance,
      getReferencedColumn: (t) => t.digimonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttributeResistanceTableFilterComposer(
            $db: $db,
            $table: $db.attributeResistance,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> elementalResistanceRefs(
    Expression<bool> Function($$ElementalResistanceTableFilterComposer f) f,
  ) {
    final $$ElementalResistanceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.elementalResistance,
      getReferencedColumn: (t) => t.digimonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ElementalResistanceTableFilterComposer(
            $db: $db,
            $table: $db.elementalResistance,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> digimon_id_evolution_requirement(
    Expression<bool> Function($$EvolutionRequirementsTableFilterComposer f) f,
  ) {
    final $$EvolutionRequirementsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.evolutionRequirements,
          getReferencedColumn: (t) => t.digimonId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EvolutionRequirementsTableFilterComposer(
                $db: $db,
                $table: $db.evolutionRequirements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> target_id_evolution_requirement(
    Expression<bool> Function($$EvolutionRequirementsTableFilterComposer f) f,
  ) {
    final $$EvolutionRequirementsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.evolutionRequirements,
          getReferencedColumn: (t) => t.targetId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EvolutionRequirementsTableFilterComposer(
                $db: $db,
                $table: $db.evolutionRequirements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> source_id_evolutions(
    Expression<bool> Function($$EvolutionsTableFilterComposer f) f,
  ) {
    final $$EvolutionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolutions,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolutionsTableFilterComposer(
            $db: $db,
            $table: $db.evolutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> target_id_evolutions(
    Expression<bool> Function($$EvolutionsTableFilterComposer f) f,
  ) {
    final $$EvolutionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolutions,
      getReferencedColumn: (t) => t.targetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolutionsTableFilterComposer(
            $db: $db,
            $table: $db.evolutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> source_id_dedigivolutions(
    Expression<bool> Function($$DeDigivolutionsTableFilterComposer f) f,
  ) {
    final $$DeDigivolutionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deDigivolutions,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeDigivolutionsTableFilterComposer(
            $db: $db,
            $table: $db.deDigivolutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> target_id_dedigivolutions(
    Expression<bool> Function($$DeDigivolutionsTableFilterComposer f) f,
  ) {
    final $$DeDigivolutionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deDigivolutions,
      getReferencedColumn: (t) => t.targetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeDigivolutionsTableFilterComposer(
            $db: $db,
            $table: $db.deDigivolutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> statsRefs(
    Expression<bool> Function($$StatsTableFilterComposer f) f,
  ) {
    final $$StatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stats,
      getReferencedColumn: (t) => t.digimonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StatsTableFilterComposer(
            $db: $db,
            $table: $db.stats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DigimonTableOrderingComposer
    extends Composer<_$AppDatabase, $DigimonTable> {
  $$DigimonTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionPt => $composableBuilder(
    column: $table.descriptionPt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldGuide => $composableBuilder(
    column: $table.fieldGuide,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wikiUrl => $composableBuilder(
    column: $table.wikiUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attribute => $composableBuilder(
    column: $table.attribute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributePt => $composableBuilder(
    column: $table.attributePt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get generation => $composableBuilder(
    column: $table.generation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get generationPt => $composableBuilder(
    column: $table.generationPt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typePt => $composableBuilder(
    column: $table.typePt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basePersonality => $composableBuilder(
    column: $table.basePersonality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basePersonalityPt => $composableBuilder(
    column: $table.basePersonalityPt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DigimonTableAnnotationComposer
    extends Composer<_$AppDatabase, $DigimonTable> {
  $$DigimonTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descriptionPt => $composableBuilder(
    column: $table.descriptionPt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fieldGuide => $composableBuilder(
    column: $table.fieldGuide,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get wikiUrl =>
      $composableBuilder(column: $table.wikiUrl, builder: (column) => column);

  GeneratedColumn<String> get attribute =>
      $composableBuilder(column: $table.attribute, builder: (column) => column);

  GeneratedColumn<String> get attributePt => $composableBuilder(
    column: $table.attributePt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get generation => $composableBuilder(
    column: $table.generation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get generationPt => $composableBuilder(
    column: $table.generationPt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get typePt =>
      $composableBuilder(column: $table.typePt, builder: (column) => column);

  GeneratedColumn<String> get basePersonality => $composableBuilder(
    column: $table.basePersonality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get basePersonalityPt => $composableBuilder(
    column: $table.basePersonalityPt,
    builder: (column) => column,
  );

  Expression<T> attributeResistanceRefs<T extends Object>(
    Expression<T> Function($$AttributeResistanceTableAnnotationComposer a) f,
  ) {
    final $$AttributeResistanceTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attributeResistance,
          getReferencedColumn: (t) => t.digimonId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttributeResistanceTableAnnotationComposer(
                $db: $db,
                $table: $db.attributeResistance,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> elementalResistanceRefs<T extends Object>(
    Expression<T> Function($$ElementalResistanceTableAnnotationComposer a) f,
  ) {
    final $$ElementalResistanceTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.elementalResistance,
          getReferencedColumn: (t) => t.digimonId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ElementalResistanceTableAnnotationComposer(
                $db: $db,
                $table: $db.elementalResistance,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> digimon_id_evolution_requirement<T extends Object>(
    Expression<T> Function($$EvolutionRequirementsTableAnnotationComposer a) f,
  ) {
    final $$EvolutionRequirementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.evolutionRequirements,
          getReferencedColumn: (t) => t.digimonId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EvolutionRequirementsTableAnnotationComposer(
                $db: $db,
                $table: $db.evolutionRequirements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> target_id_evolution_requirement<T extends Object>(
    Expression<T> Function($$EvolutionRequirementsTableAnnotationComposer a) f,
  ) {
    final $$EvolutionRequirementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.evolutionRequirements,
          getReferencedColumn: (t) => t.targetId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EvolutionRequirementsTableAnnotationComposer(
                $db: $db,
                $table: $db.evolutionRequirements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> source_id_evolutions<T extends Object>(
    Expression<T> Function($$EvolutionsTableAnnotationComposer a) f,
  ) {
    final $$EvolutionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolutions,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolutionsTableAnnotationComposer(
            $db: $db,
            $table: $db.evolutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> target_id_evolutions<T extends Object>(
    Expression<T> Function($$EvolutionsTableAnnotationComposer a) f,
  ) {
    final $$EvolutionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evolutions,
      getReferencedColumn: (t) => t.targetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvolutionsTableAnnotationComposer(
            $db: $db,
            $table: $db.evolutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> source_id_dedigivolutions<T extends Object>(
    Expression<T> Function($$DeDigivolutionsTableAnnotationComposer a) f,
  ) {
    final $$DeDigivolutionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deDigivolutions,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeDigivolutionsTableAnnotationComposer(
            $db: $db,
            $table: $db.deDigivolutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> target_id_dedigivolutions<T extends Object>(
    Expression<T> Function($$DeDigivolutionsTableAnnotationComposer a) f,
  ) {
    final $$DeDigivolutionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deDigivolutions,
      getReferencedColumn: (t) => t.targetId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeDigivolutionsTableAnnotationComposer(
            $db: $db,
            $table: $db.deDigivolutions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> statsRefs<T extends Object>(
    Expression<T> Function($$StatsTableAnnotationComposer a) f,
  ) {
    final $$StatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stats,
      getReferencedColumn: (t) => t.digimonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StatsTableAnnotationComposer(
            $db: $db,
            $table: $db.stats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DigimonTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DigimonTable,
          DigimonData,
          $$DigimonTableFilterComposer,
          $$DigimonTableOrderingComposer,
          $$DigimonTableAnnotationComposer,
          $$DigimonTableCreateCompanionBuilder,
          $$DigimonTableUpdateCompanionBuilder,
          (DigimonData, $$DigimonTableReferences),
          DigimonData,
          PrefetchHooks Function({
            bool attributeResistanceRefs,
            bool elementalResistanceRefs,
            bool digimon_id_evolution_requirement,
            bool target_id_evolution_requirement,
            bool source_id_evolutions,
            bool target_id_evolutions,
            bool source_id_dedigivolutions,
            bool target_id_dedigivolutions,
            bool statsRefs,
          })
        > {
  $$DigimonTableTableManager(_$AppDatabase db, $DigimonTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DigimonTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DigimonTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DigimonTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> descriptionPt = const Value.absent(),
                Value<String?> fieldGuide = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> wikiUrl = const Value.absent(),
                Value<String?> attribute = const Value.absent(),
                Value<String?> attributePt = const Value.absent(),
                Value<String?> generation = const Value.absent(),
                Value<String?> generationPt = const Value.absent(),
                Value<String?> type = const Value.absent(),
                Value<String?> typePt = const Value.absent(),
                Value<String?> basePersonality = const Value.absent(),
                Value<String?> basePersonalityPt = const Value.absent(),
              }) => DigimonCompanion(
                id: id,
                name: name,
                description: description,
                descriptionPt: descriptionPt,
                fieldGuide: fieldGuide,
                imageUrl: imageUrl,
                wikiUrl: wikiUrl,
                attribute: attribute,
                attributePt: attributePt,
                generation: generation,
                generationPt: generationPt,
                type: type,
                typePt: typePt,
                basePersonality: basePersonality,
                basePersonalityPt: basePersonalityPt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String?> descriptionPt = const Value.absent(),
                Value<String?> fieldGuide = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> wikiUrl = const Value.absent(),
                Value<String?> attribute = const Value.absent(),
                Value<String?> attributePt = const Value.absent(),
                Value<String?> generation = const Value.absent(),
                Value<String?> generationPt = const Value.absent(),
                Value<String?> type = const Value.absent(),
                Value<String?> typePt = const Value.absent(),
                Value<String?> basePersonality = const Value.absent(),
                Value<String?> basePersonalityPt = const Value.absent(),
              }) => DigimonCompanion.insert(
                id: id,
                name: name,
                description: description,
                descriptionPt: descriptionPt,
                fieldGuide: fieldGuide,
                imageUrl: imageUrl,
                wikiUrl: wikiUrl,
                attribute: attribute,
                attributePt: attributePt,
                generation: generation,
                generationPt: generationPt,
                type: type,
                typePt: typePt,
                basePersonality: basePersonality,
                basePersonalityPt: basePersonalityPt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DigimonTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                attributeResistanceRefs = false,
                elementalResistanceRefs = false,
                digimon_id_evolution_requirement = false,
                target_id_evolution_requirement = false,
                source_id_evolutions = false,
                target_id_evolutions = false,
                source_id_dedigivolutions = false,
                target_id_dedigivolutions = false,
                statsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (attributeResistanceRefs) db.attributeResistance,
                    if (elementalResistanceRefs) db.elementalResistance,
                    if (digimon_id_evolution_requirement)
                      db.evolutionRequirements,
                    if (target_id_evolution_requirement)
                      db.evolutionRequirements,
                    if (source_id_evolutions) db.evolutions,
                    if (target_id_evolutions) db.evolutions,
                    if (source_id_dedigivolutions) db.deDigivolutions,
                    if (target_id_dedigivolutions) db.deDigivolutions,
                    if (statsRefs) db.stats,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (attributeResistanceRefs)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          AttributeResistanceData
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._attributeResistanceRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(
                                db,
                                table,
                                p0,
                              ).attributeResistanceRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.digimonId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (elementalResistanceRefs)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          ElementalResistanceData
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._elementalResistanceRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(
                                db,
                                table,
                                p0,
                              ).elementalResistanceRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.digimonId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (digimon_id_evolution_requirement)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          EvolutionRequirement
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._digimon_id_evolution_requirementTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(
                                db,
                                table,
                                p0,
                              ).digimon_id_evolution_requirement,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.digimonId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (target_id_evolution_requirement)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          EvolutionRequirement
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._target_id_evolution_requirementTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(
                                db,
                                table,
                                p0,
                              ).target_id_evolution_requirement,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.targetId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (source_id_evolutions)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          Evolution
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._source_id_evolutionsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(
                                db,
                                table,
                                p0,
                              ).source_id_evolutions,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (target_id_evolutions)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          Evolution
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._target_id_evolutionsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(
                                db,
                                table,
                                p0,
                              ).target_id_evolutions,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.targetId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (source_id_dedigivolutions)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          DeDigivolution
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._source_id_dedigivolutionsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(
                                db,
                                table,
                                p0,
                              ).source_id_dedigivolutions,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (target_id_dedigivolutions)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          DeDigivolution
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._target_id_dedigivolutionsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(
                                db,
                                table,
                                p0,
                              ).target_id_dedigivolutions,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.targetId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (statsRefs)
                        await $_getPrefetchedData<
                          DigimonData,
                          $DigimonTable,
                          Stat
                        >(
                          currentTable: table,
                          referencedTable: $$DigimonTableReferences
                              ._statsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DigimonTableReferences(db, table, p0).statsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.digimonId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DigimonTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DigimonTable,
      DigimonData,
      $$DigimonTableFilterComposer,
      $$DigimonTableOrderingComposer,
      $$DigimonTableAnnotationComposer,
      $$DigimonTableCreateCompanionBuilder,
      $$DigimonTableUpdateCompanionBuilder,
      (DigimonData, $$DigimonTableReferences),
      DigimonData,
      PrefetchHooks Function({
        bool attributeResistanceRefs,
        bool elementalResistanceRefs,
        bool digimon_id_evolution_requirement,
        bool target_id_evolution_requirement,
        bool source_id_evolutions,
        bool target_id_evolutions,
        bool source_id_dedigivolutions,
        bool target_id_dedigivolutions,
        bool statsRefs,
      })
    >;
typedef $$AttributeResistanceTableCreateCompanionBuilder =
    AttributeResistanceCompanion Function({
      required int digimonId,
      required String attribute,
      required String valueText,
      Value<double> multiplier,
      Value<int> rowid,
    });
typedef $$AttributeResistanceTableUpdateCompanionBuilder =
    AttributeResistanceCompanion Function({
      Value<int> digimonId,
      Value<String> attribute,
      Value<String> valueText,
      Value<double> multiplier,
      Value<int> rowid,
    });

final class $$AttributeResistanceTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AttributeResistanceTable,
          AttributeResistanceData
        > {
  $$AttributeResistanceTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DigimonTable _digimonIdTable(_$AppDatabase db) =>
      db.digimon.createAlias(
        $_aliasNameGenerator(db.attributeResistance.digimonId, db.digimon.id),
      );

  $$DigimonTableProcessedTableManager get digimonId {
    final $_column = $_itemColumn<int>('digimon_id')!;

    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_digimonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AttributeResistanceTableFilterComposer
    extends Composer<_$AppDatabase, $AttributeResistanceTable> {
  $$AttributeResistanceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get attribute => $composableBuilder(
    column: $table.attribute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get multiplier => $composableBuilder(
    column: $table.multiplier,
    builder: (column) => ColumnFilters(column),
  );

  $$DigimonTableFilterComposer get digimonId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttributeResistanceTableOrderingComposer
    extends Composer<_$AppDatabase, $AttributeResistanceTable> {
  $$AttributeResistanceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get attribute => $composableBuilder(
    column: $table.attribute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get multiplier => $composableBuilder(
    column: $table.multiplier,
    builder: (column) => ColumnOrderings(column),
  );

  $$DigimonTableOrderingComposer get digimonId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttributeResistanceTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttributeResistanceTable> {
  $$AttributeResistanceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get attribute =>
      $composableBuilder(column: $table.attribute, builder: (column) => column);

  GeneratedColumn<String> get valueText =>
      $composableBuilder(column: $table.valueText, builder: (column) => column);

  GeneratedColumn<double> get multiplier => $composableBuilder(
    column: $table.multiplier,
    builder: (column) => column,
  );

  $$DigimonTableAnnotationComposer get digimonId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttributeResistanceTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttributeResistanceTable,
          AttributeResistanceData,
          $$AttributeResistanceTableFilterComposer,
          $$AttributeResistanceTableOrderingComposer,
          $$AttributeResistanceTableAnnotationComposer,
          $$AttributeResistanceTableCreateCompanionBuilder,
          $$AttributeResistanceTableUpdateCompanionBuilder,
          (AttributeResistanceData, $$AttributeResistanceTableReferences),
          AttributeResistanceData,
          PrefetchHooks Function({bool digimonId})
        > {
  $$AttributeResistanceTableTableManager(
    _$AppDatabase db,
    $AttributeResistanceTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttributeResistanceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttributeResistanceTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AttributeResistanceTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> digimonId = const Value.absent(),
                Value<String> attribute = const Value.absent(),
                Value<String> valueText = const Value.absent(),
                Value<double> multiplier = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttributeResistanceCompanion(
                digimonId: digimonId,
                attribute: attribute,
                valueText: valueText,
                multiplier: multiplier,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int digimonId,
                required String attribute,
                required String valueText,
                Value<double> multiplier = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttributeResistanceCompanion.insert(
                digimonId: digimonId,
                attribute: attribute,
                valueText: valueText,
                multiplier: multiplier,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AttributeResistanceTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({digimonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (digimonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.digimonId,
                                referencedTable:
                                    $$AttributeResistanceTableReferences
                                        ._digimonIdTable(db),
                                referencedColumn:
                                    $$AttributeResistanceTableReferences
                                        ._digimonIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AttributeResistanceTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttributeResistanceTable,
      AttributeResistanceData,
      $$AttributeResistanceTableFilterComposer,
      $$AttributeResistanceTableOrderingComposer,
      $$AttributeResistanceTableAnnotationComposer,
      $$AttributeResistanceTableCreateCompanionBuilder,
      $$AttributeResistanceTableUpdateCompanionBuilder,
      (AttributeResistanceData, $$AttributeResistanceTableReferences),
      AttributeResistanceData,
      PrefetchHooks Function({bool digimonId})
    >;
typedef $$ElementalResistanceTableCreateCompanionBuilder =
    ElementalResistanceCompanion Function({
      required int digimonId,
      required String element,
      required String valueText,
      Value<double> multiplier,
      Value<int> rowid,
    });
typedef $$ElementalResistanceTableUpdateCompanionBuilder =
    ElementalResistanceCompanion Function({
      Value<int> digimonId,
      Value<String> element,
      Value<String> valueText,
      Value<double> multiplier,
      Value<int> rowid,
    });

final class $$ElementalResistanceTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ElementalResistanceTable,
          ElementalResistanceData
        > {
  $$ElementalResistanceTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DigimonTable _digimonIdTable(_$AppDatabase db) =>
      db.digimon.createAlias(
        $_aliasNameGenerator(db.elementalResistance.digimonId, db.digimon.id),
      );

  $$DigimonTableProcessedTableManager get digimonId {
    final $_column = $_itemColumn<int>('digimon_id')!;

    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_digimonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ElementalResistanceTableFilterComposer
    extends Composer<_$AppDatabase, $ElementalResistanceTable> {
  $$ElementalResistanceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get element => $composableBuilder(
    column: $table.element,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get multiplier => $composableBuilder(
    column: $table.multiplier,
    builder: (column) => ColumnFilters(column),
  );

  $$DigimonTableFilterComposer get digimonId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ElementalResistanceTableOrderingComposer
    extends Composer<_$AppDatabase, $ElementalResistanceTable> {
  $$ElementalResistanceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get element => $composableBuilder(
    column: $table.element,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueText => $composableBuilder(
    column: $table.valueText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get multiplier => $composableBuilder(
    column: $table.multiplier,
    builder: (column) => ColumnOrderings(column),
  );

  $$DigimonTableOrderingComposer get digimonId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ElementalResistanceTableAnnotationComposer
    extends Composer<_$AppDatabase, $ElementalResistanceTable> {
  $$ElementalResistanceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get element =>
      $composableBuilder(column: $table.element, builder: (column) => column);

  GeneratedColumn<String> get valueText =>
      $composableBuilder(column: $table.valueText, builder: (column) => column);

  GeneratedColumn<double> get multiplier => $composableBuilder(
    column: $table.multiplier,
    builder: (column) => column,
  );

  $$DigimonTableAnnotationComposer get digimonId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ElementalResistanceTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ElementalResistanceTable,
          ElementalResistanceData,
          $$ElementalResistanceTableFilterComposer,
          $$ElementalResistanceTableOrderingComposer,
          $$ElementalResistanceTableAnnotationComposer,
          $$ElementalResistanceTableCreateCompanionBuilder,
          $$ElementalResistanceTableUpdateCompanionBuilder,
          (ElementalResistanceData, $$ElementalResistanceTableReferences),
          ElementalResistanceData,
          PrefetchHooks Function({bool digimonId})
        > {
  $$ElementalResistanceTableTableManager(
    _$AppDatabase db,
    $ElementalResistanceTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ElementalResistanceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ElementalResistanceTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ElementalResistanceTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> digimonId = const Value.absent(),
                Value<String> element = const Value.absent(),
                Value<String> valueText = const Value.absent(),
                Value<double> multiplier = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ElementalResistanceCompanion(
                digimonId: digimonId,
                element: element,
                valueText: valueText,
                multiplier: multiplier,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int digimonId,
                required String element,
                required String valueText,
                Value<double> multiplier = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ElementalResistanceCompanion.insert(
                digimonId: digimonId,
                element: element,
                valueText: valueText,
                multiplier: multiplier,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ElementalResistanceTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({digimonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (digimonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.digimonId,
                                referencedTable:
                                    $$ElementalResistanceTableReferences
                                        ._digimonIdTable(db),
                                referencedColumn:
                                    $$ElementalResistanceTableReferences
                                        ._digimonIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ElementalResistanceTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ElementalResistanceTable,
      ElementalResistanceData,
      $$ElementalResistanceTableFilterComposer,
      $$ElementalResistanceTableOrderingComposer,
      $$ElementalResistanceTableAnnotationComposer,
      $$ElementalResistanceTableCreateCompanionBuilder,
      $$ElementalResistanceTableUpdateCompanionBuilder,
      (ElementalResistanceData, $$ElementalResistanceTableReferences),
      ElementalResistanceData,
      PrefetchHooks Function({bool digimonId})
    >;
typedef $$EvolutionRequirementsTableCreateCompanionBuilder =
    EvolutionRequirementsCompanion Function({
      Value<int> id,
      required int digimonId,
      Value<int?> targetId,
      required String rawText,
      required String rawTextPt,
    });
typedef $$EvolutionRequirementsTableUpdateCompanionBuilder =
    EvolutionRequirementsCompanion Function({
      Value<int> id,
      Value<int> digimonId,
      Value<int?> targetId,
      Value<String> rawText,
      Value<String> rawTextPt,
    });

final class $$EvolutionRequirementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EvolutionRequirementsTable,
          EvolutionRequirement
        > {
  $$EvolutionRequirementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DigimonTable _digimonIdTable(_$AppDatabase db) =>
      db.digimon.createAlias(
        $_aliasNameGenerator(db.evolutionRequirements.digimonId, db.digimon.id),
      );

  $$DigimonTableProcessedTableManager get digimonId {
    final $_column = $_itemColumn<int>('digimon_id')!;

    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_digimonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DigimonTable _targetIdTable(_$AppDatabase db) =>
      db.digimon.createAlias(
        $_aliasNameGenerator(db.evolutionRequirements.targetId, db.digimon.id),
      );

  $$DigimonTableProcessedTableManager? get targetId {
    final $_column = $_itemColumn<int>('target_id');
    if ($_column == null) return null;
    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EvolutionRequirementsTableFilterComposer
    extends Composer<_$AppDatabase, $EvolutionRequirementsTable> {
  $$EvolutionRequirementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawText => $composableBuilder(
    column: $table.rawText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawTextPt => $composableBuilder(
    column: $table.rawTextPt,
    builder: (column) => ColumnFilters(column),
  );

  $$DigimonTableFilterComposer get digimonId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableFilterComposer get targetId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvolutionRequirementsTableOrderingComposer
    extends Composer<_$AppDatabase, $EvolutionRequirementsTable> {
  $$EvolutionRequirementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawText => $composableBuilder(
    column: $table.rawText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawTextPt => $composableBuilder(
    column: $table.rawTextPt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DigimonTableOrderingComposer get digimonId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableOrderingComposer get targetId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvolutionRequirementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EvolutionRequirementsTable> {
  $$EvolutionRequirementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get rawText =>
      $composableBuilder(column: $table.rawText, builder: (column) => column);

  GeneratedColumn<String> get rawTextPt =>
      $composableBuilder(column: $table.rawTextPt, builder: (column) => column);

  $$DigimonTableAnnotationComposer get digimonId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableAnnotationComposer get targetId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvolutionRequirementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EvolutionRequirementsTable,
          EvolutionRequirement,
          $$EvolutionRequirementsTableFilterComposer,
          $$EvolutionRequirementsTableOrderingComposer,
          $$EvolutionRequirementsTableAnnotationComposer,
          $$EvolutionRequirementsTableCreateCompanionBuilder,
          $$EvolutionRequirementsTableUpdateCompanionBuilder,
          (EvolutionRequirement, $$EvolutionRequirementsTableReferences),
          EvolutionRequirement,
          PrefetchHooks Function({bool digimonId, bool targetId})
        > {
  $$EvolutionRequirementsTableTableManager(
    _$AppDatabase db,
    $EvolutionRequirementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvolutionRequirementsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$EvolutionRequirementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EvolutionRequirementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> digimonId = const Value.absent(),
                Value<int?> targetId = const Value.absent(),
                Value<String> rawText = const Value.absent(),
                Value<String> rawTextPt = const Value.absent(),
              }) => EvolutionRequirementsCompanion(
                id: id,
                digimonId: digimonId,
                targetId: targetId,
                rawText: rawText,
                rawTextPt: rawTextPt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int digimonId,
                Value<int?> targetId = const Value.absent(),
                required String rawText,
                required String rawTextPt,
              }) => EvolutionRequirementsCompanion.insert(
                id: id,
                digimonId: digimonId,
                targetId: targetId,
                rawText: rawText,
                rawTextPt: rawTextPt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EvolutionRequirementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({digimonId = false, targetId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (digimonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.digimonId,
                                referencedTable:
                                    $$EvolutionRequirementsTableReferences
                                        ._digimonIdTable(db),
                                referencedColumn:
                                    $$EvolutionRequirementsTableReferences
                                        ._digimonIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (targetId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.targetId,
                                referencedTable:
                                    $$EvolutionRequirementsTableReferences
                                        ._targetIdTable(db),
                                referencedColumn:
                                    $$EvolutionRequirementsTableReferences
                                        ._targetIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EvolutionRequirementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EvolutionRequirementsTable,
      EvolutionRequirement,
      $$EvolutionRequirementsTableFilterComposer,
      $$EvolutionRequirementsTableOrderingComposer,
      $$EvolutionRequirementsTableAnnotationComposer,
      $$EvolutionRequirementsTableCreateCompanionBuilder,
      $$EvolutionRequirementsTableUpdateCompanionBuilder,
      (EvolutionRequirement, $$EvolutionRequirementsTableReferences),
      EvolutionRequirement,
      PrefetchHooks Function({bool digimonId, bool targetId})
    >;
typedef $$EvolutionsTableCreateCompanionBuilder =
    EvolutionsCompanion Function({
      Value<int> id,
      required int sourceId,
      required int targetId,
    });
typedef $$EvolutionsTableUpdateCompanionBuilder =
    EvolutionsCompanion Function({
      Value<int> id,
      Value<int> sourceId,
      Value<int> targetId,
    });

final class $$EvolutionsTableReferences
    extends BaseReferences<_$AppDatabase, $EvolutionsTable, Evolution> {
  $$EvolutionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DigimonTable _sourceIdTable(_$AppDatabase db) => db.digimon
      .createAlias($_aliasNameGenerator(db.evolutions.sourceId, db.digimon.id));

  $$DigimonTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DigimonTable _targetIdTable(_$AppDatabase db) => db.digimon
      .createAlias($_aliasNameGenerator(db.evolutions.targetId, db.digimon.id));

  $$DigimonTableProcessedTableManager get targetId {
    final $_column = $_itemColumn<int>('target_id')!;

    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EvolutionsTableFilterComposer
    extends Composer<_$AppDatabase, $EvolutionsTable> {
  $$EvolutionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  $$DigimonTableFilterComposer get sourceId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableFilterComposer get targetId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvolutionsTableOrderingComposer
    extends Composer<_$AppDatabase, $EvolutionsTable> {
  $$EvolutionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  $$DigimonTableOrderingComposer get sourceId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableOrderingComposer get targetId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvolutionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EvolutionsTable> {
  $$EvolutionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  $$DigimonTableAnnotationComposer get sourceId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableAnnotationComposer get targetId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvolutionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EvolutionsTable,
          Evolution,
          $$EvolutionsTableFilterComposer,
          $$EvolutionsTableOrderingComposer,
          $$EvolutionsTableAnnotationComposer,
          $$EvolutionsTableCreateCompanionBuilder,
          $$EvolutionsTableUpdateCompanionBuilder,
          (Evolution, $$EvolutionsTableReferences),
          Evolution,
          PrefetchHooks Function({bool sourceId, bool targetId})
        > {
  $$EvolutionsTableTableManager(_$AppDatabase db, $EvolutionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvolutionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvolutionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EvolutionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
                Value<int> targetId = const Value.absent(),
              }) => EvolutionsCompanion(
                id: id,
                sourceId: sourceId,
                targetId: targetId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sourceId,
                required int targetId,
              }) => EvolutionsCompanion.insert(
                id: id,
                sourceId: sourceId,
                targetId: targetId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EvolutionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceId = false, targetId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceId,
                                referencedTable: $$EvolutionsTableReferences
                                    ._sourceIdTable(db),
                                referencedColumn: $$EvolutionsTableReferences
                                    ._sourceIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (targetId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.targetId,
                                referencedTable: $$EvolutionsTableReferences
                                    ._targetIdTable(db),
                                referencedColumn: $$EvolutionsTableReferences
                                    ._targetIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EvolutionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EvolutionsTable,
      Evolution,
      $$EvolutionsTableFilterComposer,
      $$EvolutionsTableOrderingComposer,
      $$EvolutionsTableAnnotationComposer,
      $$EvolutionsTableCreateCompanionBuilder,
      $$EvolutionsTableUpdateCompanionBuilder,
      (Evolution, $$EvolutionsTableReferences),
      Evolution,
      PrefetchHooks Function({bool sourceId, bool targetId})
    >;
typedef $$DeDigivolutionsTableCreateCompanionBuilder =
    DeDigivolutionsCompanion Function({
      required int sourceId,
      required int targetId,
      Value<int> rowid,
    });
typedef $$DeDigivolutionsTableUpdateCompanionBuilder =
    DeDigivolutionsCompanion Function({
      Value<int> sourceId,
      Value<int> targetId,
      Value<int> rowid,
    });

final class $$DeDigivolutionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $DeDigivolutionsTable, DeDigivolution> {
  $$DeDigivolutionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DigimonTable _sourceIdTable(_$AppDatabase db) =>
      db.digimon.createAlias(
        $_aliasNameGenerator(db.deDigivolutions.sourceId, db.digimon.id),
      );

  $$DigimonTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DigimonTable _targetIdTable(_$AppDatabase db) =>
      db.digimon.createAlias(
        $_aliasNameGenerator(db.deDigivolutions.targetId, db.digimon.id),
      );

  $$DigimonTableProcessedTableManager get targetId {
    final $_column = $_itemColumn<int>('target_id')!;

    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DeDigivolutionsTableFilterComposer
    extends Composer<_$AppDatabase, $DeDigivolutionsTable> {
  $$DeDigivolutionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DigimonTableFilterComposer get sourceId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableFilterComposer get targetId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeDigivolutionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DeDigivolutionsTable> {
  $$DeDigivolutionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DigimonTableOrderingComposer get sourceId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableOrderingComposer get targetId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeDigivolutionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeDigivolutionsTable> {
  $$DeDigivolutionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$DigimonTableAnnotationComposer get sourceId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DigimonTableAnnotationComposer get targetId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.targetId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeDigivolutionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeDigivolutionsTable,
          DeDigivolution,
          $$DeDigivolutionsTableFilterComposer,
          $$DeDigivolutionsTableOrderingComposer,
          $$DeDigivolutionsTableAnnotationComposer,
          $$DeDigivolutionsTableCreateCompanionBuilder,
          $$DeDigivolutionsTableUpdateCompanionBuilder,
          (DeDigivolution, $$DeDigivolutionsTableReferences),
          DeDigivolution,
          PrefetchHooks Function({bool sourceId, bool targetId})
        > {
  $$DeDigivolutionsTableTableManager(
    _$AppDatabase db,
    $DeDigivolutionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeDigivolutionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeDigivolutionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeDigivolutionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> sourceId = const Value.absent(),
                Value<int> targetId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeDigivolutionsCompanion(
                sourceId: sourceId,
                targetId: targetId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int sourceId,
                required int targetId,
                Value<int> rowid = const Value.absent(),
              }) => DeDigivolutionsCompanion.insert(
                sourceId: sourceId,
                targetId: targetId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DeDigivolutionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceId = false, targetId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceId,
                                referencedTable:
                                    $$DeDigivolutionsTableReferences
                                        ._sourceIdTable(db),
                                referencedColumn:
                                    $$DeDigivolutionsTableReferences
                                        ._sourceIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (targetId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.targetId,
                                referencedTable:
                                    $$DeDigivolutionsTableReferences
                                        ._targetIdTable(db),
                                referencedColumn:
                                    $$DeDigivolutionsTableReferences
                                        ._targetIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DeDigivolutionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeDigivolutionsTable,
      DeDigivolution,
      $$DeDigivolutionsTableFilterComposer,
      $$DeDigivolutionsTableOrderingComposer,
      $$DeDigivolutionsTableAnnotationComposer,
      $$DeDigivolutionsTableCreateCompanionBuilder,
      $$DeDigivolutionsTableUpdateCompanionBuilder,
      (DeDigivolution, $$DeDigivolutionsTableReferences),
      DeDigivolution,
      PrefetchHooks Function({bool sourceId, bool targetId})
    >;
typedef $$StatsTableCreateCompanionBuilder =
    StatsCompanion Function({
      required int digimonId,
      required int level,
      Value<int?> hp,
      Value<int?> sp,
      Value<int?> atk,
      Value<int?> def,
      Value<int?> intStat,
      Value<int?> spi,
      Value<int?> spd,
      Value<int> rowid,
    });
typedef $$StatsTableUpdateCompanionBuilder =
    StatsCompanion Function({
      Value<int> digimonId,
      Value<int> level,
      Value<int?> hp,
      Value<int?> sp,
      Value<int?> atk,
      Value<int?> def,
      Value<int?> intStat,
      Value<int?> spi,
      Value<int?> spd,
      Value<int> rowid,
    });

final class $$StatsTableReferences
    extends BaseReferences<_$AppDatabase, $StatsTable, Stat> {
  $$StatsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DigimonTable _digimonIdTable(_$AppDatabase db) => db.digimon
      .createAlias($_aliasNameGenerator(db.stats.digimonId, db.digimon.id));

  $$DigimonTableProcessedTableManager get digimonId {
    final $_column = $_itemColumn<int>('digimon_id')!;

    final manager = $$DigimonTableTableManager(
      $_db,
      $_db.digimon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_digimonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StatsTableFilterComposer extends Composer<_$AppDatabase, $StatsTable> {
  $$StatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hp => $composableBuilder(
    column: $table.hp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sp => $composableBuilder(
    column: $table.sp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get atk => $composableBuilder(
    column: $table.atk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get def => $composableBuilder(
    column: $table.def,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intStat => $composableBuilder(
    column: $table.intStat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spi => $composableBuilder(
    column: $table.spi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spd => $composableBuilder(
    column: $table.spd,
    builder: (column) => ColumnFilters(column),
  );

  $$DigimonTableFilterComposer get digimonId {
    final $$DigimonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableFilterComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StatsTableOrderingComposer
    extends Composer<_$AppDatabase, $StatsTable> {
  $$StatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hp => $composableBuilder(
    column: $table.hp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sp => $composableBuilder(
    column: $table.sp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get atk => $composableBuilder(
    column: $table.atk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get def => $composableBuilder(
    column: $table.def,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intStat => $composableBuilder(
    column: $table.intStat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spi => $composableBuilder(
    column: $table.spi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spd => $composableBuilder(
    column: $table.spd,
    builder: (column) => ColumnOrderings(column),
  );

  $$DigimonTableOrderingComposer get digimonId {
    final $$DigimonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableOrderingComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StatsTable> {
  $$StatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get hp =>
      $composableBuilder(column: $table.hp, builder: (column) => column);

  GeneratedColumn<int> get sp =>
      $composableBuilder(column: $table.sp, builder: (column) => column);

  GeneratedColumn<int> get atk =>
      $composableBuilder(column: $table.atk, builder: (column) => column);

  GeneratedColumn<int> get def =>
      $composableBuilder(column: $table.def, builder: (column) => column);

  GeneratedColumn<int> get intStat =>
      $composableBuilder(column: $table.intStat, builder: (column) => column);

  GeneratedColumn<int> get spi =>
      $composableBuilder(column: $table.spi, builder: (column) => column);

  GeneratedColumn<int> get spd =>
      $composableBuilder(column: $table.spd, builder: (column) => column);

  $$DigimonTableAnnotationComposer get digimonId {
    final $$DigimonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.digimonId,
      referencedTable: $db.digimon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DigimonTableAnnotationComposer(
            $db: $db,
            $table: $db.digimon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StatsTable,
          Stat,
          $$StatsTableFilterComposer,
          $$StatsTableOrderingComposer,
          $$StatsTableAnnotationComposer,
          $$StatsTableCreateCompanionBuilder,
          $$StatsTableUpdateCompanionBuilder,
          (Stat, $$StatsTableReferences),
          Stat,
          PrefetchHooks Function({bool digimonId})
        > {
  $$StatsTableTableManager(_$AppDatabase db, $StatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> digimonId = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<int?> hp = const Value.absent(),
                Value<int?> sp = const Value.absent(),
                Value<int?> atk = const Value.absent(),
                Value<int?> def = const Value.absent(),
                Value<int?> intStat = const Value.absent(),
                Value<int?> spi = const Value.absent(),
                Value<int?> spd = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StatsCompanion(
                digimonId: digimonId,
                level: level,
                hp: hp,
                sp: sp,
                atk: atk,
                def: def,
                intStat: intStat,
                spi: spi,
                spd: spd,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int digimonId,
                required int level,
                Value<int?> hp = const Value.absent(),
                Value<int?> sp = const Value.absent(),
                Value<int?> atk = const Value.absent(),
                Value<int?> def = const Value.absent(),
                Value<int?> intStat = const Value.absent(),
                Value<int?> spi = const Value.absent(),
                Value<int?> spd = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StatsCompanion.insert(
                digimonId: digimonId,
                level: level,
                hp: hp,
                sp: sp,
                atk: atk,
                def: def,
                intStat: intStat,
                spi: spi,
                spd: spd,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$StatsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({digimonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (digimonId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.digimonId,
                                referencedTable: $$StatsTableReferences
                                    ._digimonIdTable(db),
                                referencedColumn: $$StatsTableReferences
                                    ._digimonIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$StatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StatsTable,
      Stat,
      $$StatsTableFilterComposer,
      $$StatsTableOrderingComposer,
      $$StatsTableAnnotationComposer,
      $$StatsTableCreateCompanionBuilder,
      $$StatsTableUpdateCompanionBuilder,
      (Stat, $$StatsTableReferences),
      Stat,
      PrefetchHooks Function({bool digimonId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DigimonTableTableManager get digimon =>
      $$DigimonTableTableManager(_db, _db.digimon);
  $$AttributeResistanceTableTableManager get attributeResistance =>
      $$AttributeResistanceTableTableManager(_db, _db.attributeResistance);
  $$ElementalResistanceTableTableManager get elementalResistance =>
      $$ElementalResistanceTableTableManager(_db, _db.elementalResistance);
  $$EvolutionRequirementsTableTableManager get evolutionRequirements =>
      $$EvolutionRequirementsTableTableManager(_db, _db.evolutionRequirements);
  $$EvolutionsTableTableManager get evolutions =>
      $$EvolutionsTableTableManager(_db, _db.evolutions);
  $$DeDigivolutionsTableTableManager get deDigivolutions =>
      $$DeDigivolutionsTableTableManager(_db, _db.deDigivolutions);
  $$StatsTableTableManager get stats =>
      $$StatsTableTableManager(_db, _db.stats);
}
