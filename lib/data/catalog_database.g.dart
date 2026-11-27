// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_database.dart';

// ignore_for_file: type=lint
class $CatalogSetsTable extends CatalogSets
    with TableInfo<$CatalogSetsTable, CatalogSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _setNumMeta = const VerificationMeta('setNum');
  @override
  late final GeneratedColumn<String> setNum = GeneratedColumn<String>(
    'set_num',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _nameSearchMeta = const VerificationMeta(
    'nameSearch',
  );
  @override
  late final GeneratedColumn<String> nameSearch = GeneratedColumn<String>(
    'name_search',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _themeIdMeta = const VerificationMeta(
    'themeId',
  );
  @override
  late final GeneratedColumn<int> themeId = GeneratedColumn<int>(
    'theme_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numPartsMeta = const VerificationMeta(
    'numParts',
  );
  @override
  late final GeneratedColumn<int> numParts = GeneratedColumn<int>(
    'num_parts',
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
  static const VerificationMeta _imgUrlMeta = const VerificationMeta('imgUrl');
  @override
  late final GeneratedColumn<String> imgUrl = GeneratedColumn<String>(
    'img_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    setNum,
    name,
    nameSearch,
    year,
    themeId,
    numParts,
    minifigCount,
    imgUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogSet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('set_num')) {
      context.handle(
        _setNumMeta,
        setNum.isAcceptableOrUnknown(data['set_num']!, _setNumMeta),
      );
    } else if (isInserting) {
      context.missing(_setNumMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('name_search')) {
      context.handle(
        _nameSearchMeta,
        nameSearch.isAcceptableOrUnknown(data['name_search']!, _nameSearchMeta),
      );
    } else if (isInserting) {
      context.missing(_nameSearchMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('theme_id')) {
      context.handle(
        _themeIdMeta,
        themeId.isAcceptableOrUnknown(data['theme_id']!, _themeIdMeta),
      );
    }
    if (data.containsKey('num_parts')) {
      context.handle(
        _numPartsMeta,
        numParts.isAcceptableOrUnknown(data['num_parts']!, _numPartsMeta),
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
    if (data.containsKey('img_url')) {
      context.handle(
        _imgUrlMeta,
        imgUrl.isAcceptableOrUnknown(data['img_url']!, _imgUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {setNum};
  @override
  CatalogSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogSet(
      setNum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set_num'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nameSearch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_search'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      themeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}theme_id'],
      ),
      numParts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}num_parts'],
      ),
      minifigCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minifig_count'],
      ),
      imgUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}img_url'],
      ),
    );
  }

  @override
  $CatalogSetsTable createAlias(String alias) {
    return $CatalogSetsTable(attachedDatabase, alias);
  }
}

class CatalogSet extends DataClass implements Insertable<CatalogSet> {
  final String setNum;
  final String name;

  /// Nom en minuscules, sans accents, pour la recherche.
  final String nameSearch;
  final int? year;
  final int? themeId;
  final int? numParts;
  final int? minifigCount;
  final String? imgUrl;
  const CatalogSet({
    required this.setNum,
    required this.name,
    required this.nameSearch,
    this.year,
    this.themeId,
    this.numParts,
    this.minifigCount,
    this.imgUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['set_num'] = Variable<String>(setNum);
    map['name'] = Variable<String>(name);
    map['name_search'] = Variable<String>(nameSearch);
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || themeId != null) {
      map['theme_id'] = Variable<int>(themeId);
    }
    if (!nullToAbsent || numParts != null) {
      map['num_parts'] = Variable<int>(numParts);
    }
    if (!nullToAbsent || minifigCount != null) {
      map['minifig_count'] = Variable<int>(minifigCount);
    }
    if (!nullToAbsent || imgUrl != null) {
      map['img_url'] = Variable<String>(imgUrl);
    }
    return map;
  }

  CatalogSetsCompanion toCompanion(bool nullToAbsent) {
    return CatalogSetsCompanion(
      setNum: Value(setNum),
      name: Value(name),
      nameSearch: Value(nameSearch),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      themeId: themeId == null && nullToAbsent
          ? const Value.absent()
          : Value(themeId),
      numParts: numParts == null && nullToAbsent
          ? const Value.absent()
          : Value(numParts),
      minifigCount: minifigCount == null && nullToAbsent
          ? const Value.absent()
          : Value(minifigCount),
      imgUrl: imgUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imgUrl),
    );
  }

  factory CatalogSet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogSet(
      setNum: serializer.fromJson<String>(json['setNum']),
      name: serializer.fromJson<String>(json['name']),
      nameSearch: serializer.fromJson<String>(json['nameSearch']),
      year: serializer.fromJson<int?>(json['year']),
      themeId: serializer.fromJson<int?>(json['themeId']),
      numParts: serializer.fromJson<int?>(json['numParts']),
      minifigCount: serializer.fromJson<int?>(json['minifigCount']),
      imgUrl: serializer.fromJson<String?>(json['imgUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'setNum': serializer.toJson<String>(setNum),
      'name': serializer.toJson<String>(name),
      'nameSearch': serializer.toJson<String>(nameSearch),
      'year': serializer.toJson<int?>(year),
      'themeId': serializer.toJson<int?>(themeId),
      'numParts': serializer.toJson<int?>(numParts),
      'minifigCount': serializer.toJson<int?>(minifigCount),
      'imgUrl': serializer.toJson<String?>(imgUrl),
    };
  }

  CatalogSet copyWith({
    String? setNum,
    String? name,
    String? nameSearch,
    Value<int?> year = const Value.absent(),
    Value<int?> themeId = const Value.absent(),
    Value<int?> numParts = const Value.absent(),
    Value<int?> minifigCount = const Value.absent(),
    Value<String?> imgUrl = const Value.absent(),
  }) => CatalogSet(
    setNum: setNum ?? this.setNum,
    name: name ?? this.name,
    nameSearch: nameSearch ?? this.nameSearch,
    year: year.present ? year.value : this.year,
    themeId: themeId.present ? themeId.value : this.themeId,
    numParts: numParts.present ? numParts.value : this.numParts,
    minifigCount: minifigCount.present ? minifigCount.value : this.minifigCount,
    imgUrl: imgUrl.present ? imgUrl.value : this.imgUrl,
  );
  CatalogSet copyWithCompanion(CatalogSetsCompanion data) {
    return CatalogSet(
      setNum: data.setNum.present ? data.setNum.value : this.setNum,
      name: data.name.present ? data.name.value : this.name,
      nameSearch: data.nameSearch.present
          ? data.nameSearch.value
          : this.nameSearch,
      year: data.year.present ? data.year.value : this.year,
      themeId: data.themeId.present ? data.themeId.value : this.themeId,
      numParts: data.numParts.present ? data.numParts.value : this.numParts,
      minifigCount: data.minifigCount.present
          ? data.minifigCount.value
          : this.minifigCount,
      imgUrl: data.imgUrl.present ? data.imgUrl.value : this.imgUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogSet(')
          ..write('setNum: $setNum, ')
          ..write('name: $name, ')
          ..write('nameSearch: $nameSearch, ')
          ..write('year: $year, ')
          ..write('themeId: $themeId, ')
          ..write('numParts: $numParts, ')
          ..write('minifigCount: $minifigCount, ')
          ..write('imgUrl: $imgUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    setNum,
    name,
    nameSearch,
    year,
    themeId,
    numParts,
    minifigCount,
    imgUrl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogSet &&
          other.setNum == this.setNum &&
          other.name == this.name &&
          other.nameSearch == this.nameSearch &&
          other.year == this.year &&
          other.themeId == this.themeId &&
          other.numParts == this.numParts &&
          other.minifigCount == this.minifigCount &&
          other.imgUrl == this.imgUrl);
}

class CatalogSetsCompanion extends UpdateCompanion<CatalogSet> {
  final Value<String> setNum;
  final Value<String> name;
  final Value<String> nameSearch;
  final Value<int?> year;
  final Value<int?> themeId;
  final Value<int?> numParts;
  final Value<int?> minifigCount;
  final Value<String?> imgUrl;
  final Value<int> rowid;
  const CatalogSetsCompanion({
    this.setNum = const Value.absent(),
    this.name = const Value.absent(),
    this.nameSearch = const Value.absent(),
    this.year = const Value.absent(),
    this.themeId = const Value.absent(),
    this.numParts = const Value.absent(),
    this.minifigCount = const Value.absent(),
    this.imgUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogSetsCompanion.insert({
    required String setNum,
    required String name,
    required String nameSearch,
    this.year = const Value.absent(),
    this.themeId = const Value.absent(),
    this.numParts = const Value.absent(),
    this.minifigCount = const Value.absent(),
    this.imgUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : setNum = Value(setNum),
       name = Value(name),
       nameSearch = Value(nameSearch);
  static Insertable<CatalogSet> custom({
    Expression<String>? setNum,
    Expression<String>? name,
    Expression<String>? nameSearch,
    Expression<int>? year,
    Expression<int>? themeId,
    Expression<int>? numParts,
    Expression<int>? minifigCount,
    Expression<String>? imgUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (setNum != null) 'set_num': setNum,
      if (name != null) 'name': name,
      if (nameSearch != null) 'name_search': nameSearch,
      if (year != null) 'year': year,
      if (themeId != null) 'theme_id': themeId,
      if (numParts != null) 'num_parts': numParts,
      if (minifigCount != null) 'minifig_count': minifigCount,
      if (imgUrl != null) 'img_url': imgUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatalogSetsCompanion copyWith({
    Value<String>? setNum,
    Value<String>? name,
    Value<String>? nameSearch,
    Value<int?>? year,
    Value<int?>? themeId,
    Value<int?>? numParts,
    Value<int?>? minifigCount,
    Value<String?>? imgUrl,
    Value<int>? rowid,
  }) {
    return CatalogSetsCompanion(
      setNum: setNum ?? this.setNum,
      name: name ?? this.name,
      nameSearch: nameSearch ?? this.nameSearch,
      year: year ?? this.year,
      themeId: themeId ?? this.themeId,
      numParts: numParts ?? this.numParts,
      minifigCount: minifigCount ?? this.minifigCount,
      imgUrl: imgUrl ?? this.imgUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (setNum.present) {
      map['set_num'] = Variable<String>(setNum.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameSearch.present) {
      map['name_search'] = Variable<String>(nameSearch.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (themeId.present) {
      map['theme_id'] = Variable<int>(themeId.value);
    }
    if (numParts.present) {
      map['num_parts'] = Variable<int>(numParts.value);
    }
    if (minifigCount.present) {
      map['minifig_count'] = Variable<int>(minifigCount.value);
    }
    if (imgUrl.present) {
      map['img_url'] = Variable<String>(imgUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogSetsCompanion(')
          ..write('setNum: $setNum, ')
          ..write('name: $name, ')
          ..write('nameSearch: $nameSearch, ')
          ..write('year: $year, ')
          ..write('themeId: $themeId, ')
          ..write('numParts: $numParts, ')
          ..write('minifigCount: $minifigCount, ')
          ..write('imgUrl: $imgUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatalogThemesTable extends CatalogThemes
    with TableInfo<$CatalogThemesTable, CatalogTheme> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogThemesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, parentId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_themes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogTheme> instance, {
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
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatalogTheme map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogTheme(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_id'],
      ),
    );
  }

  @override
  $CatalogThemesTable createAlias(String alias) {
    return $CatalogThemesTable(attachedDatabase, alias);
  }
}

class CatalogTheme extends DataClass implements Insertable<CatalogTheme> {
  final int id;
  final String name;
  final int? parentId;
  const CatalogTheme({required this.id, required this.name, this.parentId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<int>(parentId);
    }
    return map;
  }

  CatalogThemesCompanion toCompanion(bool nullToAbsent) {
    return CatalogThemesCompanion(
      id: Value(id),
      name: Value(name),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
    );
  }

  factory CatalogTheme.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogTheme(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      parentId: serializer.fromJson<int?>(json['parentId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'parentId': serializer.toJson<int?>(parentId),
    };
  }

  CatalogTheme copyWith({
    int? id,
    String? name,
    Value<int?> parentId = const Value.absent(),
  }) => CatalogTheme(
    id: id ?? this.id,
    name: name ?? this.name,
    parentId: parentId.present ? parentId.value : this.parentId,
  );
  CatalogTheme copyWithCompanion(CatalogThemesCompanion data) {
    return CatalogTheme(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogTheme(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, parentId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogTheme &&
          other.id == this.id &&
          other.name == this.name &&
          other.parentId == this.parentId);
}

class CatalogThemesCompanion extends UpdateCompanion<CatalogTheme> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> parentId;
  const CatalogThemesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.parentId = const Value.absent(),
  });
  CatalogThemesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.parentId = const Value.absent(),
  }) : name = Value(name);
  static Insertable<CatalogTheme> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? parentId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (parentId != null) 'parent_id': parentId,
    });
  }

  CatalogThemesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? parentId,
  }) {
    return CatalogThemesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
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
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogThemesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId')
          ..write(')'))
        .toString();
  }
}

class $CatalogInfoTable extends CatalogInfo
    with TableInfo<$CatalogInfoTable, CatalogInfoEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogInfoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_info';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogInfoEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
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
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  CatalogInfoEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogInfoEntry(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $CatalogInfoTable createAlias(String alias) {
    return $CatalogInfoTable(attachedDatabase, alias);
  }
}

class CatalogInfoEntry extends DataClass
    implements Insertable<CatalogInfoEntry> {
  final String key;
  final String value;
  const CatalogInfoEntry({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  CatalogInfoCompanion toCompanion(bool nullToAbsent) {
    return CatalogInfoCompanion(key: Value(key), value: Value(value));
  }

  factory CatalogInfoEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogInfoEntry(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  CatalogInfoEntry copyWith({String? key, String? value}) =>
      CatalogInfoEntry(key: key ?? this.key, value: value ?? this.value);
  CatalogInfoEntry copyWithCompanion(CatalogInfoCompanion data) {
    return CatalogInfoEntry(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogInfoEntry(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogInfoEntry &&
          other.key == this.key &&
          other.value == this.value);
}

class CatalogInfoCompanion extends UpdateCompanion<CatalogInfoEntry> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const CatalogInfoCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogInfoCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<CatalogInfoEntry> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatalogInfoCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return CatalogInfoCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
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
    return (StringBuffer('CatalogInfoCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$CatalogDatabase extends GeneratedDatabase {
  _$CatalogDatabase(QueryExecutor e) : super(e);
  $CatalogDatabaseManager get managers => $CatalogDatabaseManager(this);
  late final $CatalogSetsTable catalogSets = $CatalogSetsTable(this);
  late final $CatalogThemesTable catalogThemes = $CatalogThemesTable(this);
  late final $CatalogInfoTable catalogInfo = $CatalogInfoTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    catalogSets,
    catalogThemes,
    catalogInfo,
  ];
}

typedef $$CatalogSetsTableCreateCompanionBuilder =
    CatalogSetsCompanion Function({
      required String setNum,
      required String name,
      required String nameSearch,
      Value<int?> year,
      Value<int?> themeId,
      Value<int?> numParts,
      Value<int?> minifigCount,
      Value<String?> imgUrl,
      Value<int> rowid,
    });
typedef $$CatalogSetsTableUpdateCompanionBuilder =
    CatalogSetsCompanion Function({
      Value<String> setNum,
      Value<String> name,
      Value<String> nameSearch,
      Value<int?> year,
      Value<int?> themeId,
      Value<int?> numParts,
      Value<int?> minifigCount,
      Value<String?> imgUrl,
      Value<int> rowid,
    });

class $$CatalogSetsTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogSetsTable> {
  $$CatalogSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get setNum => $composableBuilder(
    column: $table.setNum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameSearch => $composableBuilder(
    column: $table.nameSearch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get themeId => $composableBuilder(
    column: $table.themeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numParts => $composableBuilder(
    column: $table.numParts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minifigCount => $composableBuilder(
    column: $table.minifigCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imgUrl => $composableBuilder(
    column: $table.imgUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatalogSetsTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogSetsTable> {
  $$CatalogSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get setNum => $composableBuilder(
    column: $table.setNum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameSearch => $composableBuilder(
    column: $table.nameSearch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get themeId => $composableBuilder(
    column: $table.themeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numParts => $composableBuilder(
    column: $table.numParts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minifigCount => $composableBuilder(
    column: $table.minifigCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imgUrl => $composableBuilder(
    column: $table.imgUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogSetsTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogSetsTable> {
  $$CatalogSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get setNum =>
      $composableBuilder(column: $table.setNum, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nameSearch => $composableBuilder(
    column: $table.nameSearch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get themeId =>
      $composableBuilder(column: $table.themeId, builder: (column) => column);

  GeneratedColumn<int> get numParts =>
      $composableBuilder(column: $table.numParts, builder: (column) => column);

  GeneratedColumn<int> get minifigCount => $composableBuilder(
    column: $table.minifigCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imgUrl =>
      $composableBuilder(column: $table.imgUrl, builder: (column) => column);
}

class $$CatalogSetsTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogSetsTable,
          CatalogSet,
          $$CatalogSetsTableFilterComposer,
          $$CatalogSetsTableOrderingComposer,
          $$CatalogSetsTableAnnotationComposer,
          $$CatalogSetsTableCreateCompanionBuilder,
          $$CatalogSetsTableUpdateCompanionBuilder,
          (
            CatalogSet,
            BaseReferences<_$CatalogDatabase, $CatalogSetsTable, CatalogSet>,
          ),
          CatalogSet,
          PrefetchHooks Function()
        > {
  $$CatalogSetsTableTableManager(_$CatalogDatabase db, $CatalogSetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogSetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> setNum = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> nameSearch = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<int?> themeId = const Value.absent(),
                Value<int?> numParts = const Value.absent(),
                Value<int?> minifigCount = const Value.absent(),
                Value<String?> imgUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogSetsCompanion(
                setNum: setNum,
                name: name,
                nameSearch: nameSearch,
                year: year,
                themeId: themeId,
                numParts: numParts,
                minifigCount: minifigCount,
                imgUrl: imgUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String setNum,
                required String name,
                required String nameSearch,
                Value<int?> year = const Value.absent(),
                Value<int?> themeId = const Value.absent(),
                Value<int?> numParts = const Value.absent(),
                Value<int?> minifigCount = const Value.absent(),
                Value<String?> imgUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogSetsCompanion.insert(
                setNum: setNum,
                name: name,
                nameSearch: nameSearch,
                year: year,
                themeId: themeId,
                numParts: numParts,
                minifigCount: minifigCount,
                imgUrl: imgUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogSetsTable, CatalogSet>(table),
                  BaseReferences<
                    _$CatalogDatabase,
                    $CatalogSetsTable,
                    CatalogSet
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogSetsTable,
      CatalogSet,
      $$CatalogSetsTableFilterComposer,
      $$CatalogSetsTableOrderingComposer,
      $$CatalogSetsTableAnnotationComposer,
      $$CatalogSetsTableCreateCompanionBuilder,
      $$CatalogSetsTableUpdateCompanionBuilder,
      (
        CatalogSet,
        BaseReferences<_$CatalogDatabase, $CatalogSetsTable, CatalogSet>,
      ),
      CatalogSet,
      PrefetchHooks Function()
    >;
typedef $$CatalogThemesTableCreateCompanionBuilder =
    CatalogThemesCompanion Function({
      Value<int> id,
      required String name,
      Value<int?> parentId,
    });
typedef $$CatalogThemesTableUpdateCompanionBuilder =
    CatalogThemesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int?> parentId,
    });

class $$CatalogThemesTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogThemesTable> {
  $$CatalogThemesTableFilterComposer({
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

  ColumnFilters<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatalogThemesTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogThemesTable> {
  $$CatalogThemesTableOrderingComposer({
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

  ColumnOrderings<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogThemesTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogThemesTable> {
  $$CatalogThemesTableAnnotationComposer({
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

  GeneratedColumn<int> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);
}

class $$CatalogThemesTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogThemesTable,
          CatalogTheme,
          $$CatalogThemesTableFilterComposer,
          $$CatalogThemesTableOrderingComposer,
          $$CatalogThemesTableAnnotationComposer,
          $$CatalogThemesTableCreateCompanionBuilder,
          $$CatalogThemesTableUpdateCompanionBuilder,
          (
            CatalogTheme,
            BaseReferences<
              _$CatalogDatabase,
              $CatalogThemesTable,
              CatalogTheme
            >,
          ),
          CatalogTheme,
          PrefetchHooks Function()
        > {
  $$CatalogThemesTableTableManager(
    _$CatalogDatabase db,
    $CatalogThemesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogThemesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogThemesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogThemesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int?> parentId = const Value.absent(),
          }) => CatalogThemesCompanion(id: id, name: name, parentId: parentId),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> parentId = const Value.absent(),
              }) => CatalogThemesCompanion.insert(
                id: id,
                name: name,
                parentId: parentId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogThemesTable, CatalogTheme>(table),
                  BaseReferences<
                    _$CatalogDatabase,
                    $CatalogThemesTable,
                    CatalogTheme
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogThemesTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogThemesTable,
      CatalogTheme,
      $$CatalogThemesTableFilterComposer,
      $$CatalogThemesTableOrderingComposer,
      $$CatalogThemesTableAnnotationComposer,
      $$CatalogThemesTableCreateCompanionBuilder,
      $$CatalogThemesTableUpdateCompanionBuilder,
      (
        CatalogTheme,
        BaseReferences<_$CatalogDatabase, $CatalogThemesTable, CatalogTheme>,
      ),
      CatalogTheme,
      PrefetchHooks Function()
    >;
typedef $$CatalogInfoTableCreateCompanionBuilder =
    CatalogInfoCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$CatalogInfoTableUpdateCompanionBuilder =
    CatalogInfoCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$CatalogInfoTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogInfoTable> {
  $$CatalogInfoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatalogInfoTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogInfoTable> {
  $$CatalogInfoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogInfoTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogInfoTable> {
  $$CatalogInfoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$CatalogInfoTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogInfoTable,
          CatalogInfoEntry,
          $$CatalogInfoTableFilterComposer,
          $$CatalogInfoTableOrderingComposer,
          $$CatalogInfoTableAnnotationComposer,
          $$CatalogInfoTableCreateCompanionBuilder,
          $$CatalogInfoTableUpdateCompanionBuilder,
          (
            CatalogInfoEntry,
            BaseReferences<
              _$CatalogDatabase,
              $CatalogInfoTable,
              CatalogInfoEntry
            >,
          ),
          CatalogInfoEntry,
          PrefetchHooks Function()
        > {
  $$CatalogInfoTableTableManager(_$CatalogDatabase db, $CatalogInfoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogInfoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogInfoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogInfoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => CatalogInfoCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => CatalogInfoCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogInfoTable, CatalogInfoEntry>(table),
                  BaseReferences<
                    _$CatalogDatabase,
                    $CatalogInfoTable,
                    CatalogInfoEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogInfoTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogInfoTable,
      CatalogInfoEntry,
      $$CatalogInfoTableFilterComposer,
      $$CatalogInfoTableOrderingComposer,
      $$CatalogInfoTableAnnotationComposer,
      $$CatalogInfoTableCreateCompanionBuilder,
      $$CatalogInfoTableUpdateCompanionBuilder,
      (
        CatalogInfoEntry,
        BaseReferences<_$CatalogDatabase, $CatalogInfoTable, CatalogInfoEntry>,
      ),
      CatalogInfoEntry,
      PrefetchHooks Function()
    >;

class $CatalogDatabaseManager {
  final _$CatalogDatabase _db;
  $CatalogDatabaseManager(this._db);
  $$CatalogSetsTableTableManager get catalogSets =>
      $$CatalogSetsTableTableManager(_db, _db.catalogSets);
  $$CatalogThemesTableTableManager get catalogThemes =>
      $$CatalogThemesTableTableManager(_db, _db.catalogThemes);
  $$CatalogInfoTableTableManager get catalogInfo =>
      $$CatalogInfoTableTableManager(_db, _db.catalogInfo);
}
