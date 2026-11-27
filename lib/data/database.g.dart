// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SetsTable extends Sets with TableInfo<$SetsTable, SetEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Lego'),
  );
  static const VerificationMeta _setNumberMeta = const VerificationMeta(
    'setNumber',
  );
  @override
  late final GeneratedColumn<String> setNumber = GeneratedColumn<String>(
    'set_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subthemeMeta = const VerificationMeta(
    'subtheme',
  );
  @override
  late final GeneratedColumn<String> subtheme = GeneratedColumn<String>(
    'subtheme',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pieceCountMeta = const VerificationMeta(
    'pieceCount',
  );
  @override
  late final GeneratedColumn<int> pieceCount = GeneratedColumn<int>(
    'piece_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minifigCountMeta = const VerificationMeta(
    'minifigCount',
  );
  @override
  late final GeneratedColumn<int> minifigCount = GeneratedColumn<int>(
    'minifig_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manuel'),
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
  static const VerificationMeta _inventoryLoadedMeta = const VerificationMeta(
    'inventoryLoaded',
  );
  @override
  late final GeneratedColumn<bool> inventoryLoaded = GeneratedColumn<bool>(
    'inventory_loaded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("inventory_loaded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _bricksetCheckedMeta = const VerificationMeta(
    'bricksetChecked',
  );
  @override
  late final GeneratedColumn<bool> bricksetChecked = GeneratedColumn<bool>(
    'brickset_checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("brickset_checked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deleted,
    createdAt,
    brand,
    setNumber,
    name,
    theme,
    subtheme,
    year,
    pieceCount,
    minifigCount,
    description,
    imagePath,
    source,
    imageUrl,
    inventoryLoaded,
    bricksetChecked,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<SetEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('set_number')) {
      context.handle(
        _setNumberMeta,
        setNumber.isAcceptableOrUnknown(data['set_number']!, _setNumberMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    }
    if (data.containsKey('subtheme')) {
      context.handle(
        _subthemeMeta,
        subtheme.isAcceptableOrUnknown(data['subtheme']!, _subthemeMeta),
      );
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('piece_count')) {
      context.handle(
        _pieceCountMeta,
        pieceCount.isAcceptableOrUnknown(data['piece_count']!, _pieceCountMeta),
      );
    }
    if (data.containsKey('minifig_count')) {
      context.handle(
        _minifigCountMeta,
        minifigCount.isAcceptableOrUnknown(
          data['minifig_count']!,
          _minifigCountMeta,
        ),
      );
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
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('inventory_loaded')) {
      context.handle(
        _inventoryLoadedMeta,
        inventoryLoaded.isAcceptableOrUnknown(
          data['inventory_loaded']!,
          _inventoryLoadedMeta,
        ),
      );
    }
    if (data.containsKey('brickset_checked')) {
      context.handle(
        _bricksetCheckedMeta,
        bricksetChecked.isAcceptableOrUnknown(
          data['brickset_checked']!,
          _bricksetCheckedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SetEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SetEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      )!,
      setNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_number'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      ),
      subtheme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtheme'],
      ),
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      pieceCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}piece_count'],
      ),
      minifigCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minifig_count'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      inventoryLoaded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}inventory_loaded'],
      )!,
      bricksetChecked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}brickset_checked'],
      )!,
    );
  }

  @override
  $SetsTable createAlias(String alias) {
    return $SetsTable(attachedDatabase, alias);
  }
}

class SetEntry extends DataClass implements Insertable<SetEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;

  /// Date d'ajout à la collection (millisecondes UTC).
  final int createdAt;
  final String brand;

  /// Numéro avec suffixe de version : 75192-1.
  final String setNumber;
  final String name;
  final String? theme;
  final String? subtheme;
  final int? year;
  final int? pieceCount;
  final int? minifigCount;
  final String? description;

  /// Image officielle, chemin relatif (images/<uuid>.jpg).
  final String? imagePath;

  /// rebrickable ou manuel.
  final String source;

  /// Adresse de l'image officielle, tant qu'elle n'est pas téléchargée.
  final String? imageUrl;

  /// Inventaire des pièces téléchargé depuis Rebrickable.
  final bool inventoryLoaded;

  /// Description déjà cherchée sur Brickset.
  final bool bricksetChecked;
  const SetEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.createdAt,
    required this.brand,
    required this.setNumber,
    required this.name,
    this.theme,
    this.subtheme,
    this.year,
    this.pieceCount,
    this.minifigCount,
    this.description,
    this.imagePath,
    required this.source,
    this.imageUrl,
    required this.inventoryLoaded,
    required this.bricksetChecked,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['created_at'] = Variable<int>(createdAt);
    map['brand'] = Variable<String>(brand);
    map['set_number'] = Variable<String>(setNumber);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || theme != null) {
      map['theme'] = Variable<String>(theme);
    }
    if (!nullToAbsent || subtheme != null) {
      map['subtheme'] = Variable<String>(subtheme);
    }
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || pieceCount != null) {
      map['piece_count'] = Variable<int>(pieceCount);
    }
    if (!nullToAbsent || minifigCount != null) {
      map['minifig_count'] = Variable<int>(minifigCount);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['inventory_loaded'] = Variable<bool>(inventoryLoaded);
    map['brickset_checked'] = Variable<bool>(bricksetChecked);
    return map;
  }

  SetsCompanion toCompanion(bool nullToAbsent) {
    return SetsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      createdAt: Value(createdAt),
      brand: Value(brand),
      setNumber: Value(setNumber),
      name: Value(name),
      theme: theme == null && nullToAbsent
          ? const Value.absent()
          : Value(theme),
      subtheme: subtheme == null && nullToAbsent
          ? const Value.absent()
          : Value(subtheme),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      pieceCount: pieceCount == null && nullToAbsent
          ? const Value.absent()
          : Value(pieceCount),
      minifigCount: minifigCount == null && nullToAbsent
          ? const Value.absent()
          : Value(minifigCount),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      source: Value(source),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      inventoryLoaded: Value(inventoryLoaded),
      bricksetChecked: Value(bricksetChecked),
    );
  }

  factory SetEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SetEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      brand: serializer.fromJson<String>(json['brand']),
      setNumber: serializer.fromJson<String>(json['setNumber']),
      name: serializer.fromJson<String>(json['name']),
      theme: serializer.fromJson<String?>(json['theme']),
      subtheme: serializer.fromJson<String?>(json['subtheme']),
      year: serializer.fromJson<int?>(json['year']),
      pieceCount: serializer.fromJson<int?>(json['pieceCount']),
      minifigCount: serializer.fromJson<int?>(json['minifigCount']),
      description: serializer.fromJson<String?>(json['description']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      source: serializer.fromJson<String>(json['source']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      inventoryLoaded: serializer.fromJson<bool>(json['inventoryLoaded']),
      bricksetChecked: serializer.fromJson<bool>(json['bricksetChecked']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'createdAt': serializer.toJson<int>(createdAt),
      'brand': serializer.toJson<String>(brand),
      'setNumber': serializer.toJson<String>(setNumber),
      'name': serializer.toJson<String>(name),
      'theme': serializer.toJson<String?>(theme),
      'subtheme': serializer.toJson<String?>(subtheme),
      'year': serializer.toJson<int?>(year),
      'pieceCount': serializer.toJson<int?>(pieceCount),
      'minifigCount': serializer.toJson<int?>(minifigCount),
      'description': serializer.toJson<String?>(description),
      'imagePath': serializer.toJson<String?>(imagePath),
      'source': serializer.toJson<String>(source),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'inventoryLoaded': serializer.toJson<bool>(inventoryLoaded),
      'bricksetChecked': serializer.toJson<bool>(bricksetChecked),
    };
  }

  SetEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    int? createdAt,
    String? brand,
    String? setNumber,
    String? name,
    Value<String?> theme = const Value.absent(),
    Value<String?> subtheme = const Value.absent(),
    Value<int?> year = const Value.absent(),
    Value<int?> pieceCount = const Value.absent(),
    Value<int?> minifigCount = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> imagePath = const Value.absent(),
    String? source,
    Value<String?> imageUrl = const Value.absent(),
    bool? inventoryLoaded,
    bool? bricksetChecked,
  }) => SetEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    createdAt: createdAt ?? this.createdAt,
    brand: brand ?? this.brand,
    setNumber: setNumber ?? this.setNumber,
    name: name ?? this.name,
    theme: theme.present ? theme.value : this.theme,
    subtheme: subtheme.present ? subtheme.value : this.subtheme,
    year: year.present ? year.value : this.year,
    pieceCount: pieceCount.present ? pieceCount.value : this.pieceCount,
    minifigCount: minifigCount.present ? minifigCount.value : this.minifigCount,
    description: description.present ? description.value : this.description,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    source: source ?? this.source,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    inventoryLoaded: inventoryLoaded ?? this.inventoryLoaded,
    bricksetChecked: bricksetChecked ?? this.bricksetChecked,
  );
  SetEntry copyWithCompanion(SetsCompanion data) {
    return SetEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      brand: data.brand.present ? data.brand.value : this.brand,
      setNumber: data.setNumber.present ? data.setNumber.value : this.setNumber,
      name: data.name.present ? data.name.value : this.name,
      theme: data.theme.present ? data.theme.value : this.theme,
      subtheme: data.subtheme.present ? data.subtheme.value : this.subtheme,
      year: data.year.present ? data.year.value : this.year,
      pieceCount: data.pieceCount.present
          ? data.pieceCount.value
          : this.pieceCount,
      minifigCount: data.minifigCount.present
          ? data.minifigCount.value
          : this.minifigCount,
      description: data.description.present
          ? data.description.value
          : this.description,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      source: data.source.present ? data.source.value : this.source,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      inventoryLoaded: data.inventoryLoaded.present
          ? data.inventoryLoaded.value
          : this.inventoryLoaded,
      bricksetChecked: data.bricksetChecked.present
          ? data.bricksetChecked.value
          : this.bricksetChecked,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SetEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('brand: $brand, ')
          ..write('setNumber: $setNumber, ')
          ..write('name: $name, ')
          ..write('theme: $theme, ')
          ..write('subtheme: $subtheme, ')
          ..write('year: $year, ')
          ..write('pieceCount: $pieceCount, ')
          ..write('minifigCount: $minifigCount, ')
          ..write('description: $description, ')
          ..write('imagePath: $imagePath, ')
          ..write('source: $source, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('inventoryLoaded: $inventoryLoaded, ')
          ..write('bricksetChecked: $bricksetChecked')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deleted,
    createdAt,
    brand,
    setNumber,
    name,
    theme,
    subtheme,
    year,
    pieceCount,
    minifigCount,
    description,
    imagePath,
    source,
    imageUrl,
    inventoryLoaded,
    bricksetChecked,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.createdAt == this.createdAt &&
          other.brand == this.brand &&
          other.setNumber == this.setNumber &&
          other.name == this.name &&
          other.theme == this.theme &&
          other.subtheme == this.subtheme &&
          other.year == this.year &&
          other.pieceCount == this.pieceCount &&
          other.minifigCount == this.minifigCount &&
          other.description == this.description &&
          other.imagePath == this.imagePath &&
          other.source == this.source &&
          other.imageUrl == this.imageUrl &&
          other.inventoryLoaded == this.inventoryLoaded &&
          other.bricksetChecked == this.bricksetChecked);
}

