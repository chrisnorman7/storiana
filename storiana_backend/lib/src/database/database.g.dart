// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SoundCollectionsTable extends SoundCollections
    with TableInfo<$SoundCollectionsTable, SoundCollection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SoundCollectionsTable(this.attachedDatabase, [this._alias]);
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
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sound_collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<SoundCollection> instance, {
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SoundCollection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SoundCollection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $SoundCollectionsTable createAlias(String alias) {
    return $SoundCollectionsTable(attachedDatabase, alias);
  }
}

class SoundCollection extends DataClass implements Insertable<SoundCollection> {
  /// The id column.
  final int id;

  /// The name column.
  final String name;
  const SoundCollection({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  SoundCollectionsCompanion toCompanion(bool nullToAbsent) {
    return SoundCollectionsCompanion(id: Value(id), name: Value(name));
  }

  factory SoundCollection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SoundCollection(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  SoundCollection copyWith({int? id, String? name}) =>
      SoundCollection(id: id ?? this.id, name: name ?? this.name);
  SoundCollection copyWithCompanion(SoundCollectionsCompanion data) {
    return SoundCollection(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SoundCollection(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SoundCollection &&
          other.id == this.id &&
          other.name == this.name);
}

class SoundCollectionsCompanion extends UpdateCompanion<SoundCollection> {
  final Value<int> id;
  final Value<String> name;
  const SoundCollectionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  SoundCollectionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<SoundCollection> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  SoundCollectionsCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return SoundCollectionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SoundCollectionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $SoundDatasTable extends SoundDatas
    with TableInfo<$SoundDatasTable, SoundData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SoundDatasTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  @override
  late final GeneratedColumn<int> collectionId = GeneratedColumn<int>(
    'collection_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sound_collections (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<Uint8List> data = GeneratedColumn<Uint8List>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, collectionId, data];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sound_datas';
  @override
  VerificationContext validateIntegrity(
    Insertable<SoundData> instance, {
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
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_collectionIdMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SoundData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SoundData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}collection_id'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}data'],
      )!,
    );
  }

  @override
  $SoundDatasTable createAlias(String alias) {
    return $SoundDatasTable(attachedDatabase, alias);
  }
}

class SoundData extends DataClass implements Insertable<SoundData> {
  /// The id column.
  final int id;

  /// The name column.
  final String name;

  /// The ID of the collection this sound belongs to.
  final int collectionId;

  /// The data of this sound.
  final Uint8List data;
  const SoundData({
    required this.id,
    required this.name,
    required this.collectionId,
    required this.data,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['collection_id'] = Variable<int>(collectionId);
    map['data'] = Variable<Uint8List>(data);
    return map;
  }

  SoundDatasCompanion toCompanion(bool nullToAbsent) {
    return SoundDatasCompanion(
      id: Value(id),
      name: Value(name),
      collectionId: Value(collectionId),
      data: Value(data),
    );
  }

  factory SoundData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SoundData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      collectionId: serializer.fromJson<int>(json['collectionId']),
      data: serializer.fromJson<Uint8List>(json['data']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'collectionId': serializer.toJson<int>(collectionId),
      'data': serializer.toJson<Uint8List>(data),
    };
  }

  SoundData copyWith({
    int? id,
    String? name,
    int? collectionId,
    Uint8List? data,
  }) => SoundData(
    id: id ?? this.id,
    name: name ?? this.name,
    collectionId: collectionId ?? this.collectionId,
    data: data ?? this.data,
  );
  SoundData copyWithCompanion(SoundDatasCompanion data) {
    return SoundData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      data: data.data.present ? data.data.value : this.data,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SoundData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('collectionId: $collectionId, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, collectionId, $driftBlobEquality.hash(data));
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SoundData &&
          other.id == this.id &&
          other.name == this.name &&
          other.collectionId == this.collectionId &&
          $driftBlobEquality.equals(other.data, this.data));
}

class SoundDatasCompanion extends UpdateCompanion<SoundData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> collectionId;
  final Value<Uint8List> data;
  const SoundDatasCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.data = const Value.absent(),
  });
  SoundDatasCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int collectionId,
    required Uint8List data,
  }) : name = Value(name),
       collectionId = Value(collectionId),
       data = Value(data);
  static Insertable<SoundData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? collectionId,
    Expression<Uint8List>? data,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (collectionId != null) 'collection_id': collectionId,
      if (data != null) 'data': data,
    });
  }

  SoundDatasCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? collectionId,
    Value<Uint8List>? data,
  }) {
    return SoundDatasCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      collectionId: collectionId ?? this.collectionId,
      data: data ?? this.data,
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
    if (collectionId.present) {
      map['collection_id'] = Variable<int>(collectionId.value);
    }
    if (data.present) {
      map['data'] = Variable<Uint8List>(data.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SoundDatasCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('collectionId: $collectionId, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }
}

class $SoundReferencesTable extends SoundReferences
    with TableInfo<$SoundReferencesTable, SoundReference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SoundReferencesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _soundDataIdMeta = const VerificationMeta(
    'soundDataId',
  );
  @override
  late final GeneratedColumn<int> soundDataId = GeneratedColumn<int>(
    'sound_data_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sound_datas (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<double> volume = GeneratedColumn<double>(
    'volume',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.7),
  );
  @override
  List<GeneratedColumn> get $columns => [id, soundDataId, volume];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sound_references';
  @override
  VerificationContext validateIntegrity(
    Insertable<SoundReference> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sound_data_id')) {
      context.handle(
        _soundDataIdMeta,
        soundDataId.isAcceptableOrUnknown(
          data['sound_data_id']!,
          _soundDataIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_soundDataIdMeta);
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SoundReference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SoundReference(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      soundDataId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sound_data_id'],
      )!,
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume'],
      )!,
    );
  }

  @override
  $SoundReferencesTable createAlias(String alias) {
    return $SoundReferencesTable(attachedDatabase, alias);
  }
}

class SoundReference extends DataClass implements Insertable<SoundReference> {
  /// The id column.
  final int id;

  /// The ID of the sound data.
  final int soundDataId;

  /// The volume to use.
  final double volume;
  const SoundReference({
    required this.id,
    required this.soundDataId,
    required this.volume,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sound_data_id'] = Variable<int>(soundDataId);
    map['volume'] = Variable<double>(volume);
    return map;
  }

  SoundReferencesCompanion toCompanion(bool nullToAbsent) {
    return SoundReferencesCompanion(
      id: Value(id),
      soundDataId: Value(soundDataId),
      volume: Value(volume),
    );
  }

  factory SoundReference.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SoundReference(
      id: serializer.fromJson<int>(json['id']),
      soundDataId: serializer.fromJson<int>(json['soundDataId']),
      volume: serializer.fromJson<double>(json['volume']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'soundDataId': serializer.toJson<int>(soundDataId),
      'volume': serializer.toJson<double>(volume),
    };
  }

  SoundReference copyWith({int? id, int? soundDataId, double? volume}) =>
      SoundReference(
        id: id ?? this.id,
        soundDataId: soundDataId ?? this.soundDataId,
        volume: volume ?? this.volume,
      );
  SoundReference copyWithCompanion(SoundReferencesCompanion data) {
    return SoundReference(
      id: data.id.present ? data.id.value : this.id,
      soundDataId: data.soundDataId.present
          ? data.soundDataId.value
          : this.soundDataId,
      volume: data.volume.present ? data.volume.value : this.volume,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SoundReference(')
          ..write('id: $id, ')
          ..write('soundDataId: $soundDataId, ')
          ..write('volume: $volume')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, soundDataId, volume);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SoundReference &&
          other.id == this.id &&
          other.soundDataId == this.soundDataId &&
          other.volume == this.volume);
}

class SoundReferencesCompanion extends UpdateCompanion<SoundReference> {
  final Value<int> id;
  final Value<int> soundDataId;
  final Value<double> volume;
  const SoundReferencesCompanion({
    this.id = const Value.absent(),
    this.soundDataId = const Value.absent(),
    this.volume = const Value.absent(),
  });
  SoundReferencesCompanion.insert({
    this.id = const Value.absent(),
    required int soundDataId,
    this.volume = const Value.absent(),
  }) : soundDataId = Value(soundDataId);
  static Insertable<SoundReference> custom({
    Expression<int>? id,
    Expression<int>? soundDataId,
    Expression<double>? volume,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (soundDataId != null) 'sound_data_id': soundDataId,
      if (volume != null) 'volume': volume,
    });
  }

  SoundReferencesCompanion copyWith({
    Value<int>? id,
    Value<int>? soundDataId,
    Value<double>? volume,
  }) {
    return SoundReferencesCompanion(
      id: id ?? this.id,
      soundDataId: soundDataId ?? this.soundDataId,
      volume: volume ?? this.volume,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (soundDataId.present) {
      map['sound_data_id'] = Variable<int>(soundDataId.value);
    }
    if (volume.present) {
      map['volume'] = Variable<double>(volume.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SoundReferencesCompanion(')
          ..write('id: $id, ')
          ..write('soundDataId: $soundDataId, ')
          ..write('volume: $volume')
          ..write(')'))
        .toString();
  }
}

class $ZonesTable extends Zones with TableInfo<$ZonesTable, Zone> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ZonesTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _musicIdMeta = const VerificationMeta(
    'musicId',
  );
  @override
  late final GeneratedColumn<int> musicId = GeneratedColumn<int>(
    'music_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sound_references (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, musicId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'zones';
  @override
  VerificationContext validateIntegrity(
    Insertable<Zone> instance, {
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
    if (data.containsKey('music_id')) {
      context.handle(
        _musicIdMeta,
        musicId.isAcceptableOrUnknown(data['music_id']!, _musicIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Zone map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Zone(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      musicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}music_id'],
      ),
    );
  }

  @override
  $ZonesTable createAlias(String alias) {
    return $ZonesTable(attachedDatabase, alias);
  }
}

class Zone extends DataClass implements Insertable<Zone> {
  /// The id column.
  final int id;

  /// The name column.
  final String name;

  /// The ID of the sound data to use for music.
  final int? musicId;
  const Zone({required this.id, required this.name, this.musicId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || musicId != null) {
      map['music_id'] = Variable<int>(musicId);
    }
    return map;
  }

  ZonesCompanion toCompanion(bool nullToAbsent) {
    return ZonesCompanion(
      id: Value(id),
      name: Value(name),
      musicId: musicId == null && nullToAbsent
          ? const Value.absent()
          : Value(musicId),
    );
  }

  factory Zone.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Zone(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      musicId: serializer.fromJson<int?>(json['musicId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'musicId': serializer.toJson<int?>(musicId),
    };
  }

  Zone copyWith({
    int? id,
    String? name,
    Value<int?> musicId = const Value.absent(),
  }) => Zone(
    id: id ?? this.id,
    name: name ?? this.name,
    musicId: musicId.present ? musicId.value : this.musicId,
  );
  Zone copyWithCompanion(ZonesCompanion data) {
    return Zone(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      musicId: data.musicId.present ? data.musicId.value : this.musicId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Zone(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('musicId: $musicId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, musicId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Zone &&
          other.id == this.id &&
          other.name == this.name &&
          other.musicId == this.musicId);
}

class ZonesCompanion extends UpdateCompanion<Zone> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> musicId;
  const ZonesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.musicId = const Value.absent(),
  });
  ZonesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.musicId = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Zone> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? musicId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (musicId != null) 'music_id': musicId,
    });
  }

  ZonesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? musicId,
  }) {
    return ZonesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      musicId: musicId ?? this.musicId,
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
    if (musicId.present) {
      map['music_id'] = Variable<int>(musicId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ZonesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('musicId: $musicId')
          ..write(')'))
        .toString();
  }
}

class $WorldFlagsTable extends WorldFlags
    with TableInfo<$WorldFlagsTable, WorldFlag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorldFlagsTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _zoneIdMeta = const VerificationMeta('zoneId');
  @override
  late final GeneratedColumn<int> zoneId = GeneratedColumn<int>(
    'zone_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES zones (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _defaultValueMeta = const VerificationMeta(
    'defaultValue',
  );
  @override
  late final GeneratedColumn<int> defaultValue = GeneratedColumn<int>(
    'default_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> stateNames =
      GeneratedColumn<String>(
        'state_names',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($WorldFlagsTable.$converterstateNames);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    zoneId,
    defaultValue,
    stateNames,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'world_flags';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorldFlag> instance, {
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
    if (data.containsKey('zone_id')) {
      context.handle(
        _zoneIdMeta,
        zoneId.isAcceptableOrUnknown(data['zone_id']!, _zoneIdMeta),
      );
    }
    if (data.containsKey('default_value')) {
      context.handle(
        _defaultValueMeta,
        defaultValue.isAcceptableOrUnknown(
          data['default_value']!,
          _defaultValueMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorldFlag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorldFlag(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      zoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}zone_id'],
      ),
      defaultValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_value'],
      )!,
      stateNames: $WorldFlagsTable.$converterstateNames.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}state_names'],
        )!,
      ),
    );
  }

  @override
  $WorldFlagsTable createAlias(String alias) {
    return $WorldFlagsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<List<String>, String, Object?>
  $converterstateNames = TypeConverter.json2<List<String>>(
    fromJson: (json) => (json as List).cast<String>(),
    toJson: (value) => value,
  );
}

class WorldFlag extends DataClass implements Insertable<WorldFlag> {
  /// The id column.
  final int id;

  /// The name column.
  final String name;

  /// The ID of a zone to organise this flag into.
  ///
  /// The [zoneId] is entirely for presentation purposes.
  final int? zoneId;

  /// The default value.
  final int defaultValue;

  /// The names of possible values.
  ///
  /// In situations where values for flags are selected or entered, the
  /// following conditions apply:
  ///
  /// - If `stateNames` is an empty list, any value can be entered. The flag
  ///   becomes an integer value.
  /// - If `stateNames` is not empty, only the indices of values from
  ///   `stateNames` can be used. For example, with `["false", "true"]`, `0 ==
  ///   "false"`, and `"true" == 1`.
  final List<String> stateNames;
  const WorldFlag({
    required this.id,
    required this.name,
    this.zoneId,
    required this.defaultValue,
    required this.stateNames,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || zoneId != null) {
      map['zone_id'] = Variable<int>(zoneId);
    }
    map['default_value'] = Variable<int>(defaultValue);
    {
      map['state_names'] = Variable<String>(
        $WorldFlagsTable.$converterstateNames.toSql(stateNames),
      );
    }
    return map;
  }

  WorldFlagsCompanion toCompanion(bool nullToAbsent) {
    return WorldFlagsCompanion(
      id: Value(id),
      name: Value(name),
      zoneId: zoneId == null && nullToAbsent
          ? const Value.absent()
          : Value(zoneId),
      defaultValue: Value(defaultValue),
      stateNames: Value(stateNames),
    );
  }

  factory WorldFlag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorldFlag(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      zoneId: serializer.fromJson<int?>(json['zoneId']),
      defaultValue: serializer.fromJson<int>(json['defaultValue']),
      stateNames: $WorldFlagsTable.$converterstateNames.fromJson(
        serializer.fromJson<Object?>(json['stateNames']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'zoneId': serializer.toJson<int?>(zoneId),
      'defaultValue': serializer.toJson<int>(defaultValue),
      'stateNames': serializer.toJson<Object?>(
        $WorldFlagsTable.$converterstateNames.toJson(stateNames),
      ),
    };
  }

  WorldFlag copyWith({
    int? id,
    String? name,
    Value<int?> zoneId = const Value.absent(),
    int? defaultValue,
    List<String>? stateNames,
  }) => WorldFlag(
    id: id ?? this.id,
    name: name ?? this.name,
    zoneId: zoneId.present ? zoneId.value : this.zoneId,
    defaultValue: defaultValue ?? this.defaultValue,
    stateNames: stateNames ?? this.stateNames,
  );
  WorldFlag copyWithCompanion(WorldFlagsCompanion data) {
    return WorldFlag(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      zoneId: data.zoneId.present ? data.zoneId.value : this.zoneId,
      defaultValue: data.defaultValue.present
          ? data.defaultValue.value
          : this.defaultValue,
      stateNames: data.stateNames.present
          ? data.stateNames.value
          : this.stateNames,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorldFlag(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('zoneId: $zoneId, ')
          ..write('defaultValue: $defaultValue, ')
          ..write('stateNames: $stateNames')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, zoneId, defaultValue, stateNames);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorldFlag &&
          other.id == this.id &&
          other.name == this.name &&
          other.zoneId == this.zoneId &&
          other.defaultValue == this.defaultValue &&
          other.stateNames == this.stateNames);
}

class WorldFlagsCompanion extends UpdateCompanion<WorldFlag> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> zoneId;
  final Value<int> defaultValue;
  final Value<List<String>> stateNames;
  const WorldFlagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.zoneId = const Value.absent(),
    this.defaultValue = const Value.absent(),
    this.stateNames = const Value.absent(),
  });
  WorldFlagsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.zoneId = const Value.absent(),
    this.defaultValue = const Value.absent(),
    this.stateNames = const Value.absent(),
  }) : name = Value(name);
  static Insertable<WorldFlag> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? zoneId,
    Expression<int>? defaultValue,
    Expression<String>? stateNames,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (zoneId != null) 'zone_id': zoneId,
      if (defaultValue != null) 'default_value': defaultValue,
      if (stateNames != null) 'state_names': stateNames,
    });
  }

  WorldFlagsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? zoneId,
    Value<int>? defaultValue,
    Value<List<String>>? stateNames,
  }) {
    return WorldFlagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      zoneId: zoneId ?? this.zoneId,
      defaultValue: defaultValue ?? this.defaultValue,
      stateNames: stateNames ?? this.stateNames,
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
    if (zoneId.present) {
      map['zone_id'] = Variable<int>(zoneId.value);
    }
    if (defaultValue.present) {
      map['default_value'] = Variable<int>(defaultValue.value);
    }
    if (stateNames.present) {
      map['state_names'] = Variable<String>(
        $WorldFlagsTable.$converterstateNames.toSql(stateNames.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorldFlagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('zoneId: $zoneId, ')
          ..write('defaultValue: $defaultValue, ')
          ..write('stateNames: $stateNames')
          ..write(')'))
        .toString();
  }
}

class $RoomsTable extends Rooms with TableInfo<$RoomsTable, Room> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomsTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _zoneIdMeta = const VerificationMeta('zoneId');
  @override
  late final GeneratedColumn<int> zoneId = GeneratedColumn<int>(
    'zone_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES zones (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ambianceSoundIdMeta = const VerificationMeta(
    'ambianceSoundId',
  );
  @override
  late final GeneratedColumn<int> ambianceSoundId = GeneratedColumn<int>(
    'ambiance_sound_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sound_references (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _descriptionSoundIdMeta =
      const VerificationMeta('descriptionSoundId');
  @override
  late final GeneratedColumn<int> descriptionSoundId = GeneratedColumn<int>(
    'description_sound_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sound_references (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    zoneId,
    ambianceSoundId,
    descriptionSoundId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rooms';
  @override
  VerificationContext validateIntegrity(
    Insertable<Room> instance, {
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
    if (data.containsKey('zone_id')) {
      context.handle(
        _zoneIdMeta,
        zoneId.isAcceptableOrUnknown(data['zone_id']!, _zoneIdMeta),
      );
    } else if (isInserting) {
      context.missing(_zoneIdMeta);
    }
    if (data.containsKey('ambiance_sound_id')) {
      context.handle(
        _ambianceSoundIdMeta,
        ambianceSoundId.isAcceptableOrUnknown(
          data['ambiance_sound_id']!,
          _ambianceSoundIdMeta,
        ),
      );
    }
    if (data.containsKey('description_sound_id')) {
      context.handle(
        _descriptionSoundIdMeta,
        descriptionSoundId.isAcceptableOrUnknown(
          data['description_sound_id']!,
          _descriptionSoundIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Room map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Room(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      zoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}zone_id'],
      )!,
      ambianceSoundId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ambiance_sound_id'],
      ),
      descriptionSoundId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}description_sound_id'],
      ),
    );
  }

  @override
  $RoomsTable createAlias(String alias) {
    return $RoomsTable(attachedDatabase, alias);
  }
}

class Room extends DataClass implements Insertable<Room> {
  /// The id column.
  final int id;

  /// The name column.
  final String name;

  /// The ID of the zone this room belongs to.
  final int zoneId;

  /// The ID of the sound reference to use for the room ambiance.
  final int? ambianceSoundId;

  /// The ID of the sound reference to use for the room description.
  final int? descriptionSoundId;
  const Room({
    required this.id,
    required this.name,
    required this.zoneId,
    this.ambianceSoundId,
    this.descriptionSoundId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['zone_id'] = Variable<int>(zoneId);
    if (!nullToAbsent || ambianceSoundId != null) {
      map['ambiance_sound_id'] = Variable<int>(ambianceSoundId);
    }
    if (!nullToAbsent || descriptionSoundId != null) {
      map['description_sound_id'] = Variable<int>(descriptionSoundId);
    }
    return map;
  }

  RoomsCompanion toCompanion(bool nullToAbsent) {
    return RoomsCompanion(
      id: Value(id),
      name: Value(name),
      zoneId: Value(zoneId),
      ambianceSoundId: ambianceSoundId == null && nullToAbsent
          ? const Value.absent()
          : Value(ambianceSoundId),
      descriptionSoundId: descriptionSoundId == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionSoundId),
    );
  }

  factory Room.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Room(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      zoneId: serializer.fromJson<int>(json['zoneId']),
      ambianceSoundId: serializer.fromJson<int?>(json['ambianceSoundId']),
      descriptionSoundId: serializer.fromJson<int?>(json['descriptionSoundId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'zoneId': serializer.toJson<int>(zoneId),
      'ambianceSoundId': serializer.toJson<int?>(ambianceSoundId),
      'descriptionSoundId': serializer.toJson<int?>(descriptionSoundId),
    };
  }

  Room copyWith({
    int? id,
    String? name,
    int? zoneId,
    Value<int?> ambianceSoundId = const Value.absent(),
    Value<int?> descriptionSoundId = const Value.absent(),
  }) => Room(
    id: id ?? this.id,
    name: name ?? this.name,
    zoneId: zoneId ?? this.zoneId,
    ambianceSoundId: ambianceSoundId.present
        ? ambianceSoundId.value
        : this.ambianceSoundId,
    descriptionSoundId: descriptionSoundId.present
        ? descriptionSoundId.value
        : this.descriptionSoundId,
  );
  Room copyWithCompanion(RoomsCompanion data) {
    return Room(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      zoneId: data.zoneId.present ? data.zoneId.value : this.zoneId,
      ambianceSoundId: data.ambianceSoundId.present
          ? data.ambianceSoundId.value
          : this.ambianceSoundId,
      descriptionSoundId: data.descriptionSoundId.present
          ? data.descriptionSoundId.value
          : this.descriptionSoundId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Room(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('zoneId: $zoneId, ')
          ..write('ambianceSoundId: $ambianceSoundId, ')
          ..write('descriptionSoundId: $descriptionSoundId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, zoneId, ambianceSoundId, descriptionSoundId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Room &&
          other.id == this.id &&
          other.name == this.name &&
          other.zoneId == this.zoneId &&
          other.ambianceSoundId == this.ambianceSoundId &&
          other.descriptionSoundId == this.descriptionSoundId);
}

class RoomsCompanion extends UpdateCompanion<Room> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> zoneId;
  final Value<int?> ambianceSoundId;
  final Value<int?> descriptionSoundId;
  const RoomsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.zoneId = const Value.absent(),
    this.ambianceSoundId = const Value.absent(),
    this.descriptionSoundId = const Value.absent(),
  });
  RoomsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int zoneId,
    this.ambianceSoundId = const Value.absent(),
    this.descriptionSoundId = const Value.absent(),
  }) : name = Value(name),
       zoneId = Value(zoneId);
  static Insertable<Room> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? zoneId,
    Expression<int>? ambianceSoundId,
    Expression<int>? descriptionSoundId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (zoneId != null) 'zone_id': zoneId,
      if (ambianceSoundId != null) 'ambiance_sound_id': ambianceSoundId,
      if (descriptionSoundId != null)
        'description_sound_id': descriptionSoundId,
    });
  }

  RoomsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? zoneId,
    Value<int?>? ambianceSoundId,
    Value<int?>? descriptionSoundId,
  }) {
    return RoomsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      zoneId: zoneId ?? this.zoneId,
      ambianceSoundId: ambianceSoundId ?? this.ambianceSoundId,
      descriptionSoundId: descriptionSoundId ?? this.descriptionSoundId,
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
    if (zoneId.present) {
      map['zone_id'] = Variable<int>(zoneId.value);
    }
    if (ambianceSoundId.present) {
      map['ambiance_sound_id'] = Variable<int>(ambianceSoundId.value);
    }
    if (descriptionSoundId.present) {
      map['description_sound_id'] = Variable<int>(descriptionSoundId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('zoneId: $zoneId, ')
          ..write('ambianceSoundId: $ambianceSoundId, ')
          ..write('descriptionSoundId: $descriptionSoundId')
          ..write(')'))
        .toString();
  }
}

class $RoomActionsTable extends RoomActions
    with TableInfo<$RoomActionsTable, RoomAction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomActionsTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<RoomActionButton, int> button =
      GeneratedColumn<int>(
        'button',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<RoomActionButton>($RoomActionsTable.$converterbutton);
  static const VerificationMeta _soundIdMeta = const VerificationMeta(
    'soundId',
  );
  @override
  late final GeneratedColumn<int> soundId = GeneratedColumn<int>(
    'sound_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sound_references (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _destinationIdMeta = const VerificationMeta(
    'destinationId',
  );
  @override
  late final GeneratedColumn<int> destinationId = GeneratedColumn<int>(
    'destination_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    roomId,
    button,
    soundId,
    destinationId,
    priority,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_actions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomAction> instance, {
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
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('sound_id')) {
      context.handle(
        _soundIdMeta,
        soundId.isAcceptableOrUnknown(data['sound_id']!, _soundIdMeta),
      );
    }
    if (data.containsKey('destination_id')) {
      context.handle(
        _destinationIdMeta,
        destinationId.isAcceptableOrUnknown(
          data['destination_id']!,
          _destinationIdMeta,
        ),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoomAction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomAction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      )!,
      button: $RoomActionsTable.$converterbutton.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}button'],
        )!,
      ),
      soundId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sound_id'],
      ),
      destinationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}destination_id'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
    );
  }

  @override
  $RoomActionsTable createAlias(String alias) {
    return $RoomActionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RoomActionButton, int, int> $converterbutton =
      const EnumIndexConverter<RoomActionButton>(RoomActionButton.values);
}

class RoomAction extends DataClass implements Insertable<RoomAction> {
  /// The id column.
  final int id;

  /// The name column.
  final String name;

  /// The ID of the room which this action belongs to.
  final int roomId;

  /// The [RoomActionButton] which must be pressed for this action to trigger.
  final RoomActionButton button;

  /// The ID of the sound data to play when this action is triggered.
  final int? soundId;

  /// The ID of the room to move the player to when this action is triggered.
  ///
  /// If [destinationId] is `null`, the player will remain in the current room.
  final int? destinationId;