class SetsCompanion extends UpdateCompanion<SetEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<int> createdAt;
  final Value<String> brand;
  final Value<String> setNumber;
  final Value<String> name;
  final Value<String?> theme;
  final Value<String?> subtheme;
  final Value<int?> year;
  final Value<int?> pieceCount;
  final Value<int?> minifigCount;
  final Value<String?> description;
  final Value<String?> imagePath;
  final Value<String> source;
  final Value<String?> imageUrl;
  final Value<bool> inventoryLoaded;
  final Value<bool> bricksetChecked;
  final Value<int> rowid;
  const SetsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.brand = const Value.absent(),
    this.setNumber = const Value.absent(),
    this.name = const Value.absent(),
    this.theme = const Value.absent(),
    this.subtheme = const Value.absent(),
    this.year = const Value.absent(),
    this.pieceCount = const Value.absent(),
    this.minifigCount = const Value.absent(),
    this.description = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.source = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.inventoryLoaded = const Value.absent(),
    this.bricksetChecked = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SetsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required int createdAt,
    this.brand = const Value.absent(),
    this.setNumber = const Value.absent(),
    this.name = const Value.absent(),
    this.theme = const Value.absent(),
    this.subtheme = const Value.absent(),
    this.year = const Value.absent(),
    this.pieceCount = const Value.absent(),
    this.minifigCount = const Value.absent(),
    this.description = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.source = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.inventoryLoaded = const Value.absent(),
    this.bricksetChecked = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       createdAt = Value(createdAt);
  static Insertable<SetEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? createdAt,
    Expression<String>? brand,
    Expression<String>? setNumber,
    Expression<String>? name,
    Expression<String>? theme,
    Expression<String>? subtheme,
    Expression<int>? year,
    Expression<int>? pieceCount,
    Expression<int>? minifigCount,
    Expression<String>? description,
    Expression<String>? imagePath,
    Expression<String>? source,
    Expression<String>? imageUrl,
    Expression<bool>? inventoryLoaded,
    Expression<bool>? bricksetChecked,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (createdAt != null) 'created_at': createdAt,
      if (brand != null) 'brand': brand,
      if (setNumber != null) 'set_number': setNumber,
      if (name != null) 'name': name,
      if (theme != null) 'theme': theme,
      if (subtheme != null) 'subtheme': subtheme,
      if (year != null) 'year': year,
      if (pieceCount != null) 'piece_count': pieceCount,
      if (minifigCount != null) 'minifig_count': minifigCount,
      if (description != null) 'description': description,
      if (imagePath != null) 'image_path': imagePath,
      if (source != null) 'source': source,
      if (imageUrl != null) 'image_url': imageUrl,
      if (inventoryLoaded != null) 'inventory_loaded': inventoryLoaded,
      if (bricksetChecked != null) 'brickset_checked': bricksetChecked,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SetsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<int>? createdAt,
    Value<String>? brand,
    Value<String>? setNumber,
    Value<String>? name,
    Value<String?>? theme,
    Value<String?>? subtheme,
    Value<int?>? year,
    Value<int?>? pieceCount,
    Value<int?>? minifigCount,
    Value<String?>? description,
    Value<String?>? imagePath,
    Value<String>? source,
    Value<String?>? imageUrl,
    Value<bool>? inventoryLoaded,
    Value<bool>? bricksetChecked,
    Value<int>? rowid,
  }) {
    return SetsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      createdAt: createdAt ?? this.createdAt,
      brand: brand ?? this.brand,
      setNumber: setNumber ?? this.setNumber,
      name: name ?? this.name,
      theme: theme ?? this.theme,
      subtheme: subtheme ?? this.subtheme,
      year: year ?? this.year,
      pieceCount: pieceCount ?? this.pieceCount,
      minifigCount: minifigCount ?? this.minifigCount,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      source: source ?? this.source,
      imageUrl: imageUrl ?? this.imageUrl,
      inventoryLoaded: inventoryLoaded ?? this.inventoryLoaded,
      bricksetChecked: bricksetChecked ?? this.bricksetChecked,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (setNumber.present) {
      map['set_number'] = Variable<String>(setNumber.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (subtheme.present) {
      map['subtheme'] = Variable<String>(subtheme.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (pieceCount.present) {
      map['piece_count'] = Variable<int>(pieceCount.value);
    }
    if (minifigCount.present) {
      map['minifig_count'] = Variable<int>(minifigCount.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (inventoryLoaded.present) {
      map['inventory_loaded'] = Variable<bool>(inventoryLoaded.value);
    }
    if (bricksetChecked.present) {
      map['brickset_checked'] = Variable<bool>(bricksetChecked.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SetsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('brand: $brand, ')
          ..write('setNumber: $setNumber, ')
          ..write('name: $name, ')
          ..write('theme: $theme, ')
          ..write('subtheme: $subtheme, ')
          ..write('year: $year, ')
          ..write('pieceCount: $pieceCount, ')
          ..write('minifigCount: $minifigCount, ')
          ..write('description: $description, ')
          ..write('imagePath: $imagePath, ')
          ..write('source: $source, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('inventoryLoaded: $inventoryLoaded, ')
          ..write('bricksetChecked: $bricksetChecked, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CopiesTable extends Copies with TableInfo<$CopiesTable, CopyEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CopiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setIdMeta = const VerificationMeta('setId');
  @override
  late final GeneratedColumn<String> setId = GeneratedColumn<String>(
    'set_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('possede'),
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchasePlaceMeta = const VerificationMeta(
    'purchasePlace',
  );
  @override
  late final GeneratedColumn<String> purchasePlace = GeneratedColumn<String>(
    'purchase_place',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<String> purchaseDate = GeneratedColumn<String>(
    'purchase_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchasePriceCentsMeta =
      const VerificationMeta('purchasePriceCents');
  @override
  late final GeneratedColumn<int> purchasePriceCents = GeneratedColumn<int>(
    'purchase_price_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedValueCentsMeta =
      const VerificationMeta('estimatedValueCents');
  @override
  late final GeneratedColumn<int> estimatedValueCents = GeneratedColumn<int>(
    'estimated_value_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _boxStateMeta = const VerificationMeta(
    'boxState',
  );
  @override
  late final GeneratedColumn<String> boxState = GeneratedColumn<String>(
    'box_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _instructionsStateMeta = const VerificationMeta(
    'instructionsState',
  );
  @override
  late final GeneratedColumn<String> instructionsState =
      GeneratedColumn<String>(
        'instructions_state',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _stickersAppliedMeta = const VerificationMeta(
    'stickersApplied',
  );
  @override
  late final GeneratedColumn<bool> stickersApplied = GeneratedColumn<bool>(
    'stickers_applied',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("stickers_applied" IN (0, 1))',
    ),
  );
  static const VerificationMeta _extrasMeta = const VerificationMeta('extras');
  @override
  late final GeneratedColumn<String> extras = GeneratedColumn<String>(
    'extras',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storageLocationMeta = const VerificationMeta(
    'storageLocation',
  );
  @override
  late final GeneratedColumn<String> storageLocation = GeneratedColumn<String>(
    'storage_location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pcFolderPathMeta = const VerificationMeta(
    'pcFolderPath',
  );
  @override
  late final GeneratedColumn<String> pcFolderPath = GeneratedColumn<String>(
    'pc_folder_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deleted,
    createdAt,
    setId,
    status,
    origin,
    purchasePlace,
    purchaseDate,
    purchasePriceCents,
    estimatedValueCents,
    condition,
    boxState,
    instructionsState,
    stickersApplied,
    extras,
    storageLocation,
    pcFolderPath,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'copies';
  @override
  VerificationContext validateIntegrity(
    Insertable<CopyEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('set_id')) {
      context.handle(
        _setIdMeta,
        setId.isAcceptableOrUnknown(data['set_id']!, _setIdMeta),
      );
    } else if (isInserting) {
      context.missing(_setIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    }
    if (data.containsKey('purchase_place')) {
      context.handle(
        _purchasePlaceMeta,
        purchasePlace.isAcceptableOrUnknown(
          data['purchase_place']!,
          _purchasePlaceMeta,
        ),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    }
    if (data.containsKey('purchase_price_cents')) {
      context.handle(
        _purchasePriceCentsMeta,
        purchasePriceCents.isAcceptableOrUnknown(
          data['purchase_price_cents']!,
          _purchasePriceCentsMeta,
        ),
      );
    }
    if (data.containsKey('estimated_value_cents')) {
      context.handle(
        _estimatedValueCentsMeta,
        estimatedValueCents.isAcceptableOrUnknown(
          data['estimated_value_cents']!,
          _estimatedValueCentsMeta,
        ),
      );
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    }
    if (data.containsKey('box_state')) {
      context.handle(
        _boxStateMeta,
        boxState.isAcceptableOrUnknown(data['box_state']!, _boxStateMeta),
      );
    }
    if (data.containsKey('instructions_state')) {
      context.handle(
        _instructionsStateMeta,
        instructionsState.isAcceptableOrUnknown(
          data['instructions_state']!,
          _instructionsStateMeta,
        ),
      );
    }
    if (data.containsKey('stickers_applied')) {
      context.handle(
        _stickersAppliedMeta,
        stickersApplied.isAcceptableOrUnknown(
          data['stickers_applied']!,
          _stickersAppliedMeta,
        ),
      );
    }
    if (data.containsKey('extras')) {
      context.handle(
        _extrasMeta,
        extras.isAcceptableOrUnknown(data['extras']!, _extrasMeta),
      );
    }
    if (data.containsKey('storage_location')) {
      context.handle(
        _storageLocationMeta,
        storageLocation.isAcceptableOrUnknown(
          data['storage_location']!,
          _storageLocationMeta,
        ),
      );
    }
    if (data.containsKey('pc_folder_path')) {
      context.handle(
        _pcFolderPathMeta,
        pcFolderPath.isAcceptableOrUnknown(
          data['pc_folder_path']!,
          _pcFolderPathMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CopyEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CopyEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      setId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      ),
      purchasePlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_place'],
      ),
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_date'],
      ),
      purchasePriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_price_cents'],
      ),
      estimatedValueCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_value_cents'],
      ),
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      ),
      boxState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}box_state'],
      ),
      instructionsState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions_state'],
      ),
      stickersApplied: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}stickers_applied'],
      ),
      extras: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extras'],
      ),
      storageLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage_location'],
      ),
      pcFolderPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pc_folder_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CopiesTable createAlias(String alias) {
    return $CopiesTable(attachedDatabase, alias);
  }
}

class CopyEntry extends DataClass implements Insertable<CopyEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;
  final int createdAt;
  final String setId;

  /// possede, souhaite, vendu.
  final String status;

  /// achat_neuf, achat_occasion, cadeau, autre.
  final String? origin;
  final String? purchasePlace;

  /// Date au format AAAA-MM-JJ.
  final String? purchaseDate;

  /// Montants en centimes d'euro (évite les erreurs d'arrondi).
  final int? purchasePriceCents;
  final int? estimatedValueCents;

  /// neuf_scelle, neuf_ouvert, monte, demonte_trie, demonte_vrac, incomplet.
  final String? condition;

  /// absente, abimee, bon_etat, scellee.
  final String? boxState;

  /// absente, abimee, bon_etat.
  final String? instructionsState;

  /// Autocollants posés (null : non renseigné).
  final bool? stickersApplied;
  final String? extras;
  final String? storageLocation;

  /// Chemin d'un dossier sur le PC (masqué sur Android).
  final String? pcFolderPath;
  final String? notes;
  const CopyEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.createdAt,
    required this.setId,
    required this.status,
    this.origin,
    this.purchasePlace,
    this.purchaseDate,
    this.purchasePriceCents,
    this.estimatedValueCents,
    this.condition,
    this.boxState,
    this.instructionsState,
    this.stickersApplied,
    this.extras,
    this.storageLocation,
    this.pcFolderPath,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['created_at'] = Variable<int>(createdAt);
    map['set_id'] = Variable<String>(setId);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || origin != null) {
      map['origin'] = Variable<String>(origin);
    }
    if (!nullToAbsent || purchasePlace != null) {
      map['purchase_place'] = Variable<String>(purchasePlace);
    }
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<String>(purchaseDate);
    }
    if (!nullToAbsent || purchasePriceCents != null) {
      map['purchase_price_cents'] = Variable<int>(purchasePriceCents);
    }
    if (!nullToAbsent || estimatedValueCents != null) {
      map['estimated_value_cents'] = Variable<int>(estimatedValueCents);
    }
    if (!nullToAbsent || condition != null) {
      map['condition'] = Variable<String>(condition);
    }
    if (!nullToAbsent || boxState != null) {
      map['box_state'] = Variable<String>(boxState);
    }
    if (!nullToAbsent || instructionsState != null) {
      map['instructions_state'] = Variable<String>(instructionsState);
    }
    if (!nullToAbsent || stickersApplied != null) {
      map['stickers_applied'] = Variable<bool>(stickersApplied);
    }
    if (!nullToAbsent || extras != null) {
      map['extras'] = Variable<String>(extras);
    }
    if (!nullToAbsent || storageLocation != null) {
      map['storage_location'] = Variable<String>(storageLocation);
    }
    if (!nullToAbsent || pcFolderPath != null) {
      map['pc_folder_path'] = Variable<String>(pcFolderPath);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CopiesCompanion toCompanion(bool nullToAbsent) {
    return CopiesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      createdAt: Value(createdAt),
      setId: Value(setId),
      status: Value(status),
      origin: origin == null && nullToAbsent
          ? const Value.absent()
          : Value(origin),
      purchasePlace: purchasePlace == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasePlace),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      purchasePriceCents: purchasePriceCents == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasePriceCents),
      estimatedValueCents: estimatedValueCents == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedValueCents),
      condition: condition == null && nullToAbsent
          ? const Value.absent()
          : Value(condition),
      boxState: boxState == null && nullToAbsent
          ? const Value.absent()
          : Value(boxState),
      instructionsState: instructionsState == null && nullToAbsent
          ? const Value.absent()
          : Value(instructionsState),
      stickersApplied: stickersApplied == null && nullToAbsent
          ? const Value.absent()
          : Value(stickersApplied),
      extras: extras == null && nullToAbsent
          ? const Value.absent()
          : Value(extras),
      storageLocation: storageLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(storageLocation),
      pcFolderPath: pcFolderPath == null && nullToAbsent
          ? const Value.absent()
          : Value(pcFolderPath),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory CopyEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CopyEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      setId: serializer.fromJson<String>(json['setId']),
      status: serializer.fromJson<String>(json['status']),
      origin: serializer.fromJson<String?>(json['origin']),
      purchasePlace: serializer.fromJson<String?>(json['purchasePlace']),
      purchaseDate: serializer.fromJson<String?>(json['purchaseDate']),
      purchasePriceCents: serializer.fromJson<int?>(json['purchasePriceCents']),
      estimatedValueCents: serializer.fromJson<int?>(
        json['estimatedValueCents'],
      ),
      condition: serializer.fromJson<String?>(json['condition']),
      boxState: serializer.fromJson<String?>(json['boxState']),
      instructionsState: serializer.fromJson<String?>(
        json['instructionsState'],
      ),
      stickersApplied: serializer.fromJson<bool?>(json['stickersApplied']),
      extras: serializer.fromJson<String?>(json['extras']),
      storageLocation: serializer.fromJson<String?>(json['storageLocation']),
      pcFolderPath: serializer.fromJson<String?>(json['pcFolderPath']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'createdAt': serializer.toJson<int>(createdAt),
      'setId': serializer.toJson<String>(setId),
      'status': serializer.toJson<String>(status),
      'origin': serializer.toJson<String?>(origin),
      'purchasePlace': serializer.toJson<String?>(purchasePlace),
      'purchaseDate': serializer.toJson<String?>(purchaseDate),
      'purchasePriceCents': serializer.toJson<int?>(purchasePriceCents),
      'estimatedValueCents': serializer.toJson<int?>(estimatedValueCents),
      'condition': serializer.toJson<String?>(condition),
      'boxState': serializer.toJson<String?>(boxState),
      'instructionsState': serializer.toJson<String?>(instructionsState),
      'stickersApplied': serializer.toJson<bool?>(stickersApplied),
      'extras': serializer.toJson<String?>(extras),
      'storageLocation': serializer.toJson<String?>(storageLocation),
      'pcFolderPath': serializer.toJson<String?>(pcFolderPath),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  CopyEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    int? createdAt,
    String? setId,
    String? status,
    Value<String?> origin = const Value.absent(),
    Value<String?> purchasePlace = const Value.absent(),
    Value<String?> purchaseDate = const Value.absent(),
    Value<int?> purchasePriceCents = const Value.absent(),
    Value<int?> estimatedValueCents = const Value.absent(),
    Value<String?> condition = const Value.absent(),
    Value<String?> boxState = const Value.absent(),
    Value<String?> instructionsState = const Value.absent(),
    Value<bool?> stickersApplied = const Value.absent(),
    Value<String?> extras = const Value.absent(),
    Value<String?> storageLocation = const Value.absent(),
    Value<String?> pcFolderPath = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => CopyEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    createdAt: createdAt ?? this.createdAt,
    setId: setId ?? this.setId,
    status: status ?? this.status,
    origin: origin.present ? origin.value : this.origin,
    purchasePlace: purchasePlace.present
        ? purchasePlace.value
        : this.purchasePlace,
    purchaseDate: purchaseDate.present ? purchaseDate.value : this.purchaseDate,
    purchasePriceCents: purchasePriceCents.present
        ? purchasePriceCents.value
        : this.purchasePriceCents,
    estimatedValueCents: estimatedValueCents.present
        ? estimatedValueCents.value
        : this.estimatedValueCents,
    condition: condition.present ? condition.value : this.condition,
    boxState: boxState.present ? boxState.value : this.boxState,
    instructionsState: instructionsState.present
        ? instructionsState.value
        : this.instructionsState,
    stickersApplied: stickersApplied.present
        ? stickersApplied.value
        : this.stickersApplied,
    extras: extras.present ? extras.value : this.extras,
    storageLocation: storageLocation.present
        ? storageLocation.value
        : this.storageLocation,
    pcFolderPath: pcFolderPath.present ? pcFolderPath.value : this.pcFolderPath,
    notes: notes.present ? notes.value : this.notes,
  );
  CopyEntry copyWithCompanion(CopiesCompanion data) {
    return CopyEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      setId: data.setId.present ? data.setId.value : this.setId,
      status: data.status.present ? data.status.value : this.status,
      origin: data.origin.present ? data.origin.value : this.origin,
      purchasePlace: data.purchasePlace.present
          ? data.purchasePlace.value
          : this.purchasePlace,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      purchasePriceCents: data.purchasePriceCents.present
          ? data.purchasePriceCents.value
          : this.purchasePriceCents,
      estimatedValueCents: data.estimatedValueCents.present
          ? data.estimatedValueCents.value
          : this.estimatedValueCents,
      condition: data.condition.present ? data.condition.value : this.condition,
      boxState: data.boxState.present ? data.boxState.value : this.boxState,
      instructionsState: data.instructionsState.present
          ? data.instructionsState.value
          : this.instructionsState,
      stickersApplied: data.stickersApplied.present
          ? data.stickersApplied.value
          : this.stickersApplied,
      extras: data.extras.present ? data.extras.value : this.extras,
      storageLocation: data.storageLocation.present
          ? data.storageLocation.value
          : this.storageLocation,
      pcFolderPath: data.pcFolderPath.present
          ? data.pcFolderPath.value
          : this.pcFolderPath,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CopyEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('setId: $setId, ')
          ..write('status: $status, ')
          ..write('origin: $origin, ')
          ..write('purchasePlace: $purchasePlace, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('purchasePriceCents: $purchasePriceCents, ')
          ..write('estimatedValueCents: $estimatedValueCents, ')
          ..write('condition: $condition, ')
          ..write('boxState: $boxState, ')
          ..write('instructionsState: $instructionsState, ')
          ..write('stickersApplied: $stickersApplied, ')
          ..write('extras: $extras, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('pcFolderPath: $pcFolderPath, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deleted,
    createdAt,
    setId,
    status,
    origin,
    purchasePlace,
    purchaseDate,
    purchasePriceCents,
    estimatedValueCents,
    condition,
    boxState,
    instructionsState,
    stickersApplied,
    extras,
    storageLocation,
    pcFolderPath,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CopyEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.createdAt == this.createdAt &&
          other.setId == this.setId &&
          other.status == this.status &&
          other.origin == this.origin &&
          other.purchasePlace == this.purchasePlace &&
          other.purchaseDate == this.purchaseDate &&
          other.purchasePriceCents == this.purchasePriceCents &&
          other.estimatedValueCents == this.estimatedValueCents &&
          other.condition == this.condition &&
          other.boxState == this.boxState &&
          other.instructionsState == this.instructionsState &&
          other.stickersApplied == this.stickersApplied &&
          other.extras == this.extras &&
          other.storageLocation == this.storageLocation &&
          other.pcFolderPath == this.pcFolderPath &&
          other.notes == this.notes);
}

class CopiesCompanion extends UpdateCompanion<CopyEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<int> createdAt;
  final Value<String> setId;
  final Value<String> status;
  final Value<String?> origin;
  final Value<String?> purchasePlace;
  final Value<String?> purchaseDate;
  final Value<int?> purchasePriceCents;
  final Value<int?> estimatedValueCents;
  final Value<String?> condition;
  final Value<String?> boxState;
  final Value<String?> instructionsState;
  final Value<bool?> stickersApplied;
  final Value<String?> extras;
  final Value<String?> storageLocation;
  final Value<String?> pcFolderPath;
  final Value<String?> notes;
  final Value<int> rowid;
  const CopiesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.setId = const Value.absent(),
    this.status = const Value.absent(),
    this.origin = const Value.absent(),
    this.purchasePlace = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.purchasePriceCents = const Value.absent(),
    this.estimatedValueCents = const Value.absent(),
    this.condition = const Value.absent(),
    this.boxState = const Value.absent(),
    this.instructionsState = const Value.absent(),
    this.stickersApplied = const Value.absent(),
    this.extras = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.pcFolderPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CopiesCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required int createdAt,
    required String setId,
    this.status = const Value.absent(),
    this.origin = const Value.absent(),
    this.purchasePlace = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.purchasePriceCents = const Value.absent(),
    this.estimatedValueCents = const Value.absent(),
    this.condition = const Value.absent(),
    this.boxState = const Value.absent(),
    this.instructionsState = const Value.absent(),
    this.stickersApplied = const Value.absent(),
    this.extras = const Value.absent(),
    this.storageLocation = const Value.absent(),
    this.pcFolderPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       createdAt = Value(createdAt),
       setId = Value(setId);
  static Insertable<CopyEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? createdAt,
    Expression<String>? setId,
    Expression<String>? status,
    Expression<String>? origin,
    Expression<String>? purchasePlace,
    Expression<String>? purchaseDate,
    Expression<int>? purchasePriceCents,
    Expression<int>? estimatedValueCents,
    Expression<String>? condition,
    Expression<String>? boxState,
    Expression<String>? instructionsState,
    Expression<bool>? stickersApplied,
    Expression<String>? extras,
    Expression<String>? storageLocation,
    Expression<String>? pcFolderPath,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (createdAt != null) 'created_at': createdAt,
      if (setId != null) 'set_id': setId,
      if (status != null) 'status': status,
      if (origin != null) 'origin': origin,
      if (purchasePlace != null) 'purchase_place': purchasePlace,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (purchasePriceCents != null)
        'purchase_price_cents': purchasePriceCents,
      if (estimatedValueCents != null)
        'estimated_value_cents': estimatedValueCents,
      if (condition != null) 'condition': condition,
      if (boxState != null) 'box_state': boxState,
      if (instructionsState != null) 'instructions_state': instructionsState,
      if (stickersApplied != null) 'stickers_applied': stickersApplied,
      if (extras != null) 'extras': extras,
      if (storageLocation != null) 'storage_location': storageLocation,
      if (pcFolderPath != null) 'pc_folder_path': pcFolderPath,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CopiesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<int>? createdAt,
    Value<String>? setId,
    Value<String>? status,
    Value<String?>? origin,
    Value<String?>? purchasePlace,
    Value<String?>? purchaseDate,
    Value<int?>? purchasePriceCents,
    Value<int?>? estimatedValueCents,
    Value<String?>? condition,
    Value<String?>? boxState,
    Value<String?>? instructionsState,
    Value<bool?>? stickersApplied,
    Value<String?>? extras,
    Value<String?>? storageLocation,
    Value<String?>? pcFolderPath,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return CopiesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      createdAt: createdAt ?? this.createdAt,
      setId: setId ?? this.setId,
      status: status ?? this.status,
      origin: origin ?? this.origin,
      purchasePlace: purchasePlace ?? this.purchasePlace,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      purchasePriceCents: purchasePriceCents ?? this.purchasePriceCents,
      estimatedValueCents: estimatedValueCents ?? this.estimatedValueCents,
      condition: condition ?? this.condition,
      boxState: boxState ?? this.boxState,
      instructionsState: instructionsState ?? this.instructionsState,
      stickersApplied: stickersApplied ?? this.stickersApplied,
      extras: extras ?? this.extras,
      storageLocation: storageLocation ?? this.storageLocation,
      pcFolderPath: pcFolderPath ?? this.pcFolderPath,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (setId.present) {
      map['set_id'] = Variable<String>(setId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (purchasePlace.present) {
      map['purchase_place'] = Variable<String>(purchasePlace.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<String>(purchaseDate.value);
    }
    if (purchasePriceCents.present) {
      map['purchase_price_cents'] = Variable<int>(purchasePriceCents.value);
    }
    if (estimatedValueCents.present) {
      map['estimated_value_cents'] = Variable<int>(estimatedValueCents.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (boxState.present) {
      map['box_state'] = Variable<String>(boxState.value);
    }
    if (instructionsState.present) {
      map['instructions_state'] = Variable<String>(instructionsState.value);
    }
    if (stickersApplied.present) {
      map['stickers_applied'] = Variable<bool>(stickersApplied.value);
    }
    if (extras.present) {
      map['extras'] = Variable<String>(extras.value);
    }
    if (storageLocation.present) {
      map['storage_location'] = Variable<String>(storageLocation.value);
    }
    if (pcFolderPath.present) {
      map['pc_folder_path'] = Variable<String>(pcFolderPath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CopiesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('setId: $setId, ')
          ..write('status: $status, ')
          ..write('origin: $origin, ')
          ..write('purchasePlace: $purchasePlace, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('purchasePriceCents: $purchasePriceCents, ')
          ..write('estimatedValueCents: $estimatedValueCents, ')
          ..write('condition: $condition, ')
          ..write('boxState: $boxState, ')
          ..write('instructionsState: $instructionsState, ')
          ..write('stickersApplied: $stickersApplied, ')
          ..write('extras: $extras, ')
          ..write('storageLocation: $storageLocation, ')
          ..write('pcFolderPath: $pcFolderPath, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttachmentsTable extends Attachments
    with TableInfo<$AttachmentsTable, AttachmentEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setIdMeta = const VerificationMeta('setId');
  @override
  late final GeneratedColumn<String> setId = GeneratedColumn<String>(
    'set_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _copyIdMeta = const VerificationMeta('copyId');
  @override
  late final GeneratedColumn<String> copyId = GeneratedColumn<String>(
    'copy_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fileSizeMeta = const VerificationMeta(
    'fileSize',
  );
  @override
  late final GeneratedColumn<int> fileSize = GeneratedColumn<int>(
    'file_size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deleted,
    createdAt,
    setId,
    copyId,
    kind,
    label,
    url,
    filePath,
    fileSize,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttachmentEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('set_id')) {
      context.handle(
        _setIdMeta,
        setId.isAcceptableOrUnknown(data['set_id']!, _setIdMeta),
      );
    }
    if (data.containsKey('copy_id')) {
      context.handle(
        _copyIdMeta,
        copyId.isAcceptableOrUnknown(data['copy_id']!, _copyIdMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['type']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    }
    if (data.containsKey('file_size')) {
      context.handle(
        _fileSizeMeta,
        fileSize.isAcceptableOrUnknown(data['file_size']!, _fileSizeMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttachmentEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttachmentEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      setId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_id'],
      ),
      copyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}copy_id'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      ),
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      ),
      fileSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}file_size'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $AttachmentsTable createAlias(String alias) {
    return $AttachmentsTable(attachedDatabase, alias);
  }
}

class AttachmentEntry extends DataClass implements Insertable<AttachmentEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;
  final int createdAt;
  final String? setId;
  final String? copyId;

  /// lien, pdf, video, document.
  final String kind;
  final String label;

  /// Adresse web (liens).
  final String? url;

  /// Chemin relatif du fichier (files/<uuid>.pdf).
  final String? filePath;
  final int? fileSize;
  final int sortOrder;
  const AttachmentEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.createdAt,
    this.setId,
    this.copyId,
    required this.kind,
    required this.label,
    this.url,
    this.filePath,
    this.fileSize,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || setId != null) {
      map['set_id'] = Variable<String>(setId);
    }
    if (!nullToAbsent || copyId != null) {
      map['copy_id'] = Variable<String>(copyId);
    }
    map['type'] = Variable<String>(kind);
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || url != null) {
      map['url'] = Variable<String>(url);
    }
    if (!nullToAbsent || filePath != null) {
      map['file_path'] = Variable<String>(filePath);
    }
    if (!nullToAbsent || fileSize != null) {
      map['file_size'] = Variable<int>(fileSize);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      createdAt: Value(createdAt),
      setId: setId == null && nullToAbsent
          ? const Value.absent()
          : Value(setId),
      copyId: copyId == null && nullToAbsent
          ? const Value.absent()
          : Value(copyId),
      kind: Value(kind),
      label: Value(label),
      url: url == null && nullToAbsent ? const Value.absent() : Value(url),
      filePath: filePath == null && nullToAbsent
          ? const Value.absent()
          : Value(filePath),
      fileSize: fileSize == null && nullToAbsent
          ? const Value.absent()
          : Value(fileSize),
      sortOrder: Value(sortOrder),
    );
  }

  factory AttachmentEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttachmentEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      setId: serializer.fromJson<String?>(json['setId']),
      copyId: serializer.fromJson<String?>(json['copyId']),
      kind: serializer.fromJson<String>(json['kind']),
      label: serializer.fromJson<String>(json['label']),
      url: serializer.fromJson<String?>(json['url']),
      filePath: serializer.fromJson<String?>(json['filePath']),
      fileSize: serializer.fromJson<int?>(json['fileSize']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'createdAt': serializer.toJson<int>(createdAt),
      'setId': serializer.toJson<String?>(setId),
      'copyId': serializer.toJson<String?>(copyId),
      'kind': serializer.toJson<String>(kind),
      'label': serializer.toJson<String>(label),
      'url': serializer.toJson<String?>(url),
      'filePath': serializer.toJson<String?>(filePath),
      'fileSize': serializer.toJson<int?>(fileSize),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  AttachmentEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    int? createdAt,
    Value<String?> setId = const Value.absent(),
    Value<String?> copyId = const Value.absent(),
    String? kind,
    String? label,
    Value<String?> url = const Value.absent(),
    Value<String?> filePath = const Value.absent(),
    Value<int?> fileSize = const Value.absent(),
    int? sortOrder,
  }) => AttachmentEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    createdAt: createdAt ?? this.createdAt,
    setId: setId.present ? setId.value : this.setId,
    copyId: copyId.present ? copyId.value : this.copyId,
    kind: kind ?? this.kind,
    label: label ?? this.label,
    url: url.present ? url.value : this.url,
    filePath: filePath.present ? filePath.value : this.filePath,
    fileSize: fileSize.present ? fileSize.value : this.fileSize,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  AttachmentEntry copyWithCompanion(AttachmentsCompanion data) {
    return AttachmentEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      setId: data.setId.present ? data.setId.value : this.setId,
      copyId: data.copyId.present ? data.copyId.value : this.copyId,
      kind: data.kind.present ? data.kind.value : this.kind,
      label: data.label.present ? data.label.value : this.label,
      url: data.url.present ? data.url.value : this.url,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      fileSize: data.fileSize.present ? data.fileSize.value : this.fileSize,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('setId: $setId, ')
          ..write('copyId: $copyId, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('url: $url, ')
          ..write('filePath: $filePath, ')
          ..write('fileSize: $fileSize, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deleted,
    createdAt,
    setId,
    copyId,
    kind,
    label,
    url,
    filePath,
    fileSize,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttachmentEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.createdAt == this.createdAt &&
          other.setId == this.setId &&
          other.copyId == this.copyId &&
          other.kind == this.kind &&
          other.label == this.label &&
          other.url == this.url &&
          other.filePath == this.filePath &&
          other.fileSize == this.fileSize &&
          other.sortOrder == this.sortOrder);
}

class AttachmentsCompanion extends UpdateCompanion<AttachmentEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<int> createdAt;
  final Value<String?> setId;
  final Value<String?> copyId;
  final Value<String> kind;
  final Value<String> label;
  final Value<String?> url;
  final Value<String?> filePath;
  final Value<int?> fileSize;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const AttachmentsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.setId = const Value.absent(),
    this.copyId = const Value.absent(),
    this.kind = const Value.absent(),
    this.label = const Value.absent(),
    this.url = const Value.absent(),
    this.filePath = const Value.absent(),
    this.fileSize = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required int createdAt,
    this.setId = const Value.absent(),
    this.copyId = const Value.absent(),
    required String kind,
    this.label = const Value.absent(),
    this.url = const Value.absent(),
    this.filePath = const Value.absent(),
    this.fileSize = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       createdAt = Value(createdAt),
       kind = Value(kind);
  static Insertable<AttachmentEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? createdAt,
    Expression<String>? setId,
    Expression<String>? copyId,
    Expression<String>? kind,
    Expression<String>? label,
    Expression<String>? url,
    Expression<String>? filePath,
    Expression<int>? fileSize,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (createdAt != null) 'created_at': createdAt,
      if (setId != null) 'set_id': setId,
      if (copyId != null) 'copy_id': copyId,
      if (kind != null) 'type': kind,
      if (label != null) 'label': label,
      if (url != null) 'url': url,
      if (filePath != null) 'file_path': filePath,
      if (fileSize != null) 'file_size': fileSize,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttachmentsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<int>? createdAt,
    Value<String?>? setId,
    Value<String?>? copyId,
    Value<String>? kind,
    Value<String>? label,
    Value<String?>? url,
    Value<String?>? filePath,
    Value<int?>? fileSize,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return AttachmentsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      createdAt: createdAt ?? this.createdAt,
      setId: setId ?? this.setId,
      copyId: copyId ?? this.copyId,
      kind: kind ?? this.kind,
      label: label ?? this.label,
      url: url ?? this.url,
      filePath: filePath ?? this.filePath,
      fileSize: fileSize ?? this.fileSize,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (setId.present) {
      map['set_id'] = Variable<String>(setId.value);
    }
    if (copyId.present) {
      map['copy_id'] = Variable<String>(copyId.value);
    }
    if (kind.present) {
      map['type'] = Variable<String>(kind.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (fileSize.present) {
      map['file_size'] = Variable<int>(fileSize.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('setId: $setId, ')
          ..write('copyId: $copyId, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('url: $url, ')
          ..write('filePath: $filePath, ')
          ..write('fileSize: $fileSize, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhotosTable extends Photos with TableInfo<$PhotosTable, PhotoEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _copyIdMeta = const VerificationMeta('copyId');
  @override
  late final GeneratedColumn<String> copyId = GeneratedColumn<String>(
    'copy_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deleted,
    createdAt,
    copyId,
    filePath,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhotoEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('copy_id')) {
      context.handle(
        _copyIdMeta,
        copyId.isAcceptableOrUnknown(data['copy_id']!, _copyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_copyIdMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhotoEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhotoEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      copyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}copy_id'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $PhotosTable createAlias(String alias) {
    return $PhotosTable(attachedDatabase, alias);
  }
}

class PhotoEntry extends DataClass implements Insertable<PhotoEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;
  final int createdAt;
  final String copyId;

  /// Chemin relatif (photos/<uuid>.jpg).
  final String filePath;
  final int sortOrder;
  const PhotoEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.createdAt,
    required this.copyId,
    required this.filePath,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['created_at'] = Variable<int>(createdAt);
    map['copy_id'] = Variable<String>(copyId);
    map['file_path'] = Variable<String>(filePath);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      createdAt: Value(createdAt),
      copyId: Value(copyId),
      filePath: Value(filePath),
      sortOrder: Value(sortOrder),
    );
  }

  factory PhotoEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhotoEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      copyId: serializer.fromJson<String>(json['copyId']),
      filePath: serializer.fromJson<String>(json['filePath']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'createdAt': serializer.toJson<int>(createdAt),
      'copyId': serializer.toJson<String>(copyId),
      'filePath': serializer.toJson<String>(filePath),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  PhotoEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    int? createdAt,
    String? copyId,
    String? filePath,
    int? sortOrder,
  }) => PhotoEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    createdAt: createdAt ?? this.createdAt,
    copyId: copyId ?? this.copyId,
    filePath: filePath ?? this.filePath,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  PhotoEntry copyWithCompanion(PhotosCompanion data) {
    return PhotoEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      copyId: data.copyId.present ? data.copyId.value : this.copyId,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhotoEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('copyId: $copyId, ')
          ..write('filePath: $filePath, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deleted,
    createdAt,
    copyId,
    filePath,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhotoEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.createdAt == this.createdAt &&
          other.copyId == this.copyId &&
          other.filePath == this.filePath &&
          other.sortOrder == this.sortOrder);
}

class PhotosCompanion extends UpdateCompanion<PhotoEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<int> createdAt;
  final Value<String> copyId;
  final Value<String> filePath;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.copyId = const Value.absent(),
    this.filePath = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhotosCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required int createdAt,
    required String copyId,
    required String filePath,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       createdAt = Value(createdAt),
       copyId = Value(copyId),
       filePath = Value(filePath);
  static Insertable<PhotoEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<int>? createdAt,
    Expression<String>? copyId,
    Expression<String>? filePath,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (createdAt != null) 'created_at': createdAt,
      if (copyId != null) 'copy_id': copyId,
      if (filePath != null) 'file_path': filePath,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhotosCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<int>? createdAt,
    Value<String>? copyId,
    Value<String>? filePath,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return PhotosCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      createdAt: createdAt ?? this.createdAt,
      copyId: copyId ?? this.copyId,
      filePath: filePath ?? this.filePath,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (copyId.present) {
      map['copy_id'] = Variable<String>(copyId.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('copyId: $copyId, ')
          ..write('filePath: $filePath, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SetPartsTable extends SetParts
    with TableInfo<$SetPartsTable, SetPartEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SetPartsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _setIdMeta = const VerificationMeta('setId');
  @override
  late final GeneratedColumn<String> setId = GeneratedColumn<String>(
    'set_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partNumMeta = const VerificationMeta(
    'partNum',
  );
  @override
  late final GeneratedColumn<String> partNum = GeneratedColumn<String>(
    'part_num',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partNameMeta = const VerificationMeta(
    'partName',
  );
  @override
  late final GeneratedColumn<String> partName = GeneratedColumn<String>(
    'part_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _colorIdMeta = const VerificationMeta(
    'colorId',
  );
  @override
  late final GeneratedColumn<int> colorId = GeneratedColumn<int>(
    'color_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorNameMeta = const VerificationMeta(
    'colorName',
  );
  @override
  late final GeneratedColumn<String> colorName = GeneratedColumn<String>(
    'color_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _colorRgbMeta = const VerificationMeta(
    'colorRgb',
  );
  @override
  late final GeneratedColumn<String> colorRgb = GeneratedColumn<String>(
    'color_rgb',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSpareMeta = const VerificationMeta(
    'isSpare',
  );
  @override
  late final GeneratedColumn<bool> isSpare = GeneratedColumn<bool>(
    'is_spare',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_spare" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _blPartIdMeta = const VerificationMeta(
    'blPartId',
  );
  @override
  late final GeneratedColumn<String> blPartId = GeneratedColumn<String>(
    'bl_part_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _blColorIdMeta = const VerificationMeta(
    'blColorId',
  );
  @override
  late final GeneratedColumn<int> blColorId = GeneratedColumn<int>(
    'bl_color_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
  static const VerificationMeta _elementIdMeta = const VerificationMeta(
    'elementId',
  );
  @override
  late final GeneratedColumn<String> elementId = GeneratedColumn<String>(
    'element_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deleted,
    setId,
    partNum,
    partName,
    colorId,
    colorName,
    colorRgb,
    quantity,
    isSpare,
    blPartId,
    blColorId,
    imageUrl,
    elementId,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'set_parts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SetPartEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('set_id')) {
      context.handle(
        _setIdMeta,
        setId.isAcceptableOrUnknown(data['set_id']!, _setIdMeta),
      );
    } else if (isInserting) {
      context.missing(_setIdMeta);
    }
    if (data.containsKey('part_num')) {
      context.handle(
        _partNumMeta,
        partNum.isAcceptableOrUnknown(data['part_num']!, _partNumMeta),
      );
    } else if (isInserting) {
      context.missing(_partNumMeta);
    }
    if (data.containsKey('part_name')) {
      context.handle(
        _partNameMeta,
        partName.isAcceptableOrUnknown(data['part_name']!, _partNameMeta),
      );
    }
    if (data.containsKey('color_id')) {
      context.handle(
        _colorIdMeta,
        colorId.isAcceptableOrUnknown(data['color_id']!, _colorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_colorIdMeta);
    }
    if (data.containsKey('color_name')) {
      context.handle(
        _colorNameMeta,
        colorName.isAcceptableOrUnknown(data['color_name']!, _colorNameMeta),
      );
    }
    if (data.containsKey('color_rgb')) {
      context.handle(
        _colorRgbMeta,
        colorRgb.isAcceptableOrUnknown(data['color_rgb']!, _colorRgbMeta),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('is_spare')) {
      context.handle(
        _isSpareMeta,
        isSpare.isAcceptableOrUnknown(data['is_spare']!, _isSpareMeta),
      );
    }
    if (data.containsKey('bl_part_id')) {
      context.handle(
        _blPartIdMeta,
        blPartId.isAcceptableOrUnknown(data['bl_part_id']!, _blPartIdMeta),
      );
    }
    if (data.containsKey('bl_color_id')) {
      context.handle(
        _blColorIdMeta,
        blColorId.isAcceptableOrUnknown(data['bl_color_id']!, _blColorIdMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('element_id')) {
      context.handle(
        _elementIdMeta,
        elementId.isAcceptableOrUnknown(data['element_id']!, _elementIdMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SetPartEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SetPartEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      setId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_id'],
      )!,
      partNum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_num'],
      )!,
      partName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_name'],
      )!,
      colorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_id'],
      )!,
      colorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_name'],
      )!,
      colorRgb: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_rgb'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      isSpare: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_spare'],
      )!,
      blPartId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bl_part_id'],
      ),
      blColorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bl_color_id'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      elementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}element_id'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $SetPartsTable createAlias(String alias) {
    return $SetPartsTable(attachedDatabase, alias);
  }
}

class SetPartEntry extends DataClass implements Insertable<SetPartEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;
  final String setId;
  final String partNum;
  final String partName;
  final int colorId;
  final String colorName;

  /// Couleur au format hexadécimal (C91A09).
  final String? colorRgb;
  final int quantity;
  final bool isSpare;

  /// Références BrickLink de la pièce et de la couleur.
  final String? blPartId;
  final int? blColorId;
  final String? imageUrl;
  final String? elementId;
  final int sortOrder;
  const SetPartEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.setId,
    required this.partNum,
    required this.partName,
    required this.colorId,
    required this.colorName,
    this.colorRgb,
    required this.quantity,
    required this.isSpare,
    this.blPartId,
    this.blColorId,
    this.imageUrl,
    this.elementId,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['set_id'] = Variable<String>(setId);
    map['part_num'] = Variable<String>(partNum);
    map['part_name'] = Variable<String>(partName);
    map['color_id'] = Variable<int>(colorId);
    map['color_name'] = Variable<String>(colorName);
    if (!nullToAbsent || colorRgb != null) {
      map['color_rgb'] = Variable<String>(colorRgb);
    }
    map['quantity'] = Variable<int>(quantity);
    map['is_spare'] = Variable<bool>(isSpare);
    if (!nullToAbsent || blPartId != null) {
      map['bl_part_id'] = Variable<String>(blPartId);
    }
    if (!nullToAbsent || blColorId != null) {
      map['bl_color_id'] = Variable<int>(blColorId);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || elementId != null) {
      map['element_id'] = Variable<String>(elementId);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  SetPartsCompanion toCompanion(bool nullToAbsent) {
    return SetPartsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      setId: Value(setId),
      partNum: Value(partNum),
      partName: Value(partName),
      colorId: Value(colorId),
      colorName: Value(colorName),
      colorRgb: colorRgb == null && nullToAbsent
          ? const Value.absent()
          : Value(colorRgb),
      quantity: Value(quantity),
      isSpare: Value(isSpare),
      blPartId: blPartId == null && nullToAbsent
          ? const Value.absent()
          : Value(blPartId),
      blColorId: blColorId == null && nullToAbsent
          ? const Value.absent()
          : Value(blColorId),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      elementId: elementId == null && nullToAbsent
          ? const Value.absent()
          : Value(elementId),
      sortOrder: Value(sortOrder),
    );
  }

  factory SetPartEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SetPartEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      setId: serializer.fromJson<String>(json['setId']),
      partNum: serializer.fromJson<String>(json['partNum']),
      partName: serializer.fromJson<String>(json['partName']),
      colorId: serializer.fromJson<int>(json['colorId']),
      colorName: serializer.fromJson<String>(json['colorName']),
      colorRgb: serializer.fromJson<String?>(json['colorRgb']),
      quantity: serializer.fromJson<int>(json['quantity']),
      isSpare: serializer.fromJson<bool>(json['isSpare']),
      blPartId: serializer.fromJson<String?>(json['blPartId']),
      blColorId: serializer.fromJson<int?>(json['blColorId']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      elementId: serializer.fromJson<String?>(json['elementId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'setId': serializer.toJson<String>(setId),
      'partNum': serializer.toJson<String>(partNum),
      'partName': serializer.toJson<String>(partName),
      'colorId': serializer.toJson<int>(colorId),
      'colorName': serializer.toJson<String>(colorName),
      'colorRgb': serializer.toJson<String?>(colorRgb),
      'quantity': serializer.toJson<int>(quantity),
      'isSpare': serializer.toJson<bool>(isSpare),
      'blPartId': serializer.toJson<String?>(blPartId),
      'blColorId': serializer.toJson<int?>(blColorId),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'elementId': serializer.toJson<String?>(elementId),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  SetPartEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    String? setId,
    String? partNum,
    String? partName,
    int? colorId,
    String? colorName,
    Value<String?> colorRgb = const Value.absent(),
    int? quantity,
    bool? isSpare,
    Value<String?> blPartId = const Value.absent(),
    Value<int?> blColorId = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    Value<String?> elementId = const Value.absent(),
    int? sortOrder,
  }) => SetPartEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    setId: setId ?? this.setId,
    partNum: partNum ?? this.partNum,
    partName: partName ?? this.partName,
    colorId: colorId ?? this.colorId,
    colorName: colorName ?? this.colorName,
    colorRgb: colorRgb.present ? colorRgb.value : this.colorRgb,
    quantity: quantity ?? this.quantity,
    isSpare: isSpare ?? this.isSpare,
    blPartId: blPartId.present ? blPartId.value : this.blPartId,
    blColorId: blColorId.present ? blColorId.value : this.blColorId,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    elementId: elementId.present ? elementId.value : this.elementId,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  SetPartEntry copyWithCompanion(SetPartsCompanion data) {
    return SetPartEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      setId: data.setId.present ? data.setId.value : this.setId,
      partNum: data.partNum.present ? data.partNum.value : this.partNum,
      partName: data.partName.present ? data.partName.value : this.partName,
      colorId: data.colorId.present ? data.colorId.value : this.colorId,
      colorName: data.colorName.present ? data.colorName.value : this.colorName,
      colorRgb: data.colorRgb.present ? data.colorRgb.value : this.colorRgb,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      isSpare: data.isSpare.present ? data.isSpare.value : this.isSpare,
      blPartId: data.blPartId.present ? data.blPartId.value : this.blPartId,
      blColorId: data.blColorId.present ? data.blColorId.value : this.blColorId,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      elementId: data.elementId.present ? data.elementId.value : this.elementId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SetPartEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('setId: $setId, ')
          ..write('partNum: $partNum, ')
          ..write('partName: $partName, ')
          ..write('colorId: $colorId, ')
          ..write('colorName: $colorName, ')
          ..write('colorRgb: $colorRgb, ')
          ..write('quantity: $quantity, ')
          ..write('isSpare: $isSpare, ')
          ..write('blPartId: $blPartId, ')
          ..write('blColorId: $blColorId, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('elementId: $elementId, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deleted,
    setId,
    partNum,
    partName,
    colorId,
    colorName,
    colorRgb,
    quantity,
    isSpare,
    blPartId,
    blColorId,
    imageUrl,
    elementId,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SetPartEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.setId == this.setId &&
          other.partNum == this.partNum &&
          other.partName == this.partName &&
          other.colorId == this.colorId &&
          other.colorName == this.colorName &&
          other.colorRgb == this.colorRgb &&
          other.quantity == this.quantity &&
          other.isSpare == this.isSpare &&
          other.blPartId == this.blPartId &&
          other.blColorId == this.blColorId &&
          other.imageUrl == this.imageUrl &&
          other.elementId == this.elementId &&
          other.sortOrder == this.sortOrder);
}

class SetPartsCompanion extends UpdateCompanion<SetPartEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<String> setId;
  final Value<String> partNum;
  final Value<String> partName;
  final Value<int> colorId;
  final Value<String> colorName;
  final Value<String?> colorRgb;
  final Value<int> quantity;
  final Value<bool> isSpare;
  final Value<String?> blPartId;
  final Value<int?> blColorId;
  final Value<String?> imageUrl;
  final Value<String?> elementId;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const SetPartsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.setId = const Value.absent(),
    this.partNum = const Value.absent(),
    this.partName = const Value.absent(),
    this.colorId = const Value.absent(),
    this.colorName = const Value.absent(),
    this.colorRgb = const Value.absent(),
    this.quantity = const Value.absent(),
    this.isSpare = const Value.absent(),
    this.blPartId = const Value.absent(),
    this.blColorId = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.elementId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SetPartsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required String setId,
    required String partNum,
    this.partName = const Value.absent(),
    required int colorId,
    this.colorName = const Value.absent(),
    this.colorRgb = const Value.absent(),
    required int quantity,
    this.isSpare = const Value.absent(),
    this.blPartId = const Value.absent(),
    this.blColorId = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.elementId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       setId = Value(setId),
       partNum = Value(partNum),
       colorId = Value(colorId),
       quantity = Value(quantity);
  static Insertable<SetPartEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<String>? setId,
    Expression<String>? partNum,
    Expression<String>? partName,
    Expression<int>? colorId,
    Expression<String>? colorName,
    Expression<String>? colorRgb,
    Expression<int>? quantity,
    Expression<bool>? isSpare,
    Expression<String>? blPartId,
    Expression<int>? blColorId,
    Expression<String>? imageUrl,
    Expression<String>? elementId,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (setId != null) 'set_id': setId,
      if (partNum != null) 'part_num': partNum,
      if (partName != null) 'part_name': partName,
      if (colorId != null) 'color_id': colorId,
      if (colorName != null) 'color_name': colorName,
      if (colorRgb != null) 'color_rgb': colorRgb,
      if (quantity != null) 'quantity': quantity,
      if (isSpare != null) 'is_spare': isSpare,
      if (blPartId != null) 'bl_part_id': blPartId,
      if (blColorId != null) 'bl_color_id': blColorId,
      if (imageUrl != null) 'image_url': imageUrl,
      if (elementId != null) 'element_id': elementId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SetPartsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<String>? setId,
    Value<String>? partNum,
    Value<String>? partName,
    Value<int>? colorId,
    Value<String>? colorName,
    Value<String?>? colorRgb,
    Value<int>? quantity,
    Value<bool>? isSpare,
    Value<String?>? blPartId,
    Value<int?>? blColorId,
    Value<String?>? imageUrl,
    Value<String?>? elementId,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return SetPartsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      setId: setId ?? this.setId,
      partNum: partNum ?? this.partNum,
      partName: partName ?? this.partName,
      colorId: colorId ?? this.colorId,
      colorName: colorName ?? this.colorName,
      colorRgb: colorRgb ?? this.colorRgb,
      quantity: quantity ?? this.quantity,
      isSpare: isSpare ?? this.isSpare,
      blPartId: blPartId ?? this.blPartId,
      blColorId: blColorId ?? this.blColorId,
      imageUrl: imageUrl ?? this.imageUrl,
      elementId: elementId ?? this.elementId,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (setId.present) {
      map['set_id'] = Variable<String>(setId.value);
    }
    if (partNum.present) {
      map['part_num'] = Variable<String>(partNum.value);
    }
    if (partName.present) {
      map['part_name'] = Variable<String>(partName.value);
    }
    if (colorId.present) {
      map['color_id'] = Variable<int>(colorId.value);
    }
    if (colorName.present) {
      map['color_name'] = Variable<String>(colorName.value);
    }
    if (colorRgb.present) {
      map['color_rgb'] = Variable<String>(colorRgb.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (isSpare.present) {
      map['is_spare'] = Variable<bool>(isSpare.value);
    }
    if (blPartId.present) {
      map['bl_part_id'] = Variable<String>(blPartId.value);
    }
    if (blColorId.present) {
      map['bl_color_id'] = Variable<int>(blColorId.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (elementId.present) {
      map['element_id'] = Variable<String>(elementId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SetPartsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('setId: $setId, ')
          ..write('partNum: $partNum, ')
          ..write('partName: $partName, ')
          ..write('colorId: $colorId, ')
          ..write('colorName: $colorName, ')
          ..write('colorRgb: $colorRgb, ')
          ..write('quantity: $quantity, ')
          ..write('isSpare: $isSpare, ')
          ..write('blPartId: $blPartId, ')
          ..write('blColorId: $blColorId, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('elementId: $elementId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MissingPartsTable extends MissingParts
    with TableInfo<$MissingPartsTable, MissingPartEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MissingPartsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _copyIdMeta = const VerificationMeta('copyId');
  @override
  late final GeneratedColumn<String> copyId = GeneratedColumn<String>(
    'copy_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partNumMeta = const VerificationMeta(
    'partNum',
  );
  @override
  late final GeneratedColumn<String> partNum = GeneratedColumn<String>(
    'part_num',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorIdMeta = const VerificationMeta(
    'colorId',
  );
  @override
  late final GeneratedColumn<int> colorId = GeneratedColumn<int>(
    'color_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSpareMeta = const VerificationMeta(
    'isSpare',
  );
  @override
  late final GeneratedColumn<bool> isSpare = GeneratedColumn<bool>(
    'is_spare',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_spare" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deleted,
    copyId,
    partNum,
    colorId,
    isSpare,
    quantity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'missing_parts';
  @override
  VerificationContext validateIntegrity(
    Insertable<MissingPartEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('copy_id')) {
      context.handle(
        _copyIdMeta,
        copyId.isAcceptableOrUnknown(data['copy_id']!, _copyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_copyIdMeta);
    }
    if (data.containsKey('part_num')) {
      context.handle(
        _partNumMeta,
        partNum.isAcceptableOrUnknown(data['part_num']!, _partNumMeta),
      );
    } else if (isInserting) {
      context.missing(_partNumMeta);
    }
    if (data.containsKey('color_id')) {
      context.handle(
        _colorIdMeta,
        colorId.isAcceptableOrUnknown(data['color_id']!, _colorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_colorIdMeta);
    }
    if (data.containsKey('is_spare')) {
      context.handle(
        _isSpareMeta,
        isSpare.isAcceptableOrUnknown(data['is_spare']!, _isSpareMeta),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MissingPartEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MissingPartEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      copyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}copy_id'],
      )!,
      partNum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_num'],
      )!,
      colorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_id'],
      )!,
      isSpare: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_spare'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $MissingPartsTable createAlias(String alias) {
    return $MissingPartsTable(attachedDatabase, alias);
  }
}

class MissingPartEntry extends DataClass
    implements Insertable<MissingPartEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;
  final String copyId;
  final String partNum;
  final int colorId;
  final bool isSpare;
  final int quantity;
  const MissingPartEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.copyId,
    required this.partNum,
    required this.colorId,
    required this.isSpare,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['copy_id'] = Variable<String>(copyId);
    map['part_num'] = Variable<String>(partNum);
    map['color_id'] = Variable<int>(colorId);
    map['is_spare'] = Variable<bool>(isSpare);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  MissingPartsCompanion toCompanion(bool nullToAbsent) {
    return MissingPartsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      copyId: Value(copyId),
      partNum: Value(partNum),
      colorId: Value(colorId),
      isSpare: Value(isSpare),
      quantity: Value(quantity),
    );
  }

  factory MissingPartEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MissingPartEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      copyId: serializer.fromJson<String>(json['copyId']),
      partNum: serializer.fromJson<String>(json['partNum']),
      colorId: serializer.fromJson<int>(json['colorId']),
      isSpare: serializer.fromJson<bool>(json['isSpare']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'copyId': serializer.toJson<String>(copyId),
      'partNum': serializer.toJson<String>(partNum),
      'colorId': serializer.toJson<int>(colorId),
      'isSpare': serializer.toJson<bool>(isSpare),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  MissingPartEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    String? copyId,
    String? partNum,
    int? colorId,
    bool? isSpare,
    int? quantity,
  }) => MissingPartEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    copyId: copyId ?? this.copyId,
    partNum: partNum ?? this.partNum,
    colorId: colorId ?? this.colorId,
    isSpare: isSpare ?? this.isSpare,
    quantity: quantity ?? this.quantity,
  );
  MissingPartEntry copyWithCompanion(MissingPartsCompanion data) {
    return MissingPartEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      copyId: data.copyId.present ? data.copyId.value : this.copyId,
      partNum: data.partNum.present ? data.partNum.value : this.partNum,
      colorId: data.colorId.present ? data.colorId.value : this.colorId,
      isSpare: data.isSpare.present ? data.isSpare.value : this.isSpare,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MissingPartEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('copyId: $copyId, ')
          ..write('partNum: $partNum, ')
          ..write('colorId: $colorId, ')
          ..write('isSpare: $isSpare, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    deleted,
    copyId,
    partNum,
    colorId,
    isSpare,
    quantity,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MissingPartEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.copyId == this.copyId &&
          other.partNum == this.partNum &&
          other.colorId == this.colorId &&
          other.isSpare == this.isSpare &&
          other.quantity == this.quantity);
}

class MissingPartsCompanion extends UpdateCompanion<MissingPartEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<String> copyId;
  final Value<String> partNum;
  final Value<int> colorId;
  final Value<bool> isSpare;
  final Value<int> quantity;
  final Value<int> rowid;
  const MissingPartsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.copyId = const Value.absent(),
    this.partNum = const Value.absent(),
    this.colorId = const Value.absent(),
    this.isSpare = const Value.absent(),
    this.quantity = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MissingPartsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required String copyId,
    required String partNum,
    required int colorId,
    this.isSpare = const Value.absent(),
    required int quantity,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       copyId = Value(copyId),
       partNum = Value(partNum),
       colorId = Value(colorId),
       quantity = Value(quantity);
  static Insertable<MissingPartEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<String>? copyId,
    Expression<String>? partNum,
    Expression<int>? colorId,
    Expression<bool>? isSpare,
    Expression<int>? quantity,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (copyId != null) 'copy_id': copyId,
      if (partNum != null) 'part_num': partNum,
      if (colorId != null) 'color_id': colorId,
      if (isSpare != null) 'is_spare': isSpare,
      if (quantity != null) 'quantity': quantity,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MissingPartsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<String>? copyId,
    Value<String>? partNum,
    Value<int>? colorId,
    Value<bool>? isSpare,
    Value<int>? quantity,
    Value<int>? rowid,
  }) {
    return MissingPartsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      copyId: copyId ?? this.copyId,
      partNum: partNum ?? this.partNum,
      colorId: colorId ?? this.colorId,
      isSpare: isSpare ?? this.isSpare,
      quantity: quantity ?? this.quantity,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (copyId.present) {
      map['copy_id'] = Variable<String>(copyId.value);
    }
    if (partNum.present) {
      map['part_num'] = Variable<String>(partNum.value);
    }
    if (colorId.present) {
      map['color_id'] = Variable<int>(colorId.value);
    }
    if (isSpare.present) {
      map['is_spare'] = Variable<bool>(isSpare.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MissingPartsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('copyId: $copyId, ')
          ..write('partNum: $partNum, ')
          ..write('colorId: $colorId, ')
          ..write('isSpare: $isSpare, ')
          ..write('quantity: $quantity, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BrandsTable extends Brands with TableInfo<$BrandsTable, BrandEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrandsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deleted,
    name,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'brands';
  @override
  VerificationContext validateIntegrity(
    Insertable<BrandEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BrandEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BrandEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $BrandsTable createAlias(String alias) {
    return $BrandsTable(attachedDatabase, alias);
  }
}

class BrandEntry extends DataClass implements Insertable<BrandEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;
  final String name;
  final int sortOrder;
  const BrandEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.name,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  BrandsCompanion toCompanion(bool nullToAbsent) {
    return BrandsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      name: Value(name),
      sortOrder: Value(sortOrder),
    );
  }

  factory BrandEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BrandEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  BrandEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    String? name,
    int? sortOrder,
  }) => BrandEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  BrandEntry copyWithCompanion(BrandsCompanion data) {
    return BrandEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BrandEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, updatedAt, deleted, name, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrandEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder);
}

class BrandsCompanion extends UpdateCompanion<BrandEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const BrandsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BrandsCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required String name,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       name = Value(name);
  static Insertable<BrandEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BrandsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return BrandsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BrandsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BarcodesTable extends Barcodes
    with TableInfo<$BarcodesTable, BarcodeEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BarcodesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setNumberMeta = const VerificationMeta(
    'setNumber',
  );
  @override
  late final GeneratedColumn<String> setNumber = GeneratedColumn<String>(
    'set_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    deleted,
    code,
    setNumber,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'barcodes';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarcodeEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('set_number')) {
      context.handle(
        _setNumberMeta,
        setNumber.isAcceptableOrUnknown(data['set_number']!, _setNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_setNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarcodeEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarcodeEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      setNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_number'],
      )!,
    );
  }

  @override
  $BarcodesTable createAlias(String alias) {
    return $BarcodesTable(attachedDatabase, alias);
  }
}

class BarcodeEntry extends DataClass implements Insertable<BarcodeEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;
  final String code;
  final String setNumber;
  const BarcodeEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.code,
    required this.setNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['code'] = Variable<String>(code);
    map['set_number'] = Variable<String>(setNumber);
    return map;
  }

  BarcodesCompanion toCompanion(bool nullToAbsent) {
    return BarcodesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      code: Value(code),
      setNumber: Value(setNumber),
    );
  }

  factory BarcodeEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarcodeEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      code: serializer.fromJson<String>(json['code']),
      setNumber: serializer.fromJson<String>(json['setNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'code': serializer.toJson<String>(code),
      'setNumber': serializer.toJson<String>(setNumber),
    };
  }

  BarcodeEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    String? code,
    String? setNumber,
  }) => BarcodeEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    code: code ?? this.code,
    setNumber: setNumber ?? this.setNumber,
  );
  BarcodeEntry copyWithCompanion(BarcodesCompanion data) {
    return BarcodeEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      code: data.code.present ? data.code.value : this.code,
      setNumber: data.setNumber.present ? data.setNumber.value : this.setNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarcodeEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('code: $code, ')
          ..write('setNumber: $setNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, updatedAt, deleted, code, setNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarcodeEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.code == this.code &&
          other.setNumber == this.setNumber);
}

class BarcodesCompanion extends UpdateCompanion<BarcodeEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<String> code;
  final Value<String> setNumber;
  final Value<int> rowid;
  const BarcodesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.code = const Value.absent(),
    this.setNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BarcodesCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required String code,
    required String setNumber,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       code = Value(code),
       setNumber = Value(setNumber);
  static Insertable<BarcodeEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<String>? code,
    Expression<String>? setNumber,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (code != null) 'code': code,
      if (setNumber != null) 'set_number': setNumber,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BarcodesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<String>? code,
    Value<String>? setNumber,
    Value<int>? rowid,
  }) {
    return BarcodesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      code: code ?? this.code,
      setNumber: setNumber ?? this.setNumber,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (setNumber.present) {
      map['set_number'] = Variable<String>(setNumber.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BarcodesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('code: $code, ')
          ..write('setNumber: $setNumber, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MetaTable extends Meta with TableInfo<$MetaTable, MetaEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, updatedAt, deleted, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<MetaEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MetaEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MetaEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $MetaTable createAlias(String alias) {
    return $MetaTable(attachedDatabase, alias);
  }
}

class MetaEntry extends DataClass implements Insertable<MetaEntry> {
  final String id;
  final int updatedAt;
  final bool deleted;
  final String value;
  const MetaEntry({
    required this.id,
    required this.updatedAt,
    required this.deleted,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<bool>(deleted);
    map['value'] = Variable<String>(value);
    return map;
  }

  MetaCompanion toCompanion(bool nullToAbsent) {
    return MetaCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
      value: Value(value),
    );
  }

  factory MetaEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MetaEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<bool>(deleted),
      'value': serializer.toJson<String>(value),
    };
  }

  MetaEntry copyWith({
    String? id,
    int? updatedAt,
    bool? deleted,
    String? value,
  }) => MetaEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
    value: value ?? this.value,
  );
  MetaEntry copyWithCompanion(MetaCompanion data) {
    return MetaEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MetaEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, updatedAt, deleted, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MetaEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted &&
          other.value == this.value);
}

class MetaCompanion extends UpdateCompanion<MetaEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<bool> deleted;
  final Value<String> value;
  final Value<int> rowid;
  const MetaCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MetaCompanion.insert({
    required String id,
    required int updatedAt,
    this.deleted = const Value.absent(),
    required String value,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       value = Value(value);
  static Insertable<MetaEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<bool>? deleted,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MetaCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<bool>? deleted,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return MetaCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetaCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SetsTable sets = $SetsTable(this);
  late final $CopiesTable copies = $CopiesTable(this);
  late final $AttachmentsTable attachments = $AttachmentsTable(this);
  late final $PhotosTable photos = $PhotosTable(this);
  late final $SetPartsTable setParts = $SetPartsTable(this);
  late final $MissingPartsTable missingParts = $MissingPartsTable(this);
  late final $BrandsTable brands = $BrandsTable(this);
  late final $BarcodesTable barcodes = $BarcodesTable(this);
  late final $MetaTable meta = $MetaTable(this);
  late final Index idxCopiesSet = Index(
    'idx_copies_set',
    'CREATE INDEX idx_copies_set ON copies (set_id)',
  );
  late final Index idxAttachmentsSet = Index(
    'idx_attachments_set',
    'CREATE INDEX idx_attachments_set ON attachments (set_id)',
  );
  late final Index idxAttachmentsCopy = Index(
    'idx_attachments_copy',
    'CREATE INDEX idx_attachments_copy ON attachments (copy_id)',
  );
  late final Index idxPhotosCopy = Index(
    'idx_photos_copy',
    'CREATE INDEX idx_photos_copy ON photos (copy_id)',
  );
  late final Index idxSetPartsSet = Index(
    'idx_set_parts_set',
    'CREATE INDEX idx_set_parts_set ON set_parts (set_id)',
  );
  late final Index idxMissingPartsCopy = Index(
    'idx_missing_parts_copy',
    'CREATE INDEX idx_missing_parts_copy ON missing_parts (copy_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sets,
    copies,
    attachments,
    photos,
    setParts,
    missingParts,
    brands,
    barcodes,
    meta,
    idxCopiesSet,
    idxAttachmentsSet,
    idxAttachmentsCopy,
    idxPhotosCopy,
    idxSetPartsSet,
    idxMissingPartsCopy,
  ];
}

typedef $$SetsTableCreateCompanionBuilder = SetsCompanion Function({
  required String id,
  required int updatedAt,
  Value<bool> deleted,
  required int createdAt,
  Value<String> brand,
  Value<String> setNumber,
  Value<String> name,
  Value<String?> theme,
  Value<String?> subtheme,
  Value<int?> year,
  Value<int?> pieceCount,
  Value<int?> minifigCount,
  Value<String?> description,
  Value<String?> imagePath,
  Value<String> source,
  Value<String?> imageUrl,
  Value<bool> inventoryLoaded,
  Value<bool> bricksetChecked,
  Value<int> rowid,
});
typedef $$SetsTableUpdateCompanionBuilder = SetsCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<bool> deleted,
  Value<int> createdAt,
  Value<String> brand,
  Value<String> setNumber,
  Value<String> name,
  Value<String?> theme,
  Value<String?> subtheme,
  Value<int?> year,
  Value<int?> pieceCount,
  Value<int?> minifigCount,
  Value<String?> description,
  Value<String?> imagePath,
  Value<String> source,
  Value<String?> imageUrl,
  Value<bool> inventoryLoaded,
  Value<bool> bricksetChecked,
  Value<int> rowid,
});

class $$SetsTableFilterComposer extends Composer<_$AppDatabase, $SetsTable> {
  $$SetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtheme => $composableBuilder(
    column: $table.subtheme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pieceCount => $composableBuilder(
    column: $table.pieceCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minifigCount => $composableBuilder(
    column: $table.minifigCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inventoryLoaded => $composableBuilder(
    column: $table.inventoryLoaded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get bricksetChecked => $composableBuilder(
    column: $table.bricksetChecked,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SetsTableOrderingComposer extends Composer<_$AppDatabase, $SetsTable> {
  $$SetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtheme => $composableBuilder(
    column: $table.subtheme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pieceCount => $composableBuilder(
    column: $table.pieceCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minifigCount => $composableBuilder(
    column: $table.minifigCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inventoryLoaded => $composableBuilder(
    column: $table.inventoryLoaded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bricksetChecked => $composableBuilder(
    column: $table.bricksetChecked,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SetsTable> {
  $$SetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get setNumber =>
      $composableBuilder(column: $table.setNumber, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<String> get subtheme =>
      $composableBuilder(column: $table.subtheme, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get pieceCount => $composableBuilder(
    column: $table.pieceCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minifigCount => $composableBuilder(
    column: $table.minifigCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<bool> get inventoryLoaded => $composableBuilder(
    column: $table.inventoryLoaded,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get bricksetChecked => $composableBuilder(
    column: $table.bricksetChecked,
    builder: (column) => column,
  );
}

class $$SetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SetsTable,
          SetEntry,
          $$SetsTableFilterComposer,
          $$SetsTableOrderingComposer,
          $$SetsTableAnnotationComposer,
          $$SetsTableCreateCompanionBuilder,
          $$SetsTableUpdateCompanionBuilder,
          (SetEntry, BaseReferences<_$AppDatabase, $SetsTable, SetEntry>),
          SetEntry,
          PrefetchHooks Function()
        > {
  $$SetsTableTableManager(_$AppDatabase db, $SetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String> brand = const Value.absent(),
                Value<String> setNumber = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> theme = const Value.absent(),
                Value<String?> subtheme = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<int?> pieceCount = const Value.absent(),
                Value<int?> minifigCount = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<bool> inventoryLoaded = const Value.absent(),
                Value<bool> bricksetChecked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetsCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                createdAt: createdAt,
                brand: brand,
                setNumber: setNumber,
                name: name,
                theme: theme,
                subtheme: subtheme,
                year: year,
                pieceCount: pieceCount,
                minifigCount: minifigCount,
                description: description,
                imagePath: imagePath,
                source: source,
                imageUrl: imageUrl,
                inventoryLoaded: inventoryLoaded,
                bricksetChecked: bricksetChecked,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required int createdAt,
                Value<String> brand = const Value.absent(),
                Value<String> setNumber = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> theme = const Value.absent(),
                Value<String?> subtheme = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<int?> pieceCount = const Value.absent(),
                Value<int?> minifigCount = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<bool> inventoryLoaded = const Value.absent(),
                Value<bool> bricksetChecked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                createdAt: createdAt,
                brand: brand,
                setNumber: setNumber,
                name: name,
                theme: theme,
                subtheme: subtheme,
                year: year,
                pieceCount: pieceCount,
                minifigCount: minifigCount,
                description: description,
                imagePath: imagePath,
                source: source,
                imageUrl: imageUrl,
                inventoryLoaded: inventoryLoaded,
                bricksetChecked: bricksetChecked,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SetsTable, SetEntry>(table),
                  BaseReferences<_$AppDatabase, $SetsTable, SetEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SetsTable,
      SetEntry,
      $$SetsTableFilterComposer,
      $$SetsTableOrderingComposer,
      $$SetsTableAnnotationComposer,
      $$SetsTableCreateCompanionBuilder,
      $$SetsTableUpdateCompanionBuilder,
      (SetEntry, BaseReferences<_$AppDatabase, $SetsTable, SetEntry>),
      SetEntry,
      PrefetchHooks Function()
    >;
typedef $$CopiesTableCreateCompanionBuilder = CopiesCompanion Function({
  required String id,
  required int updatedAt,
  Value<bool> deleted,
  required int createdAt,
  required String setId,
  Value<String> status,
  Value<String?> origin,
  Value<String?> purchasePlace,
  Value<String?> purchaseDate,
  Value<int?> purchasePriceCents,
  Value<int?> estimatedValueCents,
  Value<String?> condition,
  Value<String?> boxState,
  Value<String?> instructionsState,
  Value<bool?> stickersApplied,
  Value<String?> extras,
  Value<String?> storageLocation,
  Value<String?> pcFolderPath,
  Value<String?> notes,
  Value<int> rowid,
});
typedef $$CopiesTableUpdateCompanionBuilder = CopiesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<bool> deleted,
  Value<int> createdAt,
  Value<String> setId,
  Value<String> status,
  Value<String?> origin,
  Value<String?> purchasePlace,
  Value<String?> purchaseDate,
  Value<int?> purchasePriceCents,
  Value<int?> estimatedValueCents,
  Value<String?> condition,
  Value<String?> boxState,
  Value<String?> instructionsState,
  Value<bool?> stickersApplied,
  Value<String?> extras,
  Value<String?> storageLocation,
  Value<String?> pcFolderPath,
  Value<String?> notes,
  Value<int> rowid,
});

class $$CopiesTableFilterComposer
    extends Composer<_$AppDatabase, $CopiesTable> {
  $$CopiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setId => $composableBuilder(
    column: $table.setId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purchasePlace => $composableBuilder(
    column: $table.purchasePlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get purchasePriceCents => $composableBuilder(
    column: $table.purchasePriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedValueCents => $composableBuilder(
    column: $table.estimatedValueCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get boxState => $composableBuilder(
    column: $table.boxState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructionsState => $composableBuilder(
    column: $table.instructionsState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get stickersApplied => $composableBuilder(
    column: $table.stickersApplied,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extras => $composableBuilder(
    column: $table.extras,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pcFolderPath => $composableBuilder(
    column: $table.pcFolderPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CopiesTableOrderingComposer
    extends Composer<_$AppDatabase, $CopiesTable> {
  $$CopiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setId => $composableBuilder(
    column: $table.setId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchasePlace => $composableBuilder(
    column: $table.purchasePlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get purchasePriceCents => $composableBuilder(
    column: $table.purchasePriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedValueCents => $composableBuilder(
    column: $table.estimatedValueCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get boxState => $composableBuilder(
    column: $table.boxState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructionsState => $composableBuilder(
    column: $table.instructionsState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get stickersApplied => $composableBuilder(
    column: $table.stickersApplied,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extras => $composableBuilder(
    column: $table.extras,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pcFolderPath => $composableBuilder(
    column: $table.pcFolderPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CopiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CopiesTable> {
  $$CopiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get setId =>
      $composableBuilder(column: $table.setId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<String> get purchasePlace => $composableBuilder(
    column: $table.purchasePlace,
    builder: (column) => column,
  );

  GeneratedColumn<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get purchasePriceCents => $composableBuilder(
    column: $table.purchasePriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedValueCents => $composableBuilder(
    column: $table.estimatedValueCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<String> get boxState =>
      $composableBuilder(column: $table.boxState, builder: (column) => column);

  GeneratedColumn<String> get instructionsState => $composableBuilder(
    column: $table.instructionsState,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get stickersApplied => $composableBuilder(
    column: $table.stickersApplied,
    builder: (column) => column,
  );

  GeneratedColumn<String> get extras =>
      $composableBuilder(column: $table.extras, builder: (column) => column);

  GeneratedColumn<String> get storageLocation => $composableBuilder(
    column: $table.storageLocation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pcFolderPath => $composableBuilder(
    column: $table.pcFolderPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$CopiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CopiesTable,
          CopyEntry,
          $$CopiesTableFilterComposer,
          $$CopiesTableOrderingComposer,
          $$CopiesTableAnnotationComposer,
          $$CopiesTableCreateCompanionBuilder,
          $$CopiesTableUpdateCompanionBuilder,
          (CopyEntry, BaseReferences<_$AppDatabase, $CopiesTable, CopyEntry>),
          CopyEntry,
          PrefetchHooks Function()
        > {
  $$CopiesTableTableManager(_$AppDatabase db, $CopiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CopiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CopiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CopiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String> setId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> origin = const Value.absent(),
                Value<String?> purchasePlace = const Value.absent(),
                Value<String?> purchaseDate = const Value.absent(),
                Value<int?> purchasePriceCents = const Value.absent(),
                Value<int?> estimatedValueCents = const Value.absent(),
                Value<String?> condition = const Value.absent(),
                Value<String?> boxState = const Value.absent(),
                Value<String?> instructionsState = const Value.absent(),
                Value<bool?> stickersApplied = const Value.absent(),
                Value<String?> extras = const Value.absent(),
                Value<String?> storageLocation = const Value.absent(),
                Value<String?> pcFolderPath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CopiesCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                createdAt: createdAt,
                setId: setId,
                status: status,
                origin: origin,
                purchasePlace: purchasePlace,
                purchaseDate: purchaseDate,
                purchasePriceCents: purchasePriceCents,
                estimatedValueCents: estimatedValueCents,
                condition: condition,
                boxState: boxState,
                instructionsState: instructionsState,
                stickersApplied: stickersApplied,
                extras: extras,
                storageLocation: storageLocation,
                pcFolderPath: pcFolderPath,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required int createdAt,
                required String setId,
                Value<String> status = const Value.absent(),
                Value<String?> origin = const Value.absent(),
                Value<String?> purchasePlace = const Value.absent(),
                Value<String?> purchaseDate = const Value.absent(),
                Value<int?> purchasePriceCents = const Value.absent(),
                Value<int?> estimatedValueCents = const Value.absent(),
                Value<String?> condition = const Value.absent(),
                Value<String?> boxState = const Value.absent(),
                Value<String?> instructionsState = const Value.absent(),
                Value<bool?> stickersApplied = const Value.absent(),
                Value<String?> extras = const Value.absent(),
                Value<String?> storageLocation = const Value.absent(),
                Value<String?> pcFolderPath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CopiesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                createdAt: createdAt,
                setId: setId,
                status: status,
                origin: origin,
                purchasePlace: purchasePlace,
                purchaseDate: purchaseDate,
                purchasePriceCents: purchasePriceCents,
                estimatedValueCents: estimatedValueCents,
                condition: condition,
                boxState: boxState,
                instructionsState: instructionsState,
                stickersApplied: stickersApplied,
                extras: extras,
                storageLocation: storageLocation,
                pcFolderPath: pcFolderPath,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CopiesTable, CopyEntry>(table),
                  BaseReferences<_$AppDatabase, $CopiesTable, CopyEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CopiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CopiesTable,
      CopyEntry,
      $$CopiesTableFilterComposer,
      $$CopiesTableOrderingComposer,
      $$CopiesTableAnnotationComposer,
      $$CopiesTableCreateCompanionBuilder,
      $$CopiesTableUpdateCompanionBuilder,
      (CopyEntry, BaseReferences<_$AppDatabase, $CopiesTable, CopyEntry>),
      CopyEntry,
      PrefetchHooks Function()
    >;
typedef $$AttachmentsTableCreateCompanionBuilder =
    AttachmentsCompanion Function({
      required String id,
      required int updatedAt,
      Value<bool> deleted,
      required int createdAt,
      Value<String?> setId,
      Value<String?> copyId,
      required String kind,
      Value<String> label,
      Value<String?> url,
      Value<String?> filePath,
      Value<int?> fileSize,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$AttachmentsTableUpdateCompanionBuilder =
    AttachmentsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<bool> deleted,
      Value<int> createdAt,
      Value<String?> setId,
      Value<String?> copyId,
      Value<String> kind,
      Value<String> label,
      Value<String?> url,
      Value<String?> filePath,
      Value<int?> fileSize,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$AttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setId => $composableBuilder(
    column: $table.setId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get copyId => $composableBuilder(
    column: $table.copyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setId => $composableBuilder(
    column: $table.setId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get copyId => $composableBuilder(
    column: $table.copyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fileSize => $composableBuilder(
    column: $table.fileSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get setId =>
      $composableBuilder(column: $table.setId, builder: (column) => column);

  GeneratedColumn<String> get copyId =>
      $composableBuilder(column: $table.copyId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get fileSize =>
      $composableBuilder(column: $table.fileSize, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$AttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttachmentsTable,
          AttachmentEntry,
          $$AttachmentsTableFilterComposer,
          $$AttachmentsTableOrderingComposer,
          $$AttachmentsTableAnnotationComposer,
          $$AttachmentsTableCreateCompanionBuilder,
          $$AttachmentsTableUpdateCompanionBuilder,
          (
            AttachmentEntry,
            BaseReferences<_$AppDatabase, $AttachmentsTable, AttachmentEntry>,
          ),
          AttachmentEntry,
          PrefetchHooks Function()
        > {
  $$AttachmentsTableTableManager(_$AppDatabase db, $AttachmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String?> setId = const Value.absent(),
                Value<String?> copyId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String?> url = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<int?> fileSize = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                createdAt: createdAt,
                setId: setId,
                copyId: copyId,
                kind: kind,
                label: label,
                url: url,
                filePath: filePath,
                fileSize: fileSize,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required int createdAt,
                Value<String?> setId = const Value.absent(),
                Value<String?> copyId = const Value.absent(),
                required String kind,
                Value<String> label = const Value.absent(),
                Value<String?> url = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<int?> fileSize = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                createdAt: createdAt,
                setId: setId,
                copyId: copyId,
                kind: kind,
                label: label,
                url: url,
                filePath: filePath,
                fileSize: fileSize,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttachmentsTable, AttachmentEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AttachmentsTable,
                    AttachmentEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttachmentsTable,
      AttachmentEntry,
      $$AttachmentsTableFilterComposer,
      $$AttachmentsTableOrderingComposer,
      $$AttachmentsTableAnnotationComposer,
      $$AttachmentsTableCreateCompanionBuilder,
      $$AttachmentsTableUpdateCompanionBuilder,
      (
        AttachmentEntry,
        BaseReferences<_$AppDatabase, $AttachmentsTable, AttachmentEntry>,
      ),
      AttachmentEntry,
      PrefetchHooks Function()
    >;
typedef $$PhotosTableCreateCompanionBuilder = PhotosCompanion Function({
  required String id,
  required int updatedAt,
  Value<bool> deleted,
  required int createdAt,
  required String copyId,
  required String filePath,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$PhotosTableUpdateCompanionBuilder = PhotosCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<bool> deleted,
  Value<int> createdAt,
  Value<String> copyId,
  Value<String> filePath,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$PhotosTableFilterComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get copyId => $composableBuilder(
    column: $table.copyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get copyId => $composableBuilder(
    column: $table.copyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get copyId =>
      $composableBuilder(column: $table.copyId, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$PhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhotosTable,
          PhotoEntry,
          $$PhotosTableFilterComposer,
          $$PhotosTableOrderingComposer,
          $$PhotosTableAnnotationComposer,
          $$PhotosTableCreateCompanionBuilder,
          $$PhotosTableUpdateCompanionBuilder,
          (PhotoEntry, BaseReferences<_$AppDatabase, $PhotosTable, PhotoEntry>),
          PhotoEntry,
          PrefetchHooks Function()
        > {
  $$PhotosTableTableManager(_$AppDatabase db, $PhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String> copyId = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                createdAt: createdAt,
                copyId: copyId,
                filePath: filePath,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required int createdAt,
                required String copyId,
                required String filePath,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhotosCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                createdAt: createdAt,
                copyId: copyId,
                filePath: filePath,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhotosTable, PhotoEntry>(table),
                  BaseReferences<_$AppDatabase, $PhotosTable, PhotoEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhotosTable,
      PhotoEntry,
      $$PhotosTableFilterComposer,
      $$PhotosTableOrderingComposer,
      $$PhotosTableAnnotationComposer,
      $$PhotosTableCreateCompanionBuilder,
      $$PhotosTableUpdateCompanionBuilder,
      (PhotoEntry, BaseReferences<_$AppDatabase, $PhotosTable, PhotoEntry>),
      PhotoEntry,
      PrefetchHooks Function()
    >;
typedef $$SetPartsTableCreateCompanionBuilder = SetPartsCompanion Function({
  required String id,
  required int updatedAt,
  Value<bool> deleted,
  required String setId,
  required String partNum,
  Value<String> partName,
  required int colorId,
  Value<String> colorName,
  Value<String?> colorRgb,
  required int quantity,
  Value<bool> isSpare,
  Value<String?> blPartId,
  Value<int?> blColorId,
  Value<String?> imageUrl,
  Value<String?> elementId,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$SetPartsTableUpdateCompanionBuilder = SetPartsCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<bool> deleted,
  Value<String> setId,
  Value<String> partNum,
  Value<String> partName,
  Value<int> colorId,
  Value<String> colorName,
  Value<String?> colorRgb,
  Value<int> quantity,
  Value<bool> isSpare,
  Value<String?> blPartId,
  Value<int?> blColorId,
  Value<String?> imageUrl,
  Value<String?> elementId,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$SetPartsTableFilterComposer
    extends Composer<_$AppDatabase, $SetPartsTable> {
  $$SetPartsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setId => $composableBuilder(
    column: $table.setId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partNum => $composableBuilder(
    column: $table.partNum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partName => $composableBuilder(
    column: $table.partName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorId => $composableBuilder(
    column: $table.colorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorName => $composableBuilder(
    column: $table.colorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorRgb => $composableBuilder(
    column: $table.colorRgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSpare => $composableBuilder(
    column: $table.isSpare,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blPartId => $composableBuilder(
    column: $table.blPartId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get blColorId => $composableBuilder(
    column: $table.blColorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get elementId => $composableBuilder(
    column: $table.elementId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SetPartsTableOrderingComposer
    extends Composer<_$AppDatabase, $SetPartsTable> {
  $$SetPartsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setId => $composableBuilder(
    column: $table.setId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partNum => $composableBuilder(
    column: $table.partNum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partName => $composableBuilder(
    column: $table.partName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorId => $composableBuilder(
    column: $table.colorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorName => $composableBuilder(
    column: $table.colorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorRgb => $composableBuilder(
    column: $table.colorRgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSpare => $composableBuilder(
    column: $table.isSpare,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blPartId => $composableBuilder(
    column: $table.blPartId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get blColorId => $composableBuilder(
    column: $table.blColorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get elementId => $composableBuilder(
    column: $table.elementId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SetPartsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SetPartsTable> {
  $$SetPartsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get setId =>
      $composableBuilder(column: $table.setId, builder: (column) => column);

  GeneratedColumn<String> get partNum =>
      $composableBuilder(column: $table.partNum, builder: (column) => column);

  GeneratedColumn<String> get partName =>
      $composableBuilder(column: $table.partName, builder: (column) => column);

  GeneratedColumn<int> get colorId =>
      $composableBuilder(column: $table.colorId, builder: (column) => column);

  GeneratedColumn<String> get colorName =>
      $composableBuilder(column: $table.colorName, builder: (column) => column);

  GeneratedColumn<String> get colorRgb =>
      $composableBuilder(column: $table.colorRgb, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<bool> get isSpare =>
      $composableBuilder(column: $table.isSpare, builder: (column) => column);

  GeneratedColumn<String> get blPartId =>
      $composableBuilder(column: $table.blPartId, builder: (column) => column);

  GeneratedColumn<int> get blColorId =>
      $composableBuilder(column: $table.blColorId, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get elementId =>
      $composableBuilder(column: $table.elementId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$SetPartsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SetPartsTable,
          SetPartEntry,
          $$SetPartsTableFilterComposer,
          $$SetPartsTableOrderingComposer,
          $$SetPartsTableAnnotationComposer,
          $$SetPartsTableCreateCompanionBuilder,
          $$SetPartsTableUpdateCompanionBuilder,
          (
            SetPartEntry,
            BaseReferences<_$AppDatabase, $SetPartsTable, SetPartEntry>,
          ),
          SetPartEntry,
          PrefetchHooks Function()
        > {
  $$SetPartsTableTableManager(_$AppDatabase db, $SetPartsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SetPartsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SetPartsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SetPartsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> setId = const Value.absent(),
                Value<String> partNum = const Value.absent(),
                Value<String> partName = const Value.absent(),
                Value<int> colorId = const Value.absent(),
                Value<String> colorName = const Value.absent(),
                Value<String?> colorRgb = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<bool> isSpare = const Value.absent(),
                Value<String?> blPartId = const Value.absent(),
                Value<int?> blColorId = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> elementId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetPartsCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                setId: setId,
                partNum: partNum,
                partName: partName,
                colorId: colorId,
                colorName: colorName,
                colorRgb: colorRgb,
                quantity: quantity,
                isSpare: isSpare,
                blPartId: blPartId,
                blColorId: blColorId,
                imageUrl: imageUrl,
                elementId: elementId,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required String setId,
                required String partNum,
                Value<String> partName = const Value.absent(),
                required int colorId,
                Value<String> colorName = const Value.absent(),
                Value<String?> colorRgb = const Value.absent(),
                required int quantity,
                Value<bool> isSpare = const Value.absent(),
                Value<String?> blPartId = const Value.absent(),
                Value<int?> blColorId = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> elementId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SetPartsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                setId: setId,
                partNum: partNum,
                partName: partName,
                colorId: colorId,
                colorName: colorName,
                colorRgb: colorRgb,
                quantity: quantity,
                isSpare: isSpare,
                blPartId: blPartId,
                blColorId: blColorId,
                imageUrl: imageUrl,
                elementId: elementId,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SetPartsTable, SetPartEntry>(table),
                  BaseReferences<_$AppDatabase, $SetPartsTable, SetPartEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SetPartsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SetPartsTable,
      SetPartEntry,
      $$SetPartsTableFilterComposer,
      $$SetPartsTableOrderingComposer,
      $$SetPartsTableAnnotationComposer,
      $$SetPartsTableCreateCompanionBuilder,
      $$SetPartsTableUpdateCompanionBuilder,
      (
        SetPartEntry,
        BaseReferences<_$AppDatabase, $SetPartsTable, SetPartEntry>,
      ),
      SetPartEntry,
      PrefetchHooks Function()
    >;
typedef $$MissingPartsTableCreateCompanionBuilder =
    MissingPartsCompanion Function({
      required String id,
      required int updatedAt,
      Value<bool> deleted,
      required String copyId,
      required String partNum,
      required int colorId,
      Value<bool> isSpare,
      required int quantity,
      Value<int> rowid,
    });
typedef $$MissingPartsTableUpdateCompanionBuilder =
    MissingPartsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<bool> deleted,
      Value<String> copyId,
      Value<String> partNum,
      Value<int> colorId,
      Value<bool> isSpare,
      Value<int> quantity,
      Value<int> rowid,
    });

class $$MissingPartsTableFilterComposer
    extends Composer<_$AppDatabase, $MissingPartsTable> {
  $$MissingPartsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get copyId => $composableBuilder(
    column: $table.copyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partNum => $composableBuilder(
    column: $table.partNum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorId => $composableBuilder(
    column: $table.colorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSpare => $composableBuilder(
    column: $table.isSpare,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MissingPartsTableOrderingComposer
    extends Composer<_$AppDatabase, $MissingPartsTable> {
  $$MissingPartsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get copyId => $composableBuilder(
    column: $table.copyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partNum => $composableBuilder(
    column: $table.partNum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorId => $composableBuilder(
    column: $table.colorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSpare => $composableBuilder(
    column: $table.isSpare,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MissingPartsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MissingPartsTable> {
  $$MissingPartsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get copyId =>
      $composableBuilder(column: $table.copyId, builder: (column) => column);

  GeneratedColumn<String> get partNum =>
      $composableBuilder(column: $table.partNum, builder: (column) => column);

  GeneratedColumn<int> get colorId =>
      $composableBuilder(column: $table.colorId, builder: (column) => column);

  GeneratedColumn<bool> get isSpare =>
      $composableBuilder(column: $table.isSpare, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);
}

class $$MissingPartsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MissingPartsTable,
          MissingPartEntry,
          $$MissingPartsTableFilterComposer,
          $$MissingPartsTableOrderingComposer,
          $$MissingPartsTableAnnotationComposer,
          $$MissingPartsTableCreateCompanionBuilder,
          $$MissingPartsTableUpdateCompanionBuilder,
          (
            MissingPartEntry,
            BaseReferences<_$AppDatabase, $MissingPartsTable, MissingPartEntry>,
          ),
          MissingPartEntry,
          PrefetchHooks Function()
        > {
  $$MissingPartsTableTableManager(_$AppDatabase db, $MissingPartsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MissingPartsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MissingPartsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MissingPartsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> copyId = const Value.absent(),
                Value<String> partNum = const Value.absent(),
                Value<int> colorId = const Value.absent(),
                Value<bool> isSpare = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MissingPartsCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                copyId: copyId,
                partNum: partNum,
                colorId: colorId,
                isSpare: isSpare,
                quantity: quantity,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required String copyId,
                required String partNum,
                required int colorId,
                Value<bool> isSpare = const Value.absent(),
                required int quantity,
                Value<int> rowid = const Value.absent(),
              }) => MissingPartsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                copyId: copyId,
                partNum: partNum,
                colorId: colorId,
                isSpare: isSpare,
                quantity: quantity,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MissingPartsTable, MissingPartEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MissingPartsTable,
                    MissingPartEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MissingPartsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MissingPartsTable,
      MissingPartEntry,
      $$MissingPartsTableFilterComposer,
      $$MissingPartsTableOrderingComposer,
      $$MissingPartsTableAnnotationComposer,
      $$MissingPartsTableCreateCompanionBuilder,
      $$MissingPartsTableUpdateCompanionBuilder,
      (
        MissingPartEntry,
        BaseReferences<_$AppDatabase, $MissingPartsTable, MissingPartEntry>,
      ),
      MissingPartEntry,
      PrefetchHooks Function()
    >;
typedef $$BrandsTableCreateCompanionBuilder = BrandsCompanion Function({
  required String id,
  required int updatedAt,
  Value<bool> deleted,
  required String name,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$BrandsTableUpdateCompanionBuilder = BrandsCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<bool> deleted,
  Value<String> name,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$BrandsTableFilterComposer
    extends Composer<_$AppDatabase, $BrandsTable> {
  $$BrandsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BrandsTableOrderingComposer
    extends Composer<_$AppDatabase, $BrandsTable> {
  $$BrandsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BrandsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BrandsTable> {
  $$BrandsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$BrandsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BrandsTable,
          BrandEntry,
          $$BrandsTableFilterComposer,
          $$BrandsTableOrderingComposer,
          $$BrandsTableAnnotationComposer,
          $$BrandsTableCreateCompanionBuilder,
          $$BrandsTableUpdateCompanionBuilder,
          (BrandEntry, BaseReferences<_$AppDatabase, $BrandsTable, BrandEntry>),
          BrandEntry,
          PrefetchHooks Function()
        > {
  $$BrandsTableTableManager(_$AppDatabase db, $BrandsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BrandsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BrandsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BrandsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BrandsCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required String name,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BrandsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BrandsTable, BrandEntry>(table),
                  BaseReferences<_$AppDatabase, $BrandsTable, BrandEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BrandsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BrandsTable,
      BrandEntry,
      $$BrandsTableFilterComposer,
      $$BrandsTableOrderingComposer,
      $$BrandsTableAnnotationComposer,
      $$BrandsTableCreateCompanionBuilder,
      $$BrandsTableUpdateCompanionBuilder,
      (BrandEntry, BaseReferences<_$AppDatabase, $BrandsTable, BrandEntry>),
      BrandEntry,
      PrefetchHooks Function()
    >;
typedef $$BarcodesTableCreateCompanionBuilder = BarcodesCompanion Function({
  required String id,
  required int updatedAt,
  Value<bool> deleted,
  required String code,
  required String setNumber,
  Value<int> rowid,
});
typedef $$BarcodesTableUpdateCompanionBuilder = BarcodesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<bool> deleted,
  Value<String> code,
  Value<String> setNumber,
  Value<int> rowid,
});

class $$BarcodesTableFilterComposer
    extends Composer<_$AppDatabase, $BarcodesTable> {
  $$BarcodesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BarcodesTableOrderingComposer
    extends Composer<_$AppDatabase, $BarcodesTable> {
  $$BarcodesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setNumber => $composableBuilder(
    column: $table.setNumber,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BarcodesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BarcodesTable> {
  $$BarcodesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get setNumber =>
      $composableBuilder(column: $table.setNumber, builder: (column) => column);
}

class $$BarcodesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BarcodesTable,
          BarcodeEntry,
          $$BarcodesTableFilterComposer,
          $$BarcodesTableOrderingComposer,
          $$BarcodesTableAnnotationComposer,
          $$BarcodesTableCreateCompanionBuilder,
          $$BarcodesTableUpdateCompanionBuilder,
          (
            BarcodeEntry,
            BaseReferences<_$AppDatabase, $BarcodesTable, BarcodeEntry>,
          ),
          BarcodeEntry,
          PrefetchHooks Function()
        > {
  $$BarcodesTableTableManager(_$AppDatabase db, $BarcodesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BarcodesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BarcodesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BarcodesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> setNumber = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BarcodesCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                code: code,
                setNumber: setNumber,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required String code,
                required String setNumber,
                Value<int> rowid = const Value.absent(),
              }) => BarcodesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                code: code,
                setNumber: setNumber,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BarcodesTable, BarcodeEntry>(table),
                  BaseReferences<_$AppDatabase, $BarcodesTable, BarcodeEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BarcodesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BarcodesTable,
      BarcodeEntry,
      $$BarcodesTableFilterComposer,
      $$BarcodesTableOrderingComposer,
      $$BarcodesTableAnnotationComposer,
      $$BarcodesTableCreateCompanionBuilder,
      $$BarcodesTableUpdateCompanionBuilder,
      (
        BarcodeEntry,
        BaseReferences<_$AppDatabase, $BarcodesTable, BarcodeEntry>,
      ),
      BarcodeEntry,
      PrefetchHooks Function()
    >;
typedef $$MetaTableCreateCompanionBuilder = MetaCompanion Function({
  required String id,
  required int updatedAt,
  Value<bool> deleted,
  required String value,
  Value<int> rowid,
});
typedef $$MetaTableUpdateCompanionBuilder = MetaCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<bool> deleted,
  Value<String> value,
  Value<int> rowid,
});

class $$MetaTableFilterComposer extends Composer<_$AppDatabase, $MetaTable> {
  $$MetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MetaTableOrderingComposer extends Composer<_$AppDatabase, $MetaTable> {
  $$MetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $MetaTable> {
  $$MetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$MetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MetaTable,
          MetaEntry,
          $$MetaTableFilterComposer,
          $$MetaTableOrderingComposer,
          $$MetaTableAnnotationComposer,
          $$MetaTableCreateCompanionBuilder,
          $$MetaTableUpdateCompanionBuilder,
          (MetaEntry, BaseReferences<_$AppDatabase, $MetaTable, MetaEntry>),
          MetaEntry,
          PrefetchHooks Function()
        > {
  $$MetaTableTableManager(_$AppDatabase db, $MetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MetaCompanion(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                value: value,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                Value<bool> deleted = const Value.absent(),
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => MetaCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                deleted: deleted,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MetaTable, MetaEntry>(table),
                  BaseReferences<_$AppDatabase, $MetaTable, MetaEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MetaTable,
      MetaEntry,
      $$MetaTableFilterComposer,
      $$MetaTableOrderingComposer,
      $$MetaTableAnnotationComposer,
      $$MetaTableCreateCompanionBuilder,
      $$MetaTableUpdateCompanionBuilder,
      (MetaEntry, BaseReferences<_$AppDatabase, $MetaTable, MetaEntry>),
      MetaEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SetsTableTableManager get sets => $$SetsTableTableManager(_db, _db.sets);
  $$CopiesTableTableManager get copies =>
      $$CopiesTableTableManager(_db, _db.copies);
  $$AttachmentsTableTableManager get attachments =>
      $$AttachmentsTableTableManager(_db, _db.attachments);
  $$PhotosTableTableManager get photos =>
      $$PhotosTableTableManager(_db, _db.photos);
  $$SetPartsTableTableManager get setParts =>
      $$SetPartsTableTableManager(_db, _db.setParts);
  $$MissingPartsTableTableManager get missingParts =>
      $$MissingPartsTableTableManager(_db, _db.missingParts);
  $$BrandsTableTableManager get brands =>
      $$BrandsTableTableManager(_db, _db.brands);
  $$BarcodesTableTableManager get barcodes =>
      $$BarcodesTableTableManager(_db, _db.barcodes);
  $$MetaTableTableManager get meta => $$MetaTableTableManager(_db, _db.meta);
}