  /// The priority of an action.
  ///
  /// Actions will be ordered by [priority] ascending, and only the first one
  /// whose condition(s) match will be triggered.
  final int priority;
  const RoomAction({
    required this.id,
    required this.name,
    required this.roomId,
    required this.button,
    this.soundId,
    this.destinationId,
    required this.priority,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['room_id'] = Variable<int>(roomId);
    {
      map['button'] = Variable<int>(
        $RoomActionsTable.$converterbutton.toSql(button),
      );
    }
    if (!nullToAbsent || soundId != null) {
      map['sound_id'] = Variable<int>(soundId);
    }
    if (!nullToAbsent || destinationId != null) {
      map['destination_id'] = Variable<int>(destinationId);
    }
    map['priority'] = Variable<int>(priority);
    return map;
  }

  RoomActionsCompanion toCompanion(bool nullToAbsent) {
    return RoomActionsCompanion(
      id: Value(id),
      name: Value(name),
      roomId: Value(roomId),
      button: Value(button),
      soundId: soundId == null && nullToAbsent
          ? const Value.absent()
          : Value(soundId),
      destinationId: destinationId == null && nullToAbsent
          ? const Value.absent()
          : Value(destinationId),
      priority: Value(priority),
    );
  }

  factory RoomAction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomAction(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      roomId: serializer.fromJson<int>(json['roomId']),
      button: $RoomActionsTable.$converterbutton.fromJson(
        serializer.fromJson<int>(json['button']),
      ),
      soundId: serializer.fromJson<int?>(json['soundId']),
      destinationId: serializer.fromJson<int?>(json['destinationId']),
      priority: serializer.fromJson<int>(json['priority']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'roomId': serializer.toJson<int>(roomId),
      'button': serializer.toJson<int>(
        $RoomActionsTable.$converterbutton.toJson(button),
      ),
      'soundId': serializer.toJson<int?>(soundId),
      'destinationId': serializer.toJson<int?>(destinationId),
      'priority': serializer.toJson<int>(priority),
    };
  }

  RoomAction copyWith({
    int? id,
    String? name,
    int? roomId,
    RoomActionButton? button,
    Value<int?> soundId = const Value.absent(),
    Value<int?> destinationId = const Value.absent(),
    int? priority,
  }) => RoomAction(
    id: id ?? this.id,
    name: name ?? this.name,
    roomId: roomId ?? this.roomId,
    button: button ?? this.button,
    soundId: soundId.present ? soundId.value : this.soundId,
    destinationId: destinationId.present
        ? destinationId.value
        : this.destinationId,
    priority: priority ?? this.priority,
  );
  RoomAction copyWithCompanion(RoomActionsCompanion data) {
    return RoomAction(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      button: data.button.present ? data.button.value : this.button,
      soundId: data.soundId.present ? data.soundId.value : this.soundId,
      destinationId: data.destinationId.present
          ? data.destinationId.value
          : this.destinationId,
      priority: data.priority.present ? data.priority.value : this.priority,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomAction(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roomId: $roomId, ')
          ..write('button: $button, ')
          ..write('soundId: $soundId, ')
          ..write('destinationId: $destinationId, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, roomId, button, soundId, destinationId, priority);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomAction &&
          other.id == this.id &&
          other.name == this.name &&
          other.roomId == this.roomId &&
          other.button == this.button &&
          other.soundId == this.soundId &&
          other.destinationId == this.destinationId &&
          other.priority == this.priority);
}

class RoomActionsCompanion extends UpdateCompanion<RoomAction> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> roomId;
  final Value<RoomActionButton> button;
  final Value<int?> soundId;
  final Value<int?> destinationId;
  final Value<int> priority;
  const RoomActionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.roomId = const Value.absent(),
    this.button = const Value.absent(),
    this.soundId = const Value.absent(),
    this.destinationId = const Value.absent(),
    this.priority = const Value.absent(),
  });
  RoomActionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int roomId,
    required RoomActionButton button,
    this.soundId = const Value.absent(),
    this.destinationId = const Value.absent(),
    this.priority = const Value.absent(),
  }) : name = Value(name),
       roomId = Value(roomId),
       button = Value(button);
  static Insertable<RoomAction> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? roomId,
    Expression<int>? button,
    Expression<int>? soundId,
    Expression<int>? destinationId,
    Expression<int>? priority,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (roomId != null) 'room_id': roomId,
      if (button != null) 'button': button,
      if (soundId != null) 'sound_id': soundId,
      if (destinationId != null) 'destination_id': destinationId,
      if (priority != null) 'priority': priority,
    });
  }

  RoomActionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? roomId,
    Value<RoomActionButton>? button,
    Value<int?>? soundId,
    Value<int?>? destinationId,
    Value<int>? priority,
  }) {
    return RoomActionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      roomId: roomId ?? this.roomId,
      button: button ?? this.button,
      soundId: soundId ?? this.soundId,
      destinationId: destinationId ?? this.destinationId,
      priority: priority ?? this.priority,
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
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (button.present) {
      map['button'] = Variable<int>(
        $RoomActionsTable.$converterbutton.toSql(button.value),
      );
    }
    if (soundId.present) {
      map['sound_id'] = Variable<int>(soundId.value);
    }
    if (destinationId.present) {
      map['destination_id'] = Variable<int>(destinationId.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomActionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roomId: $roomId, ')
          ..write('button: $button, ')
          ..write('soundId: $soundId, ')
          ..write('destinationId: $destinationId, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }
}

class $RoomActionConditionsTable extends RoomActionConditions
    with TableInfo<$RoomActionConditionsTable, RoomActionCondition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomActionConditionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _roomActionIdMeta = const VerificationMeta(
    'roomActionId',
  );
  @override
  late final GeneratedColumn<int> roomActionId = GeneratedColumn<int>(
    'room_action_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES room_actions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _worldFlagIdMeta = const VerificationMeta(
    'worldFlagId',
  );
  @override
  late final GeneratedColumn<int> worldFlagId = GeneratedColumn<int>(
    'world_flag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES world_flags (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LogicalOperator, int>
  logicalOperator =
      GeneratedColumn<int>(
        'logical_operator',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: Constant(LogicalOperator.isEqual.index),
      ).withConverter<LogicalOperator>(
        $RoomActionConditionsTable.$converterlogicalOperator,
      );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomActionId,
    worldFlagId,
    logicalOperator,
    value,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_action_conditions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomActionCondition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('room_action_id')) {
      context.handle(
        _roomActionIdMeta,
        roomActionId.isAcceptableOrUnknown(
          data['room_action_id']!,
          _roomActionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_roomActionIdMeta);
    }
    if (data.containsKey('world_flag_id')) {
      context.handle(
        _worldFlagIdMeta,
        worldFlagId.isAcceptableOrUnknown(
          data['world_flag_id']!,
          _worldFlagIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_worldFlagIdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {roomActionId, worldFlagId, logicalOperator, value},
  ];
  @override
  RoomActionCondition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomActionCondition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      roomActionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_action_id'],
      )!,
      worldFlagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}world_flag_id'],
      )!,
      logicalOperator: $RoomActionConditionsTable.$converterlogicalOperator
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}logical_operator'],
            )!,
          ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $RoomActionConditionsTable createAlias(String alias) {
    return $RoomActionConditionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LogicalOperator, int, int>
  $converterlogicalOperator = const EnumIndexConverter<LogicalOperator>(
    LogicalOperator.values,
  );
}

class RoomActionCondition extends DataClass
    implements Insertable<RoomActionCondition> {
  /// The id column.
  final int id;

  /// The ID of the room action which this condition belongs to.
  final int roomActionId;

  /// The ID of a world flag to reference.
  final int worldFlagId;

  /// The logical operator to use.
  final LogicalOperator logicalOperator;

  /// The value at the right hand side of the condition.
  final int value;
  const RoomActionCondition({
    required this.id,
    required this.roomActionId,
    required this.worldFlagId,
    required this.logicalOperator,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['room_action_id'] = Variable<int>(roomActionId);
    map['world_flag_id'] = Variable<int>(worldFlagId);
    {
      map['logical_operator'] = Variable<int>(
        $RoomActionConditionsTable.$converterlogicalOperator.toSql(
          logicalOperator,
        ),
      );
    }
    map['value'] = Variable<int>(value);
    return map;
  }

  RoomActionConditionsCompanion toCompanion(bool nullToAbsent) {
    return RoomActionConditionsCompanion(
      id: Value(id),
      roomActionId: Value(roomActionId),
      worldFlagId: Value(worldFlagId),
      logicalOperator: Value(logicalOperator),
      value: Value(value),
    );
  }

  factory RoomActionCondition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomActionCondition(
      id: serializer.fromJson<int>(json['id']),
      roomActionId: serializer.fromJson<int>(json['roomActionId']),
      worldFlagId: serializer.fromJson<int>(json['worldFlagId']),
      logicalOperator: $RoomActionConditionsTable.$converterlogicalOperator
          .fromJson(serializer.fromJson<int>(json['logicalOperator'])),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'roomActionId': serializer.toJson<int>(roomActionId),
      'worldFlagId': serializer.toJson<int>(worldFlagId),
      'logicalOperator': serializer.toJson<int>(
        $RoomActionConditionsTable.$converterlogicalOperator.toJson(
          logicalOperator,
        ),
      ),
      'value': serializer.toJson<int>(value),
    };
  }

  RoomActionCondition copyWith({
    int? id,
    int? roomActionId,
    int? worldFlagId,
    LogicalOperator? logicalOperator,
    int? value,
  }) => RoomActionCondition(
    id: id ?? this.id,
    roomActionId: roomActionId ?? this.roomActionId,
    worldFlagId: worldFlagId ?? this.worldFlagId,
    logicalOperator: logicalOperator ?? this.logicalOperator,
    value: value ?? this.value,
  );
  RoomActionCondition copyWithCompanion(RoomActionConditionsCompanion data) {
    return RoomActionCondition(
      id: data.id.present ? data.id.value : this.id,
      roomActionId: data.roomActionId.present
          ? data.roomActionId.value
          : this.roomActionId,
      worldFlagId: data.worldFlagId.present
          ? data.worldFlagId.value
          : this.worldFlagId,
      logicalOperator: data.logicalOperator.present
          ? data.logicalOperator.value
          : this.logicalOperator,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomActionCondition(')
          ..write('id: $id, ')
          ..write('roomActionId: $roomActionId, ')
          ..write('worldFlagId: $worldFlagId, ')
          ..write('logicalOperator: $logicalOperator, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, roomActionId, worldFlagId, logicalOperator, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomActionCondition &&
          other.id == this.id &&
          other.roomActionId == this.roomActionId &&
          other.worldFlagId == this.worldFlagId &&
          other.logicalOperator == this.logicalOperator &&
          other.value == this.value);
}

class RoomActionConditionsCompanion
    extends UpdateCompanion<RoomActionCondition> {
  final Value<int> id;
  final Value<int> roomActionId;
  final Value<int> worldFlagId;
  final Value<LogicalOperator> logicalOperator;
  final Value<int> value;
  const RoomActionConditionsCompanion({
    this.id = const Value.absent(),
    this.roomActionId = const Value.absent(),
    this.worldFlagId = const Value.absent(),
    this.logicalOperator = const Value.absent(),
    this.value = const Value.absent(),
  });
  RoomActionConditionsCompanion.insert({
    this.id = const Value.absent(),
    required int roomActionId,
    required int worldFlagId,
    this.logicalOperator = const Value.absent(),
    this.value = const Value.absent(),
  }) : roomActionId = Value(roomActionId),
       worldFlagId = Value(worldFlagId);
  static Insertable<RoomActionCondition> custom({
    Expression<int>? id,
    Expression<int>? roomActionId,
    Expression<int>? worldFlagId,
    Expression<int>? logicalOperator,
    Expression<int>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomActionId != null) 'room_action_id': roomActionId,
      if (worldFlagId != null) 'world_flag_id': worldFlagId,
      if (logicalOperator != null) 'logical_operator': logicalOperator,
      if (value != null) 'value': value,
    });
  }

  RoomActionConditionsCompanion copyWith({
    Value<int>? id,
    Value<int>? roomActionId,
    Value<int>? worldFlagId,
    Value<LogicalOperator>? logicalOperator,
    Value<int>? value,
  }) {
    return RoomActionConditionsCompanion(
      id: id ?? this.id,
      roomActionId: roomActionId ?? this.roomActionId,
      worldFlagId: worldFlagId ?? this.worldFlagId,
      logicalOperator: logicalOperator ?? this.logicalOperator,
      value: value ?? this.value,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (roomActionId.present) {
      map['room_action_id'] = Variable<int>(roomActionId.value);
    }
    if (worldFlagId.present) {
      map['world_flag_id'] = Variable<int>(worldFlagId.value);
    }
    if (logicalOperator.present) {
      map['logical_operator'] = Variable<int>(
        $RoomActionConditionsTable.$converterlogicalOperator.toSql(
          logicalOperator.value,
        ),
      );
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomActionConditionsCompanion(')
          ..write('id: $id, ')
          ..write('roomActionId: $roomActionId, ')
          ..write('worldFlagId: $worldFlagId, ')
          ..write('logicalOperator: $logicalOperator, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class $RoomActionEffectsTable extends RoomActionEffects
    with TableInfo<$RoomActionEffectsTable, RoomActionEffect> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomActionEffectsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _roomActionIdMeta = const VerificationMeta(
    'roomActionId',
  );
  @override
  late final GeneratedColumn<int> roomActionId = GeneratedColumn<int>(
    'room_action_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES room_actions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _worldFlagIdMeta = const VerificationMeta(
    'worldFlagId',
  );
  @override
  late final GeneratedColumn<int> worldFlagId = GeneratedColumn<int>(
    'world_flag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES world_flags (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<WorldFlagOperator, int> operator =
      GeneratedColumn<int>(
        'operator',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: Constant(WorldFlagOperator.absolute.index),
      ).withConverter<WorldFlagOperator>(
        $RoomActionEffectsTable.$converteroperator,
      );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomActionId,
    worldFlagId,
    operator,
    value,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_action_effects';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomActionEffect> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('room_action_id')) {
      context.handle(
        _roomActionIdMeta,
        roomActionId.isAcceptableOrUnknown(
          data['room_action_id']!,
          _roomActionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_roomActionIdMeta);
    }
    if (data.containsKey('world_flag_id')) {
      context.handle(
        _worldFlagIdMeta,
        worldFlagId.isAcceptableOrUnknown(
          data['world_flag_id']!,
          _worldFlagIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_worldFlagIdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {roomActionId, worldFlagId},
  ];
  @override
  RoomActionEffect map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomActionEffect(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      roomActionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_action_id'],
      )!,
      worldFlagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}world_flag_id'],
      )!,
      operator: $RoomActionEffectsTable.$converteroperator.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}operator'],
        )!,
      ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      ),
    );
  }

  @override
  $RoomActionEffectsTable createAlias(String alias) {
    return $RoomActionEffectsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<WorldFlagOperator, int, int> $converteroperator =
      const EnumIndexConverter<WorldFlagOperator>(WorldFlagOperator.values);
}

class RoomActionEffect extends DataClass
    implements Insertable<RoomActionEffect> {
  /// The id column.
  final int id;

  /// The ID of the action which will trigger this effect.
  final int roomActionId;

  /// The ID of a flag to set when this action is triggered.
  final int worldFlagId;

  /// How [value] should be interpreted.
  final WorldFlagOperator operator;

  /// The value to set the flag to.
  ///
  /// If [value] is `null`, then the default value for that flag will be
  /// used.
  final int? value;
  const RoomActionEffect({
    required this.id,
    required this.roomActionId,
    required this.worldFlagId,
    required this.operator,
    this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['room_action_id'] = Variable<int>(roomActionId);
    map['world_flag_id'] = Variable<int>(worldFlagId);
    {
      map['operator'] = Variable<int>(
        $RoomActionEffectsTable.$converteroperator.toSql(operator),
      );
    }
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<int>(value);
    }
    return map;
  }

  RoomActionEffectsCompanion toCompanion(bool nullToAbsent) {
    return RoomActionEffectsCompanion(
      id: Value(id),
      roomActionId: Value(roomActionId),
      worldFlagId: Value(worldFlagId),
      operator: Value(operator),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
    );
  }

  factory RoomActionEffect.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomActionEffect(
      id: serializer.fromJson<int>(json['id']),
      roomActionId: serializer.fromJson<int>(json['roomActionId']),
      worldFlagId: serializer.fromJson<int>(json['worldFlagId']),
      operator: $RoomActionEffectsTable.$converteroperator.fromJson(
        serializer.fromJson<int>(json['operator']),
      ),
      value: serializer.fromJson<int?>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'roomActionId': serializer.toJson<int>(roomActionId),
      'worldFlagId': serializer.toJson<int>(worldFlagId),
      'operator': serializer.toJson<int>(
        $RoomActionEffectsTable.$converteroperator.toJson(operator),
      ),
      'value': serializer.toJson<int?>(value),
    };
  }

  RoomActionEffect copyWith({
    int? id,
    int? roomActionId,
    int? worldFlagId,
    WorldFlagOperator? operator,
    Value<int?> value = const Value.absent(),
  }) => RoomActionEffect(
    id: id ?? this.id,
    roomActionId: roomActionId ?? this.roomActionId,
    worldFlagId: worldFlagId ?? this.worldFlagId,
    operator: operator ?? this.operator,
    value: value.present ? value.value : this.value,
  );
  RoomActionEffect copyWithCompanion(RoomActionEffectsCompanion data) {
    return RoomActionEffect(
      id: data.id.present ? data.id.value : this.id,
      roomActionId: data.roomActionId.present
          ? data.roomActionId.value
          : this.roomActionId,
      worldFlagId: data.worldFlagId.present
          ? data.worldFlagId.value
          : this.worldFlagId,
      operator: data.operator.present ? data.operator.value : this.operator,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomActionEffect(')
          ..write('id: $id, ')
          ..write('roomActionId: $roomActionId, ')
          ..write('worldFlagId: $worldFlagId, ')
          ..write('operator: $operator, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, roomActionId, worldFlagId, operator, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomActionEffect &&
          other.id == this.id &&
          other.roomActionId == this.roomActionId &&
          other.worldFlagId == this.worldFlagId &&
          other.operator == this.operator &&
          other.value == this.value);
}

class RoomActionEffectsCompanion extends UpdateCompanion<RoomActionEffect> {
  final Value<int> id;
  final Value<int> roomActionId;
  final Value<int> worldFlagId;
  final Value<WorldFlagOperator> operator;
  final Value<int?> value;
  const RoomActionEffectsCompanion({
    this.id = const Value.absent(),
    this.roomActionId = const Value.absent(),
    this.worldFlagId = const Value.absent(),
    this.operator = const Value.absent(),
    this.value = const Value.absent(),
  });
  RoomActionEffectsCompanion.insert({
    this.id = const Value.absent(),
    required int roomActionId,
    required int worldFlagId,
    this.operator = const Value.absent(),
    this.value = const Value.absent(),
  }) : roomActionId = Value(roomActionId),
       worldFlagId = Value(worldFlagId);
  static Insertable<RoomActionEffect> custom({
    Expression<int>? id,
    Expression<int>? roomActionId,
    Expression<int>? worldFlagId,
    Expression<int>? operator,
    Expression<int>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomActionId != null) 'room_action_id': roomActionId,
      if (worldFlagId != null) 'world_flag_id': worldFlagId,
      if (operator != null) 'operator': operator,
      if (value != null) 'value': value,
    });
  }

  RoomActionEffectsCompanion copyWith({
    Value<int>? id,
    Value<int>? roomActionId,
    Value<int>? worldFlagId,
    Value<WorldFlagOperator>? operator,
    Value<int?>? value,
  }) {
    return RoomActionEffectsCompanion(
      id: id ?? this.id,
      roomActionId: roomActionId ?? this.roomActionId,
      worldFlagId: worldFlagId ?? this.worldFlagId,
      operator: operator ?? this.operator,
      value: value ?? this.value,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (roomActionId.present) {
      map['room_action_id'] = Variable<int>(roomActionId.value);
    }
    if (worldFlagId.present) {
      map['world_flag_id'] = Variable<int>(worldFlagId.value);
    }
    if (operator.present) {
      map['operator'] = Variable<int>(
        $RoomActionEffectsTable.$converteroperator.toSql(operator.value),
      );
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomActionEffectsCompanion(')
          ..write('id: $id, ')
          ..write('roomActionId: $roomActionId, ')
          ..write('worldFlagId: $worldFlagId, ')
          ..write('operator: $operator, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class $StartingPointsTable extends StartingPoints
    with TableInfo<$StartingPointsTable, StartingPoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StartingPointsTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _forPlayersMeta = const VerificationMeta(
    'forPlayers',
  );
  @override
  late final GeneratedColumn<bool> forPlayers = GeneratedColumn<bool>(
    'for_players',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("for_players" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _earconIdMeta = const VerificationMeta(
    'earconId',
  );
  @override
  late final GeneratedColumn<int> earconId = GeneratedColumn<int>(
    'earcon_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sound_references (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    roomId,
    forPlayers,
    earconId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'starting_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<StartingPoint> instance, {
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
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('for_players')) {
      context.handle(
        _forPlayersMeta,
        forPlayers.isAcceptableOrUnknown(data['for_players']!, _forPlayersMeta),
      );
    }
    if (data.containsKey('earcon_id')) {
      context.handle(
        _earconIdMeta,
        earconId.isAcceptableOrUnknown(data['earcon_id']!, _earconIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StartingPoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StartingPoint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      )!,
      forPlayers: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}for_players'],
      )!,
      earconId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}earcon_id'],
      ),
    );
  }

  @override
  $StartingPointsTable createAlias(String alias) {
    return $StartingPointsTable(attachedDatabase, alias);
  }
}

class StartingPoint extends DataClass implements Insertable<StartingPoint> {
  /// The id column.
  final int id;

  /// The name column.
  final String name;

  /// The room where the player begins.
  final int roomId;

  /// Whether this is a starting point which is visible to players.
  final bool forPlayers;

  /// The ID of the sound data to use for an earcon.
  final int? earconId;
  const StartingPoint({
    required this.id,
    required this.name,
    required this.roomId,
    required this.forPlayers,
    this.earconId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['room_id'] = Variable<int>(roomId);
    map['for_players'] = Variable<bool>(forPlayers);
    if (!nullToAbsent || earconId != null) {
      map['earcon_id'] = Variable<int>(earconId);
    }
    return map;
  }

  StartingPointsCompanion toCompanion(bool nullToAbsent) {
    return StartingPointsCompanion(
      id: Value(id),
      name: Value(name),
      roomId: Value(roomId),
      forPlayers: Value(forPlayers),
      earconId: earconId == null && nullToAbsent
          ? const Value.absent()
          : Value(earconId),
    );
  }

  factory StartingPoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StartingPoint(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      roomId: serializer.fromJson<int>(json['roomId']),
      forPlayers: serializer.fromJson<bool>(json['forPlayers']),
      earconId: serializer.fromJson<int?>(json['earconId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'roomId': serializer.toJson<int>(roomId),
      'forPlayers': serializer.toJson<bool>(forPlayers),
      'earconId': serializer.toJson<int?>(earconId),
    };
  }

  StartingPoint copyWith({
    int? id,
    String? name,
    int? roomId,
    bool? forPlayers,
    Value<int?> earconId = const Value.absent(),
  }) => StartingPoint(
    id: id ?? this.id,
    name: name ?? this.name,
    roomId: roomId ?? this.roomId,
    forPlayers: forPlayers ?? this.forPlayers,
    earconId: earconId.present ? earconId.value : this.earconId,
  );
  StartingPoint copyWithCompanion(StartingPointsCompanion data) {
    return StartingPoint(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      forPlayers: data.forPlayers.present
          ? data.forPlayers.value
          : this.forPlayers,
      earconId: data.earconId.present ? data.earconId.value : this.earconId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StartingPoint(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roomId: $roomId, ')
          ..write('forPlayers: $forPlayers, ')
          ..write('earconId: $earconId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, roomId, forPlayers, earconId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StartingPoint &&
          other.id == this.id &&
          other.name == this.name &&
          other.roomId == this.roomId &&
          other.forPlayers == this.forPlayers &&
          other.earconId == this.earconId);
}

class StartingPointsCompanion extends UpdateCompanion<StartingPoint> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> roomId;
  final Value<bool> forPlayers;
  final Value<int?> earconId;
  const StartingPointsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.roomId = const Value.absent(),
    this.forPlayers = const Value.absent(),
    this.earconId = const Value.absent(),
  });
  StartingPointsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int roomId,
    this.forPlayers = const Value.absent(),
    this.earconId = const Value.absent(),
  }) : name = Value(name),
       roomId = Value(roomId);
  static Insertable<StartingPoint> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? roomId,
    Expression<bool>? forPlayers,
    Expression<int>? earconId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (roomId != null) 'room_id': roomId,
      if (forPlayers != null) 'for_players': forPlayers,
      if (earconId != null) 'earcon_id': earconId,
    });
  }

  StartingPointsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? roomId,
    Value<bool>? forPlayers,
    Value<int?>? earconId,
  }) {
    return StartingPointsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      roomId: roomId ?? this.roomId,
      forPlayers: forPlayers ?? this.forPlayers,
      earconId: earconId ?? this.earconId,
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
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (forPlayers.present) {
      map['for_players'] = Variable<bool>(forPlayers.value);
    }
    if (earconId.present) {
      map['earcon_id'] = Variable<int>(earconId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StartingPointsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roomId: $roomId, ')
          ..write('forPlayers: $forPlayers, ')
          ..write('earconId: $earconId')
          ..write(')'))
        .toString();
  }
}

class $StartingPointWorldFlagValuesTable extends StartingPointWorldFlagValues
    with
        TableInfo<
          $StartingPointWorldFlagValuesTable,
          StartingPointWorldFlagValue
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StartingPointWorldFlagValuesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startingPointIdMeta = const VerificationMeta(
    'startingPointId',
  );
  @override
  late final GeneratedColumn<int> startingPointId = GeneratedColumn<int>(
    'starting_point_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES starting_points (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _worldFlagIdMeta = const VerificationMeta(
    'worldFlagId',
  );
  @override
  late final GeneratedColumn<int> worldFlagId = GeneratedColumn<int>(
    'world_flag_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES world_flags (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startingPointId,
    worldFlagId,
    value,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'starting_point_world_flag_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<StartingPointWorldFlagValue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('starting_point_id')) {
      context.handle(
        _startingPointIdMeta,
        startingPointId.isAcceptableOrUnknown(
          data['starting_point_id']!,
          _startingPointIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startingPointIdMeta);
    }
    if (data.containsKey('world_flag_id')) {
      context.handle(
        _worldFlagIdMeta,
        worldFlagId.isAcceptableOrUnknown(
          data['world_flag_id']!,
          _worldFlagIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_worldFlagIdMeta);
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {startingPointId, worldFlagId},
  ];
  @override
  StartingPointWorldFlagValue map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StartingPointWorldFlagValue(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startingPointId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}starting_point_id'],
      )!,
      worldFlagId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}world_flag_id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $StartingPointWorldFlagValuesTable createAlias(String alias) {
    return $StartingPointWorldFlagValuesTable(attachedDatabase, alias);
  }
}

class StartingPointWorldFlagValue extends DataClass
    implements Insertable<StartingPointWorldFlagValue> {
  /// The id column.
  final int id;

  /// The ID of the starting point to use.
  final int startingPointId;

  /// The ID of the world flag whose value will be set.
  final int worldFlagId;

  /// The starting value for the world flag.
  final int value;
  const StartingPointWorldFlagValue({
    required this.id,
    required this.startingPointId,
    required this.worldFlagId,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['starting_point_id'] = Variable<int>(startingPointId);
    map['world_flag_id'] = Variable<int>(worldFlagId);
    map['value'] = Variable<int>(value);
    return map;
  }

  StartingPointWorldFlagValuesCompanion toCompanion(bool nullToAbsent) {
    return StartingPointWorldFlagValuesCompanion(
      id: Value(id),
      startingPointId: Value(startingPointId),
      worldFlagId: Value(worldFlagId),
      value: Value(value),
    );
  }

  factory StartingPointWorldFlagValue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StartingPointWorldFlagValue(
      id: serializer.fromJson<int>(json['id']),
      startingPointId: serializer.fromJson<int>(json['startingPointId']),
      worldFlagId: serializer.fromJson<int>(json['worldFlagId']),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startingPointId': serializer.toJson<int>(startingPointId),
      'worldFlagId': serializer.toJson<int>(worldFlagId),
      'value': serializer.toJson<int>(value),
    };
  }

  StartingPointWorldFlagValue copyWith({
    int? id,
    int? startingPointId,
    int? worldFlagId,
    int? value,
  }) => StartingPointWorldFlagValue(
    id: id ?? this.id,
    startingPointId: startingPointId ?? this.startingPointId,
    worldFlagId: worldFlagId ?? this.worldFlagId,
    value: value ?? this.value,
  );
  StartingPointWorldFlagValue copyWithCompanion(
    StartingPointWorldFlagValuesCompanion data,
  ) {
    return StartingPointWorldFlagValue(
      id: data.id.present ? data.id.value : this.id,
      startingPointId: data.startingPointId.present
          ? data.startingPointId.value
          : this.startingPointId,
      worldFlagId: data.worldFlagId.present
          ? data.worldFlagId.value
          : this.worldFlagId,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StartingPointWorldFlagValue(')
          ..write('id: $id, ')
          ..write('startingPointId: $startingPointId, ')
          ..write('worldFlagId: $worldFlagId, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startingPointId, worldFlagId, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StartingPointWorldFlagValue &&
          other.id == this.id &&
          other.startingPointId == this.startingPointId &&
          other.worldFlagId == this.worldFlagId &&
          other.value == this.value);
}

class StartingPointWorldFlagValuesCompanion
    extends UpdateCompanion<StartingPointWorldFlagValue> {
  final Value<int> id;
  final Value<int> startingPointId;
  final Value<int> worldFlagId;
  final Value<int> value;
  const StartingPointWorldFlagValuesCompanion({
    this.id = const Value.absent(),
    this.startingPointId = const Value.absent(),
    this.worldFlagId = const Value.absent(),
    this.value = const Value.absent(),
  });
  StartingPointWorldFlagValuesCompanion.insert({
    this.id = const Value.absent(),
    required int startingPointId,
    required int worldFlagId,
    required int value,
  }) : startingPointId = Value(startingPointId),
       worldFlagId = Value(worldFlagId),
       value = Value(value);
  static Insertable<StartingPointWorldFlagValue> custom({
    Expression<int>? id,
    Expression<int>? startingPointId,
    Expression<int>? worldFlagId,
    Expression<int>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startingPointId != null) 'starting_point_id': startingPointId,
      if (worldFlagId != null) 'world_flag_id': worldFlagId,
      if (value != null) 'value': value,
    });
  }

  StartingPointWorldFlagValuesCompanion copyWith({
    Value<int>? id,
    Value<int>? startingPointId,
    Value<int>? worldFlagId,
    Value<int>? value,
  }) {
    return StartingPointWorldFlagValuesCompanion(
      id: id ?? this.id,
      startingPointId: startingPointId ?? this.startingPointId,
      worldFlagId: worldFlagId ?? this.worldFlagId,
      value: value ?? this.value,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startingPointId.present) {
      map['starting_point_id'] = Variable<int>(startingPointId.value);
    }
    if (worldFlagId.present) {
      map['world_flag_id'] = Variable<int>(worldFlagId.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StartingPointWorldFlagValuesCompanion(')
          ..write('id: $id, ')
          ..write('startingPointId: $startingPointId, ')
          ..write('worldFlagId: $worldFlagId, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class $GameConfigurationsTable extends GameConfigurations
    with TableInfo<$GameConfigurationsTable, GameConfiguration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameConfigurationsTable(this.attachedDatabase, [this._alias]);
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
  );
  static const VerificationMeta _musicIdMeta = const VerificationMeta(
    'musicId',
  );
  @override
  late final GeneratedColumn<int> musicId = GeneratedColumn<int>(
    'music_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sound_references (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: newId,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Duration, int> fadeIn =
      GeneratedColumn<int>(
        'fade_in',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: Constant(
          const DurationConverter().toSql(const Duration(seconds: 3)),
        ),
      ).withConverter<Duration>($GameConfigurationsTable.$converterfadeIn);
  @override
  late final GeneratedColumnWithTypeConverter<Duration, int> fadeOut =
      GeneratedColumn<int>(
        'fade_out',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: Constant(
          const DurationConverter().toSql(const Duration(seconds: 5)),
        ),
      ).withConverter<Duration>($GameConfigurationsTable.$converterfadeOut);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    musicId,
    uuid,
    fadeIn,
    fadeOut,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'game_configurations';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameConfiguration> instance, {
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
    if (data.containsKey('music_id')) {
      context.handle(
        _musicIdMeta,
        musicId.isAcceptableOrUnknown(data['music_id']!, _musicIdMeta),
      );
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameConfiguration map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameConfiguration(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      musicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}music_id'],
      ),
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      fadeIn: $GameConfigurationsTable.$converterfadeIn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}fade_in'],
        )!,
      ),
      fadeOut: $GameConfigurationsTable.$converterfadeOut.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}fade_out'],
        )!,
      ),
    );
  }

  @override
  $GameConfigurationsTable createAlias(String alias) {
    return $GameConfigurationsTable(attachedDatabase, alias);
  }

  static TypeConverter<Duration, int> $converterfadeIn =
      const DurationConverter();
  static TypeConverter<Duration, int> $converterfadeOut =
      const DurationConverter();
}

class GameConfiguration extends DataClass
    implements Insertable<GameConfiguration> {
  /// The id column.
  final int id;

  /// The name column.
  final String name;

  /// The ID of the sound data to use for music.
  final int? musicId;

  /// The ID of this game.
  ///
  /// The [uuid] will be used as the key where player saves are stored.
  final String uuid;

  /// How long it will take to fade in music.
  final Duration fadeIn;

  /// How long it will take to fade out music.
  final Duration fadeOut;
  const GameConfiguration({
    required this.id,
    required this.name,
    this.musicId,
    required this.uuid,
    required this.fadeIn,
    required this.fadeOut,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || musicId != null) {
      map['music_id'] = Variable<int>(musicId);
    }
    map['uuid'] = Variable<String>(uuid);
    {
      map['fade_in'] = Variable<int>(
        $GameConfigurationsTable.$converterfadeIn.toSql(fadeIn),
      );
    }
    {
      map['fade_out'] = Variable<int>(
        $GameConfigurationsTable.$converterfadeOut.toSql(fadeOut),
      );
    }
    return map;
  }

  GameConfigurationsCompanion toCompanion(bool nullToAbsent) {
    return GameConfigurationsCompanion(
      id: Value(id),
      name: Value(name),
      musicId: musicId == null && nullToAbsent
          ? const Value.absent()
          : Value(musicId),
      uuid: Value(uuid),
      fadeIn: Value(fadeIn),
      fadeOut: Value(fadeOut),
    );
  }

  factory GameConfiguration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameConfiguration(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      musicId: serializer.fromJson<int?>(json['musicId']),
      uuid: serializer.fromJson<String>(json['uuid']),
      fadeIn: serializer.fromJson<Duration>(json['fadeIn']),
      fadeOut: serializer.fromJson<Duration>(json['fadeOut']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'musicId': serializer.toJson<int?>(musicId),
      'uuid': serializer.toJson<String>(uuid),
      'fadeIn': serializer.toJson<Duration>(fadeIn),
      'fadeOut': serializer.toJson<Duration>(fadeOut),
    };
  }

  GameConfiguration copyWith({
    int? id,
    String? name,
    Value<int?> musicId = const Value.absent(),
    String? uuid,
    Duration? fadeIn,
    Duration? fadeOut,
  }) => GameConfiguration(
    id: id ?? this.id,
    name: name ?? this.name,
    musicId: musicId.present ? musicId.value : this.musicId,
    uuid: uuid ?? this.uuid,
    fadeIn: fadeIn ?? this.fadeIn,
    fadeOut: fadeOut ?? this.fadeOut,
  );
  GameConfiguration copyWithCompanion(GameConfigurationsCompanion data) {
    return GameConfiguration(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      musicId: data.musicId.present ? data.musicId.value : this.musicId,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      fadeIn: data.fadeIn.present ? data.fadeIn.value : this.fadeIn,
      fadeOut: data.fadeOut.present ? data.fadeOut.value : this.fadeOut,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameConfiguration(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('musicId: $musicId, ')
          ..write('uuid: $uuid, ')
          ..write('fadeIn: $fadeIn, ')
          ..write('fadeOut: $fadeOut')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, musicId, uuid, fadeIn, fadeOut);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameConfiguration &&
          other.id == this.id &&
          other.name == this.name &&
          other.musicId == this.musicId &&
          other.uuid == this.uuid &&
          other.fadeIn == this.fadeIn &&
          other.fadeOut == this.fadeOut);
}

class GameConfigurationsCompanion extends UpdateCompanion<GameConfiguration> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> musicId;
  final Value<String> uuid;
  final Value<Duration> fadeIn;
  final Value<Duration> fadeOut;
  const GameConfigurationsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.musicId = const Value.absent(),
    this.uuid = const Value.absent(),
    this.fadeIn = const Value.absent(),
    this.fadeOut = const Value.absent(),
  });
  GameConfigurationsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.musicId = const Value.absent(),
    this.uuid = const Value.absent(),
    this.fadeIn = const Value.absent(),
    this.fadeOut = const Value.absent(),
  }) : name = Value(name);
  static Insertable<GameConfiguration> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? musicId,
    Expression<String>? uuid,
    Expression<int>? fadeIn,
    Expression<int>? fadeOut,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (musicId != null) 'music_id': musicId,
      if (uuid != null) 'uuid': uuid,
      if (fadeIn != null) 'fade_in': fadeIn,
      if (fadeOut != null) 'fade_out': fadeOut,
    });
  }

  GameConfigurationsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? musicId,
    Value<String>? uuid,
    Value<Duration>? fadeIn,
    Value<Duration>? fadeOut,
  }) {
    return GameConfigurationsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      musicId: musicId ?? this.musicId,
      uuid: uuid ?? this.uuid,
      fadeIn: fadeIn ?? this.fadeIn,
      fadeOut: fadeOut ?? this.fadeOut,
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
    if (musicId.present) {
      map['music_id'] = Variable<int>(musicId.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (fadeIn.present) {
      map['fade_in'] = Variable<int>(
        $GameConfigurationsTable.$converterfadeIn.toSql(fadeIn.value),
      );
    }
    if (fadeOut.present) {
      map['fade_out'] = Variable<int>(
        $GameConfigurationsTable.$converterfadeOut.toSql(fadeOut.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameConfigurationsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('musicId: $musicId, ')
          ..write('uuid: $uuid, ')
          ..write('fadeIn: $fadeIn, ')
          ..write('fadeOut: $fadeOut')
          ..write(')'))
        .toString();
  }
}

abstract class _$GameDatabase extends GeneratedDatabase {
  _$GameDatabase(QueryExecutor e) : super(e);
  $GameDatabaseManager get managers => $GameDatabaseManager(this);
  late final $SoundCollectionsTable soundCollections = $SoundCollectionsTable(
    this,
  );
  late final $SoundDatasTable soundDatas = $SoundDatasTable(this);
  late final $SoundReferencesTable soundReferences = $SoundReferencesTable(
    this,
  );
  late final $ZonesTable zones = $ZonesTable(this);
  late final $WorldFlagsTable worldFlags = $WorldFlagsTable(this);
  late final $RoomsTable rooms = $RoomsTable(this);
  late final $RoomActionsTable roomActions = $RoomActionsTable(this);
  late final $RoomActionConditionsTable roomActionConditions =
      $RoomActionConditionsTable(this);
  late final $RoomActionEffectsTable roomActionEffects =
      $RoomActionEffectsTable(this);
  late final $StartingPointsTable startingPoints = $StartingPointsTable(this);
  late final $StartingPointWorldFlagValuesTable startingPointWorldFlagValues =
      $StartingPointWorldFlagValuesTable(this);
  late final $GameConfigurationsTable gameConfigurations =
      $GameConfigurationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    soundCollections,
    soundDatas,
    soundReferences,
    zones,
    worldFlags,
    rooms,
    roomActions,
    roomActionConditions,
    roomActionEffects,
    startingPoints,
    startingPointWorldFlagValues,
    gameConfigurations,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sound_references',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('zones', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'zones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('world_flags', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'zones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('rooms', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sound_references',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('rooms', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sound_references',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('rooms', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('room_actions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sound_references',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('room_actions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'room_actions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('room_action_conditions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'room_actions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('room_action_effects', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sound_references',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('starting_points', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'starting_points',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate(
          'starting_point_world_flag_values',
          kind: UpdateKind.delete,
        ),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sound_references',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('game_configurations', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$SoundCollectionsTableCreateCompanionBuilder =
    SoundCollectionsCompanion Function({Value<int> id, required String name});
typedef $$SoundCollectionsTableUpdateCompanionBuilder =
    SoundCollectionsCompanion Function({Value<int> id, Value<String> name});

final class $$SoundCollectionsTableReferences
    extends
        BaseReferences<
          _$GameDatabase,
          $SoundCollectionsTable,
          SoundCollection
        > {
  $$SoundCollectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SoundDatasTable, List<SoundData>>
  _soundDatasRefsTable(_$GameDatabase db) => MultiTypedResultKey.fromTable(
    db.soundDatas,
    aliasName: 'sound_collections__id__sound_datas__collection_id',
  );

  $$SoundDatasTableProcessedTableManager get soundDatasRefs {
    final manager = $$SoundDatasTableTableManager(
      $_db,
      $_db.soundDatas,
    ).filter((f) => f.collectionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_soundDatasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SoundCollectionsTableFilterComposer
    extends Composer<_$GameDatabase, $SoundCollectionsTable> {
  $$SoundCollectionsTableFilterComposer({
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

  Expression<bool> soundDatasRefs(
    Expression<bool> Function($$SoundDatasTableFilterComposer f) f,
  ) {
    final $$SoundDatasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.soundDatas,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundDatasTableFilterComposer(
            $db: $db,
            $table: $db.soundDatas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SoundCollectionsTableOrderingComposer
    extends Composer<_$GameDatabase, $SoundCollectionsTable> {
  $$SoundCollectionsTableOrderingComposer({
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
}

class $$SoundCollectionsTableAnnotationComposer
    extends Composer<_$GameDatabase, $SoundCollectionsTable> {
  $$SoundCollectionsTableAnnotationComposer({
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

  Expression<T> soundDatasRefs<T extends Object>(
    Expression<T> Function($$SoundDatasTableAnnotationComposer a) f,
  ) {
    final $$SoundDatasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.soundDatas,
      getReferencedColumn: (t) => t.collectionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundDatasTableAnnotationComposer(
            $db: $db,
            $table: $db.soundDatas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SoundCollectionsTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $SoundCollectionsTable,
          SoundCollection,
          $$SoundCollectionsTableFilterComposer,
          $$SoundCollectionsTableOrderingComposer,
          $$SoundCollectionsTableAnnotationComposer,
          $$SoundCollectionsTableCreateCompanionBuilder,
          $$SoundCollectionsTableUpdateCompanionBuilder,
          (SoundCollection, $$SoundCollectionsTableReferences),
          SoundCollection,
          PrefetchHooks Function({bool soundDatasRefs})
        > {
  $$SoundCollectionsTableTableManager(
    _$GameDatabase db,
    $SoundCollectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SoundCollectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SoundCollectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SoundCollectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) => SoundCollectionsCompanion(id: id, name: name),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
          }) => SoundCollectionsCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SoundCollectionsTable, SoundCollection>(table),
                  $$SoundCollectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({soundDatasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (soundDatasRefs) db.soundDatas],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (soundDatasRefs)
                    await $_getPrefetchedDataByColumns<
                      SoundCollection,
                      $SoundCollectionsTable,
                      SoundData,
                      $SoundDatasTable
                    >(
                      currentTable: table,
                      referencedTable: $$SoundCollectionsTableReferences
                          ._soundDatasRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SoundCollectionsTableReferences(
                            db,
                            table,
                            p0,
                          ).soundDatasRefs,
                      currentColumn: 'id',
                      referencedColumn: 'collection_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SoundCollectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $SoundCollectionsTable,
      SoundCollection,
      $$SoundCollectionsTableFilterComposer,
      $$SoundCollectionsTableOrderingComposer,
      $$SoundCollectionsTableAnnotationComposer,
      $$SoundCollectionsTableCreateCompanionBuilder,
      $$SoundCollectionsTableUpdateCompanionBuilder,
      (SoundCollection, $$SoundCollectionsTableReferences),
      SoundCollection,
      PrefetchHooks Function({bool soundDatasRefs})
    >;
typedef $$SoundDatasTableCreateCompanionBuilder = SoundDatasCompanion Function({
  Value<int> id,
  required String name,
  required int collectionId,
  required Uint8List data,
});
typedef $$SoundDatasTableUpdateCompanionBuilder = SoundDatasCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> collectionId,
  Value<Uint8List> data,
});

final class $$SoundDatasTableReferences
    extends BaseReferences<_$GameDatabase, $SoundDatasTable, SoundData> {
  $$SoundDatasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SoundCollectionsTable _collectionIdTable(_$GameDatabase db) => db
      .soundCollections
      .createAlias('sound_datas__collection_id__sound_collections__id');

  $$SoundCollectionsTableProcessedTableManager get collectionId {
    final $_column = $_itemColumn<int>('collection_id')!;

    final manager = $$SoundCollectionsTableTableManager(
      $_db,
      $_db.soundCollections,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_collectionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SoundReferencesTable, List<SoundReference>>
  _soundReferencesRefsTable(_$GameDatabase db) => MultiTypedResultKey.fromTable(
    db.soundReferences,
    aliasName: 'sound_datas__id__sound_references__sound_data_id',
  );

  $$SoundReferencesTableProcessedTableManager get soundReferencesRefs {
    final manager = $$SoundReferencesTableTableManager(
      $_db,
      $_db.soundReferences,
    ).filter((f) => f.soundDataId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _soundReferencesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SoundDatasTableFilterComposer
    extends Composer<_$GameDatabase, $SoundDatasTable> {
  $$SoundDatasTableFilterComposer({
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

  ColumnFilters<Uint8List> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  $$SoundCollectionsTableFilterComposer get collectionId {
    final $$SoundCollectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.soundCollections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundCollectionsTableFilterComposer(
            $db: $db,
            $table: $db.soundCollections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> soundReferencesRefs(
    Expression<bool> Function($$SoundReferencesTableFilterComposer f) f,
  ) {
    final $$SoundReferencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.soundDataId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableFilterComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SoundDatasTableOrderingComposer
    extends Composer<_$GameDatabase, $SoundDatasTable> {
  $$SoundDatasTableOrderingComposer({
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

  ColumnOrderings<Uint8List> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  $$SoundCollectionsTableOrderingComposer get collectionId {
    final $$SoundCollectionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.soundCollections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundCollectionsTableOrderingComposer(
            $db: $db,
            $table: $db.soundCollections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SoundDatasTableAnnotationComposer
    extends Composer<_$GameDatabase, $SoundDatasTable> {
  $$SoundDatasTableAnnotationComposer({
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

  GeneratedColumn<Uint8List> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  $$SoundCollectionsTableAnnotationComposer get collectionId {
    final $$SoundCollectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.collectionId,
      referencedTable: $db.soundCollections,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundCollectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.soundCollections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> soundReferencesRefs<T extends Object>(
    Expression<T> Function($$SoundReferencesTableAnnotationComposer a) f,
  ) {
    final $$SoundReferencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.soundDataId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableAnnotationComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SoundDatasTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $SoundDatasTable,
          SoundData,
          $$SoundDatasTableFilterComposer,
          $$SoundDatasTableOrderingComposer,
          $$SoundDatasTableAnnotationComposer,
          $$SoundDatasTableCreateCompanionBuilder,
          $$SoundDatasTableUpdateCompanionBuilder,
          (SoundData, $$SoundDatasTableReferences),
          SoundData,
          PrefetchHooks Function({bool collectionId, bool soundReferencesRefs})
        > {
  $$SoundDatasTableTableManager(_$GameDatabase db, $SoundDatasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SoundDatasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SoundDatasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SoundDatasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> collectionId = const Value.absent(),
                Value<Uint8List> data = const Value.absent(),
              }) => SoundDatasCompanion(
                id: id,
                name: name,
                collectionId: collectionId,
                data: data,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int collectionId,
                required Uint8List data,
              }) => SoundDatasCompanion.insert(
                id: id,
                name: name,
                collectionId: collectionId,
                data: data,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SoundDatasTable, SoundData>(table),
                  $$SoundDatasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({collectionId = false, soundReferencesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (soundReferencesRefs) db.soundReferences,
                  ],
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
                        if (collectionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.collectionId,
                            referencedTable: $$SoundDatasTableReferences
                                ._collectionIdTable(db),
                            referencedColumn: $$SoundDatasTableReferences
                                ._collectionIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (soundReferencesRefs)
                        await $_getPrefetchedDataByColumns<
                          SoundData,
                          $SoundDatasTable,
                          SoundReference,
                          $SoundReferencesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SoundDatasTableReferences
                              ._soundReferencesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoundDatasTableReferences(
                                db,
                                table,
                                p0,
                              ).soundReferencesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sound_data_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SoundDatasTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $SoundDatasTable,
      SoundData,
      $$SoundDatasTableFilterComposer,
      $$SoundDatasTableOrderingComposer,
      $$SoundDatasTableAnnotationComposer,
      $$SoundDatasTableCreateCompanionBuilder,
      $$SoundDatasTableUpdateCompanionBuilder,
      (SoundData, $$SoundDatasTableReferences),
      SoundData,
      PrefetchHooks Function({bool collectionId, bool soundReferencesRefs})
    >;
typedef $$SoundReferencesTableCreateCompanionBuilder =
    SoundReferencesCompanion Function({
      Value<int> id,
      required int soundDataId,
      Value<double> volume,
    });
typedef $$SoundReferencesTableUpdateCompanionBuilder =
    SoundReferencesCompanion Function({
      Value<int> id,
      Value<int> soundDataId,
      Value<double> volume,
    });

final class $$SoundReferencesTableReferences
    extends
        BaseReferences<_$GameDatabase, $SoundReferencesTable, SoundReference> {
  $$SoundReferencesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SoundDatasTable _soundDataIdTable(_$GameDatabase db) => db.soundDatas
      .createAlias('sound_references__sound_data_id__sound_datas__id');

  $$SoundDatasTableProcessedTableManager get soundDataId {
    final $_column = $_itemColumn<int>('sound_data_id')!;

    final manager = $$SoundDatasTableTableManager(
      $_db,
      $_db.soundDatas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_soundDataIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ZonesTable, List<Zone>> _zonesRefsTable(
    _$GameDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.zones,
    aliasName: 'sound_references__id__zones__music_id',
  );

  $$ZonesTableProcessedTableManager get zonesRefs {
    final manager = $$ZonesTableTableManager(
      $_db,
      $_db.zones,
    ).filter((f) => f.musicId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_zonesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoomsTable, List<Room>> _ambiancesTable(
    _$GameDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.rooms,
    aliasName: 'sound_references__id__rooms__ambiance_sound_id',
  );

  $$RoomsTableProcessedTableManager get ambiances {
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.ambianceSoundId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_ambiancesTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoomsTable, List<Room>> _descriptionsTable(
    _$GameDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.rooms,
    aliasName: 'sound_references__id__rooms__description_sound_id',
  );

  $$RoomsTableProcessedTableManager get descriptions {
    final manager = $$RoomsTableTableManager($_db, $_db.rooms).filter(
      (f) => f.descriptionSoundId.id.sqlEquals($_itemColumn<int>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_descriptionsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoomActionsTable, List<RoomAction>>
  _roomActionsRefsTable(_$GameDatabase db) => MultiTypedResultKey.fromTable(
    db.roomActions,
    aliasName: 'sound_references__id__room_actions__sound_id',
  );

  $$RoomActionsTableProcessedTableManager get roomActionsRefs {
    final manager = $$RoomActionsTableTableManager(
      $_db,
      $_db.roomActions,
    ).filter((f) => f.soundId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_roomActionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StartingPointsTable, List<StartingPoint>>
  _startingPointsRefsTable(_$GameDatabase db) => MultiTypedResultKey.fromTable(
    db.startingPoints,
    aliasName: 'sound_references__id__starting_points__earcon_id',
  );

  $$StartingPointsTableProcessedTableManager get startingPointsRefs {
    final manager = $$StartingPointsTableTableManager(
      $_db,
      $_db.startingPoints,
    ).filter((f) => f.earconId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_startingPointsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GameConfigurationsTable, List<GameConfiguration>>
  _gameConfigurationsRefsTable(_$GameDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.gameConfigurations,
        aliasName: 'sound_references__id__game_configurations__music_id',
      );

  $$GameConfigurationsTableProcessedTableManager get gameConfigurationsRefs {
    final manager = $$GameConfigurationsTableTableManager(
      $_db,
      $_db.gameConfigurations,
    ).filter((f) => f.musicId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _gameConfigurationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SoundReferencesTableFilterComposer
    extends Composer<_$GameDatabase, $SoundReferencesTable> {
  $$SoundReferencesTableFilterComposer({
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

  ColumnFilters<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  $$SoundDatasTableFilterComposer get soundDataId {
    final $$SoundDatasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundDataId,
      referencedTable: $db.soundDatas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundDatasTableFilterComposer(
            $db: $db,
            $table: $db.soundDatas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> zonesRefs(
    Expression<bool> Function($$ZonesTableFilterComposer f) f,
  ) {
    final $$ZonesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.zones,
      getReferencedColumn: (t) => t.musicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ZonesTableFilterComposer(
            $db: $db,
            $table: $db.zones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> ambiances(
    Expression<bool> Function($$RoomsTableFilterComposer f) f,
  ) {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.ambianceSoundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> descriptions(
    Expression<bool> Function($$RoomsTableFilterComposer f) f,
  ) {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.descriptionSoundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> roomActionsRefs(
    Expression<bool> Function($$RoomActionsTableFilterComposer f) f,
  ) {
    final $$RoomActionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.soundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableFilterComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> startingPointsRefs(
    Expression<bool> Function($$StartingPointsTableFilterComposer f) f,
  ) {
    final $$StartingPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.startingPoints,
      getReferencedColumn: (t) => t.earconId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StartingPointsTableFilterComposer(
            $db: $db,
            $table: $db.startingPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> gameConfigurationsRefs(
    Expression<bool> Function($$GameConfigurationsTableFilterComposer f) f,
  ) {
    final $$GameConfigurationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gameConfigurations,
      getReferencedColumn: (t) => t.musicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GameConfigurationsTableFilterComposer(
            $db: $db,
            $table: $db.gameConfigurations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SoundReferencesTableOrderingComposer
    extends Composer<_$GameDatabase, $SoundReferencesTable> {
  $$SoundReferencesTableOrderingComposer({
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

  ColumnOrderings<double> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  $$SoundDatasTableOrderingComposer get soundDataId {
    final $$SoundDatasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundDataId,
      referencedTable: $db.soundDatas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundDatasTableOrderingComposer(
            $db: $db,
            $table: $db.soundDatas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SoundReferencesTableAnnotationComposer
    extends Composer<_$GameDatabase, $SoundReferencesTable> {
  $$SoundReferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  $$SoundDatasTableAnnotationComposer get soundDataId {
    final $$SoundDatasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundDataId,
      referencedTable: $db.soundDatas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundDatasTableAnnotationComposer(
            $db: $db,
            $table: $db.soundDatas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> zonesRefs<T extends Object>(
    Expression<T> Function($$ZonesTableAnnotationComposer a) f,
  ) {
    final $$ZonesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.zones,
      getReferencedColumn: (t) => t.musicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ZonesTableAnnotationComposer(
            $db: $db,
            $table: $db.zones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> ambiances<T extends Object>(
    Expression<T> Function($$RoomsTableAnnotationComposer a) f,
  ) {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.ambianceSoundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> descriptions<T extends Object>(
    Expression<T> Function($$RoomsTableAnnotationComposer a) f,
  ) {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.descriptionSoundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> roomActionsRefs<T extends Object>(
    Expression<T> Function($$RoomActionsTableAnnotationComposer a) f,
  ) {
    final $$RoomActionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.soundId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableAnnotationComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> startingPointsRefs<T extends Object>(
    Expression<T> Function($$StartingPointsTableAnnotationComposer a) f,
  ) {
    final $$StartingPointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.startingPoints,
      getReferencedColumn: (t) => t.earconId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StartingPointsTableAnnotationComposer(
            $db: $db,
            $table: $db.startingPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> gameConfigurationsRefs<T extends Object>(
    Expression<T> Function($$GameConfigurationsTableAnnotationComposer a) f,
  ) {
    final $$GameConfigurationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.gameConfigurations,
          getReferencedColumn: (t) => t.musicId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GameConfigurationsTableAnnotationComposer(
                $db: $db,
                $table: $db.gameConfigurations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SoundReferencesTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $SoundReferencesTable,
          SoundReference,
          $$SoundReferencesTableFilterComposer,
          $$SoundReferencesTableOrderingComposer,
          $$SoundReferencesTableAnnotationComposer,
          $$SoundReferencesTableCreateCompanionBuilder,
          $$SoundReferencesTableUpdateCompanionBuilder,
          (SoundReference, $$SoundReferencesTableReferences),
          SoundReference,
          PrefetchHooks Function({
            bool soundDataId,
            bool zonesRefs,
            bool ambiances,
            bool descriptions,
            bool roomActionsRefs,
            bool startingPointsRefs,
            bool gameConfigurationsRefs,
          })
        > {
  $$SoundReferencesTableTableManager(
    _$GameDatabase db,
    $SoundReferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SoundReferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SoundReferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SoundReferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> soundDataId = const Value.absent(),
                Value<double> volume = const Value.absent(),
              }) => SoundReferencesCompanion(
                id: id,
                soundDataId: soundDataId,
                volume: volume,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int soundDataId,
                Value<double> volume = const Value.absent(),
              }) => SoundReferencesCompanion.insert(
                id: id,
                soundDataId: soundDataId,
                volume: volume,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SoundReferencesTable, SoundReference>(table),
                  $$SoundReferencesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                soundDataId = false,
                zonesRefs = false,
                ambiances = false,
                descriptions = false,
                roomActionsRefs = false,
                startingPointsRefs = false,
                gameConfigurationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (zonesRefs) db.zones,
                    if (ambiances) db.rooms,
                    if (descriptions) db.rooms,
                    if (roomActionsRefs) db.roomActions,
                    if (startingPointsRefs) db.startingPoints,
                    if (gameConfigurationsRefs) db.gameConfigurations,
                  ],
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
                        if (soundDataId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.soundDataId,
                            referencedTable: $$SoundReferencesTableReferences
                                ._soundDataIdTable(db),
                            referencedColumn: $$SoundReferencesTableReferences
                                ._soundDataIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (zonesRefs)
                        await $_getPrefetchedDataByColumns<
                          SoundReference,
                          $SoundReferencesTable,
                          Zone,
                          $ZonesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SoundReferencesTableReferences
                              ._zonesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoundReferencesTableReferences(
                                db,
                                table,
                                p0,
                              ).zonesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'music_id',
                          typedResults: items,
                        ),
                      if (ambiances)
                        await $_getPrefetchedDataByColumns<
                          SoundReference,
                          $SoundReferencesTable,
                          Room,
                          $RoomsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SoundReferencesTableReferences
                              ._ambiancesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoundReferencesTableReferences(
                                db,
                                table,
                                p0,
                              ).ambiances,
                          currentColumn: 'id',
                          referencedColumn: 'ambiance_sound_id',
                          typedResults: items,
                        ),
                      if (descriptions)
                        await $_getPrefetchedDataByColumns<
                          SoundReference,
                          $SoundReferencesTable,
                          Room,
                          $RoomsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SoundReferencesTableReferences
                              ._descriptionsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoundReferencesTableReferences(
                                db,
                                table,
                                p0,
                              ).descriptions,
                          currentColumn: 'id',
                          referencedColumn: 'description_sound_id',
                          typedResults: items,
                        ),
                      if (roomActionsRefs)
                        await $_getPrefetchedDataByColumns<
                          SoundReference,
                          $SoundReferencesTable,
                          RoomAction,
                          $RoomActionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SoundReferencesTableReferences
                              ._roomActionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoundReferencesTableReferences(
                                db,
                                table,
                                p0,
                              ).roomActionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sound_id',
                          typedResults: items,
                        ),
                      if (startingPointsRefs)
                        await $_getPrefetchedDataByColumns<
                          SoundReference,
                          $SoundReferencesTable,
                          StartingPoint,
                          $StartingPointsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SoundReferencesTableReferences
                              ._startingPointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoundReferencesTableReferences(
                                db,
                                table,
                                p0,
                              ).startingPointsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'earcon_id',
                          typedResults: items,
                        ),
                      if (gameConfigurationsRefs)
                        await $_getPrefetchedDataByColumns<
                          SoundReference,
                          $SoundReferencesTable,
                          GameConfiguration,
                          $GameConfigurationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SoundReferencesTableReferences
                              ._gameConfigurationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SoundReferencesTableReferences(
                                db,
                                table,
                                p0,
                              ).gameConfigurationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'music_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SoundReferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $SoundReferencesTable,
      SoundReference,
      $$SoundReferencesTableFilterComposer,
      $$SoundReferencesTableOrderingComposer,
      $$SoundReferencesTableAnnotationComposer,
      $$SoundReferencesTableCreateCompanionBuilder,
      $$SoundReferencesTableUpdateCompanionBuilder,
      (SoundReference, $$SoundReferencesTableReferences),
      SoundReference,
      PrefetchHooks Function({
        bool soundDataId,
        bool zonesRefs,
        bool ambiances,
        bool descriptions,
        bool roomActionsRefs,
        bool startingPointsRefs,
        bool gameConfigurationsRefs,
      })
    >;
typedef $$ZonesTableCreateCompanionBuilder = ZonesCompanion Function({
  Value<int> id,
  required String name,
  Value<int?> musicId,
});
typedef $$ZonesTableUpdateCompanionBuilder = ZonesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int?> musicId,
});

final class $$ZonesTableReferences
    extends BaseReferences<_$GameDatabase, $ZonesTable, Zone> {
  $$ZonesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SoundReferencesTable _musicIdTable(_$GameDatabase db) =>
      db.soundReferences.createAlias('zones__music_id__sound_references__id');

  $$SoundReferencesTableProcessedTableManager? get musicId {
    final $_column = $_itemColumn<int>('music_id');
    if ($_column == null) return null;
    final manager = $$SoundReferencesTableTableManager(
      $_db,
      $_db.soundReferences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_musicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$WorldFlagsTable, List<WorldFlag>>
  _worldFlagsRefsTable(_$GameDatabase db) => MultiTypedResultKey.fromTable(
    db.worldFlags,
    aliasName: 'zones__id__world_flags__zone_id',
  );

  $$WorldFlagsTableProcessedTableManager get worldFlagsRefs {
    final manager = $$WorldFlagsTableTableManager(
      $_db,
      $_db.worldFlags,
    ).filter((f) => f.zoneId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_worldFlagsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoomsTable, List<Room>> _roomsRefsTable(
    _$GameDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.rooms,
    aliasName: 'zones__id__rooms__zone_id',
  );

  $$RoomsTableProcessedTableManager get roomsRefs {
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.zoneId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_roomsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ZonesTableFilterComposer extends Composer<_$GameDatabase, $ZonesTable> {
  $$ZonesTableFilterComposer({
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

  $$SoundReferencesTableFilterComposer get musicId {
    final $$SoundReferencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.musicId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableFilterComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> worldFlagsRefs(
    Expression<bool> Function($$WorldFlagsTableFilterComposer f) f,
  ) {
    final $$WorldFlagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.zoneId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableFilterComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> roomsRefs(
    Expression<bool> Function($$RoomsTableFilterComposer f) f,
  ) {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.zoneId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ZonesTableOrderingComposer
    extends Composer<_$GameDatabase, $ZonesTable> {
  $$ZonesTableOrderingComposer({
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

  $$SoundReferencesTableOrderingComposer get musicId {
    final $$SoundReferencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.musicId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableOrderingComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ZonesTableAnnotationComposer
    extends Composer<_$GameDatabase, $ZonesTable> {
  $$ZonesTableAnnotationComposer({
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

  $$SoundReferencesTableAnnotationComposer get musicId {
    final $$SoundReferencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.musicId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableAnnotationComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> worldFlagsRefs<T extends Object>(
    Expression<T> Function($$WorldFlagsTableAnnotationComposer a) f,
  ) {
    final $$WorldFlagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.zoneId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableAnnotationComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> roomsRefs<T extends Object>(
    Expression<T> Function($$RoomsTableAnnotationComposer a) f,
  ) {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.zoneId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ZonesTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $ZonesTable,
          Zone,
          $$ZonesTableFilterComposer,
          $$ZonesTableOrderingComposer,
          $$ZonesTableAnnotationComposer,
          $$ZonesTableCreateCompanionBuilder,
          $$ZonesTableUpdateCompanionBuilder,
          (Zone, $$ZonesTableReferences),
          Zone,
          PrefetchHooks Function({
            bool musicId,
            bool worldFlagsRefs,
            bool roomsRefs,
          })
        > {
  $$ZonesTableTableManager(_$GameDatabase db, $ZonesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ZonesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ZonesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ZonesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int?> musicId = const Value.absent(),
          }) => ZonesCompanion(id: id, name: name, musicId: musicId),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<int?> musicId = const Value.absent(),
          }) => ZonesCompanion.insert(id: id, name: name, musicId: musicId),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ZonesTable, Zone>(table),
                  $$ZonesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({musicId = false, worldFlagsRefs = false, roomsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (worldFlagsRefs) db.worldFlags,
                    if (roomsRefs) db.rooms,
                  ],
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
                        if (musicId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.musicId,
                            referencedTable: $$ZonesTableReferences
                                ._musicIdTable(db),
                            referencedColumn: $$ZonesTableReferences
                                ._musicIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (worldFlagsRefs)
                        await $_getPrefetchedDataByColumns<
                          Zone,
                          $ZonesTable,
                          WorldFlag,
                          $WorldFlagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ZonesTableReferences
                              ._worldFlagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ZonesTableReferences(
                                db,
                                table,
                                p0,
                              ).worldFlagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'zone_id',
                          typedResults: items,
                        ),
                      if (roomsRefs)
                        await $_getPrefetchedDataByColumns<
                          Zone,
                          $ZonesTable,
                          Room,
                          $RoomsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ZonesTableReferences
                              ._roomsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ZonesTableReferences(db, table, p0).roomsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'zone_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ZonesTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $ZonesTable,
      Zone,
      $$ZonesTableFilterComposer,
      $$ZonesTableOrderingComposer,
      $$ZonesTableAnnotationComposer,
      $$ZonesTableCreateCompanionBuilder,
      $$ZonesTableUpdateCompanionBuilder,
      (Zone, $$ZonesTableReferences),
      Zone,
      PrefetchHooks Function({
        bool musicId,
        bool worldFlagsRefs,
        bool roomsRefs,
      })
    >;
typedef $$WorldFlagsTableCreateCompanionBuilder = WorldFlagsCompanion Function({
  Value<int> id,
  required String name,
  Value<int?> zoneId,
  Value<int> defaultValue,
  Value<List<String>> stateNames,
});
typedef $$WorldFlagsTableUpdateCompanionBuilder = WorldFlagsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int?> zoneId,
  Value<int> defaultValue,
  Value<List<String>> stateNames,
});

final class $$WorldFlagsTableReferences
    extends BaseReferences<_$GameDatabase, $WorldFlagsTable, WorldFlag> {
  $$WorldFlagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ZonesTable _zoneIdTable(_$GameDatabase db) =>
      db.zones.createAlias('world_flags__zone_id__zones__id');

  $$ZonesTableProcessedTableManager? get zoneId {
    final $_column = $_itemColumn<int>('zone_id');
    if ($_column == null) return null;
    final manager = $$ZonesTableTableManager(
      $_db,
      $_db.zones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_zoneIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $RoomActionConditionsTable,
    List<RoomActionCondition>
  >
  _roomActionConditionsRefsTable(_$GameDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.roomActionConditions,
        aliasName: 'world_flags__id__room_action_conditions__world_flag_id',
      );

  $$RoomActionConditionsTableProcessedTableManager
  get roomActionConditionsRefs {
    final manager = $$RoomActionConditionsTableTableManager(
      $_db,
      $_db.roomActionConditions,
    ).filter((f) => f.worldFlagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _roomActionConditionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoomActionEffectsTable, List<RoomActionEffect>>
  _roomActionEffectsRefsTable(_$GameDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.roomActionEffects,
        aliasName: 'world_flags__id__room_action_effects__world_flag_id',
      );

  $$RoomActionEffectsTableProcessedTableManager get roomActionEffectsRefs {
    final manager = $$RoomActionEffectsTableTableManager(
      $_db,
      $_db.roomActionEffects,
    ).filter((f) => f.worldFlagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _roomActionEffectsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $StartingPointWorldFlagValuesTable,
    List<StartingPointWorldFlagValue>
  >
  _startingPointWorldFlagValuesRefsTable(_$GameDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.startingPointWorldFlagValues,
        aliasName:
            'world_flags__id__starting_point_world_flag_values__world_flag_id',
      );

  $$StartingPointWorldFlagValuesTableProcessedTableManager
  get startingPointWorldFlagValuesRefs {
    final manager = $$StartingPointWorldFlagValuesTableTableManager(
      $_db,
      $_db.startingPointWorldFlagValues,
    ).filter((f) => f.worldFlagId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _startingPointWorldFlagValuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorldFlagsTableFilterComposer
    extends Composer<_$GameDatabase, $WorldFlagsTable> {
  $$WorldFlagsTableFilterComposer({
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

  ColumnFilters<int> get defaultValue => $composableBuilder(
    column: $table.defaultValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get stateNames => $composableBuilder(
    column: $table.stateNames,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$ZonesTableFilterComposer get zoneId {
    final $$ZonesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.zoneId,
      referencedTable: $db.zones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ZonesTableFilterComposer(
            $db: $db,
            $table: $db.zones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> roomActionConditionsRefs(
    Expression<bool> Function($$RoomActionConditionsTableFilterComposer f) f,
  ) {
    final $$RoomActionConditionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActionConditions,
      getReferencedColumn: (t) => t.worldFlagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionConditionsTableFilterComposer(
            $db: $db,
            $table: $db.roomActionConditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> roomActionEffectsRefs(
    Expression<bool> Function($$RoomActionEffectsTableFilterComposer f) f,
  ) {
    final $$RoomActionEffectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActionEffects,
      getReferencedColumn: (t) => t.worldFlagId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionEffectsTableFilterComposer(
            $db: $db,
            $table: $db.roomActionEffects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> startingPointWorldFlagValuesRefs(
    Expression<bool> Function(
      $$StartingPointWorldFlagValuesTableFilterComposer f,
    )
    f,
  ) {
    final $$StartingPointWorldFlagValuesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.startingPointWorldFlagValues,
          getReferencedColumn: (t) => t.worldFlagId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StartingPointWorldFlagValuesTableFilterComposer(
                $db: $db,
                $table: $db.startingPointWorldFlagValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WorldFlagsTableOrderingComposer
    extends Composer<_$GameDatabase, $WorldFlagsTable> {
  $$WorldFlagsTableOrderingComposer({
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

  ColumnOrderings<int> get defaultValue => $composableBuilder(
    column: $table.defaultValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateNames => $composableBuilder(
    column: $table.stateNames,
    builder: (column) => ColumnOrderings(column),
  );

  $$ZonesTableOrderingComposer get zoneId {
    final $$ZonesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.zoneId,
      referencedTable: $db.zones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ZonesTableOrderingComposer(
            $db: $db,
            $table: $db.zones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorldFlagsTableAnnotationComposer
    extends Composer<_$GameDatabase, $WorldFlagsTable> {
  $$WorldFlagsTableAnnotationComposer({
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

  GeneratedColumn<int> get defaultValue => $composableBuilder(
    column: $table.defaultValue,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get stateNames =>
      $composableBuilder(
        column: $table.stateNames,
        builder: (column) => column,
      );

  $$ZonesTableAnnotationComposer get zoneId {
    final $$ZonesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.zoneId,
      referencedTable: $db.zones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ZonesTableAnnotationComposer(
            $db: $db,
            $table: $db.zones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> roomActionConditionsRefs<T extends Object>(
    Expression<T> Function($$RoomActionConditionsTableAnnotationComposer a) f,
  ) {
    final $$RoomActionConditionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.roomActionConditions,
          getReferencedColumn: (t) => t.worldFlagId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RoomActionConditionsTableAnnotationComposer(
                $db: $db,
                $table: $db.roomActionConditions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> roomActionEffectsRefs<T extends Object>(
    Expression<T> Function($$RoomActionEffectsTableAnnotationComposer a) f,
  ) {
    final $$RoomActionEffectsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.roomActionEffects,
          getReferencedColumn: (t) => t.worldFlagId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RoomActionEffectsTableAnnotationComposer(
                $db: $db,
                $table: $db.roomActionEffects,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> startingPointWorldFlagValuesRefs<T extends Object>(
    Expression<T> Function(
      $$StartingPointWorldFlagValuesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$StartingPointWorldFlagValuesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.startingPointWorldFlagValues,
          getReferencedColumn: (t) => t.worldFlagId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StartingPointWorldFlagValuesTableAnnotationComposer(
                $db: $db,
                $table: $db.startingPointWorldFlagValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WorldFlagsTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $WorldFlagsTable,
          WorldFlag,
          $$WorldFlagsTableFilterComposer,
          $$WorldFlagsTableOrderingComposer,
          $$WorldFlagsTableAnnotationComposer,
          $$WorldFlagsTableCreateCompanionBuilder,
          $$WorldFlagsTableUpdateCompanionBuilder,
          (WorldFlag, $$WorldFlagsTableReferences),
          WorldFlag,
          PrefetchHooks Function({
            bool zoneId,
            bool roomActionConditionsRefs,
            bool roomActionEffectsRefs,
            bool startingPointWorldFlagValuesRefs,
          })
        > {
  $$WorldFlagsTableTableManager(_$GameDatabase db, $WorldFlagsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorldFlagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorldFlagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorldFlagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> zoneId = const Value.absent(),
                Value<int> defaultValue = const Value.absent(),
                Value<List<String>> stateNames = const Value.absent(),
              }) => WorldFlagsCompanion(
                id: id,
                name: name,
                zoneId: zoneId,
                defaultValue: defaultValue,
                stateNames: stateNames,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> zoneId = const Value.absent(),
                Value<int> defaultValue = const Value.absent(),
                Value<List<String>> stateNames = const Value.absent(),
              }) => WorldFlagsCompanion.insert(
                id: id,
                name: name,
                zoneId: zoneId,
                defaultValue: defaultValue,
                stateNames: stateNames,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorldFlagsTable, WorldFlag>(table),
                  $$WorldFlagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                zoneId = false,
                roomActionConditionsRefs = false,
                roomActionEffectsRefs = false,
                startingPointWorldFlagValuesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (roomActionConditionsRefs) db.roomActionConditions,
                    if (roomActionEffectsRefs) db.roomActionEffects,
                    if (startingPointWorldFlagValuesRefs)
                      db.startingPointWorldFlagValues,
                  ],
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
                        if (zoneId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.zoneId,
                            referencedTable: $$WorldFlagsTableReferences
                                ._zoneIdTable(db),
                            referencedColumn: $$WorldFlagsTableReferences
                                ._zoneIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (roomActionConditionsRefs)
                        await $_getPrefetchedDataByColumns<
                          WorldFlag,
                          $WorldFlagsTable,
                          RoomActionCondition,
                          $RoomActionConditionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorldFlagsTableReferences
                              ._roomActionConditionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorldFlagsTableReferences(
                                db,
                                table,
                                p0,
                              ).roomActionConditionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'world_flag_id',
                          typedResults: items,
                        ),
                      if (roomActionEffectsRefs)
                        await $_getPrefetchedDataByColumns<
                          WorldFlag,
                          $WorldFlagsTable,
                          RoomActionEffect,
                          $RoomActionEffectsTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorldFlagsTableReferences
                              ._roomActionEffectsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorldFlagsTableReferences(
                                db,
                                table,
                                p0,
                              ).roomActionEffectsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'world_flag_id',
                          typedResults: items,
                        ),
                      if (startingPointWorldFlagValuesRefs)
                        await $_getPrefetchedDataByColumns<
                          WorldFlag,
                          $WorldFlagsTable,
                          StartingPointWorldFlagValue,
                          $StartingPointWorldFlagValuesTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorldFlagsTableReferences
                              ._startingPointWorldFlagValuesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorldFlagsTableReferences(
                                db,
                                table,
                                p0,
                              ).startingPointWorldFlagValuesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'world_flag_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WorldFlagsTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $WorldFlagsTable,
      WorldFlag,
      $$WorldFlagsTableFilterComposer,
      $$WorldFlagsTableOrderingComposer,
      $$WorldFlagsTableAnnotationComposer,
      $$WorldFlagsTableCreateCompanionBuilder,
      $$WorldFlagsTableUpdateCompanionBuilder,
      (WorldFlag, $$WorldFlagsTableReferences),
      WorldFlag,
      PrefetchHooks Function({
        bool zoneId,
        bool roomActionConditionsRefs,
        bool roomActionEffectsRefs,
        bool startingPointWorldFlagValuesRefs,
      })
    >;
typedef $$RoomsTableCreateCompanionBuilder = RoomsCompanion Function({
  Value<int> id,
  required String name,
  required int zoneId,
  Value<int?> ambianceSoundId,
  Value<int?> descriptionSoundId,
});
typedef $$RoomsTableUpdateCompanionBuilder = RoomsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> zoneId,
  Value<int?> ambianceSoundId,
  Value<int?> descriptionSoundId,
});

final class $$RoomsTableReferences
    extends BaseReferences<_$GameDatabase, $RoomsTable, Room> {
  $$RoomsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ZonesTable _zoneIdTable(_$GameDatabase db) =>
      db.zones.createAlias('rooms__zone_id__zones__id');

  $$ZonesTableProcessedTableManager get zoneId {
    final $_column = $_itemColumn<int>('zone_id')!;

    final manager = $$ZonesTableTableManager(
      $_db,
      $_db.zones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_zoneIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SoundReferencesTable _ambianceSoundIdTable(_$GameDatabase db) => db
      .soundReferences
      .createAlias('rooms__ambiance_sound_id__sound_references__id');

  $$SoundReferencesTableProcessedTableManager? get ambianceSoundId {
    final $_column = $_itemColumn<int>('ambiance_sound_id');
    if ($_column == null) return null;
    final manager = $$SoundReferencesTableTableManager(
      $_db,
      $_db.soundReferences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ambianceSoundIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SoundReferencesTable _descriptionSoundIdTable(_$GameDatabase db) => db
      .soundReferences
      .createAlias('rooms__description_sound_id__sound_references__id');

  $$SoundReferencesTableProcessedTableManager? get descriptionSoundId {
    final $_column = $_itemColumn<int>('description_sound_id');
    if ($_column == null) return null;
    final manager = $$SoundReferencesTableTableManager(
      $_db,
      $_db.soundReferences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_descriptionSoundIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RoomActionsTable, List<RoomAction>> _actionsTable(
    _$GameDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.roomActions,
    aliasName: 'rooms__id__room_actions__room_id',
  );

  $$RoomActionsTableProcessedTableManager get actions {
    final manager = $$RoomActionsTableTableManager(
      $_db,
      $_db.roomActions,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_actionsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoomActionsTable, List<RoomAction>>
  _entranceActionsTable(_$GameDatabase db) => MultiTypedResultKey.fromTable(
    db.roomActions,
    aliasName: 'rooms__id__room_actions__destination_id',
  );

  $$RoomActionsTableProcessedTableManager get entranceActions {
    final manager = $$RoomActionsTableTableManager(
      $_db,
      $_db.roomActions,
    ).filter((f) => f.destinationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_entranceActionsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StartingPointsTable, List<StartingPoint>>
  _startingPointsRefsTable(_$GameDatabase db) => MultiTypedResultKey.fromTable(
    db.startingPoints,
    aliasName: 'rooms__id__starting_points__room_id',
  );

  $$StartingPointsTableProcessedTableManager get startingPointsRefs {
    final manager = $$StartingPointsTableTableManager(
      $_db,
      $_db.startingPoints,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_startingPointsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoomsTableFilterComposer extends Composer<_$GameDatabase, $RoomsTable> {
  $$RoomsTableFilterComposer({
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

  $$ZonesTableFilterComposer get zoneId {
    final $$ZonesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.zoneId,
      referencedTable: $db.zones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ZonesTableFilterComposer(
            $db: $db,
            $table: $db.zones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableFilterComposer get ambianceSoundId {
    final $$SoundReferencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ambianceSoundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableFilterComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableFilterComposer get descriptionSoundId {
    final $$SoundReferencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.descriptionSoundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableFilterComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> actions(
    Expression<bool> Function($$RoomActionsTableFilterComposer f) f,
  ) {
    final $$RoomActionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableFilterComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> entranceActions(
    Expression<bool> Function($$RoomActionsTableFilterComposer f) f,
  ) {
    final $$RoomActionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.destinationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableFilterComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> startingPointsRefs(
    Expression<bool> Function($$StartingPointsTableFilterComposer f) f,
  ) {
    final $$StartingPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.startingPoints,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StartingPointsTableFilterComposer(
            $db: $db,
            $table: $db.startingPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomsTableOrderingComposer
    extends Composer<_$GameDatabase, $RoomsTable> {
  $$RoomsTableOrderingComposer({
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

  $$ZonesTableOrderingComposer get zoneId {
    final $$ZonesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.zoneId,
      referencedTable: $db.zones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ZonesTableOrderingComposer(
            $db: $db,
            $table: $db.zones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableOrderingComposer get ambianceSoundId {
    final $$SoundReferencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ambianceSoundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableOrderingComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableOrderingComposer get descriptionSoundId {
    final $$SoundReferencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.descriptionSoundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableOrderingComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomsTableAnnotationComposer
    extends Composer<_$GameDatabase, $RoomsTable> {
  $$RoomsTableAnnotationComposer({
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

  $$ZonesTableAnnotationComposer get zoneId {
    final $$ZonesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.zoneId,
      referencedTable: $db.zones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ZonesTableAnnotationComposer(
            $db: $db,
            $table: $db.zones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableAnnotationComposer get ambianceSoundId {
    final $$SoundReferencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ambianceSoundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableAnnotationComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableAnnotationComposer get descriptionSoundId {
    final $$SoundReferencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.descriptionSoundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableAnnotationComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> actions<T extends Object>(
    Expression<T> Function($$RoomActionsTableAnnotationComposer a) f,
  ) {
    final $$RoomActionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableAnnotationComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> entranceActions<T extends Object>(
    Expression<T> Function($$RoomActionsTableAnnotationComposer a) f,
  ) {
    final $$RoomActionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.destinationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableAnnotationComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> startingPointsRefs<T extends Object>(
    Expression<T> Function($$StartingPointsTableAnnotationComposer a) f,
  ) {
    final $$StartingPointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.startingPoints,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StartingPointsTableAnnotationComposer(
            $db: $db,
            $table: $db.startingPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomsTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $RoomsTable,
          Room,
          $$RoomsTableFilterComposer,
          $$RoomsTableOrderingComposer,
          $$RoomsTableAnnotationComposer,
          $$RoomsTableCreateCompanionBuilder,
          $$RoomsTableUpdateCompanionBuilder,
          (Room, $$RoomsTableReferences),
          Room,
          PrefetchHooks Function({
            bool zoneId,
            bool ambianceSoundId,
            bool descriptionSoundId,
            bool actions,
            bool entranceActions,
            bool startingPointsRefs,
          })
        > {
  $$RoomsTableTableManager(_$GameDatabase db, $RoomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> zoneId = const Value.absent(),
                Value<int?> ambianceSoundId = const Value.absent(),
                Value<int?> descriptionSoundId = const Value.absent(),
              }) => RoomsCompanion(
                id: id,
                name: name,
                zoneId: zoneId,
                ambianceSoundId: ambianceSoundId,
                descriptionSoundId: descriptionSoundId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int zoneId,
                Value<int?> ambianceSoundId = const Value.absent(),
                Value<int?> descriptionSoundId = const Value.absent(),
              }) => RoomsCompanion.insert(
                id: id,
                name: name,
                zoneId: zoneId,
                ambianceSoundId: ambianceSoundId,
                descriptionSoundId: descriptionSoundId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoomsTable, Room>(table),
                  $$RoomsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                zoneId = false,
                ambianceSoundId = false,
                descriptionSoundId = false,
                actions = false,
                entranceActions = false,
                startingPointsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (actions) db.roomActions,
                    if (entranceActions) db.roomActions,
                    if (startingPointsRefs) db.startingPoints,
                  ],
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
                        if (zoneId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.zoneId,
                            referencedTable: $$RoomsTableReferences
                                ._zoneIdTable(db),
                            referencedColumn: $$RoomsTableReferences
                                ._zoneIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (ambianceSoundId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ambianceSoundId,
                            referencedTable: $$RoomsTableReferences
                                ._ambianceSoundIdTable(db),
                            referencedColumn: $$RoomsTableReferences
                                ._ambianceSoundIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (descriptionSoundId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.descriptionSoundId,
                            referencedTable: $$RoomsTableReferences
                                ._descriptionSoundIdTable(db),
                            referencedColumn: $$RoomsTableReferences
                                ._descriptionSoundIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (actions)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          RoomAction,
                          $RoomActionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences._actionsTable(
                            db,
                          ),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(db, table, p0).actions,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (entranceActions)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          RoomAction,
                          $RoomActionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._entranceActionsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).entranceActions,
                          currentColumn: 'id',
                          referencedColumn: 'destination_id',
                          typedResults: items,
                        ),
                      if (startingPointsRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          StartingPoint,
                          $StartingPointsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._startingPointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).startingPointsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RoomsTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $RoomsTable,
      Room,
      $$RoomsTableFilterComposer,
      $$RoomsTableOrderingComposer,
      $$RoomsTableAnnotationComposer,
      $$RoomsTableCreateCompanionBuilder,
      $$RoomsTableUpdateCompanionBuilder,
      (Room, $$RoomsTableReferences),
      Room,
      PrefetchHooks Function({
        bool zoneId,
        bool ambianceSoundId,
        bool descriptionSoundId,
        bool actions,
        bool entranceActions,
        bool startingPointsRefs,
      })
    >;
typedef $$RoomActionsTableCreateCompanionBuilder =
    RoomActionsCompanion Function({
      Value<int> id,
      required String name,
      required int roomId,
      required RoomActionButton button,
      Value<int?> soundId,
      Value<int?> destinationId,
      Value<int> priority,
    });
typedef $$RoomActionsTableUpdateCompanionBuilder =
    RoomActionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> roomId,
      Value<RoomActionButton> button,
      Value<int?> soundId,
      Value<int?> destinationId,
      Value<int> priority,
    });

final class $$RoomActionsTableReferences
    extends BaseReferences<_$GameDatabase, $RoomActionsTable, RoomAction> {
  $$RoomActionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTable _roomIdTable(_$GameDatabase db) =>
      db.rooms.createAlias('room_actions__room_id__rooms__id');

  $$RoomsTableProcessedTableManager get roomId {
    final $_column = $_itemColumn<int>('room_id')!;

    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SoundReferencesTable _soundIdTable(_$GameDatabase db) => db
      .soundReferences
      .createAlias('room_actions__sound_id__sound_references__id');

  $$SoundReferencesTableProcessedTableManager? get soundId {
    final $_column = $_itemColumn<int>('sound_id');
    if ($_column == null) return null;
    final manager = $$SoundReferencesTableTableManager(
      $_db,
      $_db.soundReferences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_soundIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoomsTable _destinationIdTable(_$GameDatabase db) =>
      db.rooms.createAlias('room_actions__destination_id__rooms__id');

  $$RoomsTableProcessedTableManager? get destinationId {
    final $_column = $_itemColumn<int>('destination_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_destinationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $RoomActionConditionsTable,
    List<RoomActionCondition>
  >
  _roomActionConditionsRefsTable(_$GameDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.roomActionConditions,
        aliasName: 'room_actions__id__room_action_conditions__room_action_id',
      );

  $$RoomActionConditionsTableProcessedTableManager
  get roomActionConditionsRefs {
    final manager = $$RoomActionConditionsTableTableManager(
      $_db,
      $_db.roomActionConditions,
    ).filter((f) => f.roomActionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _roomActionConditionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RoomActionEffectsTable, List<RoomActionEffect>>
  _roomActionEffectsRefsTable(_$GameDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.roomActionEffects,
        aliasName: 'room_actions__id__room_action_effects__room_action_id',
      );

  $$RoomActionEffectsTableProcessedTableManager get roomActionEffectsRefs {
    final manager = $$RoomActionEffectsTableTableManager(
      $_db,
      $_db.roomActionEffects,
    ).filter((f) => f.roomActionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _roomActionEffectsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoomActionsTableFilterComposer
    extends Composer<_$GameDatabase, $RoomActionsTable> {
  $$RoomActionsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<RoomActionButton, RoomActionButton, int>
  get button => $composableBuilder(
    column: $table.button,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableFilterComposer get soundId {
    final $$SoundReferencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableFilterComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableFilterComposer get destinationId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.destinationId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> roomActionConditionsRefs(
    Expression<bool> Function($$RoomActionConditionsTableFilterComposer f) f,
  ) {
    final $$RoomActionConditionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActionConditions,
      getReferencedColumn: (t) => t.roomActionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionConditionsTableFilterComposer(
            $db: $db,
            $table: $db.roomActionConditions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> roomActionEffectsRefs(
    Expression<bool> Function($$RoomActionEffectsTableFilterComposer f) f,
  ) {
    final $$RoomActionEffectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.roomActionEffects,
      getReferencedColumn: (t) => t.roomActionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionEffectsTableFilterComposer(
            $db: $db,
            $table: $db.roomActionEffects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomActionsTableOrderingComposer
    extends Composer<_$GameDatabase, $RoomActionsTable> {
  $$RoomActionsTableOrderingComposer({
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

  ColumnOrderings<int> get button => $composableBuilder(
    column: $table.button,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableOrderingComposer get soundId {
    final $$SoundReferencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableOrderingComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableOrderingComposer get destinationId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.destinationId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomActionsTableAnnotationComposer
    extends Composer<_$GameDatabase, $RoomActionsTable> {
  $$RoomActionsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<RoomActionButton, int> get button =>
      $composableBuilder(column: $table.button, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableAnnotationComposer get soundId {
    final $$SoundReferencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.soundId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableAnnotationComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableAnnotationComposer get destinationId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.destinationId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> roomActionConditionsRefs<T extends Object>(
    Expression<T> Function($$RoomActionConditionsTableAnnotationComposer a) f,
  ) {
    final $$RoomActionConditionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.roomActionConditions,
          getReferencedColumn: (t) => t.roomActionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RoomActionConditionsTableAnnotationComposer(
                $db: $db,
                $table: $db.roomActionConditions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> roomActionEffectsRefs<T extends Object>(
    Expression<T> Function($$RoomActionEffectsTableAnnotationComposer a) f,
  ) {
    final $$RoomActionEffectsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.roomActionEffects,
          getReferencedColumn: (t) => t.roomActionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RoomActionEffectsTableAnnotationComposer(
                $db: $db,
                $table: $db.roomActionEffects,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RoomActionsTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $RoomActionsTable,
          RoomAction,
          $$RoomActionsTableFilterComposer,
          $$RoomActionsTableOrderingComposer,
          $$RoomActionsTableAnnotationComposer,
          $$RoomActionsTableCreateCompanionBuilder,
          $$RoomActionsTableUpdateCompanionBuilder,
          (RoomAction, $$RoomActionsTableReferences),
          RoomAction,
          PrefetchHooks Function({
            bool roomId,
            bool soundId,
            bool destinationId,
            bool roomActionConditionsRefs,
            bool roomActionEffectsRefs,
          })
        > {
  $$RoomActionsTableTableManager(_$GameDatabase db, $RoomActionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomActionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomActionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomActionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> roomId = const Value.absent(),
                Value<RoomActionButton> button = const Value.absent(),
                Value<int?> soundId = const Value.absent(),
                Value<int?> destinationId = const Value.absent(),
                Value<int> priority = const Value.absent(),
              }) => RoomActionsCompanion(
                id: id,
                name: name,
                roomId: roomId,
                button: button,
                soundId: soundId,
                destinationId: destinationId,
                priority: priority,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int roomId,
                required RoomActionButton button,
                Value<int?> soundId = const Value.absent(),
                Value<int?> destinationId = const Value.absent(),
                Value<int> priority = const Value.absent(),
              }) => RoomActionsCompanion.insert(
                id: id,
                name: name,
                roomId: roomId,
                button: button,
                soundId: soundId,
                destinationId: destinationId,
                priority: priority,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoomActionsTable, RoomAction>(table),
                  $$RoomActionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                roomId = false,
                soundId = false,
                destinationId = false,
                roomActionConditionsRefs = false,
                roomActionEffectsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (roomActionConditionsRefs) db.roomActionConditions,
                    if (roomActionEffectsRefs) db.roomActionEffects,
                  ],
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
                        if (roomId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.roomId,
                            referencedTable: $$RoomActionsTableReferences
                                ._roomIdTable(db),
                            referencedColumn: $$RoomActionsTableReferences
                                ._roomIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (soundId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.soundId,
                            referencedTable: $$RoomActionsTableReferences
                                ._soundIdTable(db),
                            referencedColumn: $$RoomActionsTableReferences
                                ._soundIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (destinationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.destinationId,
                            referencedTable: $$RoomActionsTableReferences
                                ._destinationIdTable(db),
                            referencedColumn: $$RoomActionsTableReferences
                                ._destinationIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (roomActionConditionsRefs)
                        await $_getPrefetchedDataByColumns<
                          RoomAction,
                          $RoomActionsTable,
                          RoomActionCondition,
                          $RoomActionConditionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomActionsTableReferences
                              ._roomActionConditionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomActionsTableReferences(
                                db,
                                table,
                                p0,
                              ).roomActionConditionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_action_id',
                          typedResults: items,
                        ),
                      if (roomActionEffectsRefs)
                        await $_getPrefetchedDataByColumns<
                          RoomAction,
                          $RoomActionsTable,
                          RoomActionEffect,
                          $RoomActionEffectsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomActionsTableReferences
                              ._roomActionEffectsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomActionsTableReferences(
                                db,
                                table,
                                p0,
                              ).roomActionEffectsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_action_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RoomActionsTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $RoomActionsTable,
      RoomAction,
      $$RoomActionsTableFilterComposer,
      $$RoomActionsTableOrderingComposer,
      $$RoomActionsTableAnnotationComposer,
      $$RoomActionsTableCreateCompanionBuilder,
      $$RoomActionsTableUpdateCompanionBuilder,
      (RoomAction, $$RoomActionsTableReferences),
      RoomAction,
      PrefetchHooks Function({
        bool roomId,
        bool soundId,
        bool destinationId,
        bool roomActionConditionsRefs,
        bool roomActionEffectsRefs,
      })
    >;
typedef $$RoomActionConditionsTableCreateCompanionBuilder =
    RoomActionConditionsCompanion Function({
      Value<int> id,
      required int roomActionId,
      required int worldFlagId,
      Value<LogicalOperator> logicalOperator,
      Value<int> value,
    });
typedef $$RoomActionConditionsTableUpdateCompanionBuilder =
    RoomActionConditionsCompanion Function({
      Value<int> id,
      Value<int> roomActionId,
      Value<int> worldFlagId,
      Value<LogicalOperator> logicalOperator,
      Value<int> value,
    });

final class $$RoomActionConditionsTableReferences
    extends
        BaseReferences<
          _$GameDatabase,
          $RoomActionConditionsTable,
          RoomActionCondition
        > {
  $$RoomActionConditionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RoomActionsTable _roomActionIdTable(_$GameDatabase db) => db
      .roomActions
      .createAlias('room_action_conditions__room_action_id__room_actions__id');

  $$RoomActionsTableProcessedTableManager get roomActionId {
    final $_column = $_itemColumn<int>('room_action_id')!;

    final manager = $$RoomActionsTableTableManager(
      $_db,
      $_db.roomActions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomActionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WorldFlagsTable _worldFlagIdTable(_$GameDatabase db) => db.worldFlags
      .createAlias('room_action_conditions__world_flag_id__world_flags__id');

  $$WorldFlagsTableProcessedTableManager get worldFlagId {
    final $_column = $_itemColumn<int>('world_flag_id')!;

    final manager = $$WorldFlagsTableTableManager(
      $_db,
      $_db.worldFlags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_worldFlagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RoomActionConditionsTableFilterComposer
    extends Composer<_$GameDatabase, $RoomActionConditionsTable> {
  $$RoomActionConditionsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<LogicalOperator, LogicalOperator, int>
  get logicalOperator => $composableBuilder(
    column: $table.logicalOperator,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  $$RoomActionsTableFilterComposer get roomActionId {
    final $$RoomActionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomActionId,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableFilterComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableFilterComposer get worldFlagId {
    final $$WorldFlagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableFilterComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomActionConditionsTableOrderingComposer
    extends Composer<_$GameDatabase, $RoomActionConditionsTable> {
  $$RoomActionConditionsTableOrderingComposer({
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

  ColumnOrderings<int> get logicalOperator => $composableBuilder(
    column: $table.logicalOperator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoomActionsTableOrderingComposer get roomActionId {
    final $$RoomActionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomActionId,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableOrderingComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableOrderingComposer get worldFlagId {
    final $$WorldFlagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableOrderingComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomActionConditionsTableAnnotationComposer
    extends Composer<_$GameDatabase, $RoomActionConditionsTable> {
  $$RoomActionConditionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LogicalOperator, int> get logicalOperator =>
      $composableBuilder(
        column: $table.logicalOperator,
        builder: (column) => column,
      );

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  $$RoomActionsTableAnnotationComposer get roomActionId {
    final $$RoomActionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomActionId,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableAnnotationComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableAnnotationComposer get worldFlagId {
    final $$WorldFlagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableAnnotationComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomActionConditionsTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $RoomActionConditionsTable,
          RoomActionCondition,
          $$RoomActionConditionsTableFilterComposer,
          $$RoomActionConditionsTableOrderingComposer,
          $$RoomActionConditionsTableAnnotationComposer,
          $$RoomActionConditionsTableCreateCompanionBuilder,
          $$RoomActionConditionsTableUpdateCompanionBuilder,
          (RoomActionCondition, $$RoomActionConditionsTableReferences),
          RoomActionCondition,
          PrefetchHooks Function({bool roomActionId, bool worldFlagId})
        > {
  $$RoomActionConditionsTableTableManager(
    _$GameDatabase db,
    $RoomActionConditionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomActionConditionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomActionConditionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RoomActionConditionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> roomActionId = const Value.absent(),
                Value<int> worldFlagId = const Value.absent(),
                Value<LogicalOperator> logicalOperator = const Value.absent(),
                Value<int> value = const Value.absent(),
              }) => RoomActionConditionsCompanion(
                id: id,
                roomActionId: roomActionId,
                worldFlagId: worldFlagId,
                logicalOperator: logicalOperator,
                value: value,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int roomActionId,
                required int worldFlagId,
                Value<LogicalOperator> logicalOperator = const Value.absent(),
                Value<int> value = const Value.absent(),
              }) => RoomActionConditionsCompanion.insert(
                id: id,
                roomActionId: roomActionId,
                worldFlagId: worldFlagId,
                logicalOperator: logicalOperator,
                value: value,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoomActionConditionsTable, RoomActionCondition>(
                    table,
                  ),
                  $$RoomActionConditionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomActionId = false, worldFlagId = false}) {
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
                    if (roomActionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomActionId,
                        referencedTable: $$RoomActionConditionsTableReferences
                            ._roomActionIdTable(db),
                        referencedColumn: $$RoomActionConditionsTableReferences
                            ._roomActionIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (worldFlagId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.worldFlagId,
                        referencedTable: $$RoomActionConditionsTableReferences
                            ._worldFlagIdTable(db),
                        referencedColumn: $$RoomActionConditionsTableReferences
                            ._worldFlagIdTable(db)
                            .id,
                      ) as T;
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

typedef $$RoomActionConditionsTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $RoomActionConditionsTable,
      RoomActionCondition,
      $$RoomActionConditionsTableFilterComposer,
      $$RoomActionConditionsTableOrderingComposer,
      $$RoomActionConditionsTableAnnotationComposer,
      $$RoomActionConditionsTableCreateCompanionBuilder,
      $$RoomActionConditionsTableUpdateCompanionBuilder,
      (RoomActionCondition, $$RoomActionConditionsTableReferences),
      RoomActionCondition,
      PrefetchHooks Function({bool roomActionId, bool worldFlagId})
    >;
typedef $$RoomActionEffectsTableCreateCompanionBuilder =
    RoomActionEffectsCompanion Function({
      Value<int> id,
      required int roomActionId,
      required int worldFlagId,
      Value<WorldFlagOperator> operator,
      Value<int?> value,
    });
typedef $$RoomActionEffectsTableUpdateCompanionBuilder =
    RoomActionEffectsCompanion Function({
      Value<int> id,
      Value<int> roomActionId,
      Value<int> worldFlagId,
      Value<WorldFlagOperator> operator,
      Value<int?> value,
    });

final class $$RoomActionEffectsTableReferences
    extends
        BaseReferences<
          _$GameDatabase,
          $RoomActionEffectsTable,
          RoomActionEffect
        > {
  $$RoomActionEffectsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RoomActionsTable _roomActionIdTable(_$GameDatabase db) => db
      .roomActions
      .createAlias('room_action_effects__room_action_id__room_actions__id');

  $$RoomActionsTableProcessedTableManager get roomActionId {
    final $_column = $_itemColumn<int>('room_action_id')!;

    final manager = $$RoomActionsTableTableManager(
      $_db,
      $_db.roomActions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomActionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WorldFlagsTable _worldFlagIdTable(_$GameDatabase db) => db.worldFlags
      .createAlias('room_action_effects__world_flag_id__world_flags__id');

  $$WorldFlagsTableProcessedTableManager get worldFlagId {
    final $_column = $_itemColumn<int>('world_flag_id')!;

    final manager = $$WorldFlagsTableTableManager(
      $_db,
      $_db.worldFlags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_worldFlagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RoomActionEffectsTableFilterComposer
    extends Composer<_$GameDatabase, $RoomActionEffectsTable> {
  $$RoomActionEffectsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<WorldFlagOperator, WorldFlagOperator, int>
  get operator => $composableBuilder(
    column: $table.operator,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  $$RoomActionsTableFilterComposer get roomActionId {
    final $$RoomActionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomActionId,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableFilterComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableFilterComposer get worldFlagId {
    final $$WorldFlagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableFilterComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomActionEffectsTableOrderingComposer
    extends Composer<_$GameDatabase, $RoomActionEffectsTable> {
  $$RoomActionEffectsTableOrderingComposer({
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

  ColumnOrderings<int> get operator => $composableBuilder(
    column: $table.operator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoomActionsTableOrderingComposer get roomActionId {
    final $$RoomActionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomActionId,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableOrderingComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableOrderingComposer get worldFlagId {
    final $$WorldFlagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableOrderingComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomActionEffectsTableAnnotationComposer
    extends Composer<_$GameDatabase, $RoomActionEffectsTable> {
  $$RoomActionEffectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<WorldFlagOperator, int> get operator =>
      $composableBuilder(column: $table.operator, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  $$RoomActionsTableAnnotationComposer get roomActionId {
    final $$RoomActionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomActionId,
      referencedTable: $db.roomActions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomActionsTableAnnotationComposer(
            $db: $db,
            $table: $db.roomActions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableAnnotationComposer get worldFlagId {
    final $$WorldFlagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableAnnotationComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoomActionEffectsTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $RoomActionEffectsTable,
          RoomActionEffect,
          $$RoomActionEffectsTableFilterComposer,
          $$RoomActionEffectsTableOrderingComposer,
          $$RoomActionEffectsTableAnnotationComposer,
          $$RoomActionEffectsTableCreateCompanionBuilder,
          $$RoomActionEffectsTableUpdateCompanionBuilder,
          (RoomActionEffect, $$RoomActionEffectsTableReferences),
          RoomActionEffect,
          PrefetchHooks Function({bool roomActionId, bool worldFlagId})
        > {
  $$RoomActionEffectsTableTableManager(
    _$GameDatabase db,
    $RoomActionEffectsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomActionEffectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomActionEffectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomActionEffectsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> roomActionId = const Value.absent(),
                Value<int> worldFlagId = const Value.absent(),
                Value<WorldFlagOperator> operator = const Value.absent(),
                Value<int?> value = const Value.absent(),
              }) => RoomActionEffectsCompanion(
                id: id,
                roomActionId: roomActionId,
                worldFlagId: worldFlagId,
                operator: operator,
                value: value,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int roomActionId,
                required int worldFlagId,
                Value<WorldFlagOperator> operator = const Value.absent(),
                Value<int?> value = const Value.absent(),
              }) => RoomActionEffectsCompanion.insert(
                id: id,
                roomActionId: roomActionId,
                worldFlagId: worldFlagId,
                operator: operator,
                value: value,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoomActionEffectsTable, RoomActionEffect>(table),
                  $$RoomActionEffectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomActionId = false, worldFlagId = false}) {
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
                    if (roomActionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomActionId,
                        referencedTable: $$RoomActionEffectsTableReferences
                            ._roomActionIdTable(db),
                        referencedColumn: $$RoomActionEffectsTableReferences
                            ._roomActionIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (worldFlagId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.worldFlagId,
                        referencedTable: $$RoomActionEffectsTableReferences
                            ._worldFlagIdTable(db),
                        referencedColumn: $$RoomActionEffectsTableReferences
                            ._worldFlagIdTable(db)
                            .id,
                      ) as T;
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

typedef $$RoomActionEffectsTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $RoomActionEffectsTable,
      RoomActionEffect,
      $$RoomActionEffectsTableFilterComposer,
      $$RoomActionEffectsTableOrderingComposer,
      $$RoomActionEffectsTableAnnotationComposer,
      $$RoomActionEffectsTableCreateCompanionBuilder,
      $$RoomActionEffectsTableUpdateCompanionBuilder,
      (RoomActionEffect, $$RoomActionEffectsTableReferences),
      RoomActionEffect,
      PrefetchHooks Function({bool roomActionId, bool worldFlagId})
    >;
typedef $$StartingPointsTableCreateCompanionBuilder =
    StartingPointsCompanion Function({
      Value<int> id,
      required String name,
      required int roomId,
      Value<bool> forPlayers,
      Value<int?> earconId,
    });
typedef $$StartingPointsTableUpdateCompanionBuilder =
    StartingPointsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> roomId,
      Value<bool> forPlayers,
      Value<int?> earconId,
    });

final class $$StartingPointsTableReferences
    extends
        BaseReferences<_$GameDatabase, $StartingPointsTable, StartingPoint> {
  $$StartingPointsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RoomsTable _roomIdTable(_$GameDatabase db) =>
      db.rooms.createAlias('starting_points__room_id__rooms__id');

  $$RoomsTableProcessedTableManager get roomId {
    final $_column = $_itemColumn<int>('room_id')!;

    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SoundReferencesTable _earconIdTable(_$GameDatabase db) => db
      .soundReferences
      .createAlias('starting_points__earcon_id__sound_references__id');

  $$SoundReferencesTableProcessedTableManager? get earconId {
    final $_column = $_itemColumn<int>('earcon_id');
    if ($_column == null) return null;
    final manager = $$SoundReferencesTableTableManager(
      $_db,
      $_db.soundReferences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_earconIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $StartingPointWorldFlagValuesTable,
    List<StartingPointWorldFlagValue>
  >
  _startingPointWorldFlagValuesRefsTable(_$GameDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.startingPointWorldFlagValues,
        aliasName: 'starting_points__id__starting_point_world_flag_values__starting_point_id',
      );

  $$StartingPointWorldFlagValuesTableProcessedTableManager
  get startingPointWorldFlagValuesRefs {
    final manager = $$StartingPointWorldFlagValuesTableTableManager(
      $_db,
      $_db.startingPointWorldFlagValues,
    ).filter((f) => f.startingPointId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _startingPointWorldFlagValuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StartingPointsTableFilterComposer
    extends Composer<_$GameDatabase, $StartingPointsTable> {
  $$StartingPointsTableFilterComposer({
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

  ColumnFilters<bool> get forPlayers => $composableBuilder(
    column: $table.forPlayers,
    builder: (column) => ColumnFilters(column),
  );

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableFilterComposer get earconId {
    final $$SoundReferencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.earconId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableFilterComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> startingPointWorldFlagValuesRefs(
    Expression<bool> Function(
      $$StartingPointWorldFlagValuesTableFilterComposer f,
    )
    f,
  ) {
    final $$StartingPointWorldFlagValuesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.startingPointWorldFlagValues,
          getReferencedColumn: (t) => t.startingPointId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StartingPointWorldFlagValuesTableFilterComposer(
                $db: $db,
                $table: $db.startingPointWorldFlagValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$StartingPointsTableOrderingComposer
    extends Composer<_$GameDatabase, $StartingPointsTable> {
  $$StartingPointsTableOrderingComposer({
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

  ColumnOrderings<bool> get forPlayers => $composableBuilder(
    column: $table.forPlayers,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableOrderingComposer get earconId {
    final $$SoundReferencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.earconId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableOrderingComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StartingPointsTableAnnotationComposer
    extends Composer<_$GameDatabase, $StartingPointsTable> {
  $$StartingPointsTableAnnotationComposer({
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

  GeneratedColumn<bool> get forPlayers => $composableBuilder(
    column: $table.forPlayers,
    builder: (column) => column,
  );

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SoundReferencesTableAnnotationComposer get earconId {
    final $$SoundReferencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.earconId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableAnnotationComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> startingPointWorldFlagValuesRefs<T extends Object>(
    Expression<T> Function(
      $$StartingPointWorldFlagValuesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$StartingPointWorldFlagValuesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.startingPointWorldFlagValues,
          getReferencedColumn: (t) => t.startingPointId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$StartingPointWorldFlagValuesTableAnnotationComposer(
                $db: $db,
                $table: $db.startingPointWorldFlagValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$StartingPointsTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $StartingPointsTable,
          StartingPoint,
          $$StartingPointsTableFilterComposer,
          $$StartingPointsTableOrderingComposer,
          $$StartingPointsTableAnnotationComposer,
          $$StartingPointsTableCreateCompanionBuilder,
          $$StartingPointsTableUpdateCompanionBuilder,
          (StartingPoint, $$StartingPointsTableReferences),
          StartingPoint,
          PrefetchHooks Function({
            bool roomId,
            bool earconId,
            bool startingPointWorldFlagValuesRefs,
          })
        > {
  $$StartingPointsTableTableManager(
    _$GameDatabase db,
    $StartingPointsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StartingPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StartingPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StartingPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> roomId = const Value.absent(),
                Value<bool> forPlayers = const Value.absent(),
                Value<int?> earconId = const Value.absent(),
              }) => StartingPointsCompanion(
                id: id,
                name: name,
                roomId: roomId,
                forPlayers: forPlayers,
                earconId: earconId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int roomId,
                Value<bool> forPlayers = const Value.absent(),
                Value<int?> earconId = const Value.absent(),
              }) => StartingPointsCompanion.insert(
                id: id,
                name: name,
                roomId: roomId,
                forPlayers: forPlayers,
                earconId: earconId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StartingPointsTable, StartingPoint>(table),
                  $$StartingPointsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                roomId = false,
                earconId = false,
                startingPointWorldFlagValuesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (startingPointWorldFlagValuesRefs)
                      db.startingPointWorldFlagValues,
                  ],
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
                        if (roomId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.roomId,
                            referencedTable: $$StartingPointsTableReferences
                                ._roomIdTable(db),
                            referencedColumn: $$StartingPointsTableReferences
                                ._roomIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (earconId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.earconId,
                            referencedTable: $$StartingPointsTableReferences
                                ._earconIdTable(db),
                            referencedColumn: $$StartingPointsTableReferences
                                ._earconIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (startingPointWorldFlagValuesRefs)
                        await $_getPrefetchedDataByColumns<
                          StartingPoint,
                          $StartingPointsTable,
                          StartingPointWorldFlagValue,
                          $StartingPointWorldFlagValuesTable
                        >(
                          currentTable: table,
                          referencedTable: $$StartingPointsTableReferences
                              ._startingPointWorldFlagValuesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$StartingPointsTableReferences(
                                db,
                                table,
                                p0,
                              ).startingPointWorldFlagValuesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'starting_point_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$StartingPointsTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $StartingPointsTable,
      StartingPoint,
      $$StartingPointsTableFilterComposer,
      $$StartingPointsTableOrderingComposer,
      $$StartingPointsTableAnnotationComposer,
      $$StartingPointsTableCreateCompanionBuilder,
      $$StartingPointsTableUpdateCompanionBuilder,
      (StartingPoint, $$StartingPointsTableReferences),
      StartingPoint,
      PrefetchHooks Function({
        bool roomId,
        bool earconId,
        bool startingPointWorldFlagValuesRefs,
      })
    >;
typedef $$StartingPointWorldFlagValuesTableCreateCompanionBuilder =
    StartingPointWorldFlagValuesCompanion Function({
      Value<int> id,
      required int startingPointId,
      required int worldFlagId,
      required int value,
    });
typedef $$StartingPointWorldFlagValuesTableUpdateCompanionBuilder =
    StartingPointWorldFlagValuesCompanion Function({
      Value<int> id,
      Value<int> startingPointId,
      Value<int> worldFlagId,
      Value<int> value,
    });

final class $$StartingPointWorldFlagValuesTableReferences
    extends
        BaseReferences<
          _$GameDatabase,
          $StartingPointWorldFlagValuesTable,
          StartingPointWorldFlagValue
        > {
  $$StartingPointWorldFlagValuesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $StartingPointsTable _startingPointIdTable(
    _$GameDatabase db,
  ) => db.startingPoints.createAlias(
    'starting_point_world_flag_values__starting_point_id__starting_points__id',
  );

  $$StartingPointsTableProcessedTableManager get startingPointId {
    final $_column = $_itemColumn<int>('starting_point_id')!;

    final manager = $$StartingPointsTableTableManager(
      $_db,
      $_db.startingPoints,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_startingPointIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WorldFlagsTable _worldFlagIdTable(_$GameDatabase db) =>
      db.worldFlags.createAlias(
        'starting_point_world_flag_values__world_flag_id__world_flags__id',
      );

  $$WorldFlagsTableProcessedTableManager get worldFlagId {
    final $_column = $_itemColumn<int>('world_flag_id')!;

    final manager = $$WorldFlagsTableTableManager(
      $_db,
      $_db.worldFlags,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_worldFlagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StartingPointWorldFlagValuesTableFilterComposer
    extends Composer<_$GameDatabase, $StartingPointWorldFlagValuesTable> {
  $$StartingPointWorldFlagValuesTableFilterComposer({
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

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  $$StartingPointsTableFilterComposer get startingPointId {
    final $$StartingPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.startingPointId,
      referencedTable: $db.startingPoints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StartingPointsTableFilterComposer(
            $db: $db,
            $table: $db.startingPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableFilterComposer get worldFlagId {
    final $$WorldFlagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableFilterComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StartingPointWorldFlagValuesTableOrderingComposer
    extends Composer<_$GameDatabase, $StartingPointWorldFlagValuesTable> {
  $$StartingPointWorldFlagValuesTableOrderingComposer({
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

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  $$StartingPointsTableOrderingComposer get startingPointId {
    final $$StartingPointsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.startingPointId,
      referencedTable: $db.startingPoints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StartingPointsTableOrderingComposer(
            $db: $db,
            $table: $db.startingPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableOrderingComposer get worldFlagId {
    final $$WorldFlagsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableOrderingComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StartingPointWorldFlagValuesTableAnnotationComposer
    extends Composer<_$GameDatabase, $StartingPointWorldFlagValuesTable> {
  $$StartingPointWorldFlagValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  $$StartingPointsTableAnnotationComposer get startingPointId {
    final $$StartingPointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.startingPointId,
      referencedTable: $db.startingPoints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StartingPointsTableAnnotationComposer(
            $db: $db,
            $table: $db.startingPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorldFlagsTableAnnotationComposer get worldFlagId {
    final $$WorldFlagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.worldFlagId,
      referencedTable: $db.worldFlags,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorldFlagsTableAnnotationComposer(
            $db: $db,
            $table: $db.worldFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StartingPointWorldFlagValuesTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $StartingPointWorldFlagValuesTable,
          StartingPointWorldFlagValue,
          $$StartingPointWorldFlagValuesTableFilterComposer,
          $$StartingPointWorldFlagValuesTableOrderingComposer,
          $$StartingPointWorldFlagValuesTableAnnotationComposer,
          $$StartingPointWorldFlagValuesTableCreateCompanionBuilder,
          $$StartingPointWorldFlagValuesTableUpdateCompanionBuilder,
          (
            StartingPointWorldFlagValue,
            $$StartingPointWorldFlagValuesTableReferences,
          ),
          StartingPointWorldFlagValue,
          PrefetchHooks Function({bool startingPointId, bool worldFlagId})
        > {
  $$StartingPointWorldFlagValuesTableTableManager(
    _$GameDatabase db,
    $StartingPointWorldFlagValuesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StartingPointWorldFlagValuesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$StartingPointWorldFlagValuesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StartingPointWorldFlagValuesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> startingPointId = const Value.absent(),
                Value<int> worldFlagId = const Value.absent(),
                Value<int> value = const Value.absent(),
              }) => StartingPointWorldFlagValuesCompanion(
                id: id,
                startingPointId: startingPointId,
                worldFlagId: worldFlagId,
                value: value,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int startingPointId,
                required int worldFlagId,
                required int value,
              }) => StartingPointWorldFlagValuesCompanion.insert(
                id: id,
                startingPointId: startingPointId,
                worldFlagId: worldFlagId,
                value: value,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $StartingPointWorldFlagValuesTable,
                    StartingPointWorldFlagValue
                  >(table),
                  $$StartingPointWorldFlagValuesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({startingPointId = false, worldFlagId = false}) {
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
                        if (startingPointId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.startingPointId,
                            referencedTable:
                                $$StartingPointWorldFlagValuesTableReferences
                                    ._startingPointIdTable(db),
                            referencedColumn:
                                $$StartingPointWorldFlagValuesTableReferences
                                    ._startingPointIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (worldFlagId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.worldFlagId,
                            referencedTable:
                                $$StartingPointWorldFlagValuesTableReferences
                                    ._worldFlagIdTable(db),
                            referencedColumn:
                                $$StartingPointWorldFlagValuesTableReferences
                                    ._worldFlagIdTable(db)
                                    .id,
                          ) as T;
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

typedef $$StartingPointWorldFlagValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $StartingPointWorldFlagValuesTable,
      StartingPointWorldFlagValue,
      $$StartingPointWorldFlagValuesTableFilterComposer,
      $$StartingPointWorldFlagValuesTableOrderingComposer,
      $$StartingPointWorldFlagValuesTableAnnotationComposer,
      $$StartingPointWorldFlagValuesTableCreateCompanionBuilder,
      $$StartingPointWorldFlagValuesTableUpdateCompanionBuilder,
      (
        StartingPointWorldFlagValue,
        $$StartingPointWorldFlagValuesTableReferences,
      ),
      StartingPointWorldFlagValue,
      PrefetchHooks Function({bool startingPointId, bool worldFlagId})
    >;
typedef $$GameConfigurationsTableCreateCompanionBuilder =
    GameConfigurationsCompanion Function({
      Value<int> id,
      required String name,
      Value<int?> musicId,
      Value<String> uuid,
      Value<Duration> fadeIn,
      Value<Duration> fadeOut,
    });
typedef $$GameConfigurationsTableUpdateCompanionBuilder =
    GameConfigurationsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int?> musicId,
      Value<String> uuid,
      Value<Duration> fadeIn,
      Value<Duration> fadeOut,
    });

final class $$GameConfigurationsTableReferences
    extends
        BaseReferences<
          _$GameDatabase,
          $GameConfigurationsTable,
          GameConfiguration
        > {
  $$GameConfigurationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SoundReferencesTable _musicIdTable(_$GameDatabase db) => db
      .soundReferences
      .createAlias('game_configurations__music_id__sound_references__id');

  $$SoundReferencesTableProcessedTableManager? get musicId {
    final $_column = $_itemColumn<int>('music_id');
    if ($_column == null) return null;
    final manager = $$SoundReferencesTableTableManager(
      $_db,
      $_db.soundReferences,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_musicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GameConfigurationsTableFilterComposer
    extends Composer<_$GameDatabase, $GameConfigurationsTable> {
  $$GameConfigurationsTableFilterComposer({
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

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Duration, Duration, int> get fadeIn =>
      $composableBuilder(
        column: $table.fadeIn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Duration, Duration, int> get fadeOut =>
      $composableBuilder(
        column: $table.fadeOut,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$SoundReferencesTableFilterComposer get musicId {
    final $$SoundReferencesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.musicId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableFilterComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GameConfigurationsTableOrderingComposer
    extends Composer<_$GameDatabase, $GameConfigurationsTable> {
  $$GameConfigurationsTableOrderingComposer({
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

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fadeIn => $composableBuilder(
    column: $table.fadeIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fadeOut => $composableBuilder(
    column: $table.fadeOut,
    builder: (column) => ColumnOrderings(column),
  );

  $$SoundReferencesTableOrderingComposer get musicId {
    final $$SoundReferencesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.musicId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableOrderingComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GameConfigurationsTableAnnotationComposer
    extends Composer<_$GameDatabase, $GameConfigurationsTable> {
  $$GameConfigurationsTableAnnotationComposer({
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

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Duration, int> get fadeIn =>
      $composableBuilder(column: $table.fadeIn, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Duration, int> get fadeOut =>
      $composableBuilder(column: $table.fadeOut, builder: (column) => column);

  $$SoundReferencesTableAnnotationComposer get musicId {
    final $$SoundReferencesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.musicId,
      referencedTable: $db.soundReferences,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SoundReferencesTableAnnotationComposer(
            $db: $db,
            $table: $db.soundReferences,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GameConfigurationsTableTableManager
    extends
        RootTableManager<
          _$GameDatabase,
          $GameConfigurationsTable,
          GameConfiguration,
          $$GameConfigurationsTableFilterComposer,
          $$GameConfigurationsTableOrderingComposer,
          $$GameConfigurationsTableAnnotationComposer,
          $$GameConfigurationsTableCreateCompanionBuilder,
          $$GameConfigurationsTableUpdateCompanionBuilder,
          (GameConfiguration, $$GameConfigurationsTableReferences),
          GameConfiguration,
          PrefetchHooks Function({bool musicId})
        > {
  $$GameConfigurationsTableTableManager(
    _$GameDatabase db,
    $GameConfigurationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GameConfigurationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GameConfigurationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameConfigurationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> musicId = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<Duration> fadeIn = const Value.absent(),
                Value<Duration> fadeOut = const Value.absent(),
              }) => GameConfigurationsCompanion(
                id: id,
                name: name,
                musicId: musicId,
                uuid: uuid,
                fadeIn: fadeIn,
                fadeOut: fadeOut,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> musicId = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<Duration> fadeIn = const Value.absent(),
                Value<Duration> fadeOut = const Value.absent(),
              }) => GameConfigurationsCompanion.insert(
                id: id,
                name: name,
                musicId: musicId,
                uuid: uuid,
                fadeIn: fadeIn,
                fadeOut: fadeOut,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GameConfigurationsTable, GameConfiguration>(
                    table,
                  ),
                  $$GameConfigurationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({musicId = false}) {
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
                    if (musicId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.musicId,
                        referencedTable: $$GameConfigurationsTableReferences
                            ._musicIdTable(db),
                        referencedColumn: $$GameConfigurationsTableReferences
                            ._musicIdTable(db)
                            .id,
                      ) as T;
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

typedef $$GameConfigurationsTableProcessedTableManager =
    ProcessedTableManager<
      _$GameDatabase,
      $GameConfigurationsTable,
      GameConfiguration,
      $$GameConfigurationsTableFilterComposer,
      $$GameConfigurationsTableOrderingComposer,
      $$GameConfigurationsTableAnnotationComposer,
      $$GameConfigurationsTableCreateCompanionBuilder,
      $$GameConfigurationsTableUpdateCompanionBuilder,
      (GameConfiguration, $$GameConfigurationsTableReferences),
      GameConfiguration,
      PrefetchHooks Function({bool musicId})
    >;

class $GameDatabaseManager {
  final _$GameDatabase _db;
  $GameDatabaseManager(this._db);
  $$SoundCollectionsTableTableManager get soundCollections =>
      $$SoundCollectionsTableTableManager(_db, _db.soundCollections);
  $$SoundDatasTableTableManager get soundDatas =>
      $$SoundDatasTableTableManager(_db, _db.soundDatas);
  $$SoundReferencesTableTableManager get soundReferences =>
      $$SoundReferencesTableTableManager(_db, _db.soundReferences);
  $$ZonesTableTableManager get zones =>
      $$ZonesTableTableManager(_db, _db.zones);
  $$WorldFlagsTableTableManager get worldFlags =>
      $$WorldFlagsTableTableManager(_db, _db.worldFlags);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db, _db.rooms);
  $$RoomActionsTableTableManager get roomActions =>
      $$RoomActionsTableTableManager(_db, _db.roomActions);
  $$RoomActionConditionsTableTableManager get roomActionConditions =>
      $$RoomActionConditionsTableTableManager(_db, _db.roomActionConditions);
  $$RoomActionEffectsTableTableManager get roomActionEffects =>
      $$RoomActionEffectsTableTableManager(_db, _db.roomActionEffects);
  $$StartingPointsTableTableManager get startingPoints =>
      $$StartingPointsTableTableManager(_db, _db.startingPoints);
  $$StartingPointWorldFlagValuesTableTableManager
  get startingPointWorldFlagValues =>
      $$StartingPointWorldFlagValuesTableTableManager(
        _db,
        _db.startingPointWorldFlagValues,
      );
  $$GameConfigurationsTableTableManager get gameConfigurations =>
      $$GameConfigurationsTableTableManager(_db, _db.gameConfigurations);
}
