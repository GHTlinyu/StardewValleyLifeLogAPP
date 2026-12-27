// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'life_log_database.dart';

// ignore_for_file: type=lint
class $GameEventsTable extends GameEvents
    with TableInfo<$GameEventsTable, GameEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GameEventsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saveIdMeta = const VerificationMeta('saveId');
  @override
  late final GeneratedColumn<String> saveId = GeneratedColumn<String>(
    'save_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gameDayMeta = const VerificationMeta(
    'gameDay',
  );
  @override
  late final GeneratedColumn<String> gameDay = GeneratedColumn<String>(
    'game_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gameTimeMeta = const VerificationMeta(
    'gameTime',
  );
  @override
  late final GeneratedColumn<String> gameTime = GeneratedColumn<String>(
    'game_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<String> occurredAt = GeneratedColumn<String>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _whichFarmMeta = const VerificationMeta(
    'whichFarm',
  );
  @override
  late final GeneratedColumn<String> whichFarm = GeneratedColumn<String>(
    'which_farm',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _locationNameMeta = const VerificationMeta(
    'locationName',
  );
  @override
  late final GeneratedColumn<String> locationName = GeneratedColumn<String>(
    'location_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tileXMeta = const VerificationMeta('tileX');
  @override
  late final GeneratedColumn<int> tileX = GeneratedColumn<int>(
    'tile_x',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tileYMeta = const VerificationMeta('tileY');
  @override
  late final GeneratedColumn<int> tileY = GeneratedColumn<int>(
    'tile_y',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherMeta = const VerificationMeta(
    'weather',
  );
  @override
  late final GeneratedColumn<String> weather = GeneratedColumn<String>(
    'weather',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyLuckMeta = const VerificationMeta(
    'dailyLuck',
  );
  @override
  late final GeneratedColumn<double> dailyLuck = GeneratedColumn<double>(
    'daily_luck',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    eventType,
    category,
    saveId,
    gameDay,
    gameTime,
    occurredAt,
    whichFarm,
    locationName,
    tileX,
    tileY,
    weather,
    dailyLuck,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'game_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<GameEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('save_id')) {
      context.handle(
        _saveIdMeta,
        saveId.isAcceptableOrUnknown(data['save_id']!, _saveIdMeta),
      );
    } else if (isInserting) {
      context.missing(_saveIdMeta);
    }
    if (data.containsKey('game_day')) {
      context.handle(
        _gameDayMeta,
        gameDay.isAcceptableOrUnknown(data['game_day']!, _gameDayMeta),
      );
    } else if (isInserting) {
      context.missing(_gameDayMeta);
    }
    if (data.containsKey('game_time')) {
      context.handle(
        _gameTimeMeta,
        gameTime.isAcceptableOrUnknown(data['game_time']!, _gameTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_gameTimeMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('which_farm')) {
      context.handle(
        _whichFarmMeta,
        whichFarm.isAcceptableOrUnknown(data['which_farm']!, _whichFarmMeta),
      );
    }
    if (data.containsKey('location_name')) {
      context.handle(
        _locationNameMeta,
        locationName.isAcceptableOrUnknown(
          data['location_name']!,
          _locationNameMeta,
        ),
      );
    }
    if (data.containsKey('tile_x')) {
      context.handle(
        _tileXMeta,
        tileX.isAcceptableOrUnknown(data['tile_x']!, _tileXMeta),
      );
    }
    if (data.containsKey('tile_y')) {
      context.handle(
        _tileYMeta,
        tileY.isAcceptableOrUnknown(data['tile_y']!, _tileYMeta),
      );
    }
    if (data.containsKey('weather')) {
      context.handle(
        _weatherMeta,
        weather.isAcceptableOrUnknown(data['weather']!, _weatherMeta),
      );
    }
    if (data.containsKey('daily_luck')) {
      context.handle(
        _dailyLuckMeta,
        dailyLuck.isAcceptableOrUnknown(data['daily_luck']!, _dailyLuckMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GameEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GameEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      saveId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}save_id'],
      )!,
      gameDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}game_day'],
      )!,
      gameTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}game_time'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}occurred_at'],
      )!,
      whichFarm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}which_farm'],
      )!,
      locationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_name'],
      ),
      tileX: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tile_x'],
      ),
      tileY: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tile_y'],
      ),
      weather: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weather'],
      ),
      dailyLuck: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_luck'],
      ),
    );
  }

  @override
  $GameEventsTable createAlias(String alias) {
    return $GameEventsTable(attachedDatabase, alias);
  }
}

class GameEvent extends DataClass implements Insertable<GameEvent> {
  final int id;
  final String eventType;
  final String category;
  final String saveId;
  final String gameDay;
  final String gameTime;

  /// 现实时间，按 ISO 8601 文本存储（Microsoft.Data.Sqlite 默认格式）。
  final String occurredAt;
  final String whichFarm;
  final String? locationName;
  final int? tileX;
  final int? tileY;

  /// 事件发生地点上下文的天气代码（sunny/rainy/stormy/snowy/windy/green_rain）。
  final String? weather;

  /// 玩家当天运势原始数值（Game1.player.DailyLuck，通常范围 -0.2~0.2）。
  final double? dailyLuck;
  const GameEvent({
    required this.id,
    required this.eventType,
    required this.category,
    required this.saveId,
    required this.gameDay,
    required this.gameTime,
    required this.occurredAt,
    required this.whichFarm,
    this.locationName,
    this.tileX,
    this.tileY,
    this.weather,
    this.dailyLuck,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['event_type'] = Variable<String>(eventType);
    map['category'] = Variable<String>(category);
    map['save_id'] = Variable<String>(saveId);
    map['game_day'] = Variable<String>(gameDay);
    map['game_time'] = Variable<String>(gameTime);
    map['occurred_at'] = Variable<String>(occurredAt);
    map['which_farm'] = Variable<String>(whichFarm);
    if (!nullToAbsent || locationName != null) {
      map['location_name'] = Variable<String>(locationName);
    }
    if (!nullToAbsent || tileX != null) {
      map['tile_x'] = Variable<int>(tileX);
    }
    if (!nullToAbsent || tileY != null) {
      map['tile_y'] = Variable<int>(tileY);
    }
    if (!nullToAbsent || weather != null) {
      map['weather'] = Variable<String>(weather);
    }
    if (!nullToAbsent || dailyLuck != null) {
      map['daily_luck'] = Variable<double>(dailyLuck);
    }
    return map;
  }

  GameEventsCompanion toCompanion(bool nullToAbsent) {
    return GameEventsCompanion(
      id: Value(id),
      eventType: Value(eventType),
      category: Value(category),
      saveId: Value(saveId),
      gameDay: Value(gameDay),
      gameTime: Value(gameTime),
      occurredAt: Value(occurredAt),
      whichFarm: Value(whichFarm),
      locationName: locationName == null && nullToAbsent
          ? const Value.absent()
          : Value(locationName),
      tileX: tileX == null && nullToAbsent
          ? const Value.absent()
          : Value(tileX),
      tileY: tileY == null && nullToAbsent
          ? const Value.absent()
          : Value(tileY),
      weather: weather == null && nullToAbsent
          ? const Value.absent()
          : Value(weather),
      dailyLuck: dailyLuck == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyLuck),
    );
  }

  factory GameEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GameEvent(
      id: serializer.fromJson<int>(json['id']),
      eventType: serializer.fromJson<String>(json['eventType']),
      category: serializer.fromJson<String>(json['category']),
      saveId: serializer.fromJson<String>(json['saveId']),
      gameDay: serializer.fromJson<String>(json['gameDay']),
      gameTime: serializer.fromJson<String>(json['gameTime']),
      occurredAt: serializer.fromJson<String>(json['occurredAt']),
      whichFarm: serializer.fromJson<String>(json['whichFarm']),
      locationName: serializer.fromJson<String?>(json['locationName']),
      tileX: serializer.fromJson<int?>(json['tileX']),
      tileY: serializer.fromJson<int?>(json['tileY']),
      weather: serializer.fromJson<String?>(json['weather']),
      dailyLuck: serializer.fromJson<double?>(json['dailyLuck']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'eventType': serializer.toJson<String>(eventType),
      'category': serializer.toJson<String>(category),
      'saveId': serializer.toJson<String>(saveId),
      'gameDay': serializer.toJson<String>(gameDay),
      'gameTime': serializer.toJson<String>(gameTime),
      'occurredAt': serializer.toJson<String>(occurredAt),
      'whichFarm': serializer.toJson<String>(whichFarm),
      'locationName': serializer.toJson<String?>(locationName),
      'tileX': serializer.toJson<int?>(tileX),
      'tileY': serializer.toJson<int?>(tileY),
      'weather': serializer.toJson<String?>(weather),
      'dailyLuck': serializer.toJson<double?>(dailyLuck),
    };
  }

  GameEvent copyWith({
    int? id,
    String? eventType,
    String? category,
    String? saveId,
    String? gameDay,
    String? gameTime,
    String? occurredAt,
    String? whichFarm,
    Value<String?> locationName = const Value.absent(),
    Value<int?> tileX = const Value.absent(),
    Value<int?> tileY = const Value.absent(),
    Value<String?> weather = const Value.absent(),
    Value<double?> dailyLuck = const Value.absent(),
  }) => GameEvent(
    id: id ?? this.id,
    eventType: eventType ?? this.eventType,
    category: category ?? this.category,
    saveId: saveId ?? this.saveId,
    gameDay: gameDay ?? this.gameDay,
    gameTime: gameTime ?? this.gameTime,
    occurredAt: occurredAt ?? this.occurredAt,
    whichFarm: whichFarm ?? this.whichFarm,
    locationName: locationName.present ? locationName.value : this.locationName,
    tileX: tileX.present ? tileX.value : this.tileX,
    tileY: tileY.present ? tileY.value : this.tileY,
    weather: weather.present ? weather.value : this.weather,
    dailyLuck: dailyLuck.present ? dailyLuck.value : this.dailyLuck,
  );
  GameEvent copyWithCompanion(GameEventsCompanion data) {
    return GameEvent(
      id: data.id.present ? data.id.value : this.id,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      category: data.category.present ? data.category.value : this.category,
      saveId: data.saveId.present ? data.saveId.value : this.saveId,
      gameDay: data.gameDay.present ? data.gameDay.value : this.gameDay,
      gameTime: data.gameTime.present ? data.gameTime.value : this.gameTime,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      whichFarm: data.whichFarm.present ? data.whichFarm.value : this.whichFarm,
      locationName: data.locationName.present
          ? data.locationName.value
          : this.locationName,
      tileX: data.tileX.present ? data.tileX.value : this.tileX,
      tileY: data.tileY.present ? data.tileY.value : this.tileY,
      weather: data.weather.present ? data.weather.value : this.weather,
      dailyLuck: data.dailyLuck.present ? data.dailyLuck.value : this.dailyLuck,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GameEvent(')
          ..write('id: $id, ')
          ..write('eventType: $eventType, ')
          ..write('category: $category, ')
          ..write('saveId: $saveId, ')
          ..write('gameDay: $gameDay, ')
          ..write('gameTime: $gameTime, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('whichFarm: $whichFarm, ')
          ..write('locationName: $locationName, ')
          ..write('tileX: $tileX, ')
          ..write('tileY: $tileY, ')
          ..write('weather: $weather, ')
          ..write('dailyLuck: $dailyLuck')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    eventType,
    category,
    saveId,
    gameDay,
    gameTime,
    occurredAt,
    whichFarm,
    locationName,
    tileX,
    tileY,
    weather,
    dailyLuck,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GameEvent &&
          other.id == this.id &&
          other.eventType == this.eventType &&
          other.category == this.category &&
          other.saveId == this.saveId &&
          other.gameDay == this.gameDay &&
          other.gameTime == this.gameTime &&
          other.occurredAt == this.occurredAt &&
          other.whichFarm == this.whichFarm &&
          other.locationName == this.locationName &&
          other.tileX == this.tileX &&
          other.tileY == this.tileY &&
          other.weather == this.weather &&
          other.dailyLuck == this.dailyLuck);
}

class GameEventsCompanion extends UpdateCompanion<GameEvent> {
  final Value<int> id;
  final Value<String> eventType;
  final Value<String> category;
  final Value<String> saveId;
  final Value<String> gameDay;
  final Value<String> gameTime;
  final Value<String> occurredAt;
  final Value<String> whichFarm;
  final Value<String?> locationName;
  final Value<int?> tileX;
  final Value<int?> tileY;
  final Value<String?> weather;
  final Value<double?> dailyLuck;
  const GameEventsCompanion({
    this.id = const Value.absent(),
    this.eventType = const Value.absent(),
    this.category = const Value.absent(),
    this.saveId = const Value.absent(),
    this.gameDay = const Value.absent(),
    this.gameTime = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.whichFarm = const Value.absent(),
    this.locationName = const Value.absent(),
    this.tileX = const Value.absent(),
    this.tileY = const Value.absent(),
    this.weather = const Value.absent(),
    this.dailyLuck = const Value.absent(),
  });
  GameEventsCompanion.insert({
    this.id = const Value.absent(),
    required String eventType,
    required String category,
    required String saveId,
    required String gameDay,
    required String gameTime,
    required String occurredAt,
    this.whichFarm = const Value.absent(),
    this.locationName = const Value.absent(),
    this.tileX = const Value.absent(),
    this.tileY = const Value.absent(),
    this.weather = const Value.absent(),
    this.dailyLuck = const Value.absent(),
  }) : eventType = Value(eventType),
       category = Value(category),
       saveId = Value(saveId),
       gameDay = Value(gameDay),
       gameTime = Value(gameTime),
       occurredAt = Value(occurredAt);
  static Insertable<GameEvent> custom({
    Expression<int>? id,
    Expression<String>? eventType,
    Expression<String>? category,
    Expression<String>? saveId,
    Expression<String>? gameDay,
    Expression<String>? gameTime,
    Expression<String>? occurredAt,
    Expression<String>? whichFarm,
    Expression<String>? locationName,
    Expression<int>? tileX,
    Expression<int>? tileY,
    Expression<String>? weather,
    Expression<double>? dailyLuck,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventType != null) 'event_type': eventType,
      if (category != null) 'category': category,
      if (saveId != null) 'save_id': saveId,
      if (gameDay != null) 'game_day': gameDay,
      if (gameTime != null) 'game_time': gameTime,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (whichFarm != null) 'which_farm': whichFarm,
      if (locationName != null) 'location_name': locationName,
      if (tileX != null) 'tile_x': tileX,
      if (tileY != null) 'tile_y': tileY,
      if (weather != null) 'weather': weather,
      if (dailyLuck != null) 'daily_luck': dailyLuck,
    });
  }

  GameEventsCompanion copyWith({
    Value<int>? id,
    Value<String>? eventType,
    Value<String>? category,
    Value<String>? saveId,
    Value<String>? gameDay,
    Value<String>? gameTime,
    Value<String>? occurredAt,
    Value<String>? whichFarm,
    Value<String?>? locationName,
    Value<int?>? tileX,
    Value<int?>? tileY,
    Value<String?>? weather,
    Value<double?>? dailyLuck,
  }) {
    return GameEventsCompanion(
      id: id ?? this.id,
      eventType: eventType ?? this.eventType,
      category: category ?? this.category,
      saveId: saveId ?? this.saveId,
      gameDay: gameDay ?? this.gameDay,
      gameTime: gameTime ?? this.gameTime,
      occurredAt: occurredAt ?? this.occurredAt,
      whichFarm: whichFarm ?? this.whichFarm,
      locationName: locationName ?? this.locationName,
      tileX: tileX ?? this.tileX,
      tileY: tileY ?? this.tileY,
      weather: weather ?? this.weather,
      dailyLuck: dailyLuck ?? this.dailyLuck,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (saveId.present) {
      map['save_id'] = Variable<String>(saveId.value);
    }
    if (gameDay.present) {
      map['game_day'] = Variable<String>(gameDay.value);
    }
    if (gameTime.present) {
      map['game_time'] = Variable<String>(gameTime.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<String>(occurredAt.value);
    }
    if (whichFarm.present) {
      map['which_farm'] = Variable<String>(whichFarm.value);
    }
    if (locationName.present) {
      map['location_name'] = Variable<String>(locationName.value);
    }
    if (tileX.present) {
      map['tile_x'] = Variable<int>(tileX.value);
    }
    if (tileY.present) {
      map['tile_y'] = Variable<int>(tileY.value);
    }
    if (weather.present) {
      map['weather'] = Variable<String>(weather.value);
    }
    if (dailyLuck.present) {
      map['daily_luck'] = Variable<double>(dailyLuck.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GameEventsCompanion(')
          ..write('id: $id, ')
          ..write('eventType: $eventType, ')
          ..write('category: $category, ')
          ..write('saveId: $saveId, ')
          ..write('gameDay: $gameDay, ')
          ..write('gameTime: $gameTime, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('whichFarm: $whichFarm, ')
          ..write('locationName: $locationName, ')
          ..write('tileX: $tileX, ')
          ..write('tileY: $tileY, ')
          ..write('weather: $weather, ')
          ..write('dailyLuck: $dailyLuck')
          ..write(')'))
        .toString();
  }
}

class $NpcDialogueEventDetailsTable extends NpcDialogueEventDetails
    with TableInfo<$NpcDialogueEventDetailsTable, NpcDialogueEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NpcDialogueEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcNameMeta = const VerificationMeta(
    'npcName',
  );
  @override
  late final GeneratedColumn<String> npcName = GeneratedColumn<String>(
    'npc_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcDisplayNameMeta = const VerificationMeta(
    'npcDisplayName',
  );
  @override
  late final GeneratedColumn<String> npcDisplayName = GeneratedColumn<String>(
    'npc_display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dialogueTextMeta = const VerificationMeta(
    'dialogueText',
  );
  @override
  late final GeneratedColumn<String> dialogueText = GeneratedColumn<String>(
    'dialogue_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    npcName,
    npcDisplayName,
    dialogueText,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'npc_dialogue_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<NpcDialogueEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('npc_name')) {
      context.handle(
        _npcNameMeta,
        npcName.isAcceptableOrUnknown(data['npc_name']!, _npcNameMeta),
      );
    } else if (isInserting) {
      context.missing(_npcNameMeta);
    }
    if (data.containsKey('npc_display_name')) {
      context.handle(
        _npcDisplayNameMeta,
        npcDisplayName.isAcceptableOrUnknown(
          data['npc_display_name']!,
          _npcDisplayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_npcDisplayNameMeta);
    }
    if (data.containsKey('dialogue_text')) {
      context.handle(
        _dialogueTextMeta,
        dialogueText.isAcceptableOrUnknown(
          data['dialogue_text']!,
          _dialogueTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dialogueTextMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NpcDialogueEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NpcDialogueEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      npcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_name'],
      )!,
      npcDisplayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_display_name'],
      )!,
      dialogueText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dialogue_text'],
      )!,
    );
  }

  @override
  $NpcDialogueEventDetailsTable createAlias(String alias) {
    return $NpcDialogueEventDetailsTable(attachedDatabase, alias);
  }
}

class NpcDialogueEventDetail extends DataClass
    implements Insertable<NpcDialogueEventDetail> {
  final int id;
  final int gameEventId;
  final String npcName;
  final String npcDisplayName;
  final String dialogueText;
  const NpcDialogueEventDetail({
    required this.id,
    required this.gameEventId,
    required this.npcName,
    required this.npcDisplayName,
    required this.dialogueText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['npc_name'] = Variable<String>(npcName);
    map['npc_display_name'] = Variable<String>(npcDisplayName);
    map['dialogue_text'] = Variable<String>(dialogueText);
    return map;
  }

  NpcDialogueEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return NpcDialogueEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      npcName: Value(npcName),
      npcDisplayName: Value(npcDisplayName),
      dialogueText: Value(dialogueText),
    );
  }

  factory NpcDialogueEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NpcDialogueEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      npcName: serializer.fromJson<String>(json['npcName']),
      npcDisplayName: serializer.fromJson<String>(json['npcDisplayName']),
      dialogueText: serializer.fromJson<String>(json['dialogueText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'npcName': serializer.toJson<String>(npcName),
      'npcDisplayName': serializer.toJson<String>(npcDisplayName),
      'dialogueText': serializer.toJson<String>(dialogueText),
    };
  }

  NpcDialogueEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? npcName,
    String? npcDisplayName,
    String? dialogueText,
  }) => NpcDialogueEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    npcName: npcName ?? this.npcName,
    npcDisplayName: npcDisplayName ?? this.npcDisplayName,
    dialogueText: dialogueText ?? this.dialogueText,
  );
  NpcDialogueEventDetail copyWithCompanion(
    NpcDialogueEventDetailsCompanion data,
  ) {
    return NpcDialogueEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      npcName: data.npcName.present ? data.npcName.value : this.npcName,
      npcDisplayName: data.npcDisplayName.present
          ? data.npcDisplayName.value
          : this.npcDisplayName,
      dialogueText: data.dialogueText.present
          ? data.dialogueText.value
          : this.dialogueText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NpcDialogueEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('npcName: $npcName, ')
          ..write('npcDisplayName: $npcDisplayName, ')
          ..write('dialogueText: $dialogueText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, npcName, npcDisplayName, dialogueText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NpcDialogueEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.npcName == this.npcName &&
          other.npcDisplayName == this.npcDisplayName &&
          other.dialogueText == this.dialogueText);
}

class NpcDialogueEventDetailsCompanion
    extends UpdateCompanion<NpcDialogueEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> npcName;
  final Value<String> npcDisplayName;
  final Value<String> dialogueText;
  const NpcDialogueEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.npcName = const Value.absent(),
    this.npcDisplayName = const Value.absent(),
    this.dialogueText = const Value.absent(),
  });
  NpcDialogueEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String npcName,
    required String npcDisplayName,
    required String dialogueText,
  }) : gameEventId = Value(gameEventId),
       npcName = Value(npcName),
       npcDisplayName = Value(npcDisplayName),
       dialogueText = Value(dialogueText);
  static Insertable<NpcDialogueEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? npcName,
    Expression<String>? npcDisplayName,
    Expression<String>? dialogueText,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (npcName != null) 'npc_name': npcName,
      if (npcDisplayName != null) 'npc_display_name': npcDisplayName,
      if (dialogueText != null) 'dialogue_text': dialogueText,
    });
  }

  NpcDialogueEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? npcName,
    Value<String>? npcDisplayName,
    Value<String>? dialogueText,
  }) {
    return NpcDialogueEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      npcName: npcName ?? this.npcName,
      npcDisplayName: npcDisplayName ?? this.npcDisplayName,
      dialogueText: dialogueText ?? this.dialogueText,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (npcName.present) {
      map['npc_name'] = Variable<String>(npcName.value);
    }
    if (npcDisplayName.present) {
      map['npc_display_name'] = Variable<String>(npcDisplayName.value);
    }
    if (dialogueText.present) {
      map['dialogue_text'] = Variable<String>(dialogueText.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NpcDialogueEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('npcName: $npcName, ')
          ..write('npcDisplayName: $npcDisplayName, ')
          ..write('dialogueText: $dialogueText')
          ..write(')'))
        .toString();
  }
}

class $HoeDiggingEventDetailsTable extends HoeDiggingEventDetails
    with TableInfo<$HoeDiggingEventDetailsTable, HoeDiggingEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HoeDiggingEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hoeLevelMeta = const VerificationMeta(
    'hoeLevel',
  );
  @override
  late final GeneratedColumn<int> hoeLevel = GeneratedColumn<int>(
    'hoe_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _staminaCostMeta = const VerificationMeta(
    'staminaCost',
  );
  @override
  late final GeneratedColumn<double> staminaCost = GeneratedColumn<double>(
    'stamina_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isChargedMeta = const VerificationMeta(
    'isCharged',
  );
  @override
  late final GeneratedColumn<bool> isCharged = GeneratedColumn<bool>(
    'is_charged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_charged" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    hoeLevel,
    staminaCost,
    isCharged,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hoe_digging_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<HoeDiggingEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('hoe_level')) {
      context.handle(
        _hoeLevelMeta,
        hoeLevel.isAcceptableOrUnknown(data['hoe_level']!, _hoeLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_hoeLevelMeta);
    }
    if (data.containsKey('stamina_cost')) {
      context.handle(
        _staminaCostMeta,
        staminaCost.isAcceptableOrUnknown(
          data['stamina_cost']!,
          _staminaCostMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_staminaCostMeta);
    }
    if (data.containsKey('is_charged')) {
      context.handle(
        _isChargedMeta,
        isCharged.isAcceptableOrUnknown(data['is_charged']!, _isChargedMeta),
      );
    } else if (isInserting) {
      context.missing(_isChargedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HoeDiggingEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HoeDiggingEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      hoeLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hoe_level'],
      )!,
      staminaCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stamina_cost'],
      )!,
      isCharged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_charged'],
      )!,
    );
  }

  @override
  $HoeDiggingEventDetailsTable createAlias(String alias) {
    return $HoeDiggingEventDetailsTable(attachedDatabase, alias);
  }
}

class HoeDiggingEventDetail extends DataClass
    implements Insertable<HoeDiggingEventDetail> {
  final int id;
  final int gameEventId;
  final int hoeLevel;
  final double staminaCost;
  final bool isCharged;
  const HoeDiggingEventDetail({
    required this.id,
    required this.gameEventId,
    required this.hoeLevel,
    required this.staminaCost,
    required this.isCharged,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['hoe_level'] = Variable<int>(hoeLevel);
    map['stamina_cost'] = Variable<double>(staminaCost);
    map['is_charged'] = Variable<bool>(isCharged);
    return map;
  }

  HoeDiggingEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return HoeDiggingEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      hoeLevel: Value(hoeLevel),
      staminaCost: Value(staminaCost),
      isCharged: Value(isCharged),
    );
  }

  factory HoeDiggingEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HoeDiggingEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      hoeLevel: serializer.fromJson<int>(json['hoeLevel']),
      staminaCost: serializer.fromJson<double>(json['staminaCost']),
      isCharged: serializer.fromJson<bool>(json['isCharged']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'hoeLevel': serializer.toJson<int>(hoeLevel),
      'staminaCost': serializer.toJson<double>(staminaCost),
      'isCharged': serializer.toJson<bool>(isCharged),
    };
  }

  HoeDiggingEventDetail copyWith({
    int? id,
    int? gameEventId,
    int? hoeLevel,
    double? staminaCost,
    bool? isCharged,
  }) => HoeDiggingEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    hoeLevel: hoeLevel ?? this.hoeLevel,
    staminaCost: staminaCost ?? this.staminaCost,
    isCharged: isCharged ?? this.isCharged,
  );
  HoeDiggingEventDetail copyWithCompanion(
    HoeDiggingEventDetailsCompanion data,
  ) {
    return HoeDiggingEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      hoeLevel: data.hoeLevel.present ? data.hoeLevel.value : this.hoeLevel,
      staminaCost: data.staminaCost.present
          ? data.staminaCost.value
          : this.staminaCost,
      isCharged: data.isCharged.present ? data.isCharged.value : this.isCharged,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HoeDiggingEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('hoeLevel: $hoeLevel, ')
          ..write('staminaCost: $staminaCost, ')
          ..write('isCharged: $isCharged')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, hoeLevel, staminaCost, isCharged);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HoeDiggingEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.hoeLevel == this.hoeLevel &&
          other.staminaCost == this.staminaCost &&
          other.isCharged == this.isCharged);
}

class HoeDiggingEventDetailsCompanion
    extends UpdateCompanion<HoeDiggingEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<int> hoeLevel;
  final Value<double> staminaCost;
  final Value<bool> isCharged;
  const HoeDiggingEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.hoeLevel = const Value.absent(),
    this.staminaCost = const Value.absent(),
    this.isCharged = const Value.absent(),
  });
  HoeDiggingEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required int hoeLevel,
    required double staminaCost,
    required bool isCharged,
  }) : gameEventId = Value(gameEventId),
       hoeLevel = Value(hoeLevel),
       staminaCost = Value(staminaCost),
       isCharged = Value(isCharged);
  static Insertable<HoeDiggingEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<int>? hoeLevel,
    Expression<double>? staminaCost,
    Expression<bool>? isCharged,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (hoeLevel != null) 'hoe_level': hoeLevel,
      if (staminaCost != null) 'stamina_cost': staminaCost,
      if (isCharged != null) 'is_charged': isCharged,
    });
  }

  HoeDiggingEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<int>? hoeLevel,
    Value<double>? staminaCost,
    Value<bool>? isCharged,
  }) {
    return HoeDiggingEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      hoeLevel: hoeLevel ?? this.hoeLevel,
      staminaCost: staminaCost ?? this.staminaCost,
      isCharged: isCharged ?? this.isCharged,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (hoeLevel.present) {
      map['hoe_level'] = Variable<int>(hoeLevel.value);
    }
    if (staminaCost.present) {
      map['stamina_cost'] = Variable<double>(staminaCost.value);
    }
    if (isCharged.present) {
      map['is_charged'] = Variable<bool>(isCharged.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HoeDiggingEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('hoeLevel: $hoeLevel, ')
          ..write('staminaCost: $staminaCost, ')
          ..write('isCharged: $isCharged')
          ..write(')'))
        .toString();
  }
}

class $HoeDiggingEventDropsTable extends HoeDiggingEventDrops
    with TableInfo<$HoeDiggingEventDropsTable, HoeDiggingEventDrop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HoeDiggingEventDropsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hoe_digging_event_drops';
  @override
  VerificationContext validateIntegrity(
    Insertable<HoeDiggingEventDrop> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HoeDiggingEventDrop map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HoeDiggingEventDrop(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $HoeDiggingEventDropsTable createAlias(String alias) {
    return $HoeDiggingEventDropsTable(attachedDatabase, alias);
  }
}

class HoeDiggingEventDrop extends DataClass
    implements Insertable<HoeDiggingEventDrop> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  const HoeDiggingEventDrop({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  HoeDiggingEventDropsCompanion toCompanion(bool nullToAbsent) {
    return HoeDiggingEventDropsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory HoeDiggingEventDrop.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HoeDiggingEventDrop(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  HoeDiggingEventDrop copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
  }) => HoeDiggingEventDrop(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  HoeDiggingEventDrop copyWithCompanion(HoeDiggingEventDropsCompanion data) {
    return HoeDiggingEventDrop(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HoeDiggingEventDrop(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, quantity, quality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HoeDiggingEventDrop &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class HoeDiggingEventDropsCompanion
    extends UpdateCompanion<HoeDiggingEventDrop> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  const HoeDiggingEventDropsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  HoeDiggingEventDropsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<HoeDiggingEventDrop> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  HoeDiggingEventDropsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return HoeDiggingEventDropsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HoeDiggingEventDropsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $ItemPurchasedEventDetailsTable extends ItemPurchasedEventDetails
    with TableInfo<$ItemPurchasedEventDetailsTable, ItemPurchasedEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemPurchasedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMeta = const VerificationMeta(
    'unitPrice',
  );
  @override
  late final GeneratedColumn<int> unitPrice = GeneratedColumn<int>(
    'unit_price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalPriceMeta = const VerificationMeta(
    'totalPrice',
  );
  @override
  late final GeneratedColumn<int> totalPrice = GeneratedColumn<int>(
    'total_price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shopIdMeta = const VerificationMeta('shopId');
  @override
  late final GeneratedColumn<String> shopId = GeneratedColumn<String>(
    'shop_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shopNameMeta = const VerificationMeta(
    'shopName',
  );
  @override
  late final GeneratedColumn<String> shopName = GeneratedColumn<String>(
    'shop_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    unitPrice,
    totalPrice,
    shopId,
    shopName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_purchased_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemPurchasedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('unit_price')) {
      context.handle(
        _unitPriceMeta,
        unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    if (data.containsKey('total_price')) {
      context.handle(
        _totalPriceMeta,
        totalPrice.isAcceptableOrUnknown(data['total_price']!, _totalPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_totalPriceMeta);
    }
    if (data.containsKey('shop_id')) {
      context.handle(
        _shopIdMeta,
        shopId.isAcceptableOrUnknown(data['shop_id']!, _shopIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shopIdMeta);
    }
    if (data.containsKey('shop_name')) {
      context.handle(
        _shopNameMeta,
        shopName.isAcceptableOrUnknown(data['shop_name']!, _shopNameMeta),
      );
    } else if (isInserting) {
      context.missing(_shopNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemPurchasedEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemPurchasedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      unitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price'],
      )!,
      totalPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_price'],
      )!,
      shopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shop_id'],
      )!,
      shopName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shop_name'],
      )!,
    );
  }

  @override
  $ItemPurchasedEventDetailsTable createAlias(String alias) {
    return $ItemPurchasedEventDetailsTable(attachedDatabase, alias);
  }
}

class ItemPurchasedEventDetail extends DataClass
    implements Insertable<ItemPurchasedEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  final int unitPrice;
  final int totalPrice;
  final String shopId;
  final String shopName;
  const ItemPurchasedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
    required this.unitPrice,
    required this.totalPrice,
    required this.shopId,
    required this.shopName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    map['unit_price'] = Variable<int>(unitPrice);
    map['total_price'] = Variable<int>(totalPrice);
    map['shop_id'] = Variable<String>(shopId);
    map['shop_name'] = Variable<String>(shopName);
    return map;
  }

  ItemPurchasedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return ItemPurchasedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
      unitPrice: Value(unitPrice),
      totalPrice: Value(totalPrice),
      shopId: Value(shopId),
      shopName: Value(shopName),
    );
  }

  factory ItemPurchasedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemPurchasedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
      unitPrice: serializer.fromJson<int>(json['unitPrice']),
      totalPrice: serializer.fromJson<int>(json['totalPrice']),
      shopId: serializer.fromJson<String>(json['shopId']),
      shopName: serializer.fromJson<String>(json['shopName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
      'unitPrice': serializer.toJson<int>(unitPrice),
      'totalPrice': serializer.toJson<int>(totalPrice),
      'shopId': serializer.toJson<String>(shopId),
      'shopName': serializer.toJson<String>(shopName),
    };
  }

  ItemPurchasedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
    int? unitPrice,
    int? totalPrice,
    String? shopId,
    String? shopName,
  }) => ItemPurchasedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
    unitPrice: unitPrice ?? this.unitPrice,
    totalPrice: totalPrice ?? this.totalPrice,
    shopId: shopId ?? this.shopId,
    shopName: shopName ?? this.shopName,
  );
  ItemPurchasedEventDetail copyWithCompanion(
    ItemPurchasedEventDetailsCompanion data,
  ) {
    return ItemPurchasedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      totalPrice: data.totalPrice.present
          ? data.totalPrice.value
          : this.totalPrice,
      shopId: data.shopId.present ? data.shopId.value : this.shopId,
      shopName: data.shopName.present ? data.shopName.value : this.shopName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemPurchasedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('shopId: $shopId, ')
          ..write('shopName: $shopName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    unitPrice,
    totalPrice,
    shopId,
    shopName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemPurchasedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality &&
          other.unitPrice == this.unitPrice &&
          other.totalPrice == this.totalPrice &&
          other.shopId == this.shopId &&
          other.shopName == this.shopName);
}

class ItemPurchasedEventDetailsCompanion
    extends UpdateCompanion<ItemPurchasedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  final Value<int> unitPrice;
  final Value<int> totalPrice;
  final Value<String> shopId;
  final Value<String> shopName;
  const ItemPurchasedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.totalPrice = const Value.absent(),
    this.shopId = const Value.absent(),
    this.shopName = const Value.absent(),
  });
  ItemPurchasedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
    required int unitPrice,
    required int totalPrice,
    required String shopId,
    required String shopName,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality),
       unitPrice = Value(unitPrice),
       totalPrice = Value(totalPrice),
       shopId = Value(shopId),
       shopName = Value(shopName);
  static Insertable<ItemPurchasedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
    Expression<int>? unitPrice,
    Expression<int>? totalPrice,
    Expression<String>? shopId,
    Expression<String>? shopName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (totalPrice != null) 'total_price': totalPrice,
      if (shopId != null) 'shop_id': shopId,
      if (shopName != null) 'shop_name': shopName,
    });
  }

  ItemPurchasedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
    Value<int>? unitPrice,
    Value<int>? totalPrice,
    Value<String>? shopId,
    Value<String>? shopName,
  }) {
    return ItemPurchasedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
      unitPrice: unitPrice ?? this.unitPrice,
      totalPrice: totalPrice ?? this.totalPrice,
      shopId: shopId ?? this.shopId,
      shopName: shopName ?? this.shopName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<int>(unitPrice.value);
    }
    if (totalPrice.present) {
      map['total_price'] = Variable<int>(totalPrice.value);
    }
    if (shopId.present) {
      map['shop_id'] = Variable<String>(shopId.value);
    }
    if (shopName.present) {
      map['shop_name'] = Variable<String>(shopName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemPurchasedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('shopId: $shopId, ')
          ..write('shopName: $shopName')
          ..write(')'))
        .toString();
  }
}

class $ItemSoldEventDetailsTable extends ItemSoldEventDetails
    with TableInfo<$ItemSoldEventDetailsTable, ItemSoldEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemSoldEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMeta = const VerificationMeta(
    'unitPrice',
  );
  @override
  late final GeneratedColumn<int> unitPrice = GeneratedColumn<int>(
    'unit_price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalPriceMeta = const VerificationMeta(
    'totalPrice',
  );
  @override
  late final GeneratedColumn<int> totalPrice = GeneratedColumn<int>(
    'total_price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelMeta = const VerificationMeta(
    'channel',
  );
  @override
  late final GeneratedColumn<String> channel = GeneratedColumn<String>(
    'channel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shopIdMeta = const VerificationMeta('shopId');
  @override
  late final GeneratedColumn<String> shopId = GeneratedColumn<String>(
    'shop_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shopNameMeta = const VerificationMeta(
    'shopName',
  );
  @override
  late final GeneratedColumn<String> shopName = GeneratedColumn<String>(
    'shop_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    unitPrice,
    totalPrice,
    channel,
    shopId,
    shopName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_sold_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemSoldEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('unit_price')) {
      context.handle(
        _unitPriceMeta,
        unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    if (data.containsKey('total_price')) {
      context.handle(
        _totalPriceMeta,
        totalPrice.isAcceptableOrUnknown(data['total_price']!, _totalPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_totalPriceMeta);
    }
    if (data.containsKey('channel')) {
      context.handle(
        _channelMeta,
        channel.isAcceptableOrUnknown(data['channel']!, _channelMeta),
      );
    } else if (isInserting) {
      context.missing(_channelMeta);
    }
    if (data.containsKey('shop_id')) {
      context.handle(
        _shopIdMeta,
        shopId.isAcceptableOrUnknown(data['shop_id']!, _shopIdMeta),
      );
    }
    if (data.containsKey('shop_name')) {
      context.handle(
        _shopNameMeta,
        shopName.isAcceptableOrUnknown(data['shop_name']!, _shopNameMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemSoldEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemSoldEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      unitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price'],
      )!,
      totalPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_price'],
      )!,
      channel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel'],
      )!,
      shopId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shop_id'],
      ),
      shopName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shop_name'],
      ),
    );
  }

  @override
  $ItemSoldEventDetailsTable createAlias(String alias) {
    return $ItemSoldEventDetailsTable(attachedDatabase, alias);
  }
}

class ItemSoldEventDetail extends DataClass
    implements Insertable<ItemSoldEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  final int unitPrice;
  final int totalPrice;
  final String channel;
  final String? shopId;
  final String? shopName;
  const ItemSoldEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
    required this.unitPrice,
    required this.totalPrice,
    required this.channel,
    this.shopId,
    this.shopName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    map['unit_price'] = Variable<int>(unitPrice);
    map['total_price'] = Variable<int>(totalPrice);
    map['channel'] = Variable<String>(channel);
    if (!nullToAbsent || shopId != null) {
      map['shop_id'] = Variable<String>(shopId);
    }
    if (!nullToAbsent || shopName != null) {
      map['shop_name'] = Variable<String>(shopName);
    }
    return map;
  }

  ItemSoldEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return ItemSoldEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
      unitPrice: Value(unitPrice),
      totalPrice: Value(totalPrice),
      channel: Value(channel),
      shopId: shopId == null && nullToAbsent
          ? const Value.absent()
          : Value(shopId),
      shopName: shopName == null && nullToAbsent
          ? const Value.absent()
          : Value(shopName),
    );
  }

  factory ItemSoldEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemSoldEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
      unitPrice: serializer.fromJson<int>(json['unitPrice']),
      totalPrice: serializer.fromJson<int>(json['totalPrice']),
      channel: serializer.fromJson<String>(json['channel']),
      shopId: serializer.fromJson<String?>(json['shopId']),
      shopName: serializer.fromJson<String?>(json['shopName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
      'unitPrice': serializer.toJson<int>(unitPrice),
      'totalPrice': serializer.toJson<int>(totalPrice),
      'channel': serializer.toJson<String>(channel),
      'shopId': serializer.toJson<String?>(shopId),
      'shopName': serializer.toJson<String?>(shopName),
    };
  }

  ItemSoldEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
    int? unitPrice,
    int? totalPrice,
    String? channel,
    Value<String?> shopId = const Value.absent(),
    Value<String?> shopName = const Value.absent(),
  }) => ItemSoldEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
    unitPrice: unitPrice ?? this.unitPrice,
    totalPrice: totalPrice ?? this.totalPrice,
    channel: channel ?? this.channel,
    shopId: shopId.present ? shopId.value : this.shopId,
    shopName: shopName.present ? shopName.value : this.shopName,
  );
  ItemSoldEventDetail copyWithCompanion(ItemSoldEventDetailsCompanion data) {
    return ItemSoldEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      totalPrice: data.totalPrice.present
          ? data.totalPrice.value
          : this.totalPrice,
      channel: data.channel.present ? data.channel.value : this.channel,
      shopId: data.shopId.present ? data.shopId.value : this.shopId,
      shopName: data.shopName.present ? data.shopName.value : this.shopName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemSoldEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('channel: $channel, ')
          ..write('shopId: $shopId, ')
          ..write('shopName: $shopName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    unitPrice,
    totalPrice,
    channel,
    shopId,
    shopName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemSoldEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality &&
          other.unitPrice == this.unitPrice &&
          other.totalPrice == this.totalPrice &&
          other.channel == this.channel &&
          other.shopId == this.shopId &&
          other.shopName == this.shopName);
}

class ItemSoldEventDetailsCompanion
    extends UpdateCompanion<ItemSoldEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  final Value<int> unitPrice;
  final Value<int> totalPrice;
  final Value<String> channel;
  final Value<String?> shopId;
  final Value<String?> shopName;
  const ItemSoldEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.totalPrice = const Value.absent(),
    this.channel = const Value.absent(),
    this.shopId = const Value.absent(),
    this.shopName = const Value.absent(),
  });
  ItemSoldEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
    required int unitPrice,
    required int totalPrice,
    required String channel,
    this.shopId = const Value.absent(),
    this.shopName = const Value.absent(),
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality),
       unitPrice = Value(unitPrice),
       totalPrice = Value(totalPrice),
       channel = Value(channel);
  static Insertable<ItemSoldEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
    Expression<int>? unitPrice,
    Expression<int>? totalPrice,
    Expression<String>? channel,
    Expression<String>? shopId,
    Expression<String>? shopName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (totalPrice != null) 'total_price': totalPrice,
      if (channel != null) 'channel': channel,
      if (shopId != null) 'shop_id': shopId,
      if (shopName != null) 'shop_name': shopName,
    });
  }

  ItemSoldEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
    Value<int>? unitPrice,
    Value<int>? totalPrice,
    Value<String>? channel,
    Value<String?>? shopId,
    Value<String?>? shopName,
  }) {
    return ItemSoldEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
      unitPrice: unitPrice ?? this.unitPrice,
      totalPrice: totalPrice ?? this.totalPrice,
      channel: channel ?? this.channel,
      shopId: shopId ?? this.shopId,
      shopName: shopName ?? this.shopName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<int>(unitPrice.value);
    }
    if (totalPrice.present) {
      map['total_price'] = Variable<int>(totalPrice.value);
    }
    if (channel.present) {
      map['channel'] = Variable<String>(channel.value);
    }
    if (shopId.present) {
      map['shop_id'] = Variable<String>(shopId.value);
    }
    if (shopName.present) {
      map['shop_name'] = Variable<String>(shopName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemSoldEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('channel: $channel, ')
          ..write('shopId: $shopId, ')
          ..write('shopName: $shopName')
          ..write(')'))
        .toString();
  }
}

class $TrashCanSearchEventDetailsTable extends TrashCanSearchEventDetails
    with
        TableInfo<$TrashCanSearchEventDetailsTable, TrashCanSearchEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrashCanSearchEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trashCanIdMeta = const VerificationMeta(
    'trashCanId',
  );
  @override
  late final GeneratedColumn<String> trashCanId = GeneratedColumn<String>(
    'trash_can_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isMegaSuccessMeta = const VerificationMeta(
    'isMegaSuccess',
  );
  @override
  late final GeneratedColumn<bool> isMegaSuccess = GeneratedColumn<bool>(
    'is_mega_success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_mega_success" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isDoubleMegaSuccessMeta =
      const VerificationMeta('isDoubleMegaSuccess');
  @override
  late final GeneratedColumn<bool> isDoubleMegaSuccess = GeneratedColumn<bool>(
    'is_double_mega_success',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_double_mega_success" IN (0, 1))',
    ),
  );
  static const VerificationMeta _witnessNpcIdMeta = const VerificationMeta(
    'witnessNpcId',
  );
  @override
  late final GeneratedColumn<String> witnessNpcId = GeneratedColumn<String>(
    'witness_npc_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _witnessNpcNameMeta = const VerificationMeta(
    'witnessNpcName',
  );
  @override
  late final GeneratedColumn<String> witnessNpcName = GeneratedColumn<String>(
    'witness_npc_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _friendshipChangeMeta = const VerificationMeta(
    'friendshipChange',
  );
  @override
  late final GeneratedColumn<int> friendshipChange = GeneratedColumn<int>(
    'friendship_change',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    trashCanId,
    itemId,
    itemName,
    quantity,
    quality,
    isMegaSuccess,
    isDoubleMegaSuccess,
    witnessNpcId,
    witnessNpcName,
    friendshipChange,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trash_can_search_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrashCanSearchEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('trash_can_id')) {
      context.handle(
        _trashCanIdMeta,
        trashCanId.isAcceptableOrUnknown(
          data['trash_can_id']!,
          _trashCanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trashCanIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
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
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('is_mega_success')) {
      context.handle(
        _isMegaSuccessMeta,
        isMegaSuccess.isAcceptableOrUnknown(
          data['is_mega_success']!,
          _isMegaSuccessMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isMegaSuccessMeta);
    }
    if (data.containsKey('is_double_mega_success')) {
      context.handle(
        _isDoubleMegaSuccessMeta,
        isDoubleMegaSuccess.isAcceptableOrUnknown(
          data['is_double_mega_success']!,
          _isDoubleMegaSuccessMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isDoubleMegaSuccessMeta);
    }
    if (data.containsKey('witness_npc_id')) {
      context.handle(
        _witnessNpcIdMeta,
        witnessNpcId.isAcceptableOrUnknown(
          data['witness_npc_id']!,
          _witnessNpcIdMeta,
        ),
      );
    }
    if (data.containsKey('witness_npc_name')) {
      context.handle(
        _witnessNpcNameMeta,
        witnessNpcName.isAcceptableOrUnknown(
          data['witness_npc_name']!,
          _witnessNpcNameMeta,
        ),
      );
    }
    if (data.containsKey('friendship_change')) {
      context.handle(
        _friendshipChangeMeta,
        friendshipChange.isAcceptableOrUnknown(
          data['friendship_change']!,
          _friendshipChangeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrashCanSearchEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrashCanSearchEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      trashCanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trash_can_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      ),
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      isMegaSuccess: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_mega_success'],
      )!,
      isDoubleMegaSuccess: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_double_mega_success'],
      )!,
      witnessNpcId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}witness_npc_id'],
      ),
      witnessNpcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}witness_npc_name'],
      ),
      friendshipChange: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}friendship_change'],
      ),
    );
  }

  @override
  $TrashCanSearchEventDetailsTable createAlias(String alias) {
    return $TrashCanSearchEventDetailsTable(attachedDatabase, alias);
  }
}

class TrashCanSearchEventDetail extends DataClass
    implements Insertable<TrashCanSearchEventDetail> {
  final int id;
  final int gameEventId;
  final String trashCanId;
  final String? itemId;
  final String? itemName;
  final int quantity;
  final int quality;
  final bool isMegaSuccess;
  final bool isDoubleMegaSuccess;
  final String? witnessNpcId;
  final String? witnessNpcName;
  final int? friendshipChange;
  const TrashCanSearchEventDetail({
    required this.id,
    required this.gameEventId,
    required this.trashCanId,
    this.itemId,
    this.itemName,
    required this.quantity,
    required this.quality,
    required this.isMegaSuccess,
    required this.isDoubleMegaSuccess,
    this.witnessNpcId,
    this.witnessNpcName,
    this.friendshipChange,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['trash_can_id'] = Variable<String>(trashCanId);
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<String>(itemId);
    }
    if (!nullToAbsent || itemName != null) {
      map['item_name'] = Variable<String>(itemName);
    }
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    map['is_mega_success'] = Variable<bool>(isMegaSuccess);
    map['is_double_mega_success'] = Variable<bool>(isDoubleMegaSuccess);
    if (!nullToAbsent || witnessNpcId != null) {
      map['witness_npc_id'] = Variable<String>(witnessNpcId);
    }
    if (!nullToAbsent || witnessNpcName != null) {
      map['witness_npc_name'] = Variable<String>(witnessNpcName);
    }
    if (!nullToAbsent || friendshipChange != null) {
      map['friendship_change'] = Variable<int>(friendshipChange);
    }
    return map;
  }

  TrashCanSearchEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return TrashCanSearchEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      trashCanId: Value(trashCanId),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      itemName: itemName == null && nullToAbsent
          ? const Value.absent()
          : Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
      isMegaSuccess: Value(isMegaSuccess),
      isDoubleMegaSuccess: Value(isDoubleMegaSuccess),
      witnessNpcId: witnessNpcId == null && nullToAbsent
          ? const Value.absent()
          : Value(witnessNpcId),
      witnessNpcName: witnessNpcName == null && nullToAbsent
          ? const Value.absent()
          : Value(witnessNpcName),
      friendshipChange: friendshipChange == null && nullToAbsent
          ? const Value.absent()
          : Value(friendshipChange),
    );
  }

  factory TrashCanSearchEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrashCanSearchEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      trashCanId: serializer.fromJson<String>(json['trashCanId']),
      itemId: serializer.fromJson<String?>(json['itemId']),
      itemName: serializer.fromJson<String?>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
      isMegaSuccess: serializer.fromJson<bool>(json['isMegaSuccess']),
      isDoubleMegaSuccess: serializer.fromJson<bool>(
        json['isDoubleMegaSuccess'],
      ),
      witnessNpcId: serializer.fromJson<String?>(json['witnessNpcId']),
      witnessNpcName: serializer.fromJson<String?>(json['witnessNpcName']),
      friendshipChange: serializer.fromJson<int?>(json['friendshipChange']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'trashCanId': serializer.toJson<String>(trashCanId),
      'itemId': serializer.toJson<String?>(itemId),
      'itemName': serializer.toJson<String?>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
      'isMegaSuccess': serializer.toJson<bool>(isMegaSuccess),
      'isDoubleMegaSuccess': serializer.toJson<bool>(isDoubleMegaSuccess),
      'witnessNpcId': serializer.toJson<String?>(witnessNpcId),
      'witnessNpcName': serializer.toJson<String?>(witnessNpcName),
      'friendshipChange': serializer.toJson<int?>(friendshipChange),
    };
  }

  TrashCanSearchEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? trashCanId,
    Value<String?> itemId = const Value.absent(),
    Value<String?> itemName = const Value.absent(),
    int? quantity,
    int? quality,
    bool? isMegaSuccess,
    bool? isDoubleMegaSuccess,
    Value<String?> witnessNpcId = const Value.absent(),
    Value<String?> witnessNpcName = const Value.absent(),
    Value<int?> friendshipChange = const Value.absent(),
  }) => TrashCanSearchEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    trashCanId: trashCanId ?? this.trashCanId,
    itemId: itemId.present ? itemId.value : this.itemId,
    itemName: itemName.present ? itemName.value : this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
    isMegaSuccess: isMegaSuccess ?? this.isMegaSuccess,
    isDoubleMegaSuccess: isDoubleMegaSuccess ?? this.isDoubleMegaSuccess,
    witnessNpcId: witnessNpcId.present ? witnessNpcId.value : this.witnessNpcId,
    witnessNpcName: witnessNpcName.present
        ? witnessNpcName.value
        : this.witnessNpcName,
    friendshipChange: friendshipChange.present
        ? friendshipChange.value
        : this.friendshipChange,
  );
  TrashCanSearchEventDetail copyWithCompanion(
    TrashCanSearchEventDetailsCompanion data,
  ) {
    return TrashCanSearchEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      trashCanId: data.trashCanId.present
          ? data.trashCanId.value
          : this.trashCanId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
      isMegaSuccess: data.isMegaSuccess.present
          ? data.isMegaSuccess.value
          : this.isMegaSuccess,
      isDoubleMegaSuccess: data.isDoubleMegaSuccess.present
          ? data.isDoubleMegaSuccess.value
          : this.isDoubleMegaSuccess,
      witnessNpcId: data.witnessNpcId.present
          ? data.witnessNpcId.value
          : this.witnessNpcId,
      witnessNpcName: data.witnessNpcName.present
          ? data.witnessNpcName.value
          : this.witnessNpcName,
      friendshipChange: data.friendshipChange.present
          ? data.friendshipChange.value
          : this.friendshipChange,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrashCanSearchEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('trashCanId: $trashCanId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('isMegaSuccess: $isMegaSuccess, ')
          ..write('isDoubleMegaSuccess: $isDoubleMegaSuccess, ')
          ..write('witnessNpcId: $witnessNpcId, ')
          ..write('witnessNpcName: $witnessNpcName, ')
          ..write('friendshipChange: $friendshipChange')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    trashCanId,
    itemId,
    itemName,
    quantity,
    quality,
    isMegaSuccess,
    isDoubleMegaSuccess,
    witnessNpcId,
    witnessNpcName,
    friendshipChange,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrashCanSearchEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.trashCanId == this.trashCanId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality &&
          other.isMegaSuccess == this.isMegaSuccess &&
          other.isDoubleMegaSuccess == this.isDoubleMegaSuccess &&
          other.witnessNpcId == this.witnessNpcId &&
          other.witnessNpcName == this.witnessNpcName &&
          other.friendshipChange == this.friendshipChange);
}

class TrashCanSearchEventDetailsCompanion
    extends UpdateCompanion<TrashCanSearchEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> trashCanId;
  final Value<String?> itemId;
  final Value<String?> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  final Value<bool> isMegaSuccess;
  final Value<bool> isDoubleMegaSuccess;
  final Value<String?> witnessNpcId;
  final Value<String?> witnessNpcName;
  final Value<int?> friendshipChange;
  const TrashCanSearchEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.trashCanId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
    this.isMegaSuccess = const Value.absent(),
    this.isDoubleMegaSuccess = const Value.absent(),
    this.witnessNpcId = const Value.absent(),
    this.witnessNpcName = const Value.absent(),
    this.friendshipChange = const Value.absent(),
  });
  TrashCanSearchEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String trashCanId,
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    required int quantity,
    required int quality,
    required bool isMegaSuccess,
    required bool isDoubleMegaSuccess,
    this.witnessNpcId = const Value.absent(),
    this.witnessNpcName = const Value.absent(),
    this.friendshipChange = const Value.absent(),
  }) : gameEventId = Value(gameEventId),
       trashCanId = Value(trashCanId),
       quantity = Value(quantity),
       quality = Value(quality),
       isMegaSuccess = Value(isMegaSuccess),
       isDoubleMegaSuccess = Value(isDoubleMegaSuccess);
  static Insertable<TrashCanSearchEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? trashCanId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
    Expression<bool>? isMegaSuccess,
    Expression<bool>? isDoubleMegaSuccess,
    Expression<String>? witnessNpcId,
    Expression<String>? witnessNpcName,
    Expression<int>? friendshipChange,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (trashCanId != null) 'trash_can_id': trashCanId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
      if (isMegaSuccess != null) 'is_mega_success': isMegaSuccess,
      if (isDoubleMegaSuccess != null)
        'is_double_mega_success': isDoubleMegaSuccess,
      if (witnessNpcId != null) 'witness_npc_id': witnessNpcId,
      if (witnessNpcName != null) 'witness_npc_name': witnessNpcName,
      if (friendshipChange != null) 'friendship_change': friendshipChange,
    });
  }

  TrashCanSearchEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? trashCanId,
    Value<String?>? itemId,
    Value<String?>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
    Value<bool>? isMegaSuccess,
    Value<bool>? isDoubleMegaSuccess,
    Value<String?>? witnessNpcId,
    Value<String?>? witnessNpcName,
    Value<int?>? friendshipChange,
  }) {
    return TrashCanSearchEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      trashCanId: trashCanId ?? this.trashCanId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
      isMegaSuccess: isMegaSuccess ?? this.isMegaSuccess,
      isDoubleMegaSuccess: isDoubleMegaSuccess ?? this.isDoubleMegaSuccess,
      witnessNpcId: witnessNpcId ?? this.witnessNpcId,
      witnessNpcName: witnessNpcName ?? this.witnessNpcName,
      friendshipChange: friendshipChange ?? this.friendshipChange,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (trashCanId.present) {
      map['trash_can_id'] = Variable<String>(trashCanId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (isMegaSuccess.present) {
      map['is_mega_success'] = Variable<bool>(isMegaSuccess.value);
    }
    if (isDoubleMegaSuccess.present) {
      map['is_double_mega_success'] = Variable<bool>(isDoubleMegaSuccess.value);
    }
    if (witnessNpcId.present) {
      map['witness_npc_id'] = Variable<String>(witnessNpcId.value);
    }
    if (witnessNpcName.present) {
      map['witness_npc_name'] = Variable<String>(witnessNpcName.value);
    }
    if (friendshipChange.present) {
      map['friendship_change'] = Variable<int>(friendshipChange.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrashCanSearchEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('trashCanId: $trashCanId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('isMegaSuccess: $isMegaSuccess, ')
          ..write('isDoubleMegaSuccess: $isDoubleMegaSuccess, ')
          ..write('witnessNpcId: $witnessNpcId, ')
          ..write('witnessNpcName: $witnessNpcName, ')
          ..write('friendshipChange: $friendshipChange')
          ..write(')'))
        .toString();
  }
}

class $CropPlantingEventDetailsTable extends CropPlantingEventDetails
    with TableInfo<$CropPlantingEventDetailsTable, CropPlantingEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropPlantingEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seedIdMeta = const VerificationMeta('seedId');
  @override
  late final GeneratedColumn<String> seedId = GeneratedColumn<String>(
    'seed_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seedNameMeta = const VerificationMeta(
    'seedName',
  );
  @override
  late final GeneratedColumn<String> seedName = GeneratedColumn<String>(
    'seed_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isGardenPotMeta = const VerificationMeta(
    'isGardenPot',
  );
  @override
  late final GeneratedColumn<bool> isGardenPot = GeneratedColumn<bool>(
    'is_garden_pot',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_garden_pot" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    seedId,
    seedName,
    isGardenPot,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_planting_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropPlantingEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('seed_id')) {
      context.handle(
        _seedIdMeta,
        seedId.isAcceptableOrUnknown(data['seed_id']!, _seedIdMeta),
      );
    } else if (isInserting) {
      context.missing(_seedIdMeta);
    }
    if (data.containsKey('seed_name')) {
      context.handle(
        _seedNameMeta,
        seedName.isAcceptableOrUnknown(data['seed_name']!, _seedNameMeta),
      );
    } else if (isInserting) {
      context.missing(_seedNameMeta);
    }
    if (data.containsKey('is_garden_pot')) {
      context.handle(
        _isGardenPotMeta,
        isGardenPot.isAcceptableOrUnknown(
          data['is_garden_pot']!,
          _isGardenPotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isGardenPotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CropPlantingEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropPlantingEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      seedId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seed_id'],
      )!,
      seedName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seed_name'],
      )!,
      isGardenPot: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_garden_pot'],
      )!,
    );
  }

  @override
  $CropPlantingEventDetailsTable createAlias(String alias) {
    return $CropPlantingEventDetailsTable(attachedDatabase, alias);
  }
}

class CropPlantingEventDetail extends DataClass
    implements Insertable<CropPlantingEventDetail> {
  final int id;
  final int gameEventId;
  final String seedId;
  final String seedName;
  final bool isGardenPot;
  const CropPlantingEventDetail({
    required this.id,
    required this.gameEventId,
    required this.seedId,
    required this.seedName,
    required this.isGardenPot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['seed_id'] = Variable<String>(seedId);
    map['seed_name'] = Variable<String>(seedName);
    map['is_garden_pot'] = Variable<bool>(isGardenPot);
    return map;
  }

  CropPlantingEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return CropPlantingEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      seedId: Value(seedId),
      seedName: Value(seedName),
      isGardenPot: Value(isGardenPot),
    );
  }

  factory CropPlantingEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropPlantingEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      seedId: serializer.fromJson<String>(json['seedId']),
      seedName: serializer.fromJson<String>(json['seedName']),
      isGardenPot: serializer.fromJson<bool>(json['isGardenPot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'seedId': serializer.toJson<String>(seedId),
      'seedName': serializer.toJson<String>(seedName),
      'isGardenPot': serializer.toJson<bool>(isGardenPot),
    };
  }

  CropPlantingEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? seedId,
    String? seedName,
    bool? isGardenPot,
  }) => CropPlantingEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    seedId: seedId ?? this.seedId,
    seedName: seedName ?? this.seedName,
    isGardenPot: isGardenPot ?? this.isGardenPot,
  );
  CropPlantingEventDetail copyWithCompanion(
    CropPlantingEventDetailsCompanion data,
  ) {
    return CropPlantingEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      seedId: data.seedId.present ? data.seedId.value : this.seedId,
      seedName: data.seedName.present ? data.seedName.value : this.seedName,
      isGardenPot: data.isGardenPot.present
          ? data.isGardenPot.value
          : this.isGardenPot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropPlantingEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('seedId: $seedId, ')
          ..write('seedName: $seedName, ')
          ..write('isGardenPot: $isGardenPot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, seedId, seedName, isGardenPot);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropPlantingEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.seedId == this.seedId &&
          other.seedName == this.seedName &&
          other.isGardenPot == this.isGardenPot);
}

class CropPlantingEventDetailsCompanion
    extends UpdateCompanion<CropPlantingEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> seedId;
  final Value<String> seedName;
  final Value<bool> isGardenPot;
  const CropPlantingEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.seedId = const Value.absent(),
    this.seedName = const Value.absent(),
    this.isGardenPot = const Value.absent(),
  });
  CropPlantingEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String seedId,
    required String seedName,
    required bool isGardenPot,
  }) : gameEventId = Value(gameEventId),
       seedId = Value(seedId),
       seedName = Value(seedName),
       isGardenPot = Value(isGardenPot);
  static Insertable<CropPlantingEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? seedId,
    Expression<String>? seedName,
    Expression<bool>? isGardenPot,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (seedId != null) 'seed_id': seedId,
      if (seedName != null) 'seed_name': seedName,
      if (isGardenPot != null) 'is_garden_pot': isGardenPot,
    });
  }

  CropPlantingEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? seedId,
    Value<String>? seedName,
    Value<bool>? isGardenPot,
  }) {
    return CropPlantingEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      seedId: seedId ?? this.seedId,
      seedName: seedName ?? this.seedName,
      isGardenPot: isGardenPot ?? this.isGardenPot,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (seedId.present) {
      map['seed_id'] = Variable<String>(seedId.value);
    }
    if (seedName.present) {
      map['seed_name'] = Variable<String>(seedName.value);
    }
    if (isGardenPot.present) {
      map['is_garden_pot'] = Variable<bool>(isGardenPot.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropPlantingEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('seedId: $seedId, ')
          ..write('seedName: $seedName, ')
          ..write('isGardenPot: $isGardenPot')
          ..write(')'))
        .toString();
  }
}

class $CropWateringEventDetailsTable extends CropWateringEventDetails
    with TableInfo<$CropWateringEventDetailsTable, CropWateringEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropWateringEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cropItemIdMeta = const VerificationMeta(
    'cropItemId',
  );
  @override
  late final GeneratedColumn<String> cropItemId = GeneratedColumn<String>(
    'crop_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropItemNameMeta = const VerificationMeta(
    'cropItemName',
  );
  @override
  late final GeneratedColumn<String> cropItemName = GeneratedColumn<String>(
    'crop_item_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _canLevelMeta = const VerificationMeta(
    'canLevel',
  );
  @override
  late final GeneratedColumn<int> canLevel = GeneratedColumn<int>(
    'can_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isChargedMeta = const VerificationMeta(
    'isCharged',
  );
  @override
  late final GeneratedColumn<bool> isCharged = GeneratedColumn<bool>(
    'is_charged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_charged" IN (0, 1))',
    ),
  );
  static const VerificationMeta _staminaCostMeta = const VerificationMeta(
    'staminaCost',
  );
  @override
  late final GeneratedColumn<double> staminaCost = GeneratedColumn<double>(
    'stamina_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isGardenPotMeta = const VerificationMeta(
    'isGardenPot',
  );
  @override
  late final GeneratedColumn<bool> isGardenPot = GeneratedColumn<bool>(
    'is_garden_pot',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_garden_pot" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    cropItemId,
    cropItemName,
    canLevel,
    isCharged,
    staminaCost,
    isGardenPot,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_watering_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropWateringEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('crop_item_id')) {
      context.handle(
        _cropItemIdMeta,
        cropItemId.isAcceptableOrUnknown(
          data['crop_item_id']!,
          _cropItemIdMeta,
        ),
      );
    }
    if (data.containsKey('crop_item_name')) {
      context.handle(
        _cropItemNameMeta,
        cropItemName.isAcceptableOrUnknown(
          data['crop_item_name']!,
          _cropItemNameMeta,
        ),
      );
    }
    if (data.containsKey('can_level')) {
      context.handle(
        _canLevelMeta,
        canLevel.isAcceptableOrUnknown(data['can_level']!, _canLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_canLevelMeta);
    }
    if (data.containsKey('is_charged')) {
      context.handle(
        _isChargedMeta,
        isCharged.isAcceptableOrUnknown(data['is_charged']!, _isChargedMeta),
      );
    } else if (isInserting) {
      context.missing(_isChargedMeta);
    }
    if (data.containsKey('stamina_cost')) {
      context.handle(
        _staminaCostMeta,
        staminaCost.isAcceptableOrUnknown(
          data['stamina_cost']!,
          _staminaCostMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_staminaCostMeta);
    }
    if (data.containsKey('is_garden_pot')) {
      context.handle(
        _isGardenPotMeta,
        isGardenPot.isAcceptableOrUnknown(
          data['is_garden_pot']!,
          _isGardenPotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isGardenPotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CropWateringEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropWateringEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      cropItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_item_id'],
      ),
      cropItemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_item_name'],
      ),
      canLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}can_level'],
      )!,
      isCharged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_charged'],
      )!,
      staminaCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stamina_cost'],
      )!,
      isGardenPot: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_garden_pot'],
      )!,
    );
  }

  @override
  $CropWateringEventDetailsTable createAlias(String alias) {
    return $CropWateringEventDetailsTable(attachedDatabase, alias);
  }
}

class CropWateringEventDetail extends DataClass
    implements Insertable<CropWateringEventDetail> {
  final int id;
  final int gameEventId;
  final String? cropItemId;
  final String? cropItemName;
  final int canLevel;
  final bool isCharged;
  final double staminaCost;
  final bool isGardenPot;
  const CropWateringEventDetail({
    required this.id,
    required this.gameEventId,
    this.cropItemId,
    this.cropItemName,
    required this.canLevel,
    required this.isCharged,
    required this.staminaCost,
    required this.isGardenPot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    if (!nullToAbsent || cropItemId != null) {
      map['crop_item_id'] = Variable<String>(cropItemId);
    }
    if (!nullToAbsent || cropItemName != null) {
      map['crop_item_name'] = Variable<String>(cropItemName);
    }
    map['can_level'] = Variable<int>(canLevel);
    map['is_charged'] = Variable<bool>(isCharged);
    map['stamina_cost'] = Variable<double>(staminaCost);
    map['is_garden_pot'] = Variable<bool>(isGardenPot);
    return map;
  }

  CropWateringEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return CropWateringEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      cropItemId: cropItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(cropItemId),
      cropItemName: cropItemName == null && nullToAbsent
          ? const Value.absent()
          : Value(cropItemName),
      canLevel: Value(canLevel),
      isCharged: Value(isCharged),
      staminaCost: Value(staminaCost),
      isGardenPot: Value(isGardenPot),
    );
  }

  factory CropWateringEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropWateringEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      cropItemId: serializer.fromJson<String?>(json['cropItemId']),
      cropItemName: serializer.fromJson<String?>(json['cropItemName']),
      canLevel: serializer.fromJson<int>(json['canLevel']),
      isCharged: serializer.fromJson<bool>(json['isCharged']),
      staminaCost: serializer.fromJson<double>(json['staminaCost']),
      isGardenPot: serializer.fromJson<bool>(json['isGardenPot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'cropItemId': serializer.toJson<String?>(cropItemId),
      'cropItemName': serializer.toJson<String?>(cropItemName),
      'canLevel': serializer.toJson<int>(canLevel),
      'isCharged': serializer.toJson<bool>(isCharged),
      'staminaCost': serializer.toJson<double>(staminaCost),
      'isGardenPot': serializer.toJson<bool>(isGardenPot),
    };
  }

  CropWateringEventDetail copyWith({
    int? id,
    int? gameEventId,
    Value<String?> cropItemId = const Value.absent(),
    Value<String?> cropItemName = const Value.absent(),
    int? canLevel,
    bool? isCharged,
    double? staminaCost,
    bool? isGardenPot,
  }) => CropWateringEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    cropItemId: cropItemId.present ? cropItemId.value : this.cropItemId,
    cropItemName: cropItemName.present ? cropItemName.value : this.cropItemName,
    canLevel: canLevel ?? this.canLevel,
    isCharged: isCharged ?? this.isCharged,
    staminaCost: staminaCost ?? this.staminaCost,
    isGardenPot: isGardenPot ?? this.isGardenPot,
  );
  CropWateringEventDetail copyWithCompanion(
    CropWateringEventDetailsCompanion data,
  ) {
    return CropWateringEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      cropItemId: data.cropItemId.present
          ? data.cropItemId.value
          : this.cropItemId,
      cropItemName: data.cropItemName.present
          ? data.cropItemName.value
          : this.cropItemName,
      canLevel: data.canLevel.present ? data.canLevel.value : this.canLevel,
      isCharged: data.isCharged.present ? data.isCharged.value : this.isCharged,
      staminaCost: data.staminaCost.present
          ? data.staminaCost.value
          : this.staminaCost,
      isGardenPot: data.isGardenPot.present
          ? data.isGardenPot.value
          : this.isGardenPot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropWateringEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('cropItemId: $cropItemId, ')
          ..write('cropItemName: $cropItemName, ')
          ..write('canLevel: $canLevel, ')
          ..write('isCharged: $isCharged, ')
          ..write('staminaCost: $staminaCost, ')
          ..write('isGardenPot: $isGardenPot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    cropItemId,
    cropItemName,
    canLevel,
    isCharged,
    staminaCost,
    isGardenPot,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropWateringEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.cropItemId == this.cropItemId &&
          other.cropItemName == this.cropItemName &&
          other.canLevel == this.canLevel &&
          other.isCharged == this.isCharged &&
          other.staminaCost == this.staminaCost &&
          other.isGardenPot == this.isGardenPot);
}

class CropWateringEventDetailsCompanion
    extends UpdateCompanion<CropWateringEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String?> cropItemId;
  final Value<String?> cropItemName;
  final Value<int> canLevel;
  final Value<bool> isCharged;
  final Value<double> staminaCost;
  final Value<bool> isGardenPot;
  const CropWateringEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.cropItemId = const Value.absent(),
    this.cropItemName = const Value.absent(),
    this.canLevel = const Value.absent(),
    this.isCharged = const Value.absent(),
    this.staminaCost = const Value.absent(),
    this.isGardenPot = const Value.absent(),
  });
  CropWateringEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    this.cropItemId = const Value.absent(),
    this.cropItemName = const Value.absent(),
    required int canLevel,
    required bool isCharged,
    required double staminaCost,
    required bool isGardenPot,
  }) : gameEventId = Value(gameEventId),
       canLevel = Value(canLevel),
       isCharged = Value(isCharged),
       staminaCost = Value(staminaCost),
       isGardenPot = Value(isGardenPot);
  static Insertable<CropWateringEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? cropItemId,
    Expression<String>? cropItemName,
    Expression<int>? canLevel,
    Expression<bool>? isCharged,
    Expression<double>? staminaCost,
    Expression<bool>? isGardenPot,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (cropItemId != null) 'crop_item_id': cropItemId,
      if (cropItemName != null) 'crop_item_name': cropItemName,
      if (canLevel != null) 'can_level': canLevel,
      if (isCharged != null) 'is_charged': isCharged,
      if (staminaCost != null) 'stamina_cost': staminaCost,
      if (isGardenPot != null) 'is_garden_pot': isGardenPot,
    });
  }

  CropWateringEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String?>? cropItemId,
    Value<String?>? cropItemName,
    Value<int>? canLevel,
    Value<bool>? isCharged,
    Value<double>? staminaCost,
    Value<bool>? isGardenPot,
  }) {
    return CropWateringEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      cropItemId: cropItemId ?? this.cropItemId,
      cropItemName: cropItemName ?? this.cropItemName,
      canLevel: canLevel ?? this.canLevel,
      isCharged: isCharged ?? this.isCharged,
      staminaCost: staminaCost ?? this.staminaCost,
      isGardenPot: isGardenPot ?? this.isGardenPot,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (cropItemId.present) {
      map['crop_item_id'] = Variable<String>(cropItemId.value);
    }
    if (cropItemName.present) {
      map['crop_item_name'] = Variable<String>(cropItemName.value);
    }
    if (canLevel.present) {
      map['can_level'] = Variable<int>(canLevel.value);
    }
    if (isCharged.present) {
      map['is_charged'] = Variable<bool>(isCharged.value);
    }
    if (staminaCost.present) {
      map['stamina_cost'] = Variable<double>(staminaCost.value);
    }
    if (isGardenPot.present) {
      map['is_garden_pot'] = Variable<bool>(isGardenPot.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropWateringEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('cropItemId: $cropItemId, ')
          ..write('cropItemName: $cropItemName, ')
          ..write('canLevel: $canLevel, ')
          ..write('isCharged: $isCharged, ')
          ..write('staminaCost: $staminaCost, ')
          ..write('isGardenPot: $isGardenPot')
          ..write(')'))
        .toString();
  }
}

class $CropFertilizingEventDetailsTable extends CropFertilizingEventDetails
    with
        TableInfo<
          $CropFertilizingEventDetailsTable,
          CropFertilizingEventDetail
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropFertilizingEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fertilizerIdMeta = const VerificationMeta(
    'fertilizerId',
  );
  @override
  late final GeneratedColumn<String> fertilizerId = GeneratedColumn<String>(
    'fertilizer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fertilizerNameMeta = const VerificationMeta(
    'fertilizerName',
  );
  @override
  late final GeneratedColumn<String> fertilizerName = GeneratedColumn<String>(
    'fertilizer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cropItemIdMeta = const VerificationMeta(
    'cropItemId',
  );
  @override
  late final GeneratedColumn<String> cropItemId = GeneratedColumn<String>(
    'crop_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropItemNameMeta = const VerificationMeta(
    'cropItemName',
  );
  @override
  late final GeneratedColumn<String> cropItemName = GeneratedColumn<String>(
    'crop_item_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isGardenPotMeta = const VerificationMeta(
    'isGardenPot',
  );
  @override
  late final GeneratedColumn<bool> isGardenPot = GeneratedColumn<bool>(
    'is_garden_pot',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_garden_pot" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    fertilizerId,
    fertilizerName,
    cropItemId,
    cropItemName,
    isGardenPot,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_fertilizing_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropFertilizingEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('fertilizer_id')) {
      context.handle(
        _fertilizerIdMeta,
        fertilizerId.isAcceptableOrUnknown(
          data['fertilizer_id']!,
          _fertilizerIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fertilizerIdMeta);
    }
    if (data.containsKey('fertilizer_name')) {
      context.handle(
        _fertilizerNameMeta,
        fertilizerName.isAcceptableOrUnknown(
          data['fertilizer_name']!,
          _fertilizerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fertilizerNameMeta);
    }
    if (data.containsKey('crop_item_id')) {
      context.handle(
        _cropItemIdMeta,
        cropItemId.isAcceptableOrUnknown(
          data['crop_item_id']!,
          _cropItemIdMeta,
        ),
      );
    }
    if (data.containsKey('crop_item_name')) {
      context.handle(
        _cropItemNameMeta,
        cropItemName.isAcceptableOrUnknown(
          data['crop_item_name']!,
          _cropItemNameMeta,
        ),
      );
    }
    if (data.containsKey('is_garden_pot')) {
      context.handle(
        _isGardenPotMeta,
        isGardenPot.isAcceptableOrUnknown(
          data['is_garden_pot']!,
          _isGardenPotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isGardenPotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CropFertilizingEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropFertilizingEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      fertilizerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fertilizer_id'],
      )!,
      fertilizerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fertilizer_name'],
      )!,
      cropItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_item_id'],
      ),
      cropItemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_item_name'],
      ),
      isGardenPot: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_garden_pot'],
      )!,
    );
  }

  @override
  $CropFertilizingEventDetailsTable createAlias(String alias) {
    return $CropFertilizingEventDetailsTable(attachedDatabase, alias);
  }
}

class CropFertilizingEventDetail extends DataClass
    implements Insertable<CropFertilizingEventDetail> {
  final int id;
  final int gameEventId;
  final String fertilizerId;
  final String fertilizerName;
  final String? cropItemId;
  final String? cropItemName;
  final bool isGardenPot;
  const CropFertilizingEventDetail({
    required this.id,
    required this.gameEventId,
    required this.fertilizerId,
    required this.fertilizerName,
    this.cropItemId,
    this.cropItemName,
    required this.isGardenPot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['fertilizer_id'] = Variable<String>(fertilizerId);
    map['fertilizer_name'] = Variable<String>(fertilizerName);
    if (!nullToAbsent || cropItemId != null) {
      map['crop_item_id'] = Variable<String>(cropItemId);
    }
    if (!nullToAbsent || cropItemName != null) {
      map['crop_item_name'] = Variable<String>(cropItemName);
    }
    map['is_garden_pot'] = Variable<bool>(isGardenPot);
    return map;
  }

  CropFertilizingEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return CropFertilizingEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      fertilizerId: Value(fertilizerId),
      fertilizerName: Value(fertilizerName),
      cropItemId: cropItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(cropItemId),
      cropItemName: cropItemName == null && nullToAbsent
          ? const Value.absent()
          : Value(cropItemName),
      isGardenPot: Value(isGardenPot),
    );
  }

  factory CropFertilizingEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropFertilizingEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      fertilizerId: serializer.fromJson<String>(json['fertilizerId']),
      fertilizerName: serializer.fromJson<String>(json['fertilizerName']),
      cropItemId: serializer.fromJson<String?>(json['cropItemId']),
      cropItemName: serializer.fromJson<String?>(json['cropItemName']),
      isGardenPot: serializer.fromJson<bool>(json['isGardenPot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'fertilizerId': serializer.toJson<String>(fertilizerId),
      'fertilizerName': serializer.toJson<String>(fertilizerName),
      'cropItemId': serializer.toJson<String?>(cropItemId),
      'cropItemName': serializer.toJson<String?>(cropItemName),
      'isGardenPot': serializer.toJson<bool>(isGardenPot),
    };
  }

  CropFertilizingEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? fertilizerId,
    String? fertilizerName,
    Value<String?> cropItemId = const Value.absent(),
    Value<String?> cropItemName = const Value.absent(),
    bool? isGardenPot,
  }) => CropFertilizingEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    fertilizerId: fertilizerId ?? this.fertilizerId,
    fertilizerName: fertilizerName ?? this.fertilizerName,
    cropItemId: cropItemId.present ? cropItemId.value : this.cropItemId,
    cropItemName: cropItemName.present ? cropItemName.value : this.cropItemName,
    isGardenPot: isGardenPot ?? this.isGardenPot,
  );
  CropFertilizingEventDetail copyWithCompanion(
    CropFertilizingEventDetailsCompanion data,
  ) {
    return CropFertilizingEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      fertilizerId: data.fertilizerId.present
          ? data.fertilizerId.value
          : this.fertilizerId,
      fertilizerName: data.fertilizerName.present
          ? data.fertilizerName.value
          : this.fertilizerName,
      cropItemId: data.cropItemId.present
          ? data.cropItemId.value
          : this.cropItemId,
      cropItemName: data.cropItemName.present
          ? data.cropItemName.value
          : this.cropItemName,
      isGardenPot: data.isGardenPot.present
          ? data.isGardenPot.value
          : this.isGardenPot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropFertilizingEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('fertilizerId: $fertilizerId, ')
          ..write('fertilizerName: $fertilizerName, ')
          ..write('cropItemId: $cropItemId, ')
          ..write('cropItemName: $cropItemName, ')
          ..write('isGardenPot: $isGardenPot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    fertilizerId,
    fertilizerName,
    cropItemId,
    cropItemName,
    isGardenPot,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropFertilizingEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.fertilizerId == this.fertilizerId &&
          other.fertilizerName == this.fertilizerName &&
          other.cropItemId == this.cropItemId &&
          other.cropItemName == this.cropItemName &&
          other.isGardenPot == this.isGardenPot);
}

class CropFertilizingEventDetailsCompanion
    extends UpdateCompanion<CropFertilizingEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> fertilizerId;
  final Value<String> fertilizerName;
  final Value<String?> cropItemId;
  final Value<String?> cropItemName;
  final Value<bool> isGardenPot;
  const CropFertilizingEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.fertilizerId = const Value.absent(),
    this.fertilizerName = const Value.absent(),
    this.cropItemId = const Value.absent(),
    this.cropItemName = const Value.absent(),
    this.isGardenPot = const Value.absent(),
  });
  CropFertilizingEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String fertilizerId,
    required String fertilizerName,
    this.cropItemId = const Value.absent(),
    this.cropItemName = const Value.absent(),
    required bool isGardenPot,
  }) : gameEventId = Value(gameEventId),
       fertilizerId = Value(fertilizerId),
       fertilizerName = Value(fertilizerName),
       isGardenPot = Value(isGardenPot);
  static Insertable<CropFertilizingEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? fertilizerId,
    Expression<String>? fertilizerName,
    Expression<String>? cropItemId,
    Expression<String>? cropItemName,
    Expression<bool>? isGardenPot,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (fertilizerId != null) 'fertilizer_id': fertilizerId,
      if (fertilizerName != null) 'fertilizer_name': fertilizerName,
      if (cropItemId != null) 'crop_item_id': cropItemId,
      if (cropItemName != null) 'crop_item_name': cropItemName,
      if (isGardenPot != null) 'is_garden_pot': isGardenPot,
    });
  }

  CropFertilizingEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? fertilizerId,
    Value<String>? fertilizerName,
    Value<String?>? cropItemId,
    Value<String?>? cropItemName,
    Value<bool>? isGardenPot,
  }) {
    return CropFertilizingEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      fertilizerId: fertilizerId ?? this.fertilizerId,
      fertilizerName: fertilizerName ?? this.fertilizerName,
      cropItemId: cropItemId ?? this.cropItemId,
      cropItemName: cropItemName ?? this.cropItemName,
      isGardenPot: isGardenPot ?? this.isGardenPot,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (fertilizerId.present) {
      map['fertilizer_id'] = Variable<String>(fertilizerId.value);
    }
    if (fertilizerName.present) {
      map['fertilizer_name'] = Variable<String>(fertilizerName.value);
    }
    if (cropItemId.present) {
      map['crop_item_id'] = Variable<String>(cropItemId.value);
    }
    if (cropItemName.present) {
      map['crop_item_name'] = Variable<String>(cropItemName.value);
    }
    if (isGardenPot.present) {
      map['is_garden_pot'] = Variable<bool>(isGardenPot.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropFertilizingEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('fertilizerId: $fertilizerId, ')
          ..write('fertilizerName: $fertilizerName, ')
          ..write('cropItemId: $cropItemId, ')
          ..write('cropItemName: $cropItemName, ')
          ..write('isGardenPot: $isGardenPot')
          ..write(')'))
        .toString();
  }
}

class $TreePlantingEventDetailsTable extends TreePlantingEventDetails
    with TableInfo<$TreePlantingEventDetailsTable, TreePlantingEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreePlantingEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isGardenPotMeta = const VerificationMeta(
    'isGardenPot',
  );
  @override
  late final GeneratedColumn<bool> isGardenPot = GeneratedColumn<bool>(
    'is_garden_pot',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_garden_pot" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    isGardenPot,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tree_planting_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreePlantingEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('is_garden_pot')) {
      context.handle(
        _isGardenPotMeta,
        isGardenPot.isAcceptableOrUnknown(
          data['is_garden_pot']!,
          _isGardenPotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isGardenPotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreePlantingEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreePlantingEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      isGardenPot: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_garden_pot'],
      )!,
    );
  }

  @override
  $TreePlantingEventDetailsTable createAlias(String alias) {
    return $TreePlantingEventDetailsTable(attachedDatabase, alias);
  }
}

class TreePlantingEventDetail extends DataClass
    implements Insertable<TreePlantingEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final bool isGardenPot;
  const TreePlantingEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.isGardenPot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['is_garden_pot'] = Variable<bool>(isGardenPot);
    return map;
  }

  TreePlantingEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return TreePlantingEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      isGardenPot: Value(isGardenPot),
    );
  }

  factory TreePlantingEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreePlantingEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      isGardenPot: serializer.fromJson<bool>(json['isGardenPot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'isGardenPot': serializer.toJson<bool>(isGardenPot),
    };
  }

  TreePlantingEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    bool? isGardenPot,
  }) => TreePlantingEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    isGardenPot: isGardenPot ?? this.isGardenPot,
  );
  TreePlantingEventDetail copyWithCompanion(
    TreePlantingEventDetailsCompanion data,
  ) {
    return TreePlantingEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      isGardenPot: data.isGardenPot.present
          ? data.isGardenPot.value
          : this.isGardenPot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreePlantingEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('isGardenPot: $isGardenPot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, isGardenPot);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreePlantingEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.isGardenPot == this.isGardenPot);
}

class TreePlantingEventDetailsCompanion
    extends UpdateCompanion<TreePlantingEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<bool> isGardenPot;
  const TreePlantingEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.isGardenPot = const Value.absent(),
  });
  TreePlantingEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required bool isGardenPot,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       isGardenPot = Value(isGardenPot);
  static Insertable<TreePlantingEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<bool>? isGardenPot,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (isGardenPot != null) 'is_garden_pot': isGardenPot,
    });
  }

  TreePlantingEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<bool>? isGardenPot,
  }) {
    return TreePlantingEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      isGardenPot: isGardenPot ?? this.isGardenPot,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (isGardenPot.present) {
      map['is_garden_pot'] = Variable<bool>(isGardenPot.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreePlantingEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('isGardenPot: $isGardenPot')
          ..write(')'))
        .toString();
  }
}

class $GrassPlantingEventDetailsTable extends GrassPlantingEventDetails
    with TableInfo<$GrassPlantingEventDetailsTable, GrassPlantingEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrassPlantingEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, gameEventId, itemId, itemName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grass_planting_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrassPlantingEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GrassPlantingEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrassPlantingEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
    );
  }

  @override
  $GrassPlantingEventDetailsTable createAlias(String alias) {
    return $GrassPlantingEventDetailsTable(attachedDatabase, alias);
  }
}

class GrassPlantingEventDetail extends DataClass
    implements Insertable<GrassPlantingEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  const GrassPlantingEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    return map;
  }

  GrassPlantingEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return GrassPlantingEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
    );
  }

  factory GrassPlantingEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrassPlantingEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
    };
  }

  GrassPlantingEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
  }) => GrassPlantingEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
  );
  GrassPlantingEventDetail copyWithCompanion(
    GrassPlantingEventDetailsCompanion data,
  ) {
    return GrassPlantingEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrassPlantingEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gameEventId, itemId, itemName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrassPlantingEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName);
}

class GrassPlantingEventDetailsCompanion
    extends UpdateCompanion<GrassPlantingEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  const GrassPlantingEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
  });
  GrassPlantingEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName);
  static Insertable<GrassPlantingEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
    });
  }

  GrassPlantingEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
  }) {
    return GrassPlantingEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrassPlantingEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName')
          ..write(')'))
        .toString();
  }
}

class $CropHarvestEventDetailsTable extends CropHarvestEventDetails
    with TableInfo<$CropHarvestEventDetailsTable, CropHarvestEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropHarvestEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_harvest_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropHarvestEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CropHarvestEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropHarvestEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $CropHarvestEventDetailsTable createAlias(String alias) {
    return $CropHarvestEventDetailsTable(attachedDatabase, alias);
  }
}

class CropHarvestEventDetail extends DataClass
    implements Insertable<CropHarvestEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  const CropHarvestEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  CropHarvestEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return CropHarvestEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory CropHarvestEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropHarvestEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  CropHarvestEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
  }) => CropHarvestEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  CropHarvestEventDetail copyWithCompanion(
    CropHarvestEventDetailsCompanion data,
  ) {
    return CropHarvestEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropHarvestEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, quantity, quality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropHarvestEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class CropHarvestEventDetailsCompanion
    extends UpdateCompanion<CropHarvestEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  const CropHarvestEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  CropHarvestEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<CropHarvestEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  CropHarvestEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return CropHarvestEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropHarvestEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $FishCaughtEventDetailsTable extends FishCaughtEventDetails
    with TableInfo<$FishCaughtEventDetailsTable, FishCaughtEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FishCaughtEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fishSizeMeta = const VerificationMeta(
    'fishSize',
  );
  @override
  late final GeneratedColumn<int> fishSize = GeneratedColumn<int>(
    'fish_size',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPerfectMeta = const VerificationMeta(
    'isPerfect',
  );
  @override
  late final GeneratedColumn<bool> isPerfect = GeneratedColumn<bool>(
    'is_perfect',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_perfect" IN (0, 1))',
    ),
  );
  static const VerificationMeta _hasTreasureMeta = const VerificationMeta(
    'hasTreasure',
  );
  @override
  late final GeneratedColumn<bool> hasTreasure = GeneratedColumn<bool>(
    'has_treasure',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_treasure" IN (0, 1))',
    ),
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<double> durationSeconds = GeneratedColumn<double>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    fishSize,
    isPerfect,
    hasTreasure,
    durationSeconds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fish_caught_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<FishCaughtEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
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
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('fish_size')) {
      context.handle(
        _fishSizeMeta,
        fishSize.isAcceptableOrUnknown(data['fish_size']!, _fishSizeMeta),
      );
    }
    if (data.containsKey('is_perfect')) {
      context.handle(
        _isPerfectMeta,
        isPerfect.isAcceptableOrUnknown(data['is_perfect']!, _isPerfectMeta),
      );
    } else if (isInserting) {
      context.missing(_isPerfectMeta);
    }
    if (data.containsKey('has_treasure')) {
      context.handle(
        _hasTreasureMeta,
        hasTreasure.isAcceptableOrUnknown(
          data['has_treasure']!,
          _hasTreasureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hasTreasureMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FishCaughtEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FishCaughtEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      ),
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      fishSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fish_size'],
      ),
      isPerfect: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_perfect'],
      )!,
      hasTreasure: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_treasure'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}duration_seconds'],
      ),
    );
  }

  @override
  $FishCaughtEventDetailsTable createAlias(String alias) {
    return $FishCaughtEventDetailsTable(attachedDatabase, alias);
  }
}

class FishCaughtEventDetail extends DataClass
    implements Insertable<FishCaughtEventDetail> {
  final int id;
  final int gameEventId;
  final String? itemId;
  final String? itemName;
  final int quantity;
  final int quality;
  final int? fishSize;
  final bool isPerfect;
  final bool hasTreasure;
  final double? durationSeconds;
  const FishCaughtEventDetail({
    required this.id,
    required this.gameEventId,
    this.itemId,
    this.itemName,
    required this.quantity,
    required this.quality,
    this.fishSize,
    required this.isPerfect,
    required this.hasTreasure,
    this.durationSeconds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<String>(itemId);
    }
    if (!nullToAbsent || itemName != null) {
      map['item_name'] = Variable<String>(itemName);
    }
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    if (!nullToAbsent || fishSize != null) {
      map['fish_size'] = Variable<int>(fishSize);
    }
    map['is_perfect'] = Variable<bool>(isPerfect);
    map['has_treasure'] = Variable<bool>(hasTreasure);
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<double>(durationSeconds);
    }
    return map;
  }

  FishCaughtEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return FishCaughtEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      itemName: itemName == null && nullToAbsent
          ? const Value.absent()
          : Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
      fishSize: fishSize == null && nullToAbsent
          ? const Value.absent()
          : Value(fishSize),
      isPerfect: Value(isPerfect),
      hasTreasure: Value(hasTreasure),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
    );
  }

  factory FishCaughtEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FishCaughtEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String?>(json['itemId']),
      itemName: serializer.fromJson<String?>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
      fishSize: serializer.fromJson<int?>(json['fishSize']),
      isPerfect: serializer.fromJson<bool>(json['isPerfect']),
      hasTreasure: serializer.fromJson<bool>(json['hasTreasure']),
      durationSeconds: serializer.fromJson<double?>(json['durationSeconds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String?>(itemId),
      'itemName': serializer.toJson<String?>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
      'fishSize': serializer.toJson<int?>(fishSize),
      'isPerfect': serializer.toJson<bool>(isPerfect),
      'hasTreasure': serializer.toJson<bool>(hasTreasure),
      'durationSeconds': serializer.toJson<double?>(durationSeconds),
    };
  }

  FishCaughtEventDetail copyWith({
    int? id,
    int? gameEventId,
    Value<String?> itemId = const Value.absent(),
    Value<String?> itemName = const Value.absent(),
    int? quantity,
    int? quality,
    Value<int?> fishSize = const Value.absent(),
    bool? isPerfect,
    bool? hasTreasure,
    Value<double?> durationSeconds = const Value.absent(),
  }) => FishCaughtEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId.present ? itemId.value : this.itemId,
    itemName: itemName.present ? itemName.value : this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
    fishSize: fishSize.present ? fishSize.value : this.fishSize,
    isPerfect: isPerfect ?? this.isPerfect,
    hasTreasure: hasTreasure ?? this.hasTreasure,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
  );
  FishCaughtEventDetail copyWithCompanion(
    FishCaughtEventDetailsCompanion data,
  ) {
    return FishCaughtEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
      fishSize: data.fishSize.present ? data.fishSize.value : this.fishSize,
      isPerfect: data.isPerfect.present ? data.isPerfect.value : this.isPerfect,
      hasTreasure: data.hasTreasure.present
          ? data.hasTreasure.value
          : this.hasTreasure,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FishCaughtEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('fishSize: $fishSize, ')
          ..write('isPerfect: $isPerfect, ')
          ..write('hasTreasure: $hasTreasure, ')
          ..write('durationSeconds: $durationSeconds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    fishSize,
    isPerfect,
    hasTreasure,
    durationSeconds,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FishCaughtEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality &&
          other.fishSize == this.fishSize &&
          other.isPerfect == this.isPerfect &&
          other.hasTreasure == this.hasTreasure &&
          other.durationSeconds == this.durationSeconds);
}

class FishCaughtEventDetailsCompanion
    extends UpdateCompanion<FishCaughtEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String?> itemId;
  final Value<String?> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  final Value<int?> fishSize;
  final Value<bool> isPerfect;
  final Value<bool> hasTreasure;
  final Value<double?> durationSeconds;
  const FishCaughtEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
    this.fishSize = const Value.absent(),
    this.isPerfect = const Value.absent(),
    this.hasTreasure = const Value.absent(),
    this.durationSeconds = const Value.absent(),
  });
  FishCaughtEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    required int quantity,
    required int quality,
    this.fishSize = const Value.absent(),
    required bool isPerfect,
    required bool hasTreasure,
    this.durationSeconds = const Value.absent(),
  }) : gameEventId = Value(gameEventId),
       quantity = Value(quantity),
       quality = Value(quality),
       isPerfect = Value(isPerfect),
       hasTreasure = Value(hasTreasure);
  static Insertable<FishCaughtEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
    Expression<int>? fishSize,
    Expression<bool>? isPerfect,
    Expression<bool>? hasTreasure,
    Expression<double>? durationSeconds,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
      if (fishSize != null) 'fish_size': fishSize,
      if (isPerfect != null) 'is_perfect': isPerfect,
      if (hasTreasure != null) 'has_treasure': hasTreasure,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
    });
  }

  FishCaughtEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String?>? itemId,
    Value<String?>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
    Value<int?>? fishSize,
    Value<bool>? isPerfect,
    Value<bool>? hasTreasure,
    Value<double?>? durationSeconds,
  }) {
    return FishCaughtEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
      fishSize: fishSize ?? this.fishSize,
      isPerfect: isPerfect ?? this.isPerfect,
      hasTreasure: hasTreasure ?? this.hasTreasure,
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (fishSize.present) {
      map['fish_size'] = Variable<int>(fishSize.value);
    }
    if (isPerfect.present) {
      map['is_perfect'] = Variable<bool>(isPerfect.value);
    }
    if (hasTreasure.present) {
      map['has_treasure'] = Variable<bool>(hasTreasure.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<double>(durationSeconds.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FishCaughtEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('fishSize: $fishSize, ')
          ..write('isPerfect: $isPerfect, ')
          ..write('hasTreasure: $hasTreasure, ')
          ..write('durationSeconds: $durationSeconds')
          ..write(')'))
        .toString();
  }
}

class $FishCaughtEventTreasuresTable extends FishCaughtEventTreasures
    with TableInfo<$FishCaughtEventTreasuresTable, FishCaughtEventTreasure> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FishCaughtEventTreasuresTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fish_caught_event_treasures';
  @override
  VerificationContext validateIntegrity(
    Insertable<FishCaughtEventTreasure> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FishCaughtEventTreasure map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FishCaughtEventTreasure(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $FishCaughtEventTreasuresTable createAlias(String alias) {
    return $FishCaughtEventTreasuresTable(attachedDatabase, alias);
  }
}

class FishCaughtEventTreasure extends DataClass
    implements Insertable<FishCaughtEventTreasure> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  const FishCaughtEventTreasure({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  FishCaughtEventTreasuresCompanion toCompanion(bool nullToAbsent) {
    return FishCaughtEventTreasuresCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory FishCaughtEventTreasure.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FishCaughtEventTreasure(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  FishCaughtEventTreasure copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
  }) => FishCaughtEventTreasure(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  FishCaughtEventTreasure copyWithCompanion(
    FishCaughtEventTreasuresCompanion data,
  ) {
    return FishCaughtEventTreasure(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FishCaughtEventTreasure(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, quantity, quality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FishCaughtEventTreasure &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class FishCaughtEventTreasuresCompanion
    extends UpdateCompanion<FishCaughtEventTreasure> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  const FishCaughtEventTreasuresCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  FishCaughtEventTreasuresCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<FishCaughtEventTreasure> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  FishCaughtEventTreasuresCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return FishCaughtEventTreasuresCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FishCaughtEventTreasuresCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $ForageCollectedEventDetailsTable extends ForageCollectedEventDetails
    with
        TableInfo<
          $ForageCollectedEventDetailsTable,
          ForageCollectedEventDetail
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ForageCollectedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'forage_collected_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<ForageCollectedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ForageCollectedEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ForageCollectedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $ForageCollectedEventDetailsTable createAlias(String alias) {
    return $ForageCollectedEventDetailsTable(attachedDatabase, alias);
  }
}

class ForageCollectedEventDetail extends DataClass
    implements Insertable<ForageCollectedEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  const ForageCollectedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  ForageCollectedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return ForageCollectedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory ForageCollectedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ForageCollectedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  ForageCollectedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
  }) => ForageCollectedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  ForageCollectedEventDetail copyWithCompanion(
    ForageCollectedEventDetailsCompanion data,
  ) {
    return ForageCollectedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ForageCollectedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, quantity, quality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ForageCollectedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class ForageCollectedEventDetailsCompanion
    extends UpdateCompanion<ForageCollectedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  const ForageCollectedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  ForageCollectedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<ForageCollectedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  ForageCollectedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return ForageCollectedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ForageCollectedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $TreeChoppedEventDetailsTable extends TreeChoppedEventDetails
    with TableInfo<$TreeChoppedEventDetailsTable, TreeChoppedEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreeChoppedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _treeTypeMeta = const VerificationMeta(
    'treeType',
  );
  @override
  late final GeneratedColumn<String> treeType = GeneratedColumn<String>(
    'tree_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, gameEventId, treeType];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tree_chopped_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreeChoppedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('tree_type')) {
      context.handle(
        _treeTypeMeta,
        treeType.isAcceptableOrUnknown(data['tree_type']!, _treeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_treeTypeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreeChoppedEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreeChoppedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      treeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tree_type'],
      )!,
    );
  }

  @override
  $TreeChoppedEventDetailsTable createAlias(String alias) {
    return $TreeChoppedEventDetailsTable(attachedDatabase, alias);
  }
}

class TreeChoppedEventDetail extends DataClass
    implements Insertable<TreeChoppedEventDetail> {
  final int id;
  final int gameEventId;
  final String treeType;
  const TreeChoppedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.treeType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['tree_type'] = Variable<String>(treeType);
    return map;
  }

  TreeChoppedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return TreeChoppedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      treeType: Value(treeType),
    );
  }

  factory TreeChoppedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreeChoppedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      treeType: serializer.fromJson<String>(json['treeType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'treeType': serializer.toJson<String>(treeType),
    };
  }

  TreeChoppedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? treeType,
  }) => TreeChoppedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    treeType: treeType ?? this.treeType,
  );
  TreeChoppedEventDetail copyWithCompanion(
    TreeChoppedEventDetailsCompanion data,
  ) {
    return TreeChoppedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      treeType: data.treeType.present ? data.treeType.value : this.treeType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreeChoppedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('treeType: $treeType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gameEventId, treeType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreeChoppedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.treeType == this.treeType);
}

class TreeChoppedEventDetailsCompanion
    extends UpdateCompanion<TreeChoppedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> treeType;
  const TreeChoppedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.treeType = const Value.absent(),
  });
  TreeChoppedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String treeType,
  }) : gameEventId = Value(gameEventId),
       treeType = Value(treeType);
  static Insertable<TreeChoppedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? treeType,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (treeType != null) 'tree_type': treeType,
    });
  }

  TreeChoppedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? treeType,
  }) {
    return TreeChoppedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      treeType: treeType ?? this.treeType,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (treeType.present) {
      map['tree_type'] = Variable<String>(treeType.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreeChoppedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('treeType: $treeType')
          ..write(')'))
        .toString();
  }
}

class $TreeChoppedEventDropsTable extends TreeChoppedEventDrops
    with TableInfo<$TreeChoppedEventDropsTable, TreeChoppedEventDrop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreeChoppedEventDropsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tree_chopped_event_drops';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreeChoppedEventDrop> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreeChoppedEventDrop map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreeChoppedEventDrop(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $TreeChoppedEventDropsTable createAlias(String alias) {
    return $TreeChoppedEventDropsTable(attachedDatabase, alias);
  }
}

class TreeChoppedEventDrop extends DataClass
    implements Insertable<TreeChoppedEventDrop> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  const TreeChoppedEventDrop({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  TreeChoppedEventDropsCompanion toCompanion(bool nullToAbsent) {
    return TreeChoppedEventDropsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory TreeChoppedEventDrop.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreeChoppedEventDrop(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  TreeChoppedEventDrop copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
  }) => TreeChoppedEventDrop(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  TreeChoppedEventDrop copyWithCompanion(TreeChoppedEventDropsCompanion data) {
    return TreeChoppedEventDrop(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreeChoppedEventDrop(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, quantity, quality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreeChoppedEventDrop &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class TreeChoppedEventDropsCompanion
    extends UpdateCompanion<TreeChoppedEventDrop> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  const TreeChoppedEventDropsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  TreeChoppedEventDropsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<TreeChoppedEventDrop> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  TreeChoppedEventDropsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return TreeChoppedEventDropsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreeChoppedEventDropsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $OreMinedEventDetailsTable extends OreMinedEventDetails
    with TableInfo<$OreMinedEventDetailsTable, OreMinedEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OreMinedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stoneIdMeta = const VerificationMeta(
    'stoneId',
  );
  @override
  late final GeneratedColumn<String> stoneId = GeneratedColumn<String>(
    'stone_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stoneTypeMeta = const VerificationMeta(
    'stoneType',
  );
  @override
  late final GeneratedColumn<String> stoneType = GeneratedColumn<String>(
    'stone_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pickaxeLevelMeta = const VerificationMeta(
    'pickaxeLevel',
  );
  @override
  late final GeneratedColumn<int> pickaxeLevel = GeneratedColumn<int>(
    'pickaxe_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    stoneId,
    stoneType,
    pickaxeLevel,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ore_mined_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<OreMinedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('stone_id')) {
      context.handle(
        _stoneIdMeta,
        stoneId.isAcceptableOrUnknown(data['stone_id']!, _stoneIdMeta),
      );
    } else if (isInserting) {
      context.missing(_stoneIdMeta);
    }
    if (data.containsKey('stone_type')) {
      context.handle(
        _stoneTypeMeta,
        stoneType.isAcceptableOrUnknown(data['stone_type']!, _stoneTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_stoneTypeMeta);
    }
    if (data.containsKey('pickaxe_level')) {
      context.handle(
        _pickaxeLevelMeta,
        pickaxeLevel.isAcceptableOrUnknown(
          data['pickaxe_level']!,
          _pickaxeLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pickaxeLevelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OreMinedEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OreMinedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      stoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stone_id'],
      )!,
      stoneType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stone_type'],
      )!,
      pickaxeLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pickaxe_level'],
      )!,
    );
  }

  @override
  $OreMinedEventDetailsTable createAlias(String alias) {
    return $OreMinedEventDetailsTable(attachedDatabase, alias);
  }
}

class OreMinedEventDetail extends DataClass
    implements Insertable<OreMinedEventDetail> {
  final int id;
  final int gameEventId;
  final String stoneId;
  final String stoneType;
  final int pickaxeLevel;
  const OreMinedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.stoneId,
    required this.stoneType,
    required this.pickaxeLevel,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['stone_id'] = Variable<String>(stoneId);
    map['stone_type'] = Variable<String>(stoneType);
    map['pickaxe_level'] = Variable<int>(pickaxeLevel);
    return map;
  }

  OreMinedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return OreMinedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      stoneId: Value(stoneId),
      stoneType: Value(stoneType),
      pickaxeLevel: Value(pickaxeLevel),
    );
  }

  factory OreMinedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OreMinedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      stoneId: serializer.fromJson<String>(json['stoneId']),
      stoneType: serializer.fromJson<String>(json['stoneType']),
      pickaxeLevel: serializer.fromJson<int>(json['pickaxeLevel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'stoneId': serializer.toJson<String>(stoneId),
      'stoneType': serializer.toJson<String>(stoneType),
      'pickaxeLevel': serializer.toJson<int>(pickaxeLevel),
    };
  }

  OreMinedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? stoneId,
    String? stoneType,
    int? pickaxeLevel,
  }) => OreMinedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    stoneId: stoneId ?? this.stoneId,
    stoneType: stoneType ?? this.stoneType,
    pickaxeLevel: pickaxeLevel ?? this.pickaxeLevel,
  );
  OreMinedEventDetail copyWithCompanion(OreMinedEventDetailsCompanion data) {
    return OreMinedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      stoneId: data.stoneId.present ? data.stoneId.value : this.stoneId,
      stoneType: data.stoneType.present ? data.stoneType.value : this.stoneType,
      pickaxeLevel: data.pickaxeLevel.present
          ? data.pickaxeLevel.value
          : this.pickaxeLevel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OreMinedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('stoneId: $stoneId, ')
          ..write('stoneType: $stoneType, ')
          ..write('pickaxeLevel: $pickaxeLevel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, stoneId, stoneType, pickaxeLevel);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OreMinedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.stoneId == this.stoneId &&
          other.stoneType == this.stoneType &&
          other.pickaxeLevel == this.pickaxeLevel);
}

class OreMinedEventDetailsCompanion
    extends UpdateCompanion<OreMinedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> stoneId;
  final Value<String> stoneType;
  final Value<int> pickaxeLevel;
  const OreMinedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.stoneId = const Value.absent(),
    this.stoneType = const Value.absent(),
    this.pickaxeLevel = const Value.absent(),
  });
  OreMinedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String stoneId,
    required String stoneType,
    required int pickaxeLevel,
  }) : gameEventId = Value(gameEventId),
       stoneId = Value(stoneId),
       stoneType = Value(stoneType),
       pickaxeLevel = Value(pickaxeLevel);
  static Insertable<OreMinedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? stoneId,
    Expression<String>? stoneType,
    Expression<int>? pickaxeLevel,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (stoneId != null) 'stone_id': stoneId,
      if (stoneType != null) 'stone_type': stoneType,
      if (pickaxeLevel != null) 'pickaxe_level': pickaxeLevel,
    });
  }

  OreMinedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? stoneId,
    Value<String>? stoneType,
    Value<int>? pickaxeLevel,
  }) {
    return OreMinedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      stoneId: stoneId ?? this.stoneId,
      stoneType: stoneType ?? this.stoneType,
      pickaxeLevel: pickaxeLevel ?? this.pickaxeLevel,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (stoneId.present) {
      map['stone_id'] = Variable<String>(stoneId.value);
    }
    if (stoneType.present) {
      map['stone_type'] = Variable<String>(stoneType.value);
    }
    if (pickaxeLevel.present) {
      map['pickaxe_level'] = Variable<int>(pickaxeLevel.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OreMinedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('stoneId: $stoneId, ')
          ..write('stoneType: $stoneType, ')
          ..write('pickaxeLevel: $pickaxeLevel')
          ..write(')'))
        .toString();
  }
}

class $OreMinedEventDropsTable extends OreMinedEventDrops
    with TableInfo<$OreMinedEventDropsTable, OreMinedEventDrop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OreMinedEventDropsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ore_mined_event_drops';
  @override
  VerificationContext validateIntegrity(
    Insertable<OreMinedEventDrop> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OreMinedEventDrop map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OreMinedEventDrop(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $OreMinedEventDropsTable createAlias(String alias) {
    return $OreMinedEventDropsTable(attachedDatabase, alias);
  }
}

class OreMinedEventDrop extends DataClass
    implements Insertable<OreMinedEventDrop> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  const OreMinedEventDrop({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  OreMinedEventDropsCompanion toCompanion(bool nullToAbsent) {
    return OreMinedEventDropsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory OreMinedEventDrop.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OreMinedEventDrop(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  OreMinedEventDrop copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
  }) => OreMinedEventDrop(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  OreMinedEventDrop copyWithCompanion(OreMinedEventDropsCompanion data) {
    return OreMinedEventDrop(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OreMinedEventDrop(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, quantity, quality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OreMinedEventDrop &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class OreMinedEventDropsCompanion extends UpdateCompanion<OreMinedEventDrop> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  const OreMinedEventDropsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  OreMinedEventDropsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<OreMinedEventDrop> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  OreMinedEventDropsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return OreMinedEventDropsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OreMinedEventDropsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $MuseumDonationEventDetailsTable extends MuseumDonationEventDetails
    with
        TableInfo<$MuseumDonationEventDetailsTable, MuseumDonationEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MuseumDonationEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, gameEventId, itemId, itemName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'museum_donation_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<MuseumDonationEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MuseumDonationEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MuseumDonationEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
    );
  }

  @override
  $MuseumDonationEventDetailsTable createAlias(String alias) {
    return $MuseumDonationEventDetailsTable(attachedDatabase, alias);
  }
}

class MuseumDonationEventDetail extends DataClass
    implements Insertable<MuseumDonationEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  const MuseumDonationEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    return map;
  }

  MuseumDonationEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return MuseumDonationEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
    );
  }

  factory MuseumDonationEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MuseumDonationEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
    };
  }

  MuseumDonationEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
  }) => MuseumDonationEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
  );
  MuseumDonationEventDetail copyWithCompanion(
    MuseumDonationEventDetailsCompanion data,
  ) {
    return MuseumDonationEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MuseumDonationEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gameEventId, itemId, itemName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MuseumDonationEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName);
}

class MuseumDonationEventDetailsCompanion
    extends UpdateCompanion<MuseumDonationEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  const MuseumDonationEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
  });
  MuseumDonationEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName);
  static Insertable<MuseumDonationEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
    });
  }

  MuseumDonationEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
  }) {
    return MuseumDonationEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MuseumDonationEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName')
          ..write(')'))
        .toString();
  }
}

class $MuseumDonationEventRewardTable extends MuseumDonationEventReward
    with TableInfo<$MuseumDonationEventRewardTable, MuseumDonationReward> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MuseumDonationEventRewardTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rewardIdMeta = const VerificationMeta(
    'rewardId',
  );
  @override
  late final GeneratedColumn<String> rewardId = GeneratedColumn<String>(
    'reward_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rewardItemIdMeta = const VerificationMeta(
    'rewardItemId',
  );
  @override
  late final GeneratedColumn<String> rewardItemId = GeneratedColumn<String>(
    'reward_item_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rewardItemNameMeta = const VerificationMeta(
    'rewardItemName',
  );
  @override
  late final GeneratedColumn<String> rewardItemName = GeneratedColumn<String>(
    'reward_item_name',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    rewardId,
    rewardItemId,
    rewardItemName,
    quantity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'museum_donation_event_reward';
  @override
  VerificationContext validateIntegrity(
    Insertable<MuseumDonationReward> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('reward_id')) {
      context.handle(
        _rewardIdMeta,
        rewardId.isAcceptableOrUnknown(data['reward_id']!, _rewardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rewardIdMeta);
    }
    if (data.containsKey('reward_item_id')) {
      context.handle(
        _rewardItemIdMeta,
        rewardItemId.isAcceptableOrUnknown(
          data['reward_item_id']!,
          _rewardItemIdMeta,
        ),
      );
    }
    if (data.containsKey('reward_item_name')) {
      context.handle(
        _rewardItemNameMeta,
        rewardItemName.isAcceptableOrUnknown(
          data['reward_item_name']!,
          _rewardItemNameMeta,
        ),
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
  MuseumDonationReward map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MuseumDonationReward(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      rewardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_id'],
      )!,
      rewardItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_item_id'],
      ),
      rewardItemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_item_name'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $MuseumDonationEventRewardTable createAlias(String alias) {
    return $MuseumDonationEventRewardTable(attachedDatabase, alias);
  }
}

class MuseumDonationReward extends DataClass
    implements Insertable<MuseumDonationReward> {
  final int id;
  final int gameEventId;
  final String rewardId;
  final String? rewardItemId;
  final String? rewardItemName;
  final int quantity;
  const MuseumDonationReward({
    required this.id,
    required this.gameEventId,
    required this.rewardId,
    this.rewardItemId,
    this.rewardItemName,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['reward_id'] = Variable<String>(rewardId);
    if (!nullToAbsent || rewardItemId != null) {
      map['reward_item_id'] = Variable<String>(rewardItemId);
    }
    if (!nullToAbsent || rewardItemName != null) {
      map['reward_item_name'] = Variable<String>(rewardItemName);
    }
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  MuseumDonationEventRewardCompanion toCompanion(bool nullToAbsent) {
    return MuseumDonationEventRewardCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      rewardId: Value(rewardId),
      rewardItemId: rewardItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(rewardItemId),
      rewardItemName: rewardItemName == null && nullToAbsent
          ? const Value.absent()
          : Value(rewardItemName),
      quantity: Value(quantity),
    );
  }

  factory MuseumDonationReward.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MuseumDonationReward(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      rewardId: serializer.fromJson<String>(json['rewardId']),
      rewardItemId: serializer.fromJson<String?>(json['rewardItemId']),
      rewardItemName: serializer.fromJson<String?>(json['rewardItemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'rewardId': serializer.toJson<String>(rewardId),
      'rewardItemId': serializer.toJson<String?>(rewardItemId),
      'rewardItemName': serializer.toJson<String?>(rewardItemName),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  MuseumDonationReward copyWith({
    int? id,
    int? gameEventId,
    String? rewardId,
    Value<String?> rewardItemId = const Value.absent(),
    Value<String?> rewardItemName = const Value.absent(),
    int? quantity,
  }) => MuseumDonationReward(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    rewardId: rewardId ?? this.rewardId,
    rewardItemId: rewardItemId.present ? rewardItemId.value : this.rewardItemId,
    rewardItemName: rewardItemName.present
        ? rewardItemName.value
        : this.rewardItemName,
    quantity: quantity ?? this.quantity,
  );
  MuseumDonationReward copyWithCompanion(
    MuseumDonationEventRewardCompanion data,
  ) {
    return MuseumDonationReward(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      rewardId: data.rewardId.present ? data.rewardId.value : this.rewardId,
      rewardItemId: data.rewardItemId.present
          ? data.rewardItemId.value
          : this.rewardItemId,
      rewardItemName: data.rewardItemName.present
          ? data.rewardItemName.value
          : this.rewardItemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MuseumDonationReward(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('rewardId: $rewardId, ')
          ..write('rewardItemId: $rewardItemId, ')
          ..write('rewardItemName: $rewardItemName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    rewardId,
    rewardItemId,
    rewardItemName,
    quantity,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MuseumDonationReward &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.rewardId == this.rewardId &&
          other.rewardItemId == this.rewardItemId &&
          other.rewardItemName == this.rewardItemName &&
          other.quantity == this.quantity);
}

class MuseumDonationEventRewardCompanion
    extends UpdateCompanion<MuseumDonationReward> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> rewardId;
  final Value<String?> rewardItemId;
  final Value<String?> rewardItemName;
  final Value<int> quantity;
  const MuseumDonationEventRewardCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.rewardId = const Value.absent(),
    this.rewardItemId = const Value.absent(),
    this.rewardItemName = const Value.absent(),
    this.quantity = const Value.absent(),
  });
  MuseumDonationEventRewardCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String rewardId,
    this.rewardItemId = const Value.absent(),
    this.rewardItemName = const Value.absent(),
    required int quantity,
  }) : gameEventId = Value(gameEventId),
       rewardId = Value(rewardId),
       quantity = Value(quantity);
  static Insertable<MuseumDonationReward> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? rewardId,
    Expression<String>? rewardItemId,
    Expression<String>? rewardItemName,
    Expression<int>? quantity,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (rewardId != null) 'reward_id': rewardId,
      if (rewardItemId != null) 'reward_item_id': rewardItemId,
      if (rewardItemName != null) 'reward_item_name': rewardItemName,
      if (quantity != null) 'quantity': quantity,
    });
  }

  MuseumDonationEventRewardCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? rewardId,
    Value<String?>? rewardItemId,
    Value<String?>? rewardItemName,
    Value<int>? quantity,
  }) {
    return MuseumDonationEventRewardCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      rewardId: rewardId ?? this.rewardId,
      rewardItemId: rewardItemId ?? this.rewardItemId,
      rewardItemName: rewardItemName ?? this.rewardItemName,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (rewardId.present) {
      map['reward_id'] = Variable<String>(rewardId.value);
    }
    if (rewardItemId.present) {
      map['reward_item_id'] = Variable<String>(rewardItemId.value);
    }
    if (rewardItemName.present) {
      map['reward_item_name'] = Variable<String>(rewardItemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MuseumDonationEventRewardCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('rewardId: $rewardId, ')
          ..write('rewardItemId: $rewardItemId, ')
          ..write('rewardItemName: $rewardItemName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }
}

class $QuestEventDetailsTable extends QuestEventDetails
    with TableInfo<$QuestEventDetailsTable, QuestEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questIdMeta = const VerificationMeta(
    'questId',
  );
  @override
  late final GeneratedColumn<String> questId = GeneratedColumn<String>(
    'quest_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questNameMeta = const VerificationMeta(
    'questName',
  );
  @override
  late final GeneratedColumn<String> questName = GeneratedColumn<String>(
    'quest_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questDescriptionMeta = const VerificationMeta(
    'questDescription',
  );
  @override
  late final GeneratedColumn<String> questDescription = GeneratedColumn<String>(
    'quest_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentObjectiveMeta = const VerificationMeta(
    'currentObjective',
  );
  @override
  late final GeneratedColumn<String> currentObjective = GeneratedColumn<String>(
    'current_objective',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcIdMeta = const VerificationMeta('npcId');
  @override
  late final GeneratedColumn<String> npcId = GeneratedColumn<String>(
    'npc_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _npcNameMeta = const VerificationMeta(
    'npcName',
  );
  @override
  late final GeneratedColumn<String> npcName = GeneratedColumn<String>(
    'npc_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    questId,
    questName,
    questDescription,
    currentObjective,
    npcId,
    npcName,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quest_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuestEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('quest_id')) {
      context.handle(
        _questIdMeta,
        questId.isAcceptableOrUnknown(data['quest_id']!, _questIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questIdMeta);
    }
    if (data.containsKey('quest_name')) {
      context.handle(
        _questNameMeta,
        questName.isAcceptableOrUnknown(data['quest_name']!, _questNameMeta),
      );
    } else if (isInserting) {
      context.missing(_questNameMeta);
    }
    if (data.containsKey('quest_description')) {
      context.handle(
        _questDescriptionMeta,
        questDescription.isAcceptableOrUnknown(
          data['quest_description']!,
          _questDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_questDescriptionMeta);
    }
    if (data.containsKey('current_objective')) {
      context.handle(
        _currentObjectiveMeta,
        currentObjective.isAcceptableOrUnknown(
          data['current_objective']!,
          _currentObjectiveMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentObjectiveMeta);
    }
    if (data.containsKey('npc_id')) {
      context.handle(
        _npcIdMeta,
        npcId.isAcceptableOrUnknown(data['npc_id']!, _npcIdMeta),
      );
    }
    if (data.containsKey('npc_name')) {
      context.handle(
        _npcNameMeta,
        npcName.isAcceptableOrUnknown(data['npc_name']!, _npcNameMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuestEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuestEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      questId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quest_id'],
      )!,
      questName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quest_name'],
      )!,
      questDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quest_description'],
      )!,
      currentObjective: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}current_objective'],
      )!,
      npcId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_id'],
      ),
      npcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_name'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $QuestEventDetailsTable createAlias(String alias) {
    return $QuestEventDetailsTable(attachedDatabase, alias);
  }
}

class QuestEventDetail extends DataClass
    implements Insertable<QuestEventDetail> {
  final int id;
  final int gameEventId;
  final String questId;
  final String questName;
  final String questDescription;
  final String currentObjective;
  final String? npcId;
  final String? npcName;
  final String status;
  const QuestEventDetail({
    required this.id,
    required this.gameEventId,
    required this.questId,
    required this.questName,
    required this.questDescription,
    required this.currentObjective,
    this.npcId,
    this.npcName,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['quest_id'] = Variable<String>(questId);
    map['quest_name'] = Variable<String>(questName);
    map['quest_description'] = Variable<String>(questDescription);
    map['current_objective'] = Variable<String>(currentObjective);
    if (!nullToAbsent || npcId != null) {
      map['npc_id'] = Variable<String>(npcId);
    }
    if (!nullToAbsent || npcName != null) {
      map['npc_name'] = Variable<String>(npcName);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  QuestEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return QuestEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      questId: Value(questId),
      questName: Value(questName),
      questDescription: Value(questDescription),
      currentObjective: Value(currentObjective),
      npcId: npcId == null && nullToAbsent
          ? const Value.absent()
          : Value(npcId),
      npcName: npcName == null && nullToAbsent
          ? const Value.absent()
          : Value(npcName),
      status: Value(status),
    );
  }

  factory QuestEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuestEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      questId: serializer.fromJson<String>(json['questId']),
      questName: serializer.fromJson<String>(json['questName']),
      questDescription: serializer.fromJson<String>(json['questDescription']),
      currentObjective: serializer.fromJson<String>(json['currentObjective']),
      npcId: serializer.fromJson<String?>(json['npcId']),
      npcName: serializer.fromJson<String?>(json['npcName']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'questId': serializer.toJson<String>(questId),
      'questName': serializer.toJson<String>(questName),
      'questDescription': serializer.toJson<String>(questDescription),
      'currentObjective': serializer.toJson<String>(currentObjective),
      'npcId': serializer.toJson<String?>(npcId),
      'npcName': serializer.toJson<String?>(npcName),
      'status': serializer.toJson<String>(status),
    };
  }

  QuestEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? questId,
    String? questName,
    String? questDescription,
    String? currentObjective,
    Value<String?> npcId = const Value.absent(),
    Value<String?> npcName = const Value.absent(),
    String? status,
  }) => QuestEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    questId: questId ?? this.questId,
    questName: questName ?? this.questName,
    questDescription: questDescription ?? this.questDescription,
    currentObjective: currentObjective ?? this.currentObjective,
    npcId: npcId.present ? npcId.value : this.npcId,
    npcName: npcName.present ? npcName.value : this.npcName,
    status: status ?? this.status,
  );
  QuestEventDetail copyWithCompanion(QuestEventDetailsCompanion data) {
    return QuestEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      questId: data.questId.present ? data.questId.value : this.questId,
      questName: data.questName.present ? data.questName.value : this.questName,
      questDescription: data.questDescription.present
          ? data.questDescription.value
          : this.questDescription,
      currentObjective: data.currentObjective.present
          ? data.currentObjective.value
          : this.currentObjective,
      npcId: data.npcId.present ? data.npcId.value : this.npcId,
      npcName: data.npcName.present ? data.npcName.value : this.npcName,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuestEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('questId: $questId, ')
          ..write('questName: $questName, ')
          ..write('questDescription: $questDescription, ')
          ..write('currentObjective: $currentObjective, ')
          ..write('npcId: $npcId, ')
          ..write('npcName: $npcName, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    questId,
    questName,
    questDescription,
    currentObjective,
    npcId,
    npcName,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuestEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.questId == this.questId &&
          other.questName == this.questName &&
          other.questDescription == this.questDescription &&
          other.currentObjective == this.currentObjective &&
          other.npcId == this.npcId &&
          other.npcName == this.npcName &&
          other.status == this.status);
}

class QuestEventDetailsCompanion extends UpdateCompanion<QuestEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> questId;
  final Value<String> questName;
  final Value<String> questDescription;
  final Value<String> currentObjective;
  final Value<String?> npcId;
  final Value<String?> npcName;
  final Value<String> status;
  const QuestEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.questId = const Value.absent(),
    this.questName = const Value.absent(),
    this.questDescription = const Value.absent(),
    this.currentObjective = const Value.absent(),
    this.npcId = const Value.absent(),
    this.npcName = const Value.absent(),
    this.status = const Value.absent(),
  });
  QuestEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String questId,
    required String questName,
    required String questDescription,
    required String currentObjective,
    this.npcId = const Value.absent(),
    this.npcName = const Value.absent(),
    required String status,
  }) : gameEventId = Value(gameEventId),
       questId = Value(questId),
       questName = Value(questName),
       questDescription = Value(questDescription),
       currentObjective = Value(currentObjective),
       status = Value(status);
  static Insertable<QuestEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? questId,
    Expression<String>? questName,
    Expression<String>? questDescription,
    Expression<String>? currentObjective,
    Expression<String>? npcId,
    Expression<String>? npcName,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (questId != null) 'quest_id': questId,
      if (questName != null) 'quest_name': questName,
      if (questDescription != null) 'quest_description': questDescription,
      if (currentObjective != null) 'current_objective': currentObjective,
      if (npcId != null) 'npc_id': npcId,
      if (npcName != null) 'npc_name': npcName,
      if (status != null) 'status': status,
    });
  }

  QuestEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? questId,
    Value<String>? questName,
    Value<String>? questDescription,
    Value<String>? currentObjective,
    Value<String?>? npcId,
    Value<String?>? npcName,
    Value<String>? status,
  }) {
    return QuestEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      questId: questId ?? this.questId,
      questName: questName ?? this.questName,
      questDescription: questDescription ?? this.questDescription,
      currentObjective: currentObjective ?? this.currentObjective,
      npcId: npcId ?? this.npcId,
      npcName: npcName ?? this.npcName,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (questId.present) {
      map['quest_id'] = Variable<String>(questId.value);
    }
    if (questName.present) {
      map['quest_name'] = Variable<String>(questName.value);
    }
    if (questDescription.present) {
      map['quest_description'] = Variable<String>(questDescription.value);
    }
    if (currentObjective.present) {
      map['current_objective'] = Variable<String>(currentObjective.value);
    }
    if (npcId.present) {
      map['npc_id'] = Variable<String>(npcId.value);
    }
    if (npcName.present) {
      map['npc_name'] = Variable<String>(npcName.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('questId: $questId, ')
          ..write('questName: $questName, ')
          ..write('questDescription: $questDescription, ')
          ..write('currentObjective: $currentObjective, ')
          ..write('npcId: $npcId, ')
          ..write('npcName: $npcName, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $QuestEventRewardsTable extends QuestEventRewards
    with TableInfo<$QuestEventRewardsTable, QuestEventReward> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestEventRewardsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rewardTypeMeta = const VerificationMeta(
    'rewardType',
  );
  @override
  late final GeneratedColumn<String> rewardType = GeneratedColumn<String>(
    'reward_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rewardIdMeta = const VerificationMeta(
    'rewardId',
  );
  @override
  late final GeneratedColumn<String> rewardId = GeneratedColumn<String>(
    'reward_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rewardNameMeta = const VerificationMeta(
    'rewardName',
  );
  @override
  late final GeneratedColumn<String> rewardName = GeneratedColumn<String>(
    'reward_name',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    rewardType,
    rewardId,
    rewardName,
    quantity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quest_event_rewards';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuestEventReward> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('reward_type')) {
      context.handle(
        _rewardTypeMeta,
        rewardType.isAcceptableOrUnknown(data['reward_type']!, _rewardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_rewardTypeMeta);
    }
    if (data.containsKey('reward_id')) {
      context.handle(
        _rewardIdMeta,
        rewardId.isAcceptableOrUnknown(data['reward_id']!, _rewardIdMeta),
      );
    }
    if (data.containsKey('reward_name')) {
      context.handle(
        _rewardNameMeta,
        rewardName.isAcceptableOrUnknown(data['reward_name']!, _rewardNameMeta),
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
  QuestEventReward map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuestEventReward(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      rewardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_type'],
      )!,
      rewardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_id'],
      ),
      rewardName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_name'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $QuestEventRewardsTable createAlias(String alias) {
    return $QuestEventRewardsTable(attachedDatabase, alias);
  }
}

class QuestEventReward extends DataClass
    implements Insertable<QuestEventReward> {
  final int id;
  final int gameEventId;
  final String rewardType;
  final String? rewardId;
  final String? rewardName;
  final int quantity;
  const QuestEventReward({
    required this.id,
    required this.gameEventId,
    required this.rewardType,
    this.rewardId,
    this.rewardName,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['reward_type'] = Variable<String>(rewardType);
    if (!nullToAbsent || rewardId != null) {
      map['reward_id'] = Variable<String>(rewardId);
    }
    if (!nullToAbsent || rewardName != null) {
      map['reward_name'] = Variable<String>(rewardName);
    }
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  QuestEventRewardsCompanion toCompanion(bool nullToAbsent) {
    return QuestEventRewardsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      rewardType: Value(rewardType),
      rewardId: rewardId == null && nullToAbsent
          ? const Value.absent()
          : Value(rewardId),
      rewardName: rewardName == null && nullToAbsent
          ? const Value.absent()
          : Value(rewardName),
      quantity: Value(quantity),
    );
  }

  factory QuestEventReward.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuestEventReward(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      rewardType: serializer.fromJson<String>(json['rewardType']),
      rewardId: serializer.fromJson<String?>(json['rewardId']),
      rewardName: serializer.fromJson<String?>(json['rewardName']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'rewardType': serializer.toJson<String>(rewardType),
      'rewardId': serializer.toJson<String?>(rewardId),
      'rewardName': serializer.toJson<String?>(rewardName),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  QuestEventReward copyWith({
    int? id,
    int? gameEventId,
    String? rewardType,
    Value<String?> rewardId = const Value.absent(),
    Value<String?> rewardName = const Value.absent(),
    int? quantity,
  }) => QuestEventReward(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    rewardType: rewardType ?? this.rewardType,
    rewardId: rewardId.present ? rewardId.value : this.rewardId,
    rewardName: rewardName.present ? rewardName.value : this.rewardName,
    quantity: quantity ?? this.quantity,
  );
  QuestEventReward copyWithCompanion(QuestEventRewardsCompanion data) {
    return QuestEventReward(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      rewardType: data.rewardType.present
          ? data.rewardType.value
          : this.rewardType,
      rewardId: data.rewardId.present ? data.rewardId.value : this.rewardId,
      rewardName: data.rewardName.present
          ? data.rewardName.value
          : this.rewardName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuestEventReward(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('rewardType: $rewardType, ')
          ..write('rewardId: $rewardId, ')
          ..write('rewardName: $rewardName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, rewardType, rewardId, rewardName, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuestEventReward &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.rewardType == this.rewardType &&
          other.rewardId == this.rewardId &&
          other.rewardName == this.rewardName &&
          other.quantity == this.quantity);
}

class QuestEventRewardsCompanion extends UpdateCompanion<QuestEventReward> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> rewardType;
  final Value<String?> rewardId;
  final Value<String?> rewardName;
  final Value<int> quantity;
  const QuestEventRewardsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.rewardType = const Value.absent(),
    this.rewardId = const Value.absent(),
    this.rewardName = const Value.absent(),
    this.quantity = const Value.absent(),
  });
  QuestEventRewardsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String rewardType,
    this.rewardId = const Value.absent(),
    this.rewardName = const Value.absent(),
    required int quantity,
  }) : gameEventId = Value(gameEventId),
       rewardType = Value(rewardType),
       quantity = Value(quantity);
  static Insertable<QuestEventReward> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? rewardType,
    Expression<String>? rewardId,
    Expression<String>? rewardName,
    Expression<int>? quantity,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (rewardType != null) 'reward_type': rewardType,
      if (rewardId != null) 'reward_id': rewardId,
      if (rewardName != null) 'reward_name': rewardName,
      if (quantity != null) 'quantity': quantity,
    });
  }

  QuestEventRewardsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? rewardType,
    Value<String?>? rewardId,
    Value<String?>? rewardName,
    Value<int>? quantity,
  }) {
    return QuestEventRewardsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      rewardType: rewardType ?? this.rewardType,
      rewardId: rewardId ?? this.rewardId,
      rewardName: rewardName ?? this.rewardName,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (rewardType.present) {
      map['reward_type'] = Variable<String>(rewardType.value);
    }
    if (rewardId.present) {
      map['reward_id'] = Variable<String>(rewardId.value);
    }
    if (rewardName.present) {
      map['reward_name'] = Variable<String>(rewardName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestEventRewardsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('rewardType: $rewardType, ')
          ..write('rewardId: $rewardId, ')
          ..write('rewardName: $rewardName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }
}

class $ItemCraftedEventDetailsTable extends ItemCraftedEventDetails
    with TableInfo<$ItemCraftedEventDetailsTable, ItemCraftedEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemCraftedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    gameEventId,
    itemId,
    itemName,
    quantity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_crafted_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemCraftedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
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
  ItemCraftedEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemCraftedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $ItemCraftedEventDetailsTable createAlias(String alias) {
    return $ItemCraftedEventDetailsTable(attachedDatabase, alias);
  }
}

class ItemCraftedEventDetail extends DataClass
    implements Insertable<ItemCraftedEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  const ItemCraftedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  ItemCraftedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return ItemCraftedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
    );
  }

  factory ItemCraftedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemCraftedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  ItemCraftedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
  }) => ItemCraftedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
  );
  ItemCraftedEventDetail copyWithCompanion(
    ItemCraftedEventDetailsCompanion data,
  ) {
    return ItemCraftedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemCraftedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gameEventId, itemId, itemName, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemCraftedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity);
}

class ItemCraftedEventDetailsCompanion
    extends UpdateCompanion<ItemCraftedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  const ItemCraftedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
  });
  ItemCraftedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity);
  static Insertable<ItemCraftedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
    });
  }

  ItemCraftedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
  }) {
    return ItemCraftedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemCraftedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }
}

class $ItemCookedEventDetailsTable extends ItemCookedEventDetails
    with TableInfo<$ItemCookedEventDetailsTable, ItemCookedEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemCookedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    gameEventId,
    itemId,
    itemName,
    quantity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_cooked_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemCookedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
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
  ItemCookedEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemCookedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $ItemCookedEventDetailsTable createAlias(String alias) {
    return $ItemCookedEventDetailsTable(attachedDatabase, alias);
  }
}

class ItemCookedEventDetail extends DataClass
    implements Insertable<ItemCookedEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  const ItemCookedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  ItemCookedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return ItemCookedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
    );
  }

  factory ItemCookedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemCookedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  ItemCookedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
  }) => ItemCookedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
  );
  ItemCookedEventDetail copyWithCompanion(
    ItemCookedEventDetailsCompanion data,
  ) {
    return ItemCookedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemCookedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gameEventId, itemId, itemName, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemCookedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity);
}

class ItemCookedEventDetailsCompanion
    extends UpdateCompanion<ItemCookedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  const ItemCookedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
  });
  ItemCookedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity);
  static Insertable<ItemCookedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
    });
  }

  ItemCookedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
  }) {
    return ItemCookedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemCookedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }
}

class $MonsterDefeatedEventDetailsTable extends MonsterDefeatedEventDetails
    with
        TableInfo<
          $MonsterDefeatedEventDetailsTable,
          MonsterDefeatedEventDetail
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonsterDefeatedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monsterIdMeta = const VerificationMeta(
    'monsterId',
  );
  @override
  late final GeneratedColumn<String> monsterId = GeneratedColumn<String>(
    'monster_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monsterNameMeta = const VerificationMeta(
    'monsterName',
  );
  @override
  late final GeneratedColumn<String> monsterName = GeneratedColumn<String>(
    'monster_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _floorLevelMeta = const VerificationMeta(
    'floorLevel',
  );
  @override
  late final GeneratedColumn<int> floorLevel = GeneratedColumn<int>(
    'floor_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weaponMeta = const VerificationMeta('weapon');
  @override
  late final GeneratedColumn<String> weapon = GeneratedColumn<String>(
    'weapon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weaponIdMeta = const VerificationMeta(
    'weaponId',
  );
  @override
  late final GeneratedColumn<String> weaponId = GeneratedColumn<String>(
    'weapon_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weaponLevelMeta = const VerificationMeta(
    'weaponLevel',
  );
  @override
  late final GeneratedColumn<int> weaponLevel = GeneratedColumn<int>(
    'weapon_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    monsterId,
    monsterName,
    floorLevel,
    weapon,
    weaponId,
    weaponLevel,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monster_defeated_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonsterDefeatedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('monster_id')) {
      context.handle(
        _monsterIdMeta,
        monsterId.isAcceptableOrUnknown(data['monster_id']!, _monsterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_monsterIdMeta);
    }
    if (data.containsKey('monster_name')) {
      context.handle(
        _monsterNameMeta,
        monsterName.isAcceptableOrUnknown(
          data['monster_name']!,
          _monsterNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monsterNameMeta);
    }
    if (data.containsKey('floor_level')) {
      context.handle(
        _floorLevelMeta,
        floorLevel.isAcceptableOrUnknown(data['floor_level']!, _floorLevelMeta),
      );
    }
    if (data.containsKey('weapon')) {
      context.handle(
        _weaponMeta,
        weapon.isAcceptableOrUnknown(data['weapon']!, _weaponMeta),
      );
    }
    if (data.containsKey('weapon_id')) {
      context.handle(
        _weaponIdMeta,
        weaponId.isAcceptableOrUnknown(data['weapon_id']!, _weaponIdMeta),
      );
    }
    if (data.containsKey('weapon_level')) {
      context.handle(
        _weaponLevelMeta,
        weaponLevel.isAcceptableOrUnknown(
          data['weapon_level']!,
          _weaponLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weaponLevelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MonsterDefeatedEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonsterDefeatedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      monsterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}monster_id'],
      )!,
      monsterName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}monster_name'],
      )!,
      floorLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}floor_level'],
      ),
      weapon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weapon'],
      ),
      weaponId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weapon_id'],
      ),
      weaponLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weapon_level'],
      )!,
    );
  }

  @override
  $MonsterDefeatedEventDetailsTable createAlias(String alias) {
    return $MonsterDefeatedEventDetailsTable(attachedDatabase, alias);
  }
}

class MonsterDefeatedEventDetail extends DataClass
    implements Insertable<MonsterDefeatedEventDetail> {
  final int id;
  final int gameEventId;
  final String monsterId;
  final String monsterName;
  final int? floorLevel;
  final String? weapon;
  final String? weaponId;
  final int weaponLevel;
  const MonsterDefeatedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.monsterId,
    required this.monsterName,
    this.floorLevel,
    this.weapon,
    this.weaponId,
    required this.weaponLevel,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['monster_id'] = Variable<String>(monsterId);
    map['monster_name'] = Variable<String>(monsterName);
    if (!nullToAbsent || floorLevel != null) {
      map['floor_level'] = Variable<int>(floorLevel);
    }
    if (!nullToAbsent || weapon != null) {
      map['weapon'] = Variable<String>(weapon);
    }
    if (!nullToAbsent || weaponId != null) {
      map['weapon_id'] = Variable<String>(weaponId);
    }
    map['weapon_level'] = Variable<int>(weaponLevel);
    return map;
  }

  MonsterDefeatedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return MonsterDefeatedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      monsterId: Value(monsterId),
      monsterName: Value(monsterName),
      floorLevel: floorLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(floorLevel),
      weapon: weapon == null && nullToAbsent
          ? const Value.absent()
          : Value(weapon),
      weaponId: weaponId == null && nullToAbsent
          ? const Value.absent()
          : Value(weaponId),
      weaponLevel: Value(weaponLevel),
    );
  }

  factory MonsterDefeatedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonsterDefeatedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      monsterId: serializer.fromJson<String>(json['monsterId']),
      monsterName: serializer.fromJson<String>(json['monsterName']),
      floorLevel: serializer.fromJson<int?>(json['floorLevel']),
      weapon: serializer.fromJson<String?>(json['weapon']),
      weaponId: serializer.fromJson<String?>(json['weaponId']),
      weaponLevel: serializer.fromJson<int>(json['weaponLevel']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'monsterId': serializer.toJson<String>(monsterId),
      'monsterName': serializer.toJson<String>(monsterName),
      'floorLevel': serializer.toJson<int?>(floorLevel),
      'weapon': serializer.toJson<String?>(weapon),
      'weaponId': serializer.toJson<String?>(weaponId),
      'weaponLevel': serializer.toJson<int>(weaponLevel),
    };
  }

  MonsterDefeatedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? monsterId,
    String? monsterName,
    Value<int?> floorLevel = const Value.absent(),
    Value<String?> weapon = const Value.absent(),
    Value<String?> weaponId = const Value.absent(),
    int? weaponLevel,
  }) => MonsterDefeatedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    monsterId: monsterId ?? this.monsterId,
    monsterName: monsterName ?? this.monsterName,
    floorLevel: floorLevel.present ? floorLevel.value : this.floorLevel,
    weapon: weapon.present ? weapon.value : this.weapon,
    weaponId: weaponId.present ? weaponId.value : this.weaponId,
    weaponLevel: weaponLevel ?? this.weaponLevel,
  );
  MonsterDefeatedEventDetail copyWithCompanion(
    MonsterDefeatedEventDetailsCompanion data,
  ) {
    return MonsterDefeatedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      monsterId: data.monsterId.present ? data.monsterId.value : this.monsterId,
      monsterName: data.monsterName.present
          ? data.monsterName.value
          : this.monsterName,
      floorLevel: data.floorLevel.present
          ? data.floorLevel.value
          : this.floorLevel,
      weapon: data.weapon.present ? data.weapon.value : this.weapon,
      weaponId: data.weaponId.present ? data.weaponId.value : this.weaponId,
      weaponLevel: data.weaponLevel.present
          ? data.weaponLevel.value
          : this.weaponLevel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonsterDefeatedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('monsterId: $monsterId, ')
          ..write('monsterName: $monsterName, ')
          ..write('floorLevel: $floorLevel, ')
          ..write('weapon: $weapon, ')
          ..write('weaponId: $weaponId, ')
          ..write('weaponLevel: $weaponLevel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    monsterId,
    monsterName,
    floorLevel,
    weapon,
    weaponId,
    weaponLevel,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonsterDefeatedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.monsterId == this.monsterId &&
          other.monsterName == this.monsterName &&
          other.floorLevel == this.floorLevel &&
          other.weapon == this.weapon &&
          other.weaponId == this.weaponId &&
          other.weaponLevel == this.weaponLevel);
}

class MonsterDefeatedEventDetailsCompanion
    extends UpdateCompanion<MonsterDefeatedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> monsterId;
  final Value<String> monsterName;
  final Value<int?> floorLevel;
  final Value<String?> weapon;
  final Value<String?> weaponId;
  final Value<int> weaponLevel;
  const MonsterDefeatedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.monsterId = const Value.absent(),
    this.monsterName = const Value.absent(),
    this.floorLevel = const Value.absent(),
    this.weapon = const Value.absent(),
    this.weaponId = const Value.absent(),
    this.weaponLevel = const Value.absent(),
  });
  MonsterDefeatedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String monsterId,
    required String monsterName,
    this.floorLevel = const Value.absent(),
    this.weapon = const Value.absent(),
    this.weaponId = const Value.absent(),
    required int weaponLevel,
  }) : gameEventId = Value(gameEventId),
       monsterId = Value(monsterId),
       monsterName = Value(monsterName),
       weaponLevel = Value(weaponLevel);
  static Insertable<MonsterDefeatedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? monsterId,
    Expression<String>? monsterName,
    Expression<int>? floorLevel,
    Expression<String>? weapon,
    Expression<String>? weaponId,
    Expression<int>? weaponLevel,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (monsterId != null) 'monster_id': monsterId,
      if (monsterName != null) 'monster_name': monsterName,
      if (floorLevel != null) 'floor_level': floorLevel,
      if (weapon != null) 'weapon': weapon,
      if (weaponId != null) 'weapon_id': weaponId,
      if (weaponLevel != null) 'weapon_level': weaponLevel,
    });
  }

  MonsterDefeatedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? monsterId,
    Value<String>? monsterName,
    Value<int?>? floorLevel,
    Value<String?>? weapon,
    Value<String?>? weaponId,
    Value<int>? weaponLevel,
  }) {
    return MonsterDefeatedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      monsterId: monsterId ?? this.monsterId,
      monsterName: monsterName ?? this.monsterName,
      floorLevel: floorLevel ?? this.floorLevel,
      weapon: weapon ?? this.weapon,
      weaponId: weaponId ?? this.weaponId,
      weaponLevel: weaponLevel ?? this.weaponLevel,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (monsterId.present) {
      map['monster_id'] = Variable<String>(monsterId.value);
    }
    if (monsterName.present) {
      map['monster_name'] = Variable<String>(monsterName.value);
    }
    if (floorLevel.present) {
      map['floor_level'] = Variable<int>(floorLevel.value);
    }
    if (weapon.present) {
      map['weapon'] = Variable<String>(weapon.value);
    }
    if (weaponId.present) {
      map['weapon_id'] = Variable<String>(weaponId.value);
    }
    if (weaponLevel.present) {
      map['weapon_level'] = Variable<int>(weaponLevel.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonsterDefeatedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('monsterId: $monsterId, ')
          ..write('monsterName: $monsterName, ')
          ..write('floorLevel: $floorLevel, ')
          ..write('weapon: $weapon, ')
          ..write('weaponId: $weaponId, ')
          ..write('weaponLevel: $weaponLevel')
          ..write(')'))
        .toString();
  }
}

class $MonsterDefeatedEventDropsTable extends MonsterDefeatedEventDrops
    with TableInfo<$MonsterDefeatedEventDropsTable, MonsterDefeatedEventDrop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonsterDefeatedEventDropsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monster_defeated_event_drops';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonsterDefeatedEventDrop> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MonsterDefeatedEventDrop map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonsterDefeatedEventDrop(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $MonsterDefeatedEventDropsTable createAlias(String alias) {
    return $MonsterDefeatedEventDropsTable(attachedDatabase, alias);
  }
}

class MonsterDefeatedEventDrop extends DataClass
    implements Insertable<MonsterDefeatedEventDrop> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  const MonsterDefeatedEventDrop({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  MonsterDefeatedEventDropsCompanion toCompanion(bool nullToAbsent) {
    return MonsterDefeatedEventDropsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory MonsterDefeatedEventDrop.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonsterDefeatedEventDrop(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  MonsterDefeatedEventDrop copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
  }) => MonsterDefeatedEventDrop(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  MonsterDefeatedEventDrop copyWithCompanion(
    MonsterDefeatedEventDropsCompanion data,
  ) {
    return MonsterDefeatedEventDrop(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonsterDefeatedEventDrop(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, quantity, quality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonsterDefeatedEventDrop &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class MonsterDefeatedEventDropsCompanion
    extends UpdateCompanion<MonsterDefeatedEventDrop> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  const MonsterDefeatedEventDropsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  MonsterDefeatedEventDropsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<MonsterDefeatedEventDrop> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  MonsterDefeatedEventDropsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return MonsterDefeatedEventDropsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonsterDefeatedEventDropsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $PlayerFaintedEventDetailsTable extends PlayerFaintedEventDetails
    with TableInfo<$PlayerFaintedEventDetailsTable, PlayerFaintedEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlayerFaintedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _floorLevelMeta = const VerificationMeta(
    'floorLevel',
  );
  @override
  late final GeneratedColumn<int> floorLevel = GeneratedColumn<int>(
    'floor_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monsterIdMeta = const VerificationMeta(
    'monsterId',
  );
  @override
  late final GeneratedColumn<String> monsterId = GeneratedColumn<String>(
    'monster_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monsterNameMeta = const VerificationMeta(
    'monsterName',
  );
  @override
  late final GeneratedColumn<String> monsterName = GeneratedColumn<String>(
    'monster_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _staminaMeta = const VerificationMeta(
    'stamina',
  );
  @override
  late final GeneratedColumn<double> stamina = GeneratedColumn<double>(
    'stamina',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _healthMeta = const VerificationMeta('health');
  @override
  late final GeneratedColumn<int> health = GeneratedColumn<int>(
    'health',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    floorLevel,
    monsterId,
    monsterName,
    stamina,
    health,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'player_fainted_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlayerFaintedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('floor_level')) {
      context.handle(
        _floorLevelMeta,
        floorLevel.isAcceptableOrUnknown(data['floor_level']!, _floorLevelMeta),
      );
    }
    if (data.containsKey('monster_id')) {
      context.handle(
        _monsterIdMeta,
        monsterId.isAcceptableOrUnknown(data['monster_id']!, _monsterIdMeta),
      );
    }
    if (data.containsKey('monster_name')) {
      context.handle(
        _monsterNameMeta,
        monsterName.isAcceptableOrUnknown(
          data['monster_name']!,
          _monsterNameMeta,
        ),
      );
    }
    if (data.containsKey('stamina')) {
      context.handle(
        _staminaMeta,
        stamina.isAcceptableOrUnknown(data['stamina']!, _staminaMeta),
      );
    } else if (isInserting) {
      context.missing(_staminaMeta);
    }
    if (data.containsKey('health')) {
      context.handle(
        _healthMeta,
        health.isAcceptableOrUnknown(data['health']!, _healthMeta),
      );
    } else if (isInserting) {
      context.missing(_healthMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlayerFaintedEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlayerFaintedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      floorLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}floor_level'],
      ),
      monsterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}monster_id'],
      ),
      monsterName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}monster_name'],
      ),
      stamina: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stamina'],
      )!,
      health: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}health'],
      )!,
    );
  }

  @override
  $PlayerFaintedEventDetailsTable createAlias(String alias) {
    return $PlayerFaintedEventDetailsTable(attachedDatabase, alias);
  }
}

class PlayerFaintedEventDetail extends DataClass
    implements Insertable<PlayerFaintedEventDetail> {
  final int id;
  final int gameEventId;
  final int? floorLevel;
  final String? monsterId;
  final String? monsterName;
  final double stamina;
  final int health;
  const PlayerFaintedEventDetail({
    required this.id,
    required this.gameEventId,
    this.floorLevel,
    this.monsterId,
    this.monsterName,
    required this.stamina,
    required this.health,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    if (!nullToAbsent || floorLevel != null) {
      map['floor_level'] = Variable<int>(floorLevel);
    }
    if (!nullToAbsent || monsterId != null) {
      map['monster_id'] = Variable<String>(monsterId);
    }
    if (!nullToAbsent || monsterName != null) {
      map['monster_name'] = Variable<String>(monsterName);
    }
    map['stamina'] = Variable<double>(stamina);
    map['health'] = Variable<int>(health);
    return map;
  }

  PlayerFaintedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return PlayerFaintedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      floorLevel: floorLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(floorLevel),
      monsterId: monsterId == null && nullToAbsent
          ? const Value.absent()
          : Value(monsterId),
      monsterName: monsterName == null && nullToAbsent
          ? const Value.absent()
          : Value(monsterName),
      stamina: Value(stamina),
      health: Value(health),
    );
  }

  factory PlayerFaintedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlayerFaintedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      floorLevel: serializer.fromJson<int?>(json['floorLevel']),
      monsterId: serializer.fromJson<String?>(json['monsterId']),
      monsterName: serializer.fromJson<String?>(json['monsterName']),
      stamina: serializer.fromJson<double>(json['stamina']),
      health: serializer.fromJson<int>(json['health']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'floorLevel': serializer.toJson<int?>(floorLevel),
      'monsterId': serializer.toJson<String?>(monsterId),
      'monsterName': serializer.toJson<String?>(monsterName),
      'stamina': serializer.toJson<double>(stamina),
      'health': serializer.toJson<int>(health),
    };
  }

  PlayerFaintedEventDetail copyWith({
    int? id,
    int? gameEventId,
    Value<int?> floorLevel = const Value.absent(),
    Value<String?> monsterId = const Value.absent(),
    Value<String?> monsterName = const Value.absent(),
    double? stamina,
    int? health,
  }) => PlayerFaintedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    floorLevel: floorLevel.present ? floorLevel.value : this.floorLevel,
    monsterId: monsterId.present ? monsterId.value : this.monsterId,
    monsterName: monsterName.present ? monsterName.value : this.monsterName,
    stamina: stamina ?? this.stamina,
    health: health ?? this.health,
  );
  PlayerFaintedEventDetail copyWithCompanion(
    PlayerFaintedEventDetailsCompanion data,
  ) {
    return PlayerFaintedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      floorLevel: data.floorLevel.present
          ? data.floorLevel.value
          : this.floorLevel,
      monsterId: data.monsterId.present ? data.monsterId.value : this.monsterId,
      monsterName: data.monsterName.present
          ? data.monsterName.value
          : this.monsterName,
      stamina: data.stamina.present ? data.stamina.value : this.stamina,
      health: data.health.present ? data.health.value : this.health,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlayerFaintedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('floorLevel: $floorLevel, ')
          ..write('monsterId: $monsterId, ')
          ..write('monsterName: $monsterName, ')
          ..write('stamina: $stamina, ')
          ..write('health: $health')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    floorLevel,
    monsterId,
    monsterName,
    stamina,
    health,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlayerFaintedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.floorLevel == this.floorLevel &&
          other.monsterId == this.monsterId &&
          other.monsterName == this.monsterName &&
          other.stamina == this.stamina &&
          other.health == this.health);
}

class PlayerFaintedEventDetailsCompanion
    extends UpdateCompanion<PlayerFaintedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<int?> floorLevel;
  final Value<String?> monsterId;
  final Value<String?> monsterName;
  final Value<double> stamina;
  final Value<int> health;
  const PlayerFaintedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.floorLevel = const Value.absent(),
    this.monsterId = const Value.absent(),
    this.monsterName = const Value.absent(),
    this.stamina = const Value.absent(),
    this.health = const Value.absent(),
  });
  PlayerFaintedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    this.floorLevel = const Value.absent(),
    this.monsterId = const Value.absent(),
    this.monsterName = const Value.absent(),
    required double stamina,
    required int health,
  }) : gameEventId = Value(gameEventId),
       stamina = Value(stamina),
       health = Value(health);
  static Insertable<PlayerFaintedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<int>? floorLevel,
    Expression<String>? monsterId,
    Expression<String>? monsterName,
    Expression<double>? stamina,
    Expression<int>? health,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (floorLevel != null) 'floor_level': floorLevel,
      if (monsterId != null) 'monster_id': monsterId,
      if (monsterName != null) 'monster_name': monsterName,
      if (stamina != null) 'stamina': stamina,
      if (health != null) 'health': health,
    });
  }

  PlayerFaintedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<int?>? floorLevel,
    Value<String?>? monsterId,
    Value<String?>? monsterName,
    Value<double>? stamina,
    Value<int>? health,
  }) {
    return PlayerFaintedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      floorLevel: floorLevel ?? this.floorLevel,
      monsterId: monsterId ?? this.monsterId,
      monsterName: monsterName ?? this.monsterName,
      stamina: stamina ?? this.stamina,
      health: health ?? this.health,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (floorLevel.present) {
      map['floor_level'] = Variable<int>(floorLevel.value);
    }
    if (monsterId.present) {
      map['monster_id'] = Variable<String>(monsterId.value);
    }
    if (monsterName.present) {
      map['monster_name'] = Variable<String>(monsterName.value);
    }
    if (stamina.present) {
      map['stamina'] = Variable<double>(stamina.value);
    }
    if (health.present) {
      map['health'] = Variable<int>(health.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlayerFaintedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('floorLevel: $floorLevel, ')
          ..write('monsterId: $monsterId, ')
          ..write('monsterName: $monsterName, ')
          ..write('stamina: $stamina, ')
          ..write('health: $health')
          ..write(')'))
        .toString();
  }
}

class $PlayerFaintedEventLostItemsTable extends PlayerFaintedEventLostItems
    with
        TableInfo<
          $PlayerFaintedEventLostItemsTable,
          PlayerFaintedEventLostItem
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlayerFaintedEventLostItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'player_fainted_event_lost_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlayerFaintedEventLostItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlayerFaintedEventLostItem map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlayerFaintedEventLostItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $PlayerFaintedEventLostItemsTable createAlias(String alias) {
    return $PlayerFaintedEventLostItemsTable(attachedDatabase, alias);
  }
}

class PlayerFaintedEventLostItem extends DataClass
    implements Insertable<PlayerFaintedEventLostItem> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  const PlayerFaintedEventLostItem({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  PlayerFaintedEventLostItemsCompanion toCompanion(bool nullToAbsent) {
    return PlayerFaintedEventLostItemsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory PlayerFaintedEventLostItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlayerFaintedEventLostItem(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  PlayerFaintedEventLostItem copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
  }) => PlayerFaintedEventLostItem(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  PlayerFaintedEventLostItem copyWithCompanion(
    PlayerFaintedEventLostItemsCompanion data,
  ) {
    return PlayerFaintedEventLostItem(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlayerFaintedEventLostItem(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, itemId, itemName, quantity, quality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlayerFaintedEventLostItem &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class PlayerFaintedEventLostItemsCompanion
    extends UpdateCompanion<PlayerFaintedEventLostItem> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  const PlayerFaintedEventLostItemsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  PlayerFaintedEventLostItemsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<PlayerFaintedEventLostItem> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  PlayerFaintedEventLostItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return PlayerFaintedEventLostItemsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlayerFaintedEventLostItemsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $MilestoneEventDetailsTable extends MilestoneEventDetails
    with TableInfo<$MilestoneEventDetailsTable, MilestoneEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MilestoneEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bundleIdMeta = const VerificationMeta(
    'bundleId',
  );
  @override
  late final GeneratedColumn<int> bundleId = GeneratedColumn<int>(
    'bundle_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bundleNameMeta = const VerificationMeta(
    'bundleName',
  );
  @override
  late final GeneratedColumn<String> bundleName = GeneratedColumn<String>(
    'bundle_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _areaIdMeta = const VerificationMeta('areaId');
  @override
  late final GeneratedColumn<int> areaId = GeneratedColumn<int>(
    'area_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _areaNameMeta = const VerificationMeta(
    'areaName',
  );
  @override
  late final GeneratedColumn<String> areaName = GeneratedColumn<String>(
    'area_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _projectNameMeta = const VerificationMeta(
    'projectName',
  );
  @override
  late final GeneratedColumn<String> projectName = GeneratedColumn<String>(
    'project_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    bundleId,
    bundleName,
    areaId,
    areaName,
    projectId,
    projectName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'milestone_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<MilestoneEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('bundle_id')) {
      context.handle(
        _bundleIdMeta,
        bundleId.isAcceptableOrUnknown(data['bundle_id']!, _bundleIdMeta),
      );
    }
    if (data.containsKey('bundle_name')) {
      context.handle(
        _bundleNameMeta,
        bundleName.isAcceptableOrUnknown(data['bundle_name']!, _bundleNameMeta),
      );
    }
    if (data.containsKey('area_id')) {
      context.handle(
        _areaIdMeta,
        areaId.isAcceptableOrUnknown(data['area_id']!, _areaIdMeta),
      );
    }
    if (data.containsKey('area_name')) {
      context.handle(
        _areaNameMeta,
        areaName.isAcceptableOrUnknown(data['area_name']!, _areaNameMeta),
      );
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    }
    if (data.containsKey('project_name')) {
      context.handle(
        _projectNameMeta,
        projectName.isAcceptableOrUnknown(
          data['project_name']!,
          _projectNameMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MilestoneEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MilestoneEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      bundleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bundle_id'],
      ),
      bundleName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bundle_name'],
      ),
      areaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}area_id'],
      ),
      areaName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}area_name'],
      ),
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      ),
      projectName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_name'],
      ),
    );
  }

  @override
  $MilestoneEventDetailsTable createAlias(String alias) {
    return $MilestoneEventDetailsTable(attachedDatabase, alias);
  }
}

class MilestoneEventDetail extends DataClass
    implements Insertable<MilestoneEventDetail> {
  final int id;
  final int gameEventId;
  final int? bundleId;
  final String? bundleName;
  final int? areaId;
  final String? areaName;
  final String? projectId;
  final String? projectName;
  const MilestoneEventDetail({
    required this.id,
    required this.gameEventId,
    this.bundleId,
    this.bundleName,
    this.areaId,
    this.areaName,
    this.projectId,
    this.projectName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    if (!nullToAbsent || bundleId != null) {
      map['bundle_id'] = Variable<int>(bundleId);
    }
    if (!nullToAbsent || bundleName != null) {
      map['bundle_name'] = Variable<String>(bundleName);
    }
    if (!nullToAbsent || areaId != null) {
      map['area_id'] = Variable<int>(areaId);
    }
    if (!nullToAbsent || areaName != null) {
      map['area_name'] = Variable<String>(areaName);
    }
    if (!nullToAbsent || projectId != null) {
      map['project_id'] = Variable<String>(projectId);
    }
    if (!nullToAbsent || projectName != null) {
      map['project_name'] = Variable<String>(projectName);
    }
    return map;
  }

  MilestoneEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return MilestoneEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      bundleId: bundleId == null && nullToAbsent
          ? const Value.absent()
          : Value(bundleId),
      bundleName: bundleName == null && nullToAbsent
          ? const Value.absent()
          : Value(bundleName),
      areaId: areaId == null && nullToAbsent
          ? const Value.absent()
          : Value(areaId),
      areaName: areaName == null && nullToAbsent
          ? const Value.absent()
          : Value(areaName),
      projectId: projectId == null && nullToAbsent
          ? const Value.absent()
          : Value(projectId),
      projectName: projectName == null && nullToAbsent
          ? const Value.absent()
          : Value(projectName),
    );
  }

  factory MilestoneEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MilestoneEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      bundleId: serializer.fromJson<int?>(json['bundleId']),
      bundleName: serializer.fromJson<String?>(json['bundleName']),
      areaId: serializer.fromJson<int?>(json['areaId']),
      areaName: serializer.fromJson<String?>(json['areaName']),
      projectId: serializer.fromJson<String?>(json['projectId']),
      projectName: serializer.fromJson<String?>(json['projectName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'bundleId': serializer.toJson<int?>(bundleId),
      'bundleName': serializer.toJson<String?>(bundleName),
      'areaId': serializer.toJson<int?>(areaId),
      'areaName': serializer.toJson<String?>(areaName),
      'projectId': serializer.toJson<String?>(projectId),
      'projectName': serializer.toJson<String?>(projectName),
    };
  }

  MilestoneEventDetail copyWith({
    int? id,
    int? gameEventId,
    Value<int?> bundleId = const Value.absent(),
    Value<String?> bundleName = const Value.absent(),
    Value<int?> areaId = const Value.absent(),
    Value<String?> areaName = const Value.absent(),
    Value<String?> projectId = const Value.absent(),
    Value<String?> projectName = const Value.absent(),
  }) => MilestoneEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    bundleId: bundleId.present ? bundleId.value : this.bundleId,
    bundleName: bundleName.present ? bundleName.value : this.bundleName,
    areaId: areaId.present ? areaId.value : this.areaId,
    areaName: areaName.present ? areaName.value : this.areaName,
    projectId: projectId.present ? projectId.value : this.projectId,
    projectName: projectName.present ? projectName.value : this.projectName,
  );
  MilestoneEventDetail copyWithCompanion(MilestoneEventDetailsCompanion data) {
    return MilestoneEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      bundleId: data.bundleId.present ? data.bundleId.value : this.bundleId,
      bundleName: data.bundleName.present
          ? data.bundleName.value
          : this.bundleName,
      areaId: data.areaId.present ? data.areaId.value : this.areaId,
      areaName: data.areaName.present ? data.areaName.value : this.areaName,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      projectName: data.projectName.present
          ? data.projectName.value
          : this.projectName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MilestoneEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('bundleId: $bundleId, ')
          ..write('bundleName: $bundleName, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('projectId: $projectId, ')
          ..write('projectName: $projectName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    bundleId,
    bundleName,
    areaId,
    areaName,
    projectId,
    projectName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MilestoneEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.bundleId == this.bundleId &&
          other.bundleName == this.bundleName &&
          other.areaId == this.areaId &&
          other.areaName == this.areaName &&
          other.projectId == this.projectId &&
          other.projectName == this.projectName);
}

class MilestoneEventDetailsCompanion
    extends UpdateCompanion<MilestoneEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<int?> bundleId;
  final Value<String?> bundleName;
  final Value<int?> areaId;
  final Value<String?> areaName;
  final Value<String?> projectId;
  final Value<String?> projectName;
  const MilestoneEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.bundleId = const Value.absent(),
    this.bundleName = const Value.absent(),
    this.areaId = const Value.absent(),
    this.areaName = const Value.absent(),
    this.projectId = const Value.absent(),
    this.projectName = const Value.absent(),
  });
  MilestoneEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    this.bundleId = const Value.absent(),
    this.bundleName = const Value.absent(),
    this.areaId = const Value.absent(),
    this.areaName = const Value.absent(),
    this.projectId = const Value.absent(),
    this.projectName = const Value.absent(),
  }) : gameEventId = Value(gameEventId);
  static Insertable<MilestoneEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<int>? bundleId,
    Expression<String>? bundleName,
    Expression<int>? areaId,
    Expression<String>? areaName,
    Expression<String>? projectId,
    Expression<String>? projectName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (bundleId != null) 'bundle_id': bundleId,
      if (bundleName != null) 'bundle_name': bundleName,
      if (areaId != null) 'area_id': areaId,
      if (areaName != null) 'area_name': areaName,
      if (projectId != null) 'project_id': projectId,
      if (projectName != null) 'project_name': projectName,
    });
  }

  MilestoneEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<int?>? bundleId,
    Value<String?>? bundleName,
    Value<int?>? areaId,
    Value<String?>? areaName,
    Value<String?>? projectId,
    Value<String?>? projectName,
  }) {
    return MilestoneEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      bundleId: bundleId ?? this.bundleId,
      bundleName: bundleName ?? this.bundleName,
      areaId: areaId ?? this.areaId,
      areaName: areaName ?? this.areaName,
      projectId: projectId ?? this.projectId,
      projectName: projectName ?? this.projectName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (bundleId.present) {
      map['bundle_id'] = Variable<int>(bundleId.value);
    }
    if (bundleName.present) {
      map['bundle_name'] = Variable<String>(bundleName.value);
    }
    if (areaId.present) {
      map['area_id'] = Variable<int>(areaId.value);
    }
    if (areaName.present) {
      map['area_name'] = Variable<String>(areaName.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (projectName.present) {
      map['project_name'] = Variable<String>(projectName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MilestoneEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('bundleId: $bundleId, ')
          ..write('bundleName: $bundleName, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('projectId: $projectId, ')
          ..write('projectName: $projectName')
          ..write(')'))
        .toString();
  }
}

class $MilestoneEventRewardsTable extends MilestoneEventRewards
    with TableInfo<$MilestoneEventRewardsTable, MilestoneEventReward> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MilestoneEventRewardsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rewardTypeMeta = const VerificationMeta(
    'rewardType',
  );
  @override
  late final GeneratedColumn<String> rewardType = GeneratedColumn<String>(
    'reward_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rewardIdMeta = const VerificationMeta(
    'rewardId',
  );
  @override
  late final GeneratedColumn<String> rewardId = GeneratedColumn<String>(
    'reward_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rewardNameMeta = const VerificationMeta(
    'rewardName',
  );
  @override
  late final GeneratedColumn<String> rewardName = GeneratedColumn<String>(
    'reward_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    rewardType,
    rewardId,
    rewardName,
    quantity,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'milestone_event_rewards';
  @override
  VerificationContext validateIntegrity(
    Insertable<MilestoneEventReward> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('reward_type')) {
      context.handle(
        _rewardTypeMeta,
        rewardType.isAcceptableOrUnknown(data['reward_type']!, _rewardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_rewardTypeMeta);
    }
    if (data.containsKey('reward_id')) {
      context.handle(
        _rewardIdMeta,
        rewardId.isAcceptableOrUnknown(data['reward_id']!, _rewardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rewardIdMeta);
    }
    if (data.containsKey('reward_name')) {
      context.handle(
        _rewardNameMeta,
        rewardName.isAcceptableOrUnknown(data['reward_name']!, _rewardNameMeta),
      );
    } else if (isInserting) {
      context.missing(_rewardNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MilestoneEventReward map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MilestoneEventReward(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      rewardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_type'],
      )!,
      rewardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_id'],
      )!,
      rewardName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $MilestoneEventRewardsTable createAlias(String alias) {
    return $MilestoneEventRewardsTable(attachedDatabase, alias);
  }
}

class MilestoneEventReward extends DataClass
    implements Insertable<MilestoneEventReward> {
  final int id;
  final int gameEventId;
  final String rewardType;
  final String rewardId;
  final String rewardName;
  final int quantity;
  final int quality;
  const MilestoneEventReward({
    required this.id,
    required this.gameEventId,
    required this.rewardType,
    required this.rewardId,
    required this.rewardName,
    required this.quantity,
    required this.quality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['reward_type'] = Variable<String>(rewardType);
    map['reward_id'] = Variable<String>(rewardId);
    map['reward_name'] = Variable<String>(rewardName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    return map;
  }

  MilestoneEventRewardsCompanion toCompanion(bool nullToAbsent) {
    return MilestoneEventRewardsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      rewardType: Value(rewardType),
      rewardId: Value(rewardId),
      rewardName: Value(rewardName),
      quantity: Value(quantity),
      quality: Value(quality),
    );
  }

  factory MilestoneEventReward.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MilestoneEventReward(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      rewardType: serializer.fromJson<String>(json['rewardType']),
      rewardId: serializer.fromJson<String>(json['rewardId']),
      rewardName: serializer.fromJson<String>(json['rewardName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'rewardType': serializer.toJson<String>(rewardType),
      'rewardId': serializer.toJson<String>(rewardId),
      'rewardName': serializer.toJson<String>(rewardName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
    };
  }

  MilestoneEventReward copyWith({
    int? id,
    int? gameEventId,
    String? rewardType,
    String? rewardId,
    String? rewardName,
    int? quantity,
    int? quality,
  }) => MilestoneEventReward(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    rewardType: rewardType ?? this.rewardType,
    rewardId: rewardId ?? this.rewardId,
    rewardName: rewardName ?? this.rewardName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
  );
  MilestoneEventReward copyWithCompanion(MilestoneEventRewardsCompanion data) {
    return MilestoneEventReward(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      rewardType: data.rewardType.present
          ? data.rewardType.value
          : this.rewardType,
      rewardId: data.rewardId.present ? data.rewardId.value : this.rewardId,
      rewardName: data.rewardName.present
          ? data.rewardName.value
          : this.rewardName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MilestoneEventReward(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('rewardType: $rewardType, ')
          ..write('rewardId: $rewardId, ')
          ..write('rewardName: $rewardName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    rewardType,
    rewardId,
    rewardName,
    quantity,
    quality,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MilestoneEventReward &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.rewardType == this.rewardType &&
          other.rewardId == this.rewardId &&
          other.rewardName == this.rewardName &&
          other.quantity == this.quantity &&
          other.quality == this.quality);
}

class MilestoneEventRewardsCompanion
    extends UpdateCompanion<MilestoneEventReward> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> rewardType;
  final Value<String> rewardId;
  final Value<String> rewardName;
  final Value<int> quantity;
  final Value<int> quality;
  const MilestoneEventRewardsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.rewardType = const Value.absent(),
    this.rewardId = const Value.absent(),
    this.rewardName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
  });
  MilestoneEventRewardsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String rewardType,
    required String rewardId,
    required String rewardName,
    required int quantity,
    required int quality,
  }) : gameEventId = Value(gameEventId),
       rewardType = Value(rewardType),
       rewardId = Value(rewardId),
       rewardName = Value(rewardName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<MilestoneEventReward> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? rewardType,
    Expression<String>? rewardId,
    Expression<String>? rewardName,
    Expression<int>? quantity,
    Expression<int>? quality,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (rewardType != null) 'reward_type': rewardType,
      if (rewardId != null) 'reward_id': rewardId,
      if (rewardName != null) 'reward_name': rewardName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
    });
  }

  MilestoneEventRewardsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? rewardType,
    Value<String>? rewardId,
    Value<String>? rewardName,
    Value<int>? quantity,
    Value<int>? quality,
  }) {
    return MilestoneEventRewardsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      rewardType: rewardType ?? this.rewardType,
      rewardId: rewardId ?? this.rewardId,
      rewardName: rewardName ?? this.rewardName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (rewardType.present) {
      map['reward_type'] = Variable<String>(rewardType.value);
    }
    if (rewardId.present) {
      map['reward_id'] = Variable<String>(rewardId.value);
    }
    if (rewardName.present) {
      map['reward_name'] = Variable<String>(rewardName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MilestoneEventRewardsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('rewardType: $rewardType, ')
          ..write('rewardId: $rewardId, ')
          ..write('rewardName: $rewardName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality')
          ..write(')'))
        .toString();
  }
}

class $ArtisanGoodsHarvestEventDetailsTable
    extends ArtisanGoodsHarvestEventDetails
    with
        TableInfo<
          $ArtisanGoodsHarvestEventDetailsTable,
          ArtisanGoodsHarvestEventDetail
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArtisanGoodsHarvestEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _machineIdMeta = const VerificationMeta(
    'machineId',
  );
  @override
  late final GeneratedColumn<String> machineId = GeneratedColumn<String>(
    'machine_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _machineNameMeta = const VerificationMeta(
    'machineName',
  );
  @override
  late final GeneratedColumn<String> machineName = GeneratedColumn<String>(
    'machine_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    machineId,
    machineName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'artisan_goods_harvest_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<ArtisanGoodsHarvestEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('machine_id')) {
      context.handle(
        _machineIdMeta,
        machineId.isAcceptableOrUnknown(data['machine_id']!, _machineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_machineIdMeta);
    }
    if (data.containsKey('machine_name')) {
      context.handle(
        _machineNameMeta,
        machineName.isAcceptableOrUnknown(
          data['machine_name']!,
          _machineNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_machineNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ArtisanGoodsHarvestEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ArtisanGoodsHarvestEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      machineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}machine_id'],
      )!,
      machineName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}machine_name'],
      )!,
    );
  }

  @override
  $ArtisanGoodsHarvestEventDetailsTable createAlias(String alias) {
    return $ArtisanGoodsHarvestEventDetailsTable(attachedDatabase, alias);
  }
}

class ArtisanGoodsHarvestEventDetail extends DataClass
    implements Insertable<ArtisanGoodsHarvestEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  final String machineId;
  final String machineName;
  const ArtisanGoodsHarvestEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
    required this.machineId,
    required this.machineName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    map['machine_id'] = Variable<String>(machineId);
    map['machine_name'] = Variable<String>(machineName);
    return map;
  }

  ArtisanGoodsHarvestEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return ArtisanGoodsHarvestEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
      machineId: Value(machineId),
      machineName: Value(machineName),
    );
  }

  factory ArtisanGoodsHarvestEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ArtisanGoodsHarvestEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
      machineId: serializer.fromJson<String>(json['machineId']),
      machineName: serializer.fromJson<String>(json['machineName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
      'machineId': serializer.toJson<String>(machineId),
      'machineName': serializer.toJson<String>(machineName),
    };
  }

  ArtisanGoodsHarvestEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
    String? machineId,
    String? machineName,
  }) => ArtisanGoodsHarvestEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
    machineId: machineId ?? this.machineId,
    machineName: machineName ?? this.machineName,
  );
  ArtisanGoodsHarvestEventDetail copyWithCompanion(
    ArtisanGoodsHarvestEventDetailsCompanion data,
  ) {
    return ArtisanGoodsHarvestEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
      machineId: data.machineId.present ? data.machineId.value : this.machineId,
      machineName: data.machineName.present
          ? data.machineName.value
          : this.machineName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ArtisanGoodsHarvestEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('machineId: $machineId, ')
          ..write('machineName: $machineName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    machineId,
    machineName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ArtisanGoodsHarvestEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality &&
          other.machineId == this.machineId &&
          other.machineName == this.machineName);
}

class ArtisanGoodsHarvestEventDetailsCompanion
    extends UpdateCompanion<ArtisanGoodsHarvestEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  final Value<String> machineId;
  final Value<String> machineName;
  const ArtisanGoodsHarvestEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
    this.machineId = const Value.absent(),
    this.machineName = const Value.absent(),
  });
  ArtisanGoodsHarvestEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
    required String machineId,
    required String machineName,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality),
       machineId = Value(machineId),
       machineName = Value(machineName);
  static Insertable<ArtisanGoodsHarvestEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
    Expression<String>? machineId,
    Expression<String>? machineName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
      if (machineId != null) 'machine_id': machineId,
      if (machineName != null) 'machine_name': machineName,
    });
  }

  ArtisanGoodsHarvestEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
    Value<String>? machineId,
    Value<String>? machineName,
  }) {
    return ArtisanGoodsHarvestEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
      machineId: machineId ?? this.machineId,
      machineName: machineName ?? this.machineName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (machineId.present) {
      map['machine_id'] = Variable<String>(machineId.value);
    }
    if (machineName.present) {
      map['machine_name'] = Variable<String>(machineName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArtisanGoodsHarvestEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('machineId: $machineId, ')
          ..write('machineName: $machineName')
          ..write(')'))
        .toString();
  }
}

class $AnimalPettedEventDetailsTable extends AnimalPettedEventDetails
    with TableInfo<$AnimalPettedEventDetailsTable, AnimalPettedEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnimalPettedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _animalTypeIdMeta = const VerificationMeta(
    'animalTypeId',
  );
  @override
  late final GeneratedColumn<String> animalTypeId = GeneratedColumn<String>(
    'animal_type_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _animalTypeNameMeta = const VerificationMeta(
    'animalTypeName',
  );
  @override
  late final GeneratedColumn<String> animalTypeName = GeneratedColumn<String>(
    'animal_type_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _animalNameMeta = const VerificationMeta(
    'animalName',
  );
  @override
  late final GeneratedColumn<String> animalName = GeneratedColumn<String>(
    'animal_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _animalUniqueIdMeta = const VerificationMeta(
    'animalUniqueId',
  );
  @override
  late final GeneratedColumn<String> animalUniqueId = GeneratedColumn<String>(
    'animal_unique_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _friendshipBeforeMeta = const VerificationMeta(
    'friendshipBefore',
  );
  @override
  late final GeneratedColumn<int> friendshipBefore = GeneratedColumn<int>(
    'friendship_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _friendshipAfterMeta = const VerificationMeta(
    'friendshipAfter',
  );
  @override
  late final GeneratedColumn<int> friendshipAfter = GeneratedColumn<int>(
    'friendship_after',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    animalTypeId,
    animalTypeName,
    animalName,
    animalUniqueId,
    friendshipBefore,
    friendshipAfter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'animal_petted_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnimalPettedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('animal_type_id')) {
      context.handle(
        _animalTypeIdMeta,
        animalTypeId.isAcceptableOrUnknown(
          data['animal_type_id']!,
          _animalTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_animalTypeIdMeta);
    }
    if (data.containsKey('animal_type_name')) {
      context.handle(
        _animalTypeNameMeta,
        animalTypeName.isAcceptableOrUnknown(
          data['animal_type_name']!,
          _animalTypeNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_animalTypeNameMeta);
    }
    if (data.containsKey('animal_name')) {
      context.handle(
        _animalNameMeta,
        animalName.isAcceptableOrUnknown(data['animal_name']!, _animalNameMeta),
      );
    } else if (isInserting) {
      context.missing(_animalNameMeta);
    }
    if (data.containsKey('animal_unique_id')) {
      context.handle(
        _animalUniqueIdMeta,
        animalUniqueId.isAcceptableOrUnknown(
          data['animal_unique_id']!,
          _animalUniqueIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_animalUniqueIdMeta);
    }
    if (data.containsKey('friendship_before')) {
      context.handle(
        _friendshipBeforeMeta,
        friendshipBefore.isAcceptableOrUnknown(
          data['friendship_before']!,
          _friendshipBeforeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_friendshipBeforeMeta);
    }
    if (data.containsKey('friendship_after')) {
      context.handle(
        _friendshipAfterMeta,
        friendshipAfter.isAcceptableOrUnknown(
          data['friendship_after']!,
          _friendshipAfterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_friendshipAfterMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnimalPettedEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnimalPettedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      animalTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_type_id'],
      )!,
      animalTypeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_type_name'],
      )!,
      animalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_name'],
      )!,
      animalUniqueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_unique_id'],
      )!,
      friendshipBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}friendship_before'],
      )!,
      friendshipAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}friendship_after'],
      )!,
    );
  }

  @override
  $AnimalPettedEventDetailsTable createAlias(String alias) {
    return $AnimalPettedEventDetailsTable(attachedDatabase, alias);
  }
}

class AnimalPettedEventDetail extends DataClass
    implements Insertable<AnimalPettedEventDetail> {
  final int id;
  final int gameEventId;
  final String animalTypeId;
  final String animalTypeName;
  final String animalName;
  final String animalUniqueId;
  final int friendshipBefore;
  final int friendshipAfter;
  const AnimalPettedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.animalTypeId,
    required this.animalTypeName,
    required this.animalName,
    required this.animalUniqueId,
    required this.friendshipBefore,
    required this.friendshipAfter,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['animal_type_id'] = Variable<String>(animalTypeId);
    map['animal_type_name'] = Variable<String>(animalTypeName);
    map['animal_name'] = Variable<String>(animalName);
    map['animal_unique_id'] = Variable<String>(animalUniqueId);
    map['friendship_before'] = Variable<int>(friendshipBefore);
    map['friendship_after'] = Variable<int>(friendshipAfter);
    return map;
  }

  AnimalPettedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return AnimalPettedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      animalTypeId: Value(animalTypeId),
      animalTypeName: Value(animalTypeName),
      animalName: Value(animalName),
      animalUniqueId: Value(animalUniqueId),
      friendshipBefore: Value(friendshipBefore),
      friendshipAfter: Value(friendshipAfter),
    );
  }

  factory AnimalPettedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnimalPettedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      animalTypeId: serializer.fromJson<String>(json['animalTypeId']),
      animalTypeName: serializer.fromJson<String>(json['animalTypeName']),
      animalName: serializer.fromJson<String>(json['animalName']),
      animalUniqueId: serializer.fromJson<String>(json['animalUniqueId']),
      friendshipBefore: serializer.fromJson<int>(json['friendshipBefore']),
      friendshipAfter: serializer.fromJson<int>(json['friendshipAfter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'animalTypeId': serializer.toJson<String>(animalTypeId),
      'animalTypeName': serializer.toJson<String>(animalTypeName),
      'animalName': serializer.toJson<String>(animalName),
      'animalUniqueId': serializer.toJson<String>(animalUniqueId),
      'friendshipBefore': serializer.toJson<int>(friendshipBefore),
      'friendshipAfter': serializer.toJson<int>(friendshipAfter),
    };
  }

  AnimalPettedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? animalTypeId,
    String? animalTypeName,
    String? animalName,
    String? animalUniqueId,
    int? friendshipBefore,
    int? friendshipAfter,
  }) => AnimalPettedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    animalTypeId: animalTypeId ?? this.animalTypeId,
    animalTypeName: animalTypeName ?? this.animalTypeName,
    animalName: animalName ?? this.animalName,
    animalUniqueId: animalUniqueId ?? this.animalUniqueId,
    friendshipBefore: friendshipBefore ?? this.friendshipBefore,
    friendshipAfter: friendshipAfter ?? this.friendshipAfter,
  );
  AnimalPettedEventDetail copyWithCompanion(
    AnimalPettedEventDetailsCompanion data,
  ) {
    return AnimalPettedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      animalTypeId: data.animalTypeId.present
          ? data.animalTypeId.value
          : this.animalTypeId,
      animalTypeName: data.animalTypeName.present
          ? data.animalTypeName.value
          : this.animalTypeName,
      animalName: data.animalName.present
          ? data.animalName.value
          : this.animalName,
      animalUniqueId: data.animalUniqueId.present
          ? data.animalUniqueId.value
          : this.animalUniqueId,
      friendshipBefore: data.friendshipBefore.present
          ? data.friendshipBefore.value
          : this.friendshipBefore,
      friendshipAfter: data.friendshipAfter.present
          ? data.friendshipAfter.value
          : this.friendshipAfter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnimalPettedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('animalTypeId: $animalTypeId, ')
          ..write('animalTypeName: $animalTypeName, ')
          ..write('animalName: $animalName, ')
          ..write('animalUniqueId: $animalUniqueId, ')
          ..write('friendshipBefore: $friendshipBefore, ')
          ..write('friendshipAfter: $friendshipAfter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    animalTypeId,
    animalTypeName,
    animalName,
    animalUniqueId,
    friendshipBefore,
    friendshipAfter,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnimalPettedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.animalTypeId == this.animalTypeId &&
          other.animalTypeName == this.animalTypeName &&
          other.animalName == this.animalName &&
          other.animalUniqueId == this.animalUniqueId &&
          other.friendshipBefore == this.friendshipBefore &&
          other.friendshipAfter == this.friendshipAfter);
}

class AnimalPettedEventDetailsCompanion
    extends UpdateCompanion<AnimalPettedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> animalTypeId;
  final Value<String> animalTypeName;
  final Value<String> animalName;
  final Value<String> animalUniqueId;
  final Value<int> friendshipBefore;
  final Value<int> friendshipAfter;
  const AnimalPettedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.animalTypeId = const Value.absent(),
    this.animalTypeName = const Value.absent(),
    this.animalName = const Value.absent(),
    this.animalUniqueId = const Value.absent(),
    this.friendshipBefore = const Value.absent(),
    this.friendshipAfter = const Value.absent(),
  });
  AnimalPettedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String animalTypeId,
    required String animalTypeName,
    required String animalName,
    required String animalUniqueId,
    required int friendshipBefore,
    required int friendshipAfter,
  }) : gameEventId = Value(gameEventId),
       animalTypeId = Value(animalTypeId),
       animalTypeName = Value(animalTypeName),
       animalName = Value(animalName),
       animalUniqueId = Value(animalUniqueId),
       friendshipBefore = Value(friendshipBefore),
       friendshipAfter = Value(friendshipAfter);
  static Insertable<AnimalPettedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? animalTypeId,
    Expression<String>? animalTypeName,
    Expression<String>? animalName,
    Expression<String>? animalUniqueId,
    Expression<int>? friendshipBefore,
    Expression<int>? friendshipAfter,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (animalTypeId != null) 'animal_type_id': animalTypeId,
      if (animalTypeName != null) 'animal_type_name': animalTypeName,
      if (animalName != null) 'animal_name': animalName,
      if (animalUniqueId != null) 'animal_unique_id': animalUniqueId,
      if (friendshipBefore != null) 'friendship_before': friendshipBefore,
      if (friendshipAfter != null) 'friendship_after': friendshipAfter,
    });
  }

  AnimalPettedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? animalTypeId,
    Value<String>? animalTypeName,
    Value<String>? animalName,
    Value<String>? animalUniqueId,
    Value<int>? friendshipBefore,
    Value<int>? friendshipAfter,
  }) {
    return AnimalPettedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      animalTypeId: animalTypeId ?? this.animalTypeId,
      animalTypeName: animalTypeName ?? this.animalTypeName,
      animalName: animalName ?? this.animalName,
      animalUniqueId: animalUniqueId ?? this.animalUniqueId,
      friendshipBefore: friendshipBefore ?? this.friendshipBefore,
      friendshipAfter: friendshipAfter ?? this.friendshipAfter,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (animalTypeId.present) {
      map['animal_type_id'] = Variable<String>(animalTypeId.value);
    }
    if (animalTypeName.present) {
      map['animal_type_name'] = Variable<String>(animalTypeName.value);
    }
    if (animalName.present) {
      map['animal_name'] = Variable<String>(animalName.value);
    }
    if (animalUniqueId.present) {
      map['animal_unique_id'] = Variable<String>(animalUniqueId.value);
    }
    if (friendshipBefore.present) {
      map['friendship_before'] = Variable<int>(friendshipBefore.value);
    }
    if (friendshipAfter.present) {
      map['friendship_after'] = Variable<int>(friendshipAfter.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnimalPettedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('animalTypeId: $animalTypeId, ')
          ..write('animalTypeName: $animalTypeName, ')
          ..write('animalName: $animalName, ')
          ..write('animalUniqueId: $animalUniqueId, ')
          ..write('friendshipBefore: $friendshipBefore, ')
          ..write('friendshipAfter: $friendshipAfter')
          ..write(')'))
        .toString();
  }
}

class $AnimalProduceCollectedEventDetailsTable
    extends AnimalProduceCollectedEventDetails
    with
        TableInfo<
          $AnimalProduceCollectedEventDetailsTable,
          AnimalProduceCollectedEventDetail
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnimalProduceCollectedEventDetailsTable(
    this.attachedDatabase, [
    this._alias,
  ]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _animalTypeIdMeta = const VerificationMeta(
    'animalTypeId',
  );
  @override
  late final GeneratedColumn<String> animalTypeId = GeneratedColumn<String>(
    'animal_type_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _animalTypeNameMeta = const VerificationMeta(
    'animalTypeName',
  );
  @override
  late final GeneratedColumn<String> animalTypeName = GeneratedColumn<String>(
    'animal_type_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _animalNameMeta = const VerificationMeta(
    'animalName',
  );
  @override
  late final GeneratedColumn<String> animalName = GeneratedColumn<String>(
    'animal_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _animalUniqueIdMeta = const VerificationMeta(
    'animalUniqueId',
  );
  @override
  late final GeneratedColumn<String> animalUniqueId = GeneratedColumn<String>(
    'animal_unique_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    animalTypeId,
    animalTypeName,
    animalName,
    animalUniqueId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'animal_produce_collected_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnimalProduceCollectedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('animal_type_id')) {
      context.handle(
        _animalTypeIdMeta,
        animalTypeId.isAcceptableOrUnknown(
          data['animal_type_id']!,
          _animalTypeIdMeta,
        ),
      );
    }
    if (data.containsKey('animal_type_name')) {
      context.handle(
        _animalTypeNameMeta,
        animalTypeName.isAcceptableOrUnknown(
          data['animal_type_name']!,
          _animalTypeNameMeta,
        ),
      );
    }
    if (data.containsKey('animal_name')) {
      context.handle(
        _animalNameMeta,
        animalName.isAcceptableOrUnknown(data['animal_name']!, _animalNameMeta),
      );
    }
    if (data.containsKey('animal_unique_id')) {
      context.handle(
        _animalUniqueIdMeta,
        animalUniqueId.isAcceptableOrUnknown(
          data['animal_unique_id']!,
          _animalUniqueIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnimalProduceCollectedEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnimalProduceCollectedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      animalTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_type_id'],
      ),
      animalTypeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_type_name'],
      ),
      animalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_name'],
      ),
      animalUniqueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_unique_id'],
      ),
    );
  }

  @override
  $AnimalProduceCollectedEventDetailsTable createAlias(String alias) {
    return $AnimalProduceCollectedEventDetailsTable(attachedDatabase, alias);
  }
}

class AnimalProduceCollectedEventDetail extends DataClass
    implements Insertable<AnimalProduceCollectedEventDetail> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  final int quality;
  final String? animalTypeId;
  final String? animalTypeName;
  final String? animalName;
  final String? animalUniqueId;
  const AnimalProduceCollectedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
    required this.quality,
    this.animalTypeId,
    this.animalTypeName,
    this.animalName,
    this.animalUniqueId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    map['quality'] = Variable<int>(quality);
    if (!nullToAbsent || animalTypeId != null) {
      map['animal_type_id'] = Variable<String>(animalTypeId);
    }
    if (!nullToAbsent || animalTypeName != null) {
      map['animal_type_name'] = Variable<String>(animalTypeName);
    }
    if (!nullToAbsent || animalName != null) {
      map['animal_name'] = Variable<String>(animalName);
    }
    if (!nullToAbsent || animalUniqueId != null) {
      map['animal_unique_id'] = Variable<String>(animalUniqueId);
    }
    return map;
  }

  AnimalProduceCollectedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return AnimalProduceCollectedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
      quality: Value(quality),
      animalTypeId: animalTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(animalTypeId),
      animalTypeName: animalTypeName == null && nullToAbsent
          ? const Value.absent()
          : Value(animalTypeName),
      animalName: animalName == null && nullToAbsent
          ? const Value.absent()
          : Value(animalName),
      animalUniqueId: animalUniqueId == null && nullToAbsent
          ? const Value.absent()
          : Value(animalUniqueId),
    );
  }

  factory AnimalProduceCollectedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnimalProduceCollectedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      quality: serializer.fromJson<int>(json['quality']),
      animalTypeId: serializer.fromJson<String?>(json['animalTypeId']),
      animalTypeName: serializer.fromJson<String?>(json['animalTypeName']),
      animalName: serializer.fromJson<String?>(json['animalName']),
      animalUniqueId: serializer.fromJson<String?>(json['animalUniqueId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
      'quality': serializer.toJson<int>(quality),
      'animalTypeId': serializer.toJson<String?>(animalTypeId),
      'animalTypeName': serializer.toJson<String?>(animalTypeName),
      'animalName': serializer.toJson<String?>(animalName),
      'animalUniqueId': serializer.toJson<String?>(animalUniqueId),
    };
  }

  AnimalProduceCollectedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
    int? quality,
    Value<String?> animalTypeId = const Value.absent(),
    Value<String?> animalTypeName = const Value.absent(),
    Value<String?> animalName = const Value.absent(),
    Value<String?> animalUniqueId = const Value.absent(),
  }) => AnimalProduceCollectedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
    quality: quality ?? this.quality,
    animalTypeId: animalTypeId.present ? animalTypeId.value : this.animalTypeId,
    animalTypeName: animalTypeName.present
        ? animalTypeName.value
        : this.animalTypeName,
    animalName: animalName.present ? animalName.value : this.animalName,
    animalUniqueId: animalUniqueId.present
        ? animalUniqueId.value
        : this.animalUniqueId,
  );
  AnimalProduceCollectedEventDetail copyWithCompanion(
    AnimalProduceCollectedEventDetailsCompanion data,
  ) {
    return AnimalProduceCollectedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      quality: data.quality.present ? data.quality.value : this.quality,
      animalTypeId: data.animalTypeId.present
          ? data.animalTypeId.value
          : this.animalTypeId,
      animalTypeName: data.animalTypeName.present
          ? data.animalTypeName.value
          : this.animalTypeName,
      animalName: data.animalName.present
          ? data.animalName.value
          : this.animalName,
      animalUniqueId: data.animalUniqueId.present
          ? data.animalUniqueId.value
          : this.animalUniqueId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnimalProduceCollectedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('animalTypeId: $animalTypeId, ')
          ..write('animalTypeName: $animalTypeName, ')
          ..write('animalName: $animalName, ')
          ..write('animalUniqueId: $animalUniqueId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    itemId,
    itemName,
    quantity,
    quality,
    animalTypeId,
    animalTypeName,
    animalName,
    animalUniqueId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnimalProduceCollectedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity &&
          other.quality == this.quality &&
          other.animalTypeId == this.animalTypeId &&
          other.animalTypeName == this.animalTypeName &&
          other.animalName == this.animalName &&
          other.animalUniqueId == this.animalUniqueId);
}

class AnimalProduceCollectedEventDetailsCompanion
    extends UpdateCompanion<AnimalProduceCollectedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  final Value<int> quality;
  final Value<String?> animalTypeId;
  final Value<String?> animalTypeName;
  final Value<String?> animalName;
  final Value<String?> animalUniqueId;
  const AnimalProduceCollectedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.quality = const Value.absent(),
    this.animalTypeId = const Value.absent(),
    this.animalTypeName = const Value.absent(),
    this.animalName = const Value.absent(),
    this.animalUniqueId = const Value.absent(),
  });
  AnimalProduceCollectedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
    required int quality,
    this.animalTypeId = const Value.absent(),
    this.animalTypeName = const Value.absent(),
    this.animalName = const Value.absent(),
    this.animalUniqueId = const Value.absent(),
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity),
       quality = Value(quality);
  static Insertable<AnimalProduceCollectedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
    Expression<int>? quality,
    Expression<String>? animalTypeId,
    Expression<String>? animalTypeName,
    Expression<String>? animalName,
    Expression<String>? animalUniqueId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
      if (quality != null) 'quality': quality,
      if (animalTypeId != null) 'animal_type_id': animalTypeId,
      if (animalTypeName != null) 'animal_type_name': animalTypeName,
      if (animalName != null) 'animal_name': animalName,
      if (animalUniqueId != null) 'animal_unique_id': animalUniqueId,
    });
  }

  AnimalProduceCollectedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
    Value<int>? quality,
    Value<String?>? animalTypeId,
    Value<String?>? animalTypeName,
    Value<String?>? animalName,
    Value<String?>? animalUniqueId,
  }) {
    return AnimalProduceCollectedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
      quality: quality ?? this.quality,
      animalTypeId: animalTypeId ?? this.animalTypeId,
      animalTypeName: animalTypeName ?? this.animalTypeName,
      animalName: animalName ?? this.animalName,
      animalUniqueId: animalUniqueId ?? this.animalUniqueId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (animalTypeId.present) {
      map['animal_type_id'] = Variable<String>(animalTypeId.value);
    }
    if (animalTypeName.present) {
      map['animal_type_name'] = Variable<String>(animalTypeName.value);
    }
    if (animalName.present) {
      map['animal_name'] = Variable<String>(animalName.value);
    }
    if (animalUniqueId.present) {
      map['animal_unique_id'] = Variable<String>(animalUniqueId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnimalProduceCollectedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity, ')
          ..write('quality: $quality, ')
          ..write('animalTypeId: $animalTypeId, ')
          ..write('animalTypeName: $animalTypeName, ')
          ..write('animalName: $animalName, ')
          ..write('animalUniqueId: $animalUniqueId')
          ..write(')'))
        .toString();
  }
}

class $SkillLevelUpEventDetailsTable extends SkillLevelUpEventDetails
    with TableInfo<$SkillLevelUpEventDetailsTable, SkillLevelUpEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkillLevelUpEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skillIdMeta = const VerificationMeta(
    'skillId',
  );
  @override
  late final GeneratedColumn<String> skillId = GeneratedColumn<String>(
    'skill_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skillNameMeta = const VerificationMeta(
    'skillName',
  );
  @override
  late final GeneratedColumn<String> skillName = GeneratedColumn<String>(
    'skill_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelBeforeMeta = const VerificationMeta(
    'levelBefore',
  );
  @override
  late final GeneratedColumn<int> levelBefore = GeneratedColumn<int>(
    'level_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelAfterMeta = const VerificationMeta(
    'levelAfter',
  );
  @override
  late final GeneratedColumn<int> levelAfter = GeneratedColumn<int>(
    'level_after',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _professionIdMeta = const VerificationMeta(
    'professionId',
  );
  @override
  late final GeneratedColumn<int> professionId = GeneratedColumn<int>(
    'profession_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _professionNameMeta = const VerificationMeta(
    'professionName',
  );
  @override
  late final GeneratedColumn<String> professionName = GeneratedColumn<String>(
    'profession_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    skillId,
    skillName,
    levelBefore,
    levelAfter,
    professionId,
    professionName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'skill_level_up_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<SkillLevelUpEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('skill_id')) {
      context.handle(
        _skillIdMeta,
        skillId.isAcceptableOrUnknown(data['skill_id']!, _skillIdMeta),
      );
    } else if (isInserting) {
      context.missing(_skillIdMeta);
    }
    if (data.containsKey('skill_name')) {
      context.handle(
        _skillNameMeta,
        skillName.isAcceptableOrUnknown(data['skill_name']!, _skillNameMeta),
      );
    } else if (isInserting) {
      context.missing(_skillNameMeta);
    }
    if (data.containsKey('level_before')) {
      context.handle(
        _levelBeforeMeta,
        levelBefore.isAcceptableOrUnknown(
          data['level_before']!,
          _levelBeforeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_levelBeforeMeta);
    }
    if (data.containsKey('level_after')) {
      context.handle(
        _levelAfterMeta,
        levelAfter.isAcceptableOrUnknown(data['level_after']!, _levelAfterMeta),
      );
    } else if (isInserting) {
      context.missing(_levelAfterMeta);
    }
    if (data.containsKey('profession_id')) {
      context.handle(
        _professionIdMeta,
        professionId.isAcceptableOrUnknown(
          data['profession_id']!,
          _professionIdMeta,
        ),
      );
    }
    if (data.containsKey('profession_name')) {
      context.handle(
        _professionNameMeta,
        professionName.isAcceptableOrUnknown(
          data['profession_name']!,
          _professionNameMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SkillLevelUpEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SkillLevelUpEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      skillId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill_id'],
      )!,
      skillName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill_name'],
      )!,
      levelBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level_before'],
      )!,
      levelAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level_after'],
      )!,
      professionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}profession_id'],
      ),
      professionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profession_name'],
      ),
    );
  }

  @override
  $SkillLevelUpEventDetailsTable createAlias(String alias) {
    return $SkillLevelUpEventDetailsTable(attachedDatabase, alias);
  }
}

class SkillLevelUpEventDetail extends DataClass
    implements Insertable<SkillLevelUpEventDetail> {
  final int id;
  final int gameEventId;
  final String skillId;
  final String skillName;
  final int levelBefore;
  final int levelAfter;
  final int? professionId;
  final String? professionName;
  const SkillLevelUpEventDetail({
    required this.id,
    required this.gameEventId,
    required this.skillId,
    required this.skillName,
    required this.levelBefore,
    required this.levelAfter,
    this.professionId,
    this.professionName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['skill_id'] = Variable<String>(skillId);
    map['skill_name'] = Variable<String>(skillName);
    map['level_before'] = Variable<int>(levelBefore);
    map['level_after'] = Variable<int>(levelAfter);
    if (!nullToAbsent || professionId != null) {
      map['profession_id'] = Variable<int>(professionId);
    }
    if (!nullToAbsent || professionName != null) {
      map['profession_name'] = Variable<String>(professionName);
    }
    return map;
  }

  SkillLevelUpEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return SkillLevelUpEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      skillId: Value(skillId),
      skillName: Value(skillName),
      levelBefore: Value(levelBefore),
      levelAfter: Value(levelAfter),
      professionId: professionId == null && nullToAbsent
          ? const Value.absent()
          : Value(professionId),
      professionName: professionName == null && nullToAbsent
          ? const Value.absent()
          : Value(professionName),
    );
  }

  factory SkillLevelUpEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkillLevelUpEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      skillId: serializer.fromJson<String>(json['skillId']),
      skillName: serializer.fromJson<String>(json['skillName']),
      levelBefore: serializer.fromJson<int>(json['levelBefore']),
      levelAfter: serializer.fromJson<int>(json['levelAfter']),
      professionId: serializer.fromJson<int?>(json['professionId']),
      professionName: serializer.fromJson<String?>(json['professionName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'skillId': serializer.toJson<String>(skillId),
      'skillName': serializer.toJson<String>(skillName),
      'levelBefore': serializer.toJson<int>(levelBefore),
      'levelAfter': serializer.toJson<int>(levelAfter),
      'professionId': serializer.toJson<int?>(professionId),
      'professionName': serializer.toJson<String?>(professionName),
    };
  }

  SkillLevelUpEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? skillId,
    String? skillName,
    int? levelBefore,
    int? levelAfter,
    Value<int?> professionId = const Value.absent(),
    Value<String?> professionName = const Value.absent(),
  }) => SkillLevelUpEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    skillId: skillId ?? this.skillId,
    skillName: skillName ?? this.skillName,
    levelBefore: levelBefore ?? this.levelBefore,
    levelAfter: levelAfter ?? this.levelAfter,
    professionId: professionId.present ? professionId.value : this.professionId,
    professionName: professionName.present
        ? professionName.value
        : this.professionName,
  );
  SkillLevelUpEventDetail copyWithCompanion(
    SkillLevelUpEventDetailsCompanion data,
  ) {
    return SkillLevelUpEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      skillId: data.skillId.present ? data.skillId.value : this.skillId,
      skillName: data.skillName.present ? data.skillName.value : this.skillName,
      levelBefore: data.levelBefore.present
          ? data.levelBefore.value
          : this.levelBefore,
      levelAfter: data.levelAfter.present
          ? data.levelAfter.value
          : this.levelAfter,
      professionId: data.professionId.present
          ? data.professionId.value
          : this.professionId,
      professionName: data.professionName.present
          ? data.professionName.value
          : this.professionName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SkillLevelUpEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('skillId: $skillId, ')
          ..write('skillName: $skillName, ')
          ..write('levelBefore: $levelBefore, ')
          ..write('levelAfter: $levelAfter, ')
          ..write('professionId: $professionId, ')
          ..write('professionName: $professionName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    skillId,
    skillName,
    levelBefore,
    levelAfter,
    professionId,
    professionName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SkillLevelUpEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.skillId == this.skillId &&
          other.skillName == this.skillName &&
          other.levelBefore == this.levelBefore &&
          other.levelAfter == this.levelAfter &&
          other.professionId == this.professionId &&
          other.professionName == this.professionName);
}

class SkillLevelUpEventDetailsCompanion
    extends UpdateCompanion<SkillLevelUpEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> skillId;
  final Value<String> skillName;
  final Value<int> levelBefore;
  final Value<int> levelAfter;
  final Value<int?> professionId;
  final Value<String?> professionName;
  const SkillLevelUpEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.skillId = const Value.absent(),
    this.skillName = const Value.absent(),
    this.levelBefore = const Value.absent(),
    this.levelAfter = const Value.absent(),
    this.professionId = const Value.absent(),
    this.professionName = const Value.absent(),
  });
  SkillLevelUpEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String skillId,
    required String skillName,
    required int levelBefore,
    required int levelAfter,
    this.professionId = const Value.absent(),
    this.professionName = const Value.absent(),
  }) : gameEventId = Value(gameEventId),
       skillId = Value(skillId),
       skillName = Value(skillName),
       levelBefore = Value(levelBefore),
       levelAfter = Value(levelAfter);
  static Insertable<SkillLevelUpEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? skillId,
    Expression<String>? skillName,
    Expression<int>? levelBefore,
    Expression<int>? levelAfter,
    Expression<int>? professionId,
    Expression<String>? professionName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (skillId != null) 'skill_id': skillId,
      if (skillName != null) 'skill_name': skillName,
      if (levelBefore != null) 'level_before': levelBefore,
      if (levelAfter != null) 'level_after': levelAfter,
      if (professionId != null) 'profession_id': professionId,
      if (professionName != null) 'profession_name': professionName,
    });
  }

  SkillLevelUpEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? skillId,
    Value<String>? skillName,
    Value<int>? levelBefore,
    Value<int>? levelAfter,
    Value<int?>? professionId,
    Value<String?>? professionName,
  }) {
    return SkillLevelUpEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      skillId: skillId ?? this.skillId,
      skillName: skillName ?? this.skillName,
      levelBefore: levelBefore ?? this.levelBefore,
      levelAfter: levelAfter ?? this.levelAfter,
      professionId: professionId ?? this.professionId,
      professionName: professionName ?? this.professionName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (skillId.present) {
      map['skill_id'] = Variable<String>(skillId.value);
    }
    if (skillName.present) {
      map['skill_name'] = Variable<String>(skillName.value);
    }
    if (levelBefore.present) {
      map['level_before'] = Variable<int>(levelBefore.value);
    }
    if (levelAfter.present) {
      map['level_after'] = Variable<int>(levelAfter.value);
    }
    if (professionId.present) {
      map['profession_id'] = Variable<int>(professionId.value);
    }
    if (professionName.present) {
      map['profession_name'] = Variable<String>(professionName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SkillLevelUpEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('skillId: $skillId, ')
          ..write('skillName: $skillName, ')
          ..write('levelBefore: $levelBefore, ')
          ..write('levelAfter: $levelAfter, ')
          ..write('professionId: $professionId, ')
          ..write('professionName: $professionName')
          ..write(')'))
        .toString();
  }
}

class $BombExplosionEventDetailsTable extends BombExplosionEventDetails
    with TableInfo<$BombExplosionEventDetailsTable, BombExplosionEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BombExplosionEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bombIdMeta = const VerificationMeta('bombId');
  @override
  late final GeneratedColumn<String> bombId = GeneratedColumn<String>(
    'bomb_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bombNameMeta = const VerificationMeta(
    'bombName',
  );
  @override
  late final GeneratedColumn<String> bombName = GeneratedColumn<String>(
    'bomb_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _radiusMeta = const VerificationMeta('radius');
  @override
  late final GeneratedColumn<int> radius = GeneratedColumn<int>(
    'radius',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    bombId,
    bombName,
    radius,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bomb_explosion_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<BombExplosionEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('bomb_id')) {
      context.handle(
        _bombIdMeta,
        bombId.isAcceptableOrUnknown(data['bomb_id']!, _bombIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bombIdMeta);
    }
    if (data.containsKey('bomb_name')) {
      context.handle(
        _bombNameMeta,
        bombName.isAcceptableOrUnknown(data['bomb_name']!, _bombNameMeta),
      );
    } else if (isInserting) {
      context.missing(_bombNameMeta);
    }
    if (data.containsKey('radius')) {
      context.handle(
        _radiusMeta,
        radius.isAcceptableOrUnknown(data['radius']!, _radiusMeta),
      );
    } else if (isInserting) {
      context.missing(_radiusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BombExplosionEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BombExplosionEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      bombId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bomb_id'],
      )!,
      bombName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bomb_name'],
      )!,
      radius: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}radius'],
      )!,
    );
  }

  @override
  $BombExplosionEventDetailsTable createAlias(String alias) {
    return $BombExplosionEventDetailsTable(attachedDatabase, alias);
  }
}

class BombExplosionEventDetail extends DataClass
    implements Insertable<BombExplosionEventDetail> {
  final int id;
  final int gameEventId;
  final String bombId;
  final String bombName;
  final int radius;
  const BombExplosionEventDetail({
    required this.id,
    required this.gameEventId,
    required this.bombId,
    required this.bombName,
    required this.radius,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['bomb_id'] = Variable<String>(bombId);
    map['bomb_name'] = Variable<String>(bombName);
    map['radius'] = Variable<int>(radius);
    return map;
  }

  BombExplosionEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return BombExplosionEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      bombId: Value(bombId),
      bombName: Value(bombName),
      radius: Value(radius),
    );
  }

  factory BombExplosionEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BombExplosionEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      bombId: serializer.fromJson<String>(json['bombId']),
      bombName: serializer.fromJson<String>(json['bombName']),
      radius: serializer.fromJson<int>(json['radius']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'bombId': serializer.toJson<String>(bombId),
      'bombName': serializer.toJson<String>(bombName),
      'radius': serializer.toJson<int>(radius),
    };
  }

  BombExplosionEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? bombId,
    String? bombName,
    int? radius,
  }) => BombExplosionEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    bombId: bombId ?? this.bombId,
    bombName: bombName ?? this.bombName,
    radius: radius ?? this.radius,
  );
  BombExplosionEventDetail copyWithCompanion(
    BombExplosionEventDetailsCompanion data,
  ) {
    return BombExplosionEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      bombId: data.bombId.present ? data.bombId.value : this.bombId,
      bombName: data.bombName.present ? data.bombName.value : this.bombName,
      radius: data.radius.present ? data.radius.value : this.radius,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BombExplosionEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('bombId: $bombId, ')
          ..write('bombName: $bombName, ')
          ..write('radius: $radius')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gameEventId, bombId, bombName, radius);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BombExplosionEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.bombId == this.bombId &&
          other.bombName == this.bombName &&
          other.radius == this.radius);
}

class BombExplosionEventDetailsCompanion
    extends UpdateCompanion<BombExplosionEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> bombId;
  final Value<String> bombName;
  final Value<int> radius;
  const BombExplosionEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.bombId = const Value.absent(),
    this.bombName = const Value.absent(),
    this.radius = const Value.absent(),
  });
  BombExplosionEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String bombId,
    required String bombName,
    required int radius,
  }) : gameEventId = Value(gameEventId),
       bombId = Value(bombId),
       bombName = Value(bombName),
       radius = Value(radius);
  static Insertable<BombExplosionEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? bombId,
    Expression<String>? bombName,
    Expression<int>? radius,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (bombId != null) 'bomb_id': bombId,
      if (bombName != null) 'bomb_name': bombName,
      if (radius != null) 'radius': radius,
    });
  }

  BombExplosionEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? bombId,
    Value<String>? bombName,
    Value<int>? radius,
  }) {
    return BombExplosionEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      bombId: bombId ?? this.bombId,
      bombName: bombName ?? this.bombName,
      radius: radius ?? this.radius,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (bombId.present) {
      map['bomb_id'] = Variable<String>(bombId.value);
    }
    if (bombName.present) {
      map['bomb_name'] = Variable<String>(bombName.value);
    }
    if (radius.present) {
      map['radius'] = Variable<int>(radius.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BombExplosionEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('bombId: $bombId, ')
          ..write('bombName: $bombName, ')
          ..write('radius: $radius')
          ..write(')'))
        .toString();
  }
}

class $BombExplosionEventDestroyedObjectsTable
    extends BombExplosionEventDestroyedObjects
    with
        TableInfo<
          $BombExplosionEventDestroyedObjectsTable,
          BombExplosionEventDestroyedObject
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BombExplosionEventDestroyedObjectsTable(
    this.attachedDatabase, [
    this._alias,
  ]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetNameMeta = const VerificationMeta(
    'targetName',
  );
  @override
  late final GeneratedColumn<String> targetName = GeneratedColumn<String>(
    'target_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    gameEventId,
    targetType,
    targetId,
    targetName,
    quantity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bomb_explosion_event_destroyed_objects';
  @override
  VerificationContext validateIntegrity(
    Insertable<BombExplosionEventDestroyedObject> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('target_name')) {
      context.handle(
        _targetNameMeta,
        targetName.isAcceptableOrUnknown(data['target_name']!, _targetNameMeta),
      );
    } else if (isInserting) {
      context.missing(_targetNameMeta);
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
  BombExplosionEventDestroyedObject map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BombExplosionEventDestroyedObject(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      targetName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $BombExplosionEventDestroyedObjectsTable createAlias(String alias) {
    return $BombExplosionEventDestroyedObjectsTable(attachedDatabase, alias);
  }
}

class BombExplosionEventDestroyedObject extends DataClass
    implements Insertable<BombExplosionEventDestroyedObject> {
  final int id;
  final int gameEventId;
  final String targetType;
  final String targetId;
  final String targetName;
  final int quantity;
  const BombExplosionEventDestroyedObject({
    required this.id,
    required this.gameEventId,
    required this.targetType,
    required this.targetId,
    required this.targetName,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['target_type'] = Variable<String>(targetType);
    map['target_id'] = Variable<String>(targetId);
    map['target_name'] = Variable<String>(targetName);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  BombExplosionEventDestroyedObjectsCompanion toCompanion(bool nullToAbsent) {
    return BombExplosionEventDestroyedObjectsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      targetType: Value(targetType),
      targetId: Value(targetId),
      targetName: Value(targetName),
      quantity: Value(quantity),
    );
  }

  factory BombExplosionEventDestroyedObject.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BombExplosionEventDestroyedObject(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<String>(json['targetId']),
      targetName: serializer.fromJson<String>(json['targetName']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<String>(targetId),
      'targetName': serializer.toJson<String>(targetName),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  BombExplosionEventDestroyedObject copyWith({
    int? id,
    int? gameEventId,
    String? targetType,
    String? targetId,
    String? targetName,
    int? quantity,
  }) => BombExplosionEventDestroyedObject(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    targetType: targetType ?? this.targetType,
    targetId: targetId ?? this.targetId,
    targetName: targetName ?? this.targetName,
    quantity: quantity ?? this.quantity,
  );
  BombExplosionEventDestroyedObject copyWithCompanion(
    BombExplosionEventDestroyedObjectsCompanion data,
  ) {
    return BombExplosionEventDestroyedObject(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      targetName: data.targetName.present
          ? data.targetName.value
          : this.targetName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BombExplosionEventDestroyedObject(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('targetName: $targetName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, gameEventId, targetType, targetId, targetName, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BombExplosionEventDestroyedObject &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.targetName == this.targetName &&
          other.quantity == this.quantity);
}

class BombExplosionEventDestroyedObjectsCompanion
    extends UpdateCompanion<BombExplosionEventDestroyedObject> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> targetType;
  final Value<String> targetId;
  final Value<String> targetName;
  final Value<int> quantity;
  const BombExplosionEventDestroyedObjectsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.targetName = const Value.absent(),
    this.quantity = const Value.absent(),
  });
  BombExplosionEventDestroyedObjectsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String targetType,
    required String targetId,
    required String targetName,
    required int quantity,
  }) : gameEventId = Value(gameEventId),
       targetType = Value(targetType),
       targetId = Value(targetId),
       targetName = Value(targetName),
       quantity = Value(quantity);
  static Insertable<BombExplosionEventDestroyedObject> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? targetType,
    Expression<String>? targetId,
    Expression<String>? targetName,
    Expression<int>? quantity,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (targetName != null) 'target_name': targetName,
      if (quantity != null) 'quantity': quantity,
    });
  }

  BombExplosionEventDestroyedObjectsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? targetType,
    Value<String>? targetId,
    Value<String>? targetName,
    Value<int>? quantity,
  }) {
    return BombExplosionEventDestroyedObjectsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      targetName: targetName ?? this.targetName,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (targetName.present) {
      map['target_name'] = Variable<String>(targetName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BombExplosionEventDestroyedObjectsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('targetName: $targetName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }
}

class $BombExplosionEventDropsTable extends BombExplosionEventDrops
    with TableInfo<$BombExplosionEventDropsTable, BombExplosionEventDrop> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BombExplosionEventDropsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    gameEventId,
    itemId,
    itemName,
    quantity,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bomb_explosion_event_drops';
  @override
  VerificationContext validateIntegrity(
    Insertable<BombExplosionEventDrop> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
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
  BombExplosionEventDrop map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BombExplosionEventDrop(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $BombExplosionEventDropsTable createAlias(String alias) {
    return $BombExplosionEventDropsTable(attachedDatabase, alias);
  }
}

class BombExplosionEventDrop extends DataClass
    implements Insertable<BombExplosionEventDrop> {
  final int id;
  final int gameEventId;
  final String itemId;
  final String itemName;
  final int quantity;
  const BombExplosionEventDrop({
    required this.id,
    required this.gameEventId,
    required this.itemId,
    required this.itemName,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  BombExplosionEventDropsCompanion toCompanion(bool nullToAbsent) {
    return BombExplosionEventDropsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quantity: Value(quantity),
    );
  }

  factory BombExplosionEventDrop.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BombExplosionEventDrop(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  BombExplosionEventDrop copyWith({
    int? id,
    int? gameEventId,
    String? itemId,
    String? itemName,
    int? quantity,
  }) => BombExplosionEventDrop(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quantity: quantity ?? this.quantity,
  );
  BombExplosionEventDrop copyWithCompanion(
    BombExplosionEventDropsCompanion data,
  ) {
    return BombExplosionEventDrop(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BombExplosionEventDrop(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gameEventId, itemId, itemName, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BombExplosionEventDrop &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quantity == this.quantity);
}

class BombExplosionEventDropsCompanion
    extends UpdateCompanion<BombExplosionEventDrop> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quantity;
  const BombExplosionEventDropsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quantity = const Value.absent(),
  });
  BombExplosionEventDropsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String itemId,
    required String itemName,
    required int quantity,
  }) : gameEventId = Value(gameEventId),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quantity = Value(quantity);
  static Insertable<BombExplosionEventDrop> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quantity,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quantity != null) 'quantity': quantity,
    });
  }

  BombExplosionEventDropsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quantity,
  }) {
    return BombExplosionEventDropsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BombExplosionEventDropsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }
}

class $NpcGiftEventDetailsTable extends NpcGiftEventDetails
    with TableInfo<$NpcGiftEventDetailsTable, NpcGiftEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NpcGiftEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcIdMeta = const VerificationMeta('npcId');
  @override
  late final GeneratedColumn<String> npcId = GeneratedColumn<String>(
    'npc_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcNameMeta = const VerificationMeta(
    'npcName',
  );
  @override
  late final GeneratedColumn<String> npcName = GeneratedColumn<String>(
    'npc_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemNameMeta = const VerificationMeta(
    'itemName',
  );
  @override
  late final GeneratedColumn<String> itemName = GeneratedColumn<String>(
    'item_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reactionMeta = const VerificationMeta(
    'reaction',
  );
  @override
  late final GeneratedColumn<String> reaction = GeneratedColumn<String>(
    'reaction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseTextMeta = const VerificationMeta(
    'responseText',
  );
  @override
  late final GeneratedColumn<String> responseText = GeneratedColumn<String>(
    'response_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    npcId,
    npcName,
    itemId,
    itemName,
    quality,
    reaction,
    responseText,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'npc_gift_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<NpcGiftEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('npc_id')) {
      context.handle(
        _npcIdMeta,
        npcId.isAcceptableOrUnknown(data['npc_id']!, _npcIdMeta),
      );
    } else if (isInserting) {
      context.missing(_npcIdMeta);
    }
    if (data.containsKey('npc_name')) {
      context.handle(
        _npcNameMeta,
        npcName.isAcceptableOrUnknown(data['npc_name']!, _npcNameMeta),
      );
    } else if (isInserting) {
      context.missing(_npcNameMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_name')) {
      context.handle(
        _itemNameMeta,
        itemName.isAcceptableOrUnknown(data['item_name']!, _itemNameMeta),
      );
    } else if (isInserting) {
      context.missing(_itemNameMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('reaction')) {
      context.handle(
        _reactionMeta,
        reaction.isAcceptableOrUnknown(data['reaction']!, _reactionMeta),
      );
    } else if (isInserting) {
      context.missing(_reactionMeta);
    }
    if (data.containsKey('response_text')) {
      context.handle(
        _responseTextMeta,
        responseText.isAcceptableOrUnknown(
          data['response_text']!,
          _responseTextMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NpcGiftEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NpcGiftEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      npcId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_id'],
      )!,
      npcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_name'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      itemName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_name'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      reaction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reaction'],
      )!,
      responseText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_text'],
      ),
    );
  }

  @override
  $NpcGiftEventDetailsTable createAlias(String alias) {
    return $NpcGiftEventDetailsTable(attachedDatabase, alias);
  }
}

class NpcGiftEventDetail extends DataClass
    implements Insertable<NpcGiftEventDetail> {
  final int id;
  final int gameEventId;
  final String npcId;
  final String npcName;
  final String itemId;
  final String itemName;
  final int quality;
  final String reaction;
  final String? responseText;
  const NpcGiftEventDetail({
    required this.id,
    required this.gameEventId,
    required this.npcId,
    required this.npcName,
    required this.itemId,
    required this.itemName,
    required this.quality,
    required this.reaction,
    this.responseText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['npc_id'] = Variable<String>(npcId);
    map['npc_name'] = Variable<String>(npcName);
    map['item_id'] = Variable<String>(itemId);
    map['item_name'] = Variable<String>(itemName);
    map['quality'] = Variable<int>(quality);
    map['reaction'] = Variable<String>(reaction);
    if (!nullToAbsent || responseText != null) {
      map['response_text'] = Variable<String>(responseText);
    }
    return map;
  }

  NpcGiftEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return NpcGiftEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      npcId: Value(npcId),
      npcName: Value(npcName),
      itemId: Value(itemId),
      itemName: Value(itemName),
      quality: Value(quality),
      reaction: Value(reaction),
      responseText: responseText == null && nullToAbsent
          ? const Value.absent()
          : Value(responseText),
    );
  }

  factory NpcGiftEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NpcGiftEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      npcId: serializer.fromJson<String>(json['npcId']),
      npcName: serializer.fromJson<String>(json['npcName']),
      itemId: serializer.fromJson<String>(json['itemId']),
      itemName: serializer.fromJson<String>(json['itemName']),
      quality: serializer.fromJson<int>(json['quality']),
      reaction: serializer.fromJson<String>(json['reaction']),
      responseText: serializer.fromJson<String?>(json['responseText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'npcId': serializer.toJson<String>(npcId),
      'npcName': serializer.toJson<String>(npcName),
      'itemId': serializer.toJson<String>(itemId),
      'itemName': serializer.toJson<String>(itemName),
      'quality': serializer.toJson<int>(quality),
      'reaction': serializer.toJson<String>(reaction),
      'responseText': serializer.toJson<String?>(responseText),
    };
  }

  NpcGiftEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? npcId,
    String? npcName,
    String? itemId,
    String? itemName,
    int? quality,
    String? reaction,
    Value<String?> responseText = const Value.absent(),
  }) => NpcGiftEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    npcId: npcId ?? this.npcId,
    npcName: npcName ?? this.npcName,
    itemId: itemId ?? this.itemId,
    itemName: itemName ?? this.itemName,
    quality: quality ?? this.quality,
    reaction: reaction ?? this.reaction,
    responseText: responseText.present ? responseText.value : this.responseText,
  );
  NpcGiftEventDetail copyWithCompanion(NpcGiftEventDetailsCompanion data) {
    return NpcGiftEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      npcId: data.npcId.present ? data.npcId.value : this.npcId,
      npcName: data.npcName.present ? data.npcName.value : this.npcName,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      itemName: data.itemName.present ? data.itemName.value : this.itemName,
      quality: data.quality.present ? data.quality.value : this.quality,
      reaction: data.reaction.present ? data.reaction.value : this.reaction,
      responseText: data.responseText.present
          ? data.responseText.value
          : this.responseText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NpcGiftEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('npcId: $npcId, ')
          ..write('npcName: $npcName, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quality: $quality, ')
          ..write('reaction: $reaction, ')
          ..write('responseText: $responseText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    npcId,
    npcName,
    itemId,
    itemName,
    quality,
    reaction,
    responseText,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NpcGiftEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.npcId == this.npcId &&
          other.npcName == this.npcName &&
          other.itemId == this.itemId &&
          other.itemName == this.itemName &&
          other.quality == this.quality &&
          other.reaction == this.reaction &&
          other.responseText == this.responseText);
}

class NpcGiftEventDetailsCompanion extends UpdateCompanion<NpcGiftEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> npcId;
  final Value<String> npcName;
  final Value<String> itemId;
  final Value<String> itemName;
  final Value<int> quality;
  final Value<String> reaction;
  final Value<String?> responseText;
  const NpcGiftEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.npcId = const Value.absent(),
    this.npcName = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemName = const Value.absent(),
    this.quality = const Value.absent(),
    this.reaction = const Value.absent(),
    this.responseText = const Value.absent(),
  });
  NpcGiftEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String npcId,
    required String npcName,
    required String itemId,
    required String itemName,
    required int quality,
    required String reaction,
    this.responseText = const Value.absent(),
  }) : gameEventId = Value(gameEventId),
       npcId = Value(npcId),
       npcName = Value(npcName),
       itemId = Value(itemId),
       itemName = Value(itemName),
       quality = Value(quality),
       reaction = Value(reaction);
  static Insertable<NpcGiftEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? npcId,
    Expression<String>? npcName,
    Expression<String>? itemId,
    Expression<String>? itemName,
    Expression<int>? quality,
    Expression<String>? reaction,
    Expression<String>? responseText,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (npcId != null) 'npc_id': npcId,
      if (npcName != null) 'npc_name': npcName,
      if (itemId != null) 'item_id': itemId,
      if (itemName != null) 'item_name': itemName,
      if (quality != null) 'quality': quality,
      if (reaction != null) 'reaction': reaction,
      if (responseText != null) 'response_text': responseText,
    });
  }

  NpcGiftEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? npcId,
    Value<String>? npcName,
    Value<String>? itemId,
    Value<String>? itemName,
    Value<int>? quality,
    Value<String>? reaction,
    Value<String?>? responseText,
  }) {
    return NpcGiftEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      npcId: npcId ?? this.npcId,
      npcName: npcName ?? this.npcName,
      itemId: itemId ?? this.itemId,
      itemName: itemName ?? this.itemName,
      quality: quality ?? this.quality,
      reaction: reaction ?? this.reaction,
      responseText: responseText ?? this.responseText,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (npcId.present) {
      map['npc_id'] = Variable<String>(npcId.value);
    }
    if (npcName.present) {
      map['npc_name'] = Variable<String>(npcName.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (itemName.present) {
      map['item_name'] = Variable<String>(itemName.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (reaction.present) {
      map['reaction'] = Variable<String>(reaction.value);
    }
    if (responseText.present) {
      map['response_text'] = Variable<String>(responseText.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NpcGiftEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('npcId: $npcId, ')
          ..write('npcName: $npcName, ')
          ..write('itemId: $itemId, ')
          ..write('itemName: $itemName, ')
          ..write('quality: $quality, ')
          ..write('reaction: $reaction, ')
          ..write('responseText: $responseText')
          ..write(')'))
        .toString();
  }
}

class $NpcFriendshipChangedEventDetailsTable
    extends NpcFriendshipChangedEventDetails
    with
        TableInfo<
          $NpcFriendshipChangedEventDetailsTable,
          NpcFriendshipChangedEventDetail
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NpcFriendshipChangedEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcIdMeta = const VerificationMeta('npcId');
  @override
  late final GeneratedColumn<String> npcId = GeneratedColumn<String>(
    'npc_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcNameMeta = const VerificationMeta(
    'npcName',
  );
  @override
  late final GeneratedColumn<String> npcName = GeneratedColumn<String>(
    'npc_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _friendshipBeforeMeta = const VerificationMeta(
    'friendshipBefore',
  );
  @override
  late final GeneratedColumn<int> friendshipBefore = GeneratedColumn<int>(
    'friendship_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _friendshipAfterMeta = const VerificationMeta(
    'friendshipAfter',
  );
  @override
  late final GeneratedColumn<int> friendshipAfter = GeneratedColumn<int>(
    'friendship_after',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _friendshipChangeMeta = const VerificationMeta(
    'friendshipChange',
  );
  @override
  late final GeneratedColumn<int> friendshipChange = GeneratedColumn<int>(
    'friendship_change',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changeReasonMeta = const VerificationMeta(
    'changeReason',
  );
  @override
  late final GeneratedColumn<String> changeReason = GeneratedColumn<String>(
    'change_reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    npcId,
    npcName,
    friendshipBefore,
    friendshipAfter,
    friendshipChange,
    changeReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'npc_friendship_changed_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<NpcFriendshipChangedEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('npc_id')) {
      context.handle(
        _npcIdMeta,
        npcId.isAcceptableOrUnknown(data['npc_id']!, _npcIdMeta),
      );
    } else if (isInserting) {
      context.missing(_npcIdMeta);
    }
    if (data.containsKey('npc_name')) {
      context.handle(
        _npcNameMeta,
        npcName.isAcceptableOrUnknown(data['npc_name']!, _npcNameMeta),
      );
    } else if (isInserting) {
      context.missing(_npcNameMeta);
    }
    if (data.containsKey('friendship_before')) {
      context.handle(
        _friendshipBeforeMeta,
        friendshipBefore.isAcceptableOrUnknown(
          data['friendship_before']!,
          _friendshipBeforeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_friendshipBeforeMeta);
    }
    if (data.containsKey('friendship_after')) {
      context.handle(
        _friendshipAfterMeta,
        friendshipAfter.isAcceptableOrUnknown(
          data['friendship_after']!,
          _friendshipAfterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_friendshipAfterMeta);
    }
    if (data.containsKey('friendship_change')) {
      context.handle(
        _friendshipChangeMeta,
        friendshipChange.isAcceptableOrUnknown(
          data['friendship_change']!,
          _friendshipChangeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_friendshipChangeMeta);
    }
    if (data.containsKey('change_reason')) {
      context.handle(
        _changeReasonMeta,
        changeReason.isAcceptableOrUnknown(
          data['change_reason']!,
          _changeReasonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_changeReasonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NpcFriendshipChangedEventDetail map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NpcFriendshipChangedEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      npcId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_id'],
      )!,
      npcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_name'],
      )!,
      friendshipBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}friendship_before'],
      )!,
      friendshipAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}friendship_after'],
      )!,
      friendshipChange: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}friendship_change'],
      )!,
      changeReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_reason'],
      )!,
    );
  }

  @override
  $NpcFriendshipChangedEventDetailsTable createAlias(String alias) {
    return $NpcFriendshipChangedEventDetailsTable(attachedDatabase, alias);
  }
}

class NpcFriendshipChangedEventDetail extends DataClass
    implements Insertable<NpcFriendshipChangedEventDetail> {
  final int id;
  final int gameEventId;
  final String npcId;
  final String npcName;
  final int friendshipBefore;
  final int friendshipAfter;
  final int friendshipChange;
  final String changeReason;
  const NpcFriendshipChangedEventDetail({
    required this.id,
    required this.gameEventId,
    required this.npcId,
    required this.npcName,
    required this.friendshipBefore,
    required this.friendshipAfter,
    required this.friendshipChange,
    required this.changeReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['npc_id'] = Variable<String>(npcId);
    map['npc_name'] = Variable<String>(npcName);
    map['friendship_before'] = Variable<int>(friendshipBefore);
    map['friendship_after'] = Variable<int>(friendshipAfter);
    map['friendship_change'] = Variable<int>(friendshipChange);
    map['change_reason'] = Variable<String>(changeReason);
    return map;
  }

  NpcFriendshipChangedEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return NpcFriendshipChangedEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      npcId: Value(npcId),
      npcName: Value(npcName),
      friendshipBefore: Value(friendshipBefore),
      friendshipAfter: Value(friendshipAfter),
      friendshipChange: Value(friendshipChange),
      changeReason: Value(changeReason),
    );
  }

  factory NpcFriendshipChangedEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NpcFriendshipChangedEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      npcId: serializer.fromJson<String>(json['npcId']),
      npcName: serializer.fromJson<String>(json['npcName']),
      friendshipBefore: serializer.fromJson<int>(json['friendshipBefore']),
      friendshipAfter: serializer.fromJson<int>(json['friendshipAfter']),
      friendshipChange: serializer.fromJson<int>(json['friendshipChange']),
      changeReason: serializer.fromJson<String>(json['changeReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'npcId': serializer.toJson<String>(npcId),
      'npcName': serializer.toJson<String>(npcName),
      'friendshipBefore': serializer.toJson<int>(friendshipBefore),
      'friendshipAfter': serializer.toJson<int>(friendshipAfter),
      'friendshipChange': serializer.toJson<int>(friendshipChange),
      'changeReason': serializer.toJson<String>(changeReason),
    };
  }

  NpcFriendshipChangedEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? npcId,
    String? npcName,
    int? friendshipBefore,
    int? friendshipAfter,
    int? friendshipChange,
    String? changeReason,
  }) => NpcFriendshipChangedEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    npcId: npcId ?? this.npcId,
    npcName: npcName ?? this.npcName,
    friendshipBefore: friendshipBefore ?? this.friendshipBefore,
    friendshipAfter: friendshipAfter ?? this.friendshipAfter,
    friendshipChange: friendshipChange ?? this.friendshipChange,
    changeReason: changeReason ?? this.changeReason,
  );
  NpcFriendshipChangedEventDetail copyWithCompanion(
    NpcFriendshipChangedEventDetailsCompanion data,
  ) {
    return NpcFriendshipChangedEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      npcId: data.npcId.present ? data.npcId.value : this.npcId,
      npcName: data.npcName.present ? data.npcName.value : this.npcName,
      friendshipBefore: data.friendshipBefore.present
          ? data.friendshipBefore.value
          : this.friendshipBefore,
      friendshipAfter: data.friendshipAfter.present
          ? data.friendshipAfter.value
          : this.friendshipAfter,
      friendshipChange: data.friendshipChange.present
          ? data.friendshipChange.value
          : this.friendshipChange,
      changeReason: data.changeReason.present
          ? data.changeReason.value
          : this.changeReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NpcFriendshipChangedEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('npcId: $npcId, ')
          ..write('npcName: $npcName, ')
          ..write('friendshipBefore: $friendshipBefore, ')
          ..write('friendshipAfter: $friendshipAfter, ')
          ..write('friendshipChange: $friendshipChange, ')
          ..write('changeReason: $changeReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    npcId,
    npcName,
    friendshipBefore,
    friendshipAfter,
    friendshipChange,
    changeReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NpcFriendshipChangedEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.npcId == this.npcId &&
          other.npcName == this.npcName &&
          other.friendshipBefore == this.friendshipBefore &&
          other.friendshipAfter == this.friendshipAfter &&
          other.friendshipChange == this.friendshipChange &&
          other.changeReason == this.changeReason);
}

class NpcFriendshipChangedEventDetailsCompanion
    extends UpdateCompanion<NpcFriendshipChangedEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> npcId;
  final Value<String> npcName;
  final Value<int> friendshipBefore;
  final Value<int> friendshipAfter;
  final Value<int> friendshipChange;
  final Value<String> changeReason;
  const NpcFriendshipChangedEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.npcId = const Value.absent(),
    this.npcName = const Value.absent(),
    this.friendshipBefore = const Value.absent(),
    this.friendshipAfter = const Value.absent(),
    this.friendshipChange = const Value.absent(),
    this.changeReason = const Value.absent(),
  });
  NpcFriendshipChangedEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String npcId,
    required String npcName,
    required int friendshipBefore,
    required int friendshipAfter,
    required int friendshipChange,
    required String changeReason,
  }) : gameEventId = Value(gameEventId),
       npcId = Value(npcId),
       npcName = Value(npcName),
       friendshipBefore = Value(friendshipBefore),
       friendshipAfter = Value(friendshipAfter),
       friendshipChange = Value(friendshipChange),
       changeReason = Value(changeReason);
  static Insertable<NpcFriendshipChangedEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? npcId,
    Expression<String>? npcName,
    Expression<int>? friendshipBefore,
    Expression<int>? friendshipAfter,
    Expression<int>? friendshipChange,
    Expression<String>? changeReason,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (npcId != null) 'npc_id': npcId,
      if (npcName != null) 'npc_name': npcName,
      if (friendshipBefore != null) 'friendship_before': friendshipBefore,
      if (friendshipAfter != null) 'friendship_after': friendshipAfter,
      if (friendshipChange != null) 'friendship_change': friendshipChange,
      if (changeReason != null) 'change_reason': changeReason,
    });
  }

  NpcFriendshipChangedEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? npcId,
    Value<String>? npcName,
    Value<int>? friendshipBefore,
    Value<int>? friendshipAfter,
    Value<int>? friendshipChange,
    Value<String>? changeReason,
  }) {
    return NpcFriendshipChangedEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      npcId: npcId ?? this.npcId,
      npcName: npcName ?? this.npcName,
      friendshipBefore: friendshipBefore ?? this.friendshipBefore,
      friendshipAfter: friendshipAfter ?? this.friendshipAfter,
      friendshipChange: friendshipChange ?? this.friendshipChange,
      changeReason: changeReason ?? this.changeReason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (npcId.present) {
      map['npc_id'] = Variable<String>(npcId.value);
    }
    if (npcName.present) {
      map['npc_name'] = Variable<String>(npcName.value);
    }
    if (friendshipBefore.present) {
      map['friendship_before'] = Variable<int>(friendshipBefore.value);
    }
    if (friendshipAfter.present) {
      map['friendship_after'] = Variable<int>(friendshipAfter.value);
    }
    if (friendshipChange.present) {
      map['friendship_change'] = Variable<int>(friendshipChange.value);
    }
    if (changeReason.present) {
      map['change_reason'] = Variable<String>(changeReason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NpcFriendshipChangedEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('npcId: $npcId, ')
          ..write('npcName: $npcName, ')
          ..write('friendshipBefore: $friendshipBefore, ')
          ..write('friendshipAfter: $friendshipAfter, ')
          ..write('friendshipChange: $friendshipChange, ')
          ..write('changeReason: $changeReason')
          ..write(')'))
        .toString();
  }
}

class $NpcHeartEventDetailsTable extends NpcHeartEventDetails
    with TableInfo<$NpcHeartEventDetailsTable, NpcHeartEventDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NpcHeartEventDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _gameEventIdMeta = const VerificationMeta(
    'gameEventId',
  );
  @override
  late final GeneratedColumn<int> gameEventId = GeneratedColumn<int>(
    'game_event_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcIdMeta = const VerificationMeta('npcId');
  @override
  late final GeneratedColumn<String> npcId = GeneratedColumn<String>(
    'npc_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _npcNameMeta = const VerificationMeta(
    'npcName',
  );
  @override
  late final GeneratedColumn<String> npcName = GeneratedColumn<String>(
    'npc_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heartPointsMeta = const VerificationMeta(
    'heartPoints',
  );
  @override
  late final GeneratedColumn<int> heartPoints = GeneratedColumn<int>(
    'heart_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heartLevelEventMeta = const VerificationMeta(
    'heartLevelEvent',
  );
  @override
  late final GeneratedColumn<int> heartLevelEvent = GeneratedColumn<int>(
    'heart_level_event',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    gameEventId,
    npcId,
    npcName,
    heartPoints,
    heartLevelEvent,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'npc_heart_event_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<NpcHeartEventDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('game_event_id')) {
      context.handle(
        _gameEventIdMeta,
        gameEventId.isAcceptableOrUnknown(
          data['game_event_id']!,
          _gameEventIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gameEventIdMeta);
    }
    if (data.containsKey('npc_id')) {
      context.handle(
        _npcIdMeta,
        npcId.isAcceptableOrUnknown(data['npc_id']!, _npcIdMeta),
      );
    } else if (isInserting) {
      context.missing(_npcIdMeta);
    }
    if (data.containsKey('npc_name')) {
      context.handle(
        _npcNameMeta,
        npcName.isAcceptableOrUnknown(data['npc_name']!, _npcNameMeta),
      );
    } else if (isInserting) {
      context.missing(_npcNameMeta);
    }
    if (data.containsKey('heart_points')) {
      context.handle(
        _heartPointsMeta,
        heartPoints.isAcceptableOrUnknown(
          data['heart_points']!,
          _heartPointsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_heartPointsMeta);
    }
    if (data.containsKey('heart_level_event')) {
      context.handle(
        _heartLevelEventMeta,
        heartLevelEvent.isAcceptableOrUnknown(
          data['heart_level_event']!,
          _heartLevelEventMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_heartLevelEventMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NpcHeartEventDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NpcHeartEventDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      gameEventId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}game_event_id'],
      )!,
      npcId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_id'],
      )!,
      npcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npc_name'],
      )!,
      heartPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}heart_points'],
      )!,
      heartLevelEvent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}heart_level_event'],
      )!,
    );
  }

  @override
  $NpcHeartEventDetailsTable createAlias(String alias) {
    return $NpcHeartEventDetailsTable(attachedDatabase, alias);
  }
}

class NpcHeartEventDetail extends DataClass
    implements Insertable<NpcHeartEventDetail> {
  final int id;
  final int gameEventId;
  final String npcId;
  final String npcName;
  final int heartPoints;
  final int heartLevelEvent;
  const NpcHeartEventDetail({
    required this.id,
    required this.gameEventId,
    required this.npcId,
    required this.npcName,
    required this.heartPoints,
    required this.heartLevelEvent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['game_event_id'] = Variable<int>(gameEventId);
    map['npc_id'] = Variable<String>(npcId);
    map['npc_name'] = Variable<String>(npcName);
    map['heart_points'] = Variable<int>(heartPoints);
    map['heart_level_event'] = Variable<int>(heartLevelEvent);
    return map;
  }

  NpcHeartEventDetailsCompanion toCompanion(bool nullToAbsent) {
    return NpcHeartEventDetailsCompanion(
      id: Value(id),
      gameEventId: Value(gameEventId),
      npcId: Value(npcId),
      npcName: Value(npcName),
      heartPoints: Value(heartPoints),
      heartLevelEvent: Value(heartLevelEvent),
    );
  }

  factory NpcHeartEventDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NpcHeartEventDetail(
      id: serializer.fromJson<int>(json['id']),
      gameEventId: serializer.fromJson<int>(json['gameEventId']),
      npcId: serializer.fromJson<String>(json['npcId']),
      npcName: serializer.fromJson<String>(json['npcName']),
      heartPoints: serializer.fromJson<int>(json['heartPoints']),
      heartLevelEvent: serializer.fromJson<int>(json['heartLevelEvent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'gameEventId': serializer.toJson<int>(gameEventId),
      'npcId': serializer.toJson<String>(npcId),
      'npcName': serializer.toJson<String>(npcName),
      'heartPoints': serializer.toJson<int>(heartPoints),
      'heartLevelEvent': serializer.toJson<int>(heartLevelEvent),
    };
  }

  NpcHeartEventDetail copyWith({
    int? id,
    int? gameEventId,
    String? npcId,
    String? npcName,
    int? heartPoints,
    int? heartLevelEvent,
  }) => NpcHeartEventDetail(
    id: id ?? this.id,
    gameEventId: gameEventId ?? this.gameEventId,
    npcId: npcId ?? this.npcId,
    npcName: npcName ?? this.npcName,
    heartPoints: heartPoints ?? this.heartPoints,
    heartLevelEvent: heartLevelEvent ?? this.heartLevelEvent,
  );
  NpcHeartEventDetail copyWithCompanion(NpcHeartEventDetailsCompanion data) {
    return NpcHeartEventDetail(
      id: data.id.present ? data.id.value : this.id,
      gameEventId: data.gameEventId.present
          ? data.gameEventId.value
          : this.gameEventId,
      npcId: data.npcId.present ? data.npcId.value : this.npcId,
      npcName: data.npcName.present ? data.npcName.value : this.npcName,
      heartPoints: data.heartPoints.present
          ? data.heartPoints.value
          : this.heartPoints,
      heartLevelEvent: data.heartLevelEvent.present
          ? data.heartLevelEvent.value
          : this.heartLevelEvent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NpcHeartEventDetail(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('npcId: $npcId, ')
          ..write('npcName: $npcName, ')
          ..write('heartPoints: $heartPoints, ')
          ..write('heartLevelEvent: $heartLevelEvent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    gameEventId,
    npcId,
    npcName,
    heartPoints,
    heartLevelEvent,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NpcHeartEventDetail &&
          other.id == this.id &&
          other.gameEventId == this.gameEventId &&
          other.npcId == this.npcId &&
          other.npcName == this.npcName &&
          other.heartPoints == this.heartPoints &&
          other.heartLevelEvent == this.heartLevelEvent);
}

class NpcHeartEventDetailsCompanion
    extends UpdateCompanion<NpcHeartEventDetail> {
  final Value<int> id;
  final Value<int> gameEventId;
  final Value<String> npcId;
  final Value<String> npcName;
  final Value<int> heartPoints;
  final Value<int> heartLevelEvent;
  const NpcHeartEventDetailsCompanion({
    this.id = const Value.absent(),
    this.gameEventId = const Value.absent(),
    this.npcId = const Value.absent(),
    this.npcName = const Value.absent(),
    this.heartPoints = const Value.absent(),
    this.heartLevelEvent = const Value.absent(),
  });
  NpcHeartEventDetailsCompanion.insert({
    this.id = const Value.absent(),
    required int gameEventId,
    required String npcId,
    required String npcName,
    required int heartPoints,
    required int heartLevelEvent,
  }) : gameEventId = Value(gameEventId),
       npcId = Value(npcId),
       npcName = Value(npcName),
       heartPoints = Value(heartPoints),
       heartLevelEvent = Value(heartLevelEvent);
  static Insertable<NpcHeartEventDetail> custom({
    Expression<int>? id,
    Expression<int>? gameEventId,
    Expression<String>? npcId,
    Expression<String>? npcName,
    Expression<int>? heartPoints,
    Expression<int>? heartLevelEvent,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameEventId != null) 'game_event_id': gameEventId,
      if (npcId != null) 'npc_id': npcId,
      if (npcName != null) 'npc_name': npcName,
      if (heartPoints != null) 'heart_points': heartPoints,
      if (heartLevelEvent != null) 'heart_level_event': heartLevelEvent,
    });
  }

  NpcHeartEventDetailsCompanion copyWith({
    Value<int>? id,
    Value<int>? gameEventId,
    Value<String>? npcId,
    Value<String>? npcName,
    Value<int>? heartPoints,
    Value<int>? heartLevelEvent,
  }) {
    return NpcHeartEventDetailsCompanion(
      id: id ?? this.id,
      gameEventId: gameEventId ?? this.gameEventId,
      npcId: npcId ?? this.npcId,
      npcName: npcName ?? this.npcName,
      heartPoints: heartPoints ?? this.heartPoints,
      heartLevelEvent: heartLevelEvent ?? this.heartLevelEvent,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (gameEventId.present) {
      map['game_event_id'] = Variable<int>(gameEventId.value);
    }
    if (npcId.present) {
      map['npc_id'] = Variable<String>(npcId.value);
    }
    if (npcName.present) {
      map['npc_name'] = Variable<String>(npcName.value);
    }
    if (heartPoints.present) {
      map['heart_points'] = Variable<int>(heartPoints.value);
    }
    if (heartLevelEvent.present) {
      map['heart_level_event'] = Variable<int>(heartLevelEvent.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NpcHeartEventDetailsCompanion(')
          ..write('id: $id, ')
          ..write('gameEventId: $gameEventId, ')
          ..write('npcId: $npcId, ')
          ..write('npcName: $npcName, ')
          ..write('heartPoints: $heartPoints, ')
          ..write('heartLevelEvent: $heartLevelEvent')
          ..write(')'))
        .toString();
  }
}

abstract class _$LifeLogDatabase extends GeneratedDatabase {
  _$LifeLogDatabase(QueryExecutor e) : super(e);
  $LifeLogDatabaseManager get managers => $LifeLogDatabaseManager(this);
  late final $GameEventsTable gameEvents = $GameEventsTable(this);
  late final $NpcDialogueEventDetailsTable npcDialogueEventDetails =
      $NpcDialogueEventDetailsTable(this);
  late final $HoeDiggingEventDetailsTable hoeDiggingEventDetails =
      $HoeDiggingEventDetailsTable(this);
  late final $HoeDiggingEventDropsTable hoeDiggingEventDrops =
      $HoeDiggingEventDropsTable(this);
  late final $ItemPurchasedEventDetailsTable itemPurchasedEventDetails =
      $ItemPurchasedEventDetailsTable(this);
  late final $ItemSoldEventDetailsTable itemSoldEventDetails =
      $ItemSoldEventDetailsTable(this);
  late final $TrashCanSearchEventDetailsTable trashCanSearchEventDetails =
      $TrashCanSearchEventDetailsTable(this);
  late final $CropPlantingEventDetailsTable cropPlantingEventDetails =
      $CropPlantingEventDetailsTable(this);
  late final $CropWateringEventDetailsTable cropWateringEventDetails =
      $CropWateringEventDetailsTable(this);
  late final $CropFertilizingEventDetailsTable cropFertilizingEventDetails =
      $CropFertilizingEventDetailsTable(this);
  late final $TreePlantingEventDetailsTable treePlantingEventDetails =
      $TreePlantingEventDetailsTable(this);
  late final $GrassPlantingEventDetailsTable grassPlantingEventDetails =
      $GrassPlantingEventDetailsTable(this);
  late final $CropHarvestEventDetailsTable cropHarvestEventDetails =
      $CropHarvestEventDetailsTable(this);
  late final $FishCaughtEventDetailsTable fishCaughtEventDetails =
      $FishCaughtEventDetailsTable(this);
  late final $FishCaughtEventTreasuresTable fishCaughtEventTreasures =
      $FishCaughtEventTreasuresTable(this);
  late final $ForageCollectedEventDetailsTable forageCollectedEventDetails =
      $ForageCollectedEventDetailsTable(this);
  late final $TreeChoppedEventDetailsTable treeChoppedEventDetails =
      $TreeChoppedEventDetailsTable(this);
  late final $TreeChoppedEventDropsTable treeChoppedEventDrops =
      $TreeChoppedEventDropsTable(this);
  late final $OreMinedEventDetailsTable oreMinedEventDetails =
      $OreMinedEventDetailsTable(this);
  late final $OreMinedEventDropsTable oreMinedEventDrops =
      $OreMinedEventDropsTable(this);
  late final $MuseumDonationEventDetailsTable museumDonationEventDetails =
      $MuseumDonationEventDetailsTable(this);
  late final $MuseumDonationEventRewardTable museumDonationEventReward =
      $MuseumDonationEventRewardTable(this);
  late final $QuestEventDetailsTable questEventDetails =
      $QuestEventDetailsTable(this);
  late final $QuestEventRewardsTable questEventRewards =
      $QuestEventRewardsTable(this);
  late final $ItemCraftedEventDetailsTable itemCraftedEventDetails =
      $ItemCraftedEventDetailsTable(this);
  late final $ItemCookedEventDetailsTable itemCookedEventDetails =
      $ItemCookedEventDetailsTable(this);
  late final $MonsterDefeatedEventDetailsTable monsterDefeatedEventDetails =
      $MonsterDefeatedEventDetailsTable(this);
  late final $MonsterDefeatedEventDropsTable monsterDefeatedEventDrops =
      $MonsterDefeatedEventDropsTable(this);
  late final $PlayerFaintedEventDetailsTable playerFaintedEventDetails =
      $PlayerFaintedEventDetailsTable(this);
  late final $PlayerFaintedEventLostItemsTable playerFaintedEventLostItems =
      $PlayerFaintedEventLostItemsTable(this);
  late final $MilestoneEventDetailsTable milestoneEventDetails =
      $MilestoneEventDetailsTable(this);
  late final $MilestoneEventRewardsTable milestoneEventRewards =
      $MilestoneEventRewardsTable(this);
  late final $ArtisanGoodsHarvestEventDetailsTable
  artisanGoodsHarvestEventDetails = $ArtisanGoodsHarvestEventDetailsTable(this);
  late final $AnimalPettedEventDetailsTable animalPettedEventDetails =
      $AnimalPettedEventDetailsTable(this);
  late final $AnimalProduceCollectedEventDetailsTable
  animalProduceCollectedEventDetails = $AnimalProduceCollectedEventDetailsTable(
    this,
  );
  late final $SkillLevelUpEventDetailsTable skillLevelUpEventDetails =
      $SkillLevelUpEventDetailsTable(this);
  late final $BombExplosionEventDetailsTable bombExplosionEventDetails =
      $BombExplosionEventDetailsTable(this);
  late final $BombExplosionEventDestroyedObjectsTable
  bombExplosionEventDestroyedObjects = $BombExplosionEventDestroyedObjectsTable(
    this,
  );
  late final $BombExplosionEventDropsTable bombExplosionEventDrops =
      $BombExplosionEventDropsTable(this);
  late final $NpcGiftEventDetailsTable npcGiftEventDetails =
      $NpcGiftEventDetailsTable(this);
  late final $NpcFriendshipChangedEventDetailsTable
  npcFriendshipChangedEventDetails = $NpcFriendshipChangedEventDetailsTable(
    this,
  );
  late final $NpcHeartEventDetailsTable npcHeartEventDetails =
      $NpcHeartEventDetailsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    gameEvents,
    npcDialogueEventDetails,
    hoeDiggingEventDetails,
    hoeDiggingEventDrops,
    itemPurchasedEventDetails,
    itemSoldEventDetails,
    trashCanSearchEventDetails,
    cropPlantingEventDetails,
    cropWateringEventDetails,
    cropFertilizingEventDetails,
    treePlantingEventDetails,
    grassPlantingEventDetails,
    cropHarvestEventDetails,
    fishCaughtEventDetails,
    fishCaughtEventTreasures,
    forageCollectedEventDetails,
    treeChoppedEventDetails,
    treeChoppedEventDrops,
    oreMinedEventDetails,
    oreMinedEventDrops,
    museumDonationEventDetails,
    museumDonationEventReward,
    questEventDetails,
    questEventRewards,
    itemCraftedEventDetails,
    itemCookedEventDetails,
    monsterDefeatedEventDetails,
    monsterDefeatedEventDrops,
    playerFaintedEventDetails,
    playerFaintedEventLostItems,
    milestoneEventDetails,
    milestoneEventRewards,
    artisanGoodsHarvestEventDetails,
    animalPettedEventDetails,
    animalProduceCollectedEventDetails,
    skillLevelUpEventDetails,
    bombExplosionEventDetails,
    bombExplosionEventDestroyedObjects,
    bombExplosionEventDrops,
    npcGiftEventDetails,
    npcFriendshipChangedEventDetails,
    npcHeartEventDetails,
  ];
}

typedef $$GameEventsTableCreateCompanionBuilder = GameEventsCompanion Function({
  Value<int> id,
  required String eventType,
  required String category,
  required String saveId,
  required String gameDay,
  required String gameTime,
  required String occurredAt,
  Value<String> whichFarm,
  Value<String?> locationName,
  Value<int?> tileX,
  Value<int?> tileY,
  Value<String?> weather,
  Value<double?> dailyLuck,
});
typedef $$GameEventsTableUpdateCompanionBuilder = GameEventsCompanion Function({
  Value<int> id,
  Value<String> eventType,
  Value<String> category,
  Value<String> saveId,
  Value<String> gameDay,
  Value<String> gameTime,
  Value<String> occurredAt,
  Value<String> whichFarm,
  Value<String?> locationName,
  Value<int?> tileX,
  Value<int?> tileY,
  Value<String?> weather,
  Value<double?> dailyLuck,
});

class $$GameEventsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $GameEventsTable> {
  $$GameEventsTableFilterComposer({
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

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saveId => $composableBuilder(
    column: $table.saveId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gameDay => $composableBuilder(
    column: $table.gameDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gameTime => $composableBuilder(
    column: $table.gameTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get whichFarm => $composableBuilder(
    column: $table.whichFarm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tileX => $composableBuilder(
    column: $table.tileX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tileY => $composableBuilder(
    column: $table.tileY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weather => $composableBuilder(
    column: $table.weather,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dailyLuck => $composableBuilder(
    column: $table.dailyLuck,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GameEventsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $GameEventsTable> {
  $$GameEventsTableOrderingComposer({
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

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saveId => $composableBuilder(
    column: $table.saveId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gameDay => $composableBuilder(
    column: $table.gameDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gameTime => $composableBuilder(
    column: $table.gameTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get whichFarm => $composableBuilder(
    column: $table.whichFarm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tileX => $composableBuilder(
    column: $table.tileX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tileY => $composableBuilder(
    column: $table.tileY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weather => $composableBuilder(
    column: $table.weather,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dailyLuck => $composableBuilder(
    column: $table.dailyLuck,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GameEventsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $GameEventsTable> {
  $$GameEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get saveId =>
      $composableBuilder(column: $table.saveId, builder: (column) => column);

  GeneratedColumn<String> get gameDay =>
      $composableBuilder(column: $table.gameDay, builder: (column) => column);

  GeneratedColumn<String> get gameTime =>
      $composableBuilder(column: $table.gameTime, builder: (column) => column);

  GeneratedColumn<String> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get whichFarm =>
      $composableBuilder(column: $table.whichFarm, builder: (column) => column);

  GeneratedColumn<String> get locationName => $composableBuilder(
    column: $table.locationName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tileX =>
      $composableBuilder(column: $table.tileX, builder: (column) => column);

  GeneratedColumn<int> get tileY =>
      $composableBuilder(column: $table.tileY, builder: (column) => column);

  GeneratedColumn<String> get weather =>
      $composableBuilder(column: $table.weather, builder: (column) => column);

  GeneratedColumn<double> get dailyLuck =>
      $composableBuilder(column: $table.dailyLuck, builder: (column) => column);
}

class $$GameEventsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $GameEventsTable,
          GameEvent,
          $$GameEventsTableFilterComposer,
          $$GameEventsTableOrderingComposer,
          $$GameEventsTableAnnotationComposer,
          $$GameEventsTableCreateCompanionBuilder,
          $$GameEventsTableUpdateCompanionBuilder,
          (
            GameEvent,
            BaseReferences<_$LifeLogDatabase, $GameEventsTable, GameEvent>,
          ),
          GameEvent,
          PrefetchHooks Function()
        > {
  $$GameEventsTableTableManager(_$LifeLogDatabase db, $GameEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GameEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GameEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GameEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> saveId = const Value.absent(),
                Value<String> gameDay = const Value.absent(),
                Value<String> gameTime = const Value.absent(),
                Value<String> occurredAt = const Value.absent(),
                Value<String> whichFarm = const Value.absent(),
                Value<String?> locationName = const Value.absent(),
                Value<int?> tileX = const Value.absent(),
                Value<int?> tileY = const Value.absent(),
                Value<String?> weather = const Value.absent(),
                Value<double?> dailyLuck = const Value.absent(),
              }) => GameEventsCompanion(
                id: id,
                eventType: eventType,
                category: category,
                saveId: saveId,
                gameDay: gameDay,
                gameTime: gameTime,
                occurredAt: occurredAt,
                whichFarm: whichFarm,
                locationName: locationName,
                tileX: tileX,
                tileY: tileY,
                weather: weather,
                dailyLuck: dailyLuck,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String eventType,
                required String category,
                required String saveId,
                required String gameDay,
                required String gameTime,
                required String occurredAt,
                Value<String> whichFarm = const Value.absent(),
                Value<String?> locationName = const Value.absent(),
                Value<int?> tileX = const Value.absent(),
                Value<int?> tileY = const Value.absent(),
                Value<String?> weather = const Value.absent(),
                Value<double?> dailyLuck = const Value.absent(),
              }) => GameEventsCompanion.insert(
                id: id,
                eventType: eventType,
                category: category,
                saveId: saveId,
                gameDay: gameDay,
                gameTime: gameTime,
                occurredAt: occurredAt,
                whichFarm: whichFarm,
                locationName: locationName,
                tileX: tileX,
                tileY: tileY,
                weather: weather,
                dailyLuck: dailyLuck,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GameEventsTable, GameEvent>(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $GameEventsTable,
                    GameEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GameEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $GameEventsTable,
      GameEvent,
      $$GameEventsTableFilterComposer,
      $$GameEventsTableOrderingComposer,
      $$GameEventsTableAnnotationComposer,
      $$GameEventsTableCreateCompanionBuilder,
      $$GameEventsTableUpdateCompanionBuilder,
      (
        GameEvent,
        BaseReferences<_$LifeLogDatabase, $GameEventsTable, GameEvent>,
      ),
      GameEvent,
      PrefetchHooks Function()
    >;
typedef $$NpcDialogueEventDetailsTableCreateCompanionBuilder =
    NpcDialogueEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String npcName,
      required String npcDisplayName,
      required String dialogueText,
    });
typedef $$NpcDialogueEventDetailsTableUpdateCompanionBuilder =
    NpcDialogueEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> npcName,
      Value<String> npcDisplayName,
      Value<String> dialogueText,
    });

class $$NpcDialogueEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $NpcDialogueEventDetailsTable> {
  $$NpcDialogueEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcDisplayName => $composableBuilder(
    column: $table.npcDisplayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dialogueText => $composableBuilder(
    column: $table.dialogueText,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NpcDialogueEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $NpcDialogueEventDetailsTable> {
  $$NpcDialogueEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcDisplayName => $composableBuilder(
    column: $table.npcDisplayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dialogueText => $composableBuilder(
    column: $table.dialogueText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NpcDialogueEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $NpcDialogueEventDetailsTable> {
  $$NpcDialogueEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get npcName =>
      $composableBuilder(column: $table.npcName, builder: (column) => column);

  GeneratedColumn<String> get npcDisplayName => $composableBuilder(
    column: $table.npcDisplayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dialogueText => $composableBuilder(
    column: $table.dialogueText,
    builder: (column) => column,
  );
}

class $$NpcDialogueEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $NpcDialogueEventDetailsTable,
          NpcDialogueEventDetail,
          $$NpcDialogueEventDetailsTableFilterComposer,
          $$NpcDialogueEventDetailsTableOrderingComposer,
          $$NpcDialogueEventDetailsTableAnnotationComposer,
          $$NpcDialogueEventDetailsTableCreateCompanionBuilder,
          $$NpcDialogueEventDetailsTableUpdateCompanionBuilder,
          (
            NpcDialogueEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $NpcDialogueEventDetailsTable,
              NpcDialogueEventDetail
            >,
          ),
          NpcDialogueEventDetail,
          PrefetchHooks Function()
        > {
  $$NpcDialogueEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $NpcDialogueEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NpcDialogueEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$NpcDialogueEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NpcDialogueEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> npcName = const Value.absent(),
                Value<String> npcDisplayName = const Value.absent(),
                Value<String> dialogueText = const Value.absent(),
              }) => NpcDialogueEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                npcName: npcName,
                npcDisplayName: npcDisplayName,
                dialogueText: dialogueText,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String npcName,
                required String npcDisplayName,
                required String dialogueText,
              }) => NpcDialogueEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                npcName: npcName,
                npcDisplayName: npcDisplayName,
                dialogueText: dialogueText,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $NpcDialogueEventDetailsTable,
                    NpcDialogueEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $NpcDialogueEventDetailsTable,
                    NpcDialogueEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NpcDialogueEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $NpcDialogueEventDetailsTable,
      NpcDialogueEventDetail,
      $$NpcDialogueEventDetailsTableFilterComposer,
      $$NpcDialogueEventDetailsTableOrderingComposer,
      $$NpcDialogueEventDetailsTableAnnotationComposer,
      $$NpcDialogueEventDetailsTableCreateCompanionBuilder,
      $$NpcDialogueEventDetailsTableUpdateCompanionBuilder,
      (
        NpcDialogueEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $NpcDialogueEventDetailsTable,
          NpcDialogueEventDetail
        >,
      ),
      NpcDialogueEventDetail,
      PrefetchHooks Function()
    >;
typedef $$HoeDiggingEventDetailsTableCreateCompanionBuilder =
    HoeDiggingEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required int hoeLevel,
      required double staminaCost,
      required bool isCharged,
    });
typedef $$HoeDiggingEventDetailsTableUpdateCompanionBuilder =
    HoeDiggingEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<int> hoeLevel,
      Value<double> staminaCost,
      Value<bool> isCharged,
    });

class $$HoeDiggingEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $HoeDiggingEventDetailsTable> {
  $$HoeDiggingEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hoeLevel => $composableBuilder(
    column: $table.hoeLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get staminaCost => $composableBuilder(
    column: $table.staminaCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCharged => $composableBuilder(
    column: $table.isCharged,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HoeDiggingEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $HoeDiggingEventDetailsTable> {
  $$HoeDiggingEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hoeLevel => $composableBuilder(
    column: $table.hoeLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get staminaCost => $composableBuilder(
    column: $table.staminaCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCharged => $composableBuilder(
    column: $table.isCharged,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HoeDiggingEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $HoeDiggingEventDetailsTable> {
  $$HoeDiggingEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hoeLevel =>
      $composableBuilder(column: $table.hoeLevel, builder: (column) => column);

  GeneratedColumn<double> get staminaCost => $composableBuilder(
    column: $table.staminaCost,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCharged =>
      $composableBuilder(column: $table.isCharged, builder: (column) => column);
}

class $$HoeDiggingEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $HoeDiggingEventDetailsTable,
          HoeDiggingEventDetail,
          $$HoeDiggingEventDetailsTableFilterComposer,
          $$HoeDiggingEventDetailsTableOrderingComposer,
          $$HoeDiggingEventDetailsTableAnnotationComposer,
          $$HoeDiggingEventDetailsTableCreateCompanionBuilder,
          $$HoeDiggingEventDetailsTableUpdateCompanionBuilder,
          (
            HoeDiggingEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $HoeDiggingEventDetailsTable,
              HoeDiggingEventDetail
            >,
          ),
          HoeDiggingEventDetail,
          PrefetchHooks Function()
        > {
  $$HoeDiggingEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $HoeDiggingEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HoeDiggingEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$HoeDiggingEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HoeDiggingEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<int> hoeLevel = const Value.absent(),
                Value<double> staminaCost = const Value.absent(),
                Value<bool> isCharged = const Value.absent(),
              }) => HoeDiggingEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                hoeLevel: hoeLevel,
                staminaCost: staminaCost,
                isCharged: isCharged,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required int hoeLevel,
                required double staminaCost,
                required bool isCharged,
              }) => HoeDiggingEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                hoeLevel: hoeLevel,
                staminaCost: staminaCost,
                isCharged: isCharged,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $HoeDiggingEventDetailsTable,
                    HoeDiggingEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $HoeDiggingEventDetailsTable,
                    HoeDiggingEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HoeDiggingEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $HoeDiggingEventDetailsTable,
      HoeDiggingEventDetail,
      $$HoeDiggingEventDetailsTableFilterComposer,
      $$HoeDiggingEventDetailsTableOrderingComposer,
      $$HoeDiggingEventDetailsTableAnnotationComposer,
      $$HoeDiggingEventDetailsTableCreateCompanionBuilder,
      $$HoeDiggingEventDetailsTableUpdateCompanionBuilder,
      (
        HoeDiggingEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $HoeDiggingEventDetailsTable,
          HoeDiggingEventDetail
        >,
      ),
      HoeDiggingEventDetail,
      PrefetchHooks Function()
    >;
typedef $$HoeDiggingEventDropsTableCreateCompanionBuilder =
    HoeDiggingEventDropsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
    });
typedef $$HoeDiggingEventDropsTableUpdateCompanionBuilder =
    HoeDiggingEventDropsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$HoeDiggingEventDropsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $HoeDiggingEventDropsTable> {
  $$HoeDiggingEventDropsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HoeDiggingEventDropsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $HoeDiggingEventDropsTable> {
  $$HoeDiggingEventDropsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HoeDiggingEventDropsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $HoeDiggingEventDropsTable> {
  $$HoeDiggingEventDropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$HoeDiggingEventDropsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $HoeDiggingEventDropsTable,
          HoeDiggingEventDrop,
          $$HoeDiggingEventDropsTableFilterComposer,
          $$HoeDiggingEventDropsTableOrderingComposer,
          $$HoeDiggingEventDropsTableAnnotationComposer,
          $$HoeDiggingEventDropsTableCreateCompanionBuilder,
          $$HoeDiggingEventDropsTableUpdateCompanionBuilder,
          (
            HoeDiggingEventDrop,
            BaseReferences<
              _$LifeLogDatabase,
              $HoeDiggingEventDropsTable,
              HoeDiggingEventDrop
            >,
          ),
          HoeDiggingEventDrop,
          PrefetchHooks Function()
        > {
  $$HoeDiggingEventDropsTableTableManager(
    _$LifeLogDatabase db,
    $HoeDiggingEventDropsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HoeDiggingEventDropsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HoeDiggingEventDropsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HoeDiggingEventDropsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => HoeDiggingEventDropsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
              }) => HoeDiggingEventDropsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HoeDiggingEventDropsTable, HoeDiggingEventDrop>(
                    table,
                  ),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $HoeDiggingEventDropsTable,
                    HoeDiggingEventDrop
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HoeDiggingEventDropsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $HoeDiggingEventDropsTable,
      HoeDiggingEventDrop,
      $$HoeDiggingEventDropsTableFilterComposer,
      $$HoeDiggingEventDropsTableOrderingComposer,
      $$HoeDiggingEventDropsTableAnnotationComposer,
      $$HoeDiggingEventDropsTableCreateCompanionBuilder,
      $$HoeDiggingEventDropsTableUpdateCompanionBuilder,
      (
        HoeDiggingEventDrop,
        BaseReferences<
          _$LifeLogDatabase,
          $HoeDiggingEventDropsTable,
          HoeDiggingEventDrop
        >,
      ),
      HoeDiggingEventDrop,
      PrefetchHooks Function()
    >;
typedef $$ItemPurchasedEventDetailsTableCreateCompanionBuilder =
    ItemPurchasedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
      required int unitPrice,
      required int totalPrice,
      required String shopId,
      required String shopName,
    });
typedef $$ItemPurchasedEventDetailsTableUpdateCompanionBuilder =
    ItemPurchasedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
      Value<int> unitPrice,
      Value<int> totalPrice,
      Value<String> shopId,
      Value<String> shopName,
    });

class $$ItemPurchasedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $ItemPurchasedEventDetailsTable> {
  $$ItemPurchasedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shopId => $composableBuilder(
    column: $table.shopId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shopName => $composableBuilder(
    column: $table.shopName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemPurchasedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $ItemPurchasedEventDetailsTable> {
  $$ItemPurchasedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shopId => $composableBuilder(
    column: $table.shopId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shopName => $composableBuilder(
    column: $table.shopName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemPurchasedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $ItemPurchasedEventDetailsTable> {
  $$ItemPurchasedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<int> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get shopId =>
      $composableBuilder(column: $table.shopId, builder: (column) => column);

  GeneratedColumn<String> get shopName =>
      $composableBuilder(column: $table.shopName, builder: (column) => column);
}

class $$ItemPurchasedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $ItemPurchasedEventDetailsTable,
          ItemPurchasedEventDetail,
          $$ItemPurchasedEventDetailsTableFilterComposer,
          $$ItemPurchasedEventDetailsTableOrderingComposer,
          $$ItemPurchasedEventDetailsTableAnnotationComposer,
          $$ItemPurchasedEventDetailsTableCreateCompanionBuilder,
          $$ItemPurchasedEventDetailsTableUpdateCompanionBuilder,
          (
            ItemPurchasedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $ItemPurchasedEventDetailsTable,
              ItemPurchasedEventDetail
            >,
          ),
          ItemPurchasedEventDetail,
          PrefetchHooks Function()
        > {
  $$ItemPurchasedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $ItemPurchasedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemPurchasedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ItemPurchasedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ItemPurchasedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<int> unitPrice = const Value.absent(),
                Value<int> totalPrice = const Value.absent(),
                Value<String> shopId = const Value.absent(),
                Value<String> shopName = const Value.absent(),
              }) => ItemPurchasedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                unitPrice: unitPrice,
                totalPrice: totalPrice,
                shopId: shopId,
                shopName: shopName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
                required int unitPrice,
                required int totalPrice,
                required String shopId,
                required String shopName,
              }) => ItemPurchasedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                unitPrice: unitPrice,
                totalPrice: totalPrice,
                shopId: shopId,
                shopName: shopName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ItemPurchasedEventDetailsTable,
                    ItemPurchasedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $ItemPurchasedEventDetailsTable,
                    ItemPurchasedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemPurchasedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $ItemPurchasedEventDetailsTable,
      ItemPurchasedEventDetail,
      $$ItemPurchasedEventDetailsTableFilterComposer,
      $$ItemPurchasedEventDetailsTableOrderingComposer,
      $$ItemPurchasedEventDetailsTableAnnotationComposer,
      $$ItemPurchasedEventDetailsTableCreateCompanionBuilder,
      $$ItemPurchasedEventDetailsTableUpdateCompanionBuilder,
      (
        ItemPurchasedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $ItemPurchasedEventDetailsTable,
          ItemPurchasedEventDetail
        >,
      ),
      ItemPurchasedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$ItemSoldEventDetailsTableCreateCompanionBuilder =
    ItemSoldEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
      required int unitPrice,
      required int totalPrice,
      required String channel,
      Value<String?> shopId,
      Value<String?> shopName,
    });
typedef $$ItemSoldEventDetailsTableUpdateCompanionBuilder =
    ItemSoldEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
      Value<int> unitPrice,
      Value<int> totalPrice,
      Value<String> channel,
      Value<String?> shopId,
      Value<String?> shopName,
    });

class $$ItemSoldEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $ItemSoldEventDetailsTable> {
  $$ItemSoldEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channel => $composableBuilder(
    column: $table.channel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shopId => $composableBuilder(
    column: $table.shopId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shopName => $composableBuilder(
    column: $table.shopName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemSoldEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $ItemSoldEventDetailsTable> {
  $$ItemSoldEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channel => $composableBuilder(
    column: $table.channel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shopId => $composableBuilder(
    column: $table.shopId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shopName => $composableBuilder(
    column: $table.shopName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemSoldEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $ItemSoldEventDetailsTable> {
  $$ItemSoldEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<int> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get channel =>
      $composableBuilder(column: $table.channel, builder: (column) => column);

  GeneratedColumn<String> get shopId =>
      $composableBuilder(column: $table.shopId, builder: (column) => column);

  GeneratedColumn<String> get shopName =>
      $composableBuilder(column: $table.shopName, builder: (column) => column);
}

class $$ItemSoldEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $ItemSoldEventDetailsTable,
          ItemSoldEventDetail,
          $$ItemSoldEventDetailsTableFilterComposer,
          $$ItemSoldEventDetailsTableOrderingComposer,
          $$ItemSoldEventDetailsTableAnnotationComposer,
          $$ItemSoldEventDetailsTableCreateCompanionBuilder,
          $$ItemSoldEventDetailsTableUpdateCompanionBuilder,
          (
            ItemSoldEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $ItemSoldEventDetailsTable,
              ItemSoldEventDetail
            >,
          ),
          ItemSoldEventDetail,
          PrefetchHooks Function()
        > {
  $$ItemSoldEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $ItemSoldEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemSoldEventDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemSoldEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ItemSoldEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<int> unitPrice = const Value.absent(),
                Value<int> totalPrice = const Value.absent(),
                Value<String> channel = const Value.absent(),
                Value<String?> shopId = const Value.absent(),
                Value<String?> shopName = const Value.absent(),
              }) => ItemSoldEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                unitPrice: unitPrice,
                totalPrice: totalPrice,
                channel: channel,
                shopId: shopId,
                shopName: shopName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
                required int unitPrice,
                required int totalPrice,
                required String channel,
                Value<String?> shopId = const Value.absent(),
                Value<String?> shopName = const Value.absent(),
              }) => ItemSoldEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                unitPrice: unitPrice,
                totalPrice: totalPrice,
                channel: channel,
                shopId: shopId,
                shopName: shopName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ItemSoldEventDetailsTable, ItemSoldEventDetail>(
                    table,
                  ),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $ItemSoldEventDetailsTable,
                    ItemSoldEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemSoldEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $ItemSoldEventDetailsTable,
      ItemSoldEventDetail,
      $$ItemSoldEventDetailsTableFilterComposer,
      $$ItemSoldEventDetailsTableOrderingComposer,
      $$ItemSoldEventDetailsTableAnnotationComposer,
      $$ItemSoldEventDetailsTableCreateCompanionBuilder,
      $$ItemSoldEventDetailsTableUpdateCompanionBuilder,
      (
        ItemSoldEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $ItemSoldEventDetailsTable,
          ItemSoldEventDetail
        >,
      ),
      ItemSoldEventDetail,
      PrefetchHooks Function()
    >;
typedef $$TrashCanSearchEventDetailsTableCreateCompanionBuilder =
    TrashCanSearchEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String trashCanId,
      Value<String?> itemId,
      Value<String?> itemName,
      required int quantity,
      required int quality,
      required bool isMegaSuccess,
      required bool isDoubleMegaSuccess,
      Value<String?> witnessNpcId,
      Value<String?> witnessNpcName,
      Value<int?> friendshipChange,
    });
typedef $$TrashCanSearchEventDetailsTableUpdateCompanionBuilder =
    TrashCanSearchEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> trashCanId,
      Value<String?> itemId,
      Value<String?> itemName,
      Value<int> quantity,
      Value<int> quality,
      Value<bool> isMegaSuccess,
      Value<bool> isDoubleMegaSuccess,
      Value<String?> witnessNpcId,
      Value<String?> witnessNpcName,
      Value<int?> friendshipChange,
    });

class $$TrashCanSearchEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $TrashCanSearchEventDetailsTable> {
  $$TrashCanSearchEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trashCanId => $composableBuilder(
    column: $table.trashCanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMegaSuccess => $composableBuilder(
    column: $table.isMegaSuccess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDoubleMegaSuccess => $composableBuilder(
    column: $table.isDoubleMegaSuccess,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get witnessNpcId => $composableBuilder(
    column: $table.witnessNpcId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get witnessNpcName => $composableBuilder(
    column: $table.witnessNpcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get friendshipChange => $composableBuilder(
    column: $table.friendshipChange,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrashCanSearchEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $TrashCanSearchEventDetailsTable> {
  $$TrashCanSearchEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trashCanId => $composableBuilder(
    column: $table.trashCanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMegaSuccess => $composableBuilder(
    column: $table.isMegaSuccess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDoubleMegaSuccess => $composableBuilder(
    column: $table.isDoubleMegaSuccess,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get witnessNpcId => $composableBuilder(
    column: $table.witnessNpcId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get witnessNpcName => $composableBuilder(
    column: $table.witnessNpcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get friendshipChange => $composableBuilder(
    column: $table.friendshipChange,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrashCanSearchEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $TrashCanSearchEventDetailsTable> {
  $$TrashCanSearchEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trashCanId => $composableBuilder(
    column: $table.trashCanId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<bool> get isMegaSuccess => $composableBuilder(
    column: $table.isMegaSuccess,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDoubleMegaSuccess => $composableBuilder(
    column: $table.isDoubleMegaSuccess,
    builder: (column) => column,
  );

  GeneratedColumn<String> get witnessNpcId => $composableBuilder(
    column: $table.witnessNpcId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get witnessNpcName => $composableBuilder(
    column: $table.witnessNpcName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get friendshipChange => $composableBuilder(
    column: $table.friendshipChange,
    builder: (column) => column,
  );
}

class $$TrashCanSearchEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $TrashCanSearchEventDetailsTable,
          TrashCanSearchEventDetail,
          $$TrashCanSearchEventDetailsTableFilterComposer,
          $$TrashCanSearchEventDetailsTableOrderingComposer,
          $$TrashCanSearchEventDetailsTableAnnotationComposer,
          $$TrashCanSearchEventDetailsTableCreateCompanionBuilder,
          $$TrashCanSearchEventDetailsTableUpdateCompanionBuilder,
          (
            TrashCanSearchEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $TrashCanSearchEventDetailsTable,
              TrashCanSearchEventDetail
            >,
          ),
          TrashCanSearchEventDetail,
          PrefetchHooks Function()
        > {
  $$TrashCanSearchEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $TrashCanSearchEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrashCanSearchEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TrashCanSearchEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TrashCanSearchEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> trashCanId = const Value.absent(),
                Value<String?> itemId = const Value.absent(),
                Value<String?> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<bool> isMegaSuccess = const Value.absent(),
                Value<bool> isDoubleMegaSuccess = const Value.absent(),
                Value<String?> witnessNpcId = const Value.absent(),
                Value<String?> witnessNpcName = const Value.absent(),
                Value<int?> friendshipChange = const Value.absent(),
              }) => TrashCanSearchEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                trashCanId: trashCanId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                isMegaSuccess: isMegaSuccess,
                isDoubleMegaSuccess: isDoubleMegaSuccess,
                witnessNpcId: witnessNpcId,
                witnessNpcName: witnessNpcName,
                friendshipChange: friendshipChange,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String trashCanId,
                Value<String?> itemId = const Value.absent(),
                Value<String?> itemName = const Value.absent(),
                required int quantity,
                required int quality,
                required bool isMegaSuccess,
                required bool isDoubleMegaSuccess,
                Value<String?> witnessNpcId = const Value.absent(),
                Value<String?> witnessNpcName = const Value.absent(),
                Value<int?> friendshipChange = const Value.absent(),
              }) => TrashCanSearchEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                trashCanId: trashCanId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                isMegaSuccess: isMegaSuccess,
                isDoubleMegaSuccess: isDoubleMegaSuccess,
                witnessNpcId: witnessNpcId,
                witnessNpcName: witnessNpcName,
                friendshipChange: friendshipChange,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TrashCanSearchEventDetailsTable,
                    TrashCanSearchEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $TrashCanSearchEventDetailsTable,
                    TrashCanSearchEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrashCanSearchEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $TrashCanSearchEventDetailsTable,
      TrashCanSearchEventDetail,
      $$TrashCanSearchEventDetailsTableFilterComposer,
      $$TrashCanSearchEventDetailsTableOrderingComposer,
      $$TrashCanSearchEventDetailsTableAnnotationComposer,
      $$TrashCanSearchEventDetailsTableCreateCompanionBuilder,
      $$TrashCanSearchEventDetailsTableUpdateCompanionBuilder,
      (
        TrashCanSearchEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $TrashCanSearchEventDetailsTable,
          TrashCanSearchEventDetail
        >,
      ),
      TrashCanSearchEventDetail,
      PrefetchHooks Function()
    >;
typedef $$CropPlantingEventDetailsTableCreateCompanionBuilder =
    CropPlantingEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String seedId,
      required String seedName,
      required bool isGardenPot,
    });
typedef $$CropPlantingEventDetailsTableUpdateCompanionBuilder =
    CropPlantingEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> seedId,
      Value<String> seedName,
      Value<bool> isGardenPot,
    });

class $$CropPlantingEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $CropPlantingEventDetailsTable> {
  $$CropPlantingEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seedId => $composableBuilder(
    column: $table.seedId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seedName => $composableBuilder(
    column: $table.seedName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropPlantingEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $CropPlantingEventDetailsTable> {
  $$CropPlantingEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seedId => $composableBuilder(
    column: $table.seedId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seedName => $composableBuilder(
    column: $table.seedName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropPlantingEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $CropPlantingEventDetailsTable> {
  $$CropPlantingEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get seedId =>
      $composableBuilder(column: $table.seedId, builder: (column) => column);

  GeneratedColumn<String> get seedName =>
      $composableBuilder(column: $table.seedName, builder: (column) => column);

  GeneratedColumn<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => column,
  );
}

class $$CropPlantingEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $CropPlantingEventDetailsTable,
          CropPlantingEventDetail,
          $$CropPlantingEventDetailsTableFilterComposer,
          $$CropPlantingEventDetailsTableOrderingComposer,
          $$CropPlantingEventDetailsTableAnnotationComposer,
          $$CropPlantingEventDetailsTableCreateCompanionBuilder,
          $$CropPlantingEventDetailsTableUpdateCompanionBuilder,
          (
            CropPlantingEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $CropPlantingEventDetailsTable,
              CropPlantingEventDetail
            >,
          ),
          CropPlantingEventDetail,
          PrefetchHooks Function()
        > {
  $$CropPlantingEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $CropPlantingEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropPlantingEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CropPlantingEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CropPlantingEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> seedId = const Value.absent(),
                Value<String> seedName = const Value.absent(),
                Value<bool> isGardenPot = const Value.absent(),
              }) => CropPlantingEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                seedId: seedId,
                seedName: seedName,
                isGardenPot: isGardenPot,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String seedId,
                required String seedName,
                required bool isGardenPot,
              }) => CropPlantingEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                seedId: seedId,
                seedName: seedName,
                isGardenPot: isGardenPot,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CropPlantingEventDetailsTable,
                    CropPlantingEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $CropPlantingEventDetailsTable,
                    CropPlantingEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CropPlantingEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $CropPlantingEventDetailsTable,
      CropPlantingEventDetail,
      $$CropPlantingEventDetailsTableFilterComposer,
      $$CropPlantingEventDetailsTableOrderingComposer,
      $$CropPlantingEventDetailsTableAnnotationComposer,
      $$CropPlantingEventDetailsTableCreateCompanionBuilder,
      $$CropPlantingEventDetailsTableUpdateCompanionBuilder,
      (
        CropPlantingEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $CropPlantingEventDetailsTable,
          CropPlantingEventDetail
        >,
      ),
      CropPlantingEventDetail,
      PrefetchHooks Function()
    >;
typedef $$CropWateringEventDetailsTableCreateCompanionBuilder =
    CropWateringEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      Value<String?> cropItemId,
      Value<String?> cropItemName,
      required int canLevel,
      required bool isCharged,
      required double staminaCost,
      required bool isGardenPot,
    });
typedef $$CropWateringEventDetailsTableUpdateCompanionBuilder =
    CropWateringEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String?> cropItemId,
      Value<String?> cropItemName,
      Value<int> canLevel,
      Value<bool> isCharged,
      Value<double> staminaCost,
      Value<bool> isGardenPot,
    });

class $$CropWateringEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $CropWateringEventDetailsTable> {
  $$CropWateringEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropItemId => $composableBuilder(
    column: $table.cropItemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropItemName => $composableBuilder(
    column: $table.cropItemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get canLevel => $composableBuilder(
    column: $table.canLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCharged => $composableBuilder(
    column: $table.isCharged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get staminaCost => $composableBuilder(
    column: $table.staminaCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropWateringEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $CropWateringEventDetailsTable> {
  $$CropWateringEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropItemId => $composableBuilder(
    column: $table.cropItemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropItemName => $composableBuilder(
    column: $table.cropItemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get canLevel => $composableBuilder(
    column: $table.canLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCharged => $composableBuilder(
    column: $table.isCharged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get staminaCost => $composableBuilder(
    column: $table.staminaCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropWateringEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $CropWateringEventDetailsTable> {
  $$CropWateringEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cropItemId => $composableBuilder(
    column: $table.cropItemId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cropItemName => $composableBuilder(
    column: $table.cropItemName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get canLevel =>
      $composableBuilder(column: $table.canLevel, builder: (column) => column);

  GeneratedColumn<bool> get isCharged =>
      $composableBuilder(column: $table.isCharged, builder: (column) => column);

  GeneratedColumn<double> get staminaCost => $composableBuilder(
    column: $table.staminaCost,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => column,
  );
}

class $$CropWateringEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $CropWateringEventDetailsTable,
          CropWateringEventDetail,
          $$CropWateringEventDetailsTableFilterComposer,
          $$CropWateringEventDetailsTableOrderingComposer,
          $$CropWateringEventDetailsTableAnnotationComposer,
          $$CropWateringEventDetailsTableCreateCompanionBuilder,
          $$CropWateringEventDetailsTableUpdateCompanionBuilder,
          (
            CropWateringEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $CropWateringEventDetailsTable,
              CropWateringEventDetail
            >,
          ),
          CropWateringEventDetail,
          PrefetchHooks Function()
        > {
  $$CropWateringEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $CropWateringEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropWateringEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CropWateringEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CropWateringEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String?> cropItemId = const Value.absent(),
                Value<String?> cropItemName = const Value.absent(),
                Value<int> canLevel = const Value.absent(),
                Value<bool> isCharged = const Value.absent(),
                Value<double> staminaCost = const Value.absent(),
                Value<bool> isGardenPot = const Value.absent(),
              }) => CropWateringEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                cropItemId: cropItemId,
                cropItemName: cropItemName,
                canLevel: canLevel,
                isCharged: isCharged,
                staminaCost: staminaCost,
                isGardenPot: isGardenPot,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                Value<String?> cropItemId = const Value.absent(),
                Value<String?> cropItemName = const Value.absent(),
                required int canLevel,
                required bool isCharged,
                required double staminaCost,
                required bool isGardenPot,
              }) => CropWateringEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                cropItemId: cropItemId,
                cropItemName: cropItemName,
                canLevel: canLevel,
                isCharged: isCharged,
                staminaCost: staminaCost,
                isGardenPot: isGardenPot,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CropWateringEventDetailsTable,
                    CropWateringEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $CropWateringEventDetailsTable,
                    CropWateringEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CropWateringEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $CropWateringEventDetailsTable,
      CropWateringEventDetail,
      $$CropWateringEventDetailsTableFilterComposer,
      $$CropWateringEventDetailsTableOrderingComposer,
      $$CropWateringEventDetailsTableAnnotationComposer,
      $$CropWateringEventDetailsTableCreateCompanionBuilder,
      $$CropWateringEventDetailsTableUpdateCompanionBuilder,
      (
        CropWateringEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $CropWateringEventDetailsTable,
          CropWateringEventDetail
        >,
      ),
      CropWateringEventDetail,
      PrefetchHooks Function()
    >;
typedef $$CropFertilizingEventDetailsTableCreateCompanionBuilder =
    CropFertilizingEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String fertilizerId,
      required String fertilizerName,
      Value<String?> cropItemId,
      Value<String?> cropItemName,
      required bool isGardenPot,
    });
typedef $$CropFertilizingEventDetailsTableUpdateCompanionBuilder =
    CropFertilizingEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> fertilizerId,
      Value<String> fertilizerName,
      Value<String?> cropItemId,
      Value<String?> cropItemName,
      Value<bool> isGardenPot,
    });

class $$CropFertilizingEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $CropFertilizingEventDetailsTable> {
  $$CropFertilizingEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fertilizerId => $composableBuilder(
    column: $table.fertilizerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fertilizerName => $composableBuilder(
    column: $table.fertilizerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropItemId => $composableBuilder(
    column: $table.cropItemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropItemName => $composableBuilder(
    column: $table.cropItemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropFertilizingEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $CropFertilizingEventDetailsTable> {
  $$CropFertilizingEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fertilizerId => $composableBuilder(
    column: $table.fertilizerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fertilizerName => $composableBuilder(
    column: $table.fertilizerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropItemId => $composableBuilder(
    column: $table.cropItemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropItemName => $composableBuilder(
    column: $table.cropItemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropFertilizingEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $CropFertilizingEventDetailsTable> {
  $$CropFertilizingEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fertilizerId => $composableBuilder(
    column: $table.fertilizerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fertilizerName => $composableBuilder(
    column: $table.fertilizerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cropItemId => $composableBuilder(
    column: $table.cropItemId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cropItemName => $composableBuilder(
    column: $table.cropItemName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => column,
  );
}

class $$CropFertilizingEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $CropFertilizingEventDetailsTable,
          CropFertilizingEventDetail,
          $$CropFertilizingEventDetailsTableFilterComposer,
          $$CropFertilizingEventDetailsTableOrderingComposer,
          $$CropFertilizingEventDetailsTableAnnotationComposer,
          $$CropFertilizingEventDetailsTableCreateCompanionBuilder,
          $$CropFertilizingEventDetailsTableUpdateCompanionBuilder,
          (
            CropFertilizingEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $CropFertilizingEventDetailsTable,
              CropFertilizingEventDetail
            >,
          ),
          CropFertilizingEventDetail,
          PrefetchHooks Function()
        > {
  $$CropFertilizingEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $CropFertilizingEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropFertilizingEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CropFertilizingEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CropFertilizingEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> fertilizerId = const Value.absent(),
                Value<String> fertilizerName = const Value.absent(),
                Value<String?> cropItemId = const Value.absent(),
                Value<String?> cropItemName = const Value.absent(),
                Value<bool> isGardenPot = const Value.absent(),
              }) => CropFertilizingEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                fertilizerId: fertilizerId,
                fertilizerName: fertilizerName,
                cropItemId: cropItemId,
                cropItemName: cropItemName,
                isGardenPot: isGardenPot,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String fertilizerId,
                required String fertilizerName,
                Value<String?> cropItemId = const Value.absent(),
                Value<String?> cropItemName = const Value.absent(),
                required bool isGardenPot,
              }) => CropFertilizingEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                fertilizerId: fertilizerId,
                fertilizerName: fertilizerName,
                cropItemId: cropItemId,
                cropItemName: cropItemName,
                isGardenPot: isGardenPot,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CropFertilizingEventDetailsTable,
                    CropFertilizingEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $CropFertilizingEventDetailsTable,
                    CropFertilizingEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CropFertilizingEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $CropFertilizingEventDetailsTable,
      CropFertilizingEventDetail,
      $$CropFertilizingEventDetailsTableFilterComposer,
      $$CropFertilizingEventDetailsTableOrderingComposer,
      $$CropFertilizingEventDetailsTableAnnotationComposer,
      $$CropFertilizingEventDetailsTableCreateCompanionBuilder,
      $$CropFertilizingEventDetailsTableUpdateCompanionBuilder,
      (
        CropFertilizingEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $CropFertilizingEventDetailsTable,
          CropFertilizingEventDetail
        >,
      ),
      CropFertilizingEventDetail,
      PrefetchHooks Function()
    >;
typedef $$TreePlantingEventDetailsTableCreateCompanionBuilder =
    TreePlantingEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required bool isGardenPot,
    });
typedef $$TreePlantingEventDetailsTableUpdateCompanionBuilder =
    TreePlantingEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<bool> isGardenPot,
    });

class $$TreePlantingEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $TreePlantingEventDetailsTable> {
  $$TreePlantingEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TreePlantingEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $TreePlantingEventDetailsTable> {
  $$TreePlantingEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TreePlantingEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $TreePlantingEventDetailsTable> {
  $$TreePlantingEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<bool> get isGardenPot => $composableBuilder(
    column: $table.isGardenPot,
    builder: (column) => column,
  );
}

class $$TreePlantingEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $TreePlantingEventDetailsTable,
          TreePlantingEventDetail,
          $$TreePlantingEventDetailsTableFilterComposer,
          $$TreePlantingEventDetailsTableOrderingComposer,
          $$TreePlantingEventDetailsTableAnnotationComposer,
          $$TreePlantingEventDetailsTableCreateCompanionBuilder,
          $$TreePlantingEventDetailsTableUpdateCompanionBuilder,
          (
            TreePlantingEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $TreePlantingEventDetailsTable,
              TreePlantingEventDetail
            >,
          ),
          TreePlantingEventDetail,
          PrefetchHooks Function()
        > {
  $$TreePlantingEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $TreePlantingEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreePlantingEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TreePlantingEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TreePlantingEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<bool> isGardenPot = const Value.absent(),
              }) => TreePlantingEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                isGardenPot: isGardenPot,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required bool isGardenPot,
              }) => TreePlantingEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                isGardenPot: isGardenPot,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TreePlantingEventDetailsTable,
                    TreePlantingEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $TreePlantingEventDetailsTable,
                    TreePlantingEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TreePlantingEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $TreePlantingEventDetailsTable,
      TreePlantingEventDetail,
      $$TreePlantingEventDetailsTableFilterComposer,
      $$TreePlantingEventDetailsTableOrderingComposer,
      $$TreePlantingEventDetailsTableAnnotationComposer,
      $$TreePlantingEventDetailsTableCreateCompanionBuilder,
      $$TreePlantingEventDetailsTableUpdateCompanionBuilder,
      (
        TreePlantingEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $TreePlantingEventDetailsTable,
          TreePlantingEventDetail
        >,
      ),
      TreePlantingEventDetail,
      PrefetchHooks Function()
    >;
typedef $$GrassPlantingEventDetailsTableCreateCompanionBuilder =
    GrassPlantingEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
    });
typedef $$GrassPlantingEventDetailsTableUpdateCompanionBuilder =
    GrassPlantingEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
    });

class $$GrassPlantingEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $GrassPlantingEventDetailsTable> {
  $$GrassPlantingEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GrassPlantingEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $GrassPlantingEventDetailsTable> {
  $$GrassPlantingEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GrassPlantingEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $GrassPlantingEventDetailsTable> {
  $$GrassPlantingEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);
}

class $$GrassPlantingEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $GrassPlantingEventDetailsTable,
          GrassPlantingEventDetail,
          $$GrassPlantingEventDetailsTableFilterComposer,
          $$GrassPlantingEventDetailsTableOrderingComposer,
          $$GrassPlantingEventDetailsTableAnnotationComposer,
          $$GrassPlantingEventDetailsTableCreateCompanionBuilder,
          $$GrassPlantingEventDetailsTableUpdateCompanionBuilder,
          (
            GrassPlantingEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $GrassPlantingEventDetailsTable,
              GrassPlantingEventDetail
            >,
          ),
          GrassPlantingEventDetail,
          PrefetchHooks Function()
        > {
  $$GrassPlantingEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $GrassPlantingEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrassPlantingEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$GrassPlantingEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GrassPlantingEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
              }) => GrassPlantingEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
              }) => GrassPlantingEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $GrassPlantingEventDetailsTable,
                    GrassPlantingEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $GrassPlantingEventDetailsTable,
                    GrassPlantingEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GrassPlantingEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $GrassPlantingEventDetailsTable,
      GrassPlantingEventDetail,
      $$GrassPlantingEventDetailsTableFilterComposer,
      $$GrassPlantingEventDetailsTableOrderingComposer,
      $$GrassPlantingEventDetailsTableAnnotationComposer,
      $$GrassPlantingEventDetailsTableCreateCompanionBuilder,
      $$GrassPlantingEventDetailsTableUpdateCompanionBuilder,
      (
        GrassPlantingEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $GrassPlantingEventDetailsTable,
          GrassPlantingEventDetail
        >,
      ),
      GrassPlantingEventDetail,
      PrefetchHooks Function()
    >;
typedef $$CropHarvestEventDetailsTableCreateCompanionBuilder =
    CropHarvestEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
    });
typedef $$CropHarvestEventDetailsTableUpdateCompanionBuilder =
    CropHarvestEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$CropHarvestEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $CropHarvestEventDetailsTable> {
  $$CropHarvestEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropHarvestEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $CropHarvestEventDetailsTable> {
  $$CropHarvestEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropHarvestEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $CropHarvestEventDetailsTable> {
  $$CropHarvestEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$CropHarvestEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $CropHarvestEventDetailsTable,
          CropHarvestEventDetail,
          $$CropHarvestEventDetailsTableFilterComposer,
          $$CropHarvestEventDetailsTableOrderingComposer,
          $$CropHarvestEventDetailsTableAnnotationComposer,
          $$CropHarvestEventDetailsTableCreateCompanionBuilder,
          $$CropHarvestEventDetailsTableUpdateCompanionBuilder,
          (
            CropHarvestEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $CropHarvestEventDetailsTable,
              CropHarvestEventDetail
            >,
          ),
          CropHarvestEventDetail,
          PrefetchHooks Function()
        > {
  $$CropHarvestEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $CropHarvestEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropHarvestEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CropHarvestEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CropHarvestEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => CropHarvestEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
              }) => CropHarvestEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CropHarvestEventDetailsTable,
                    CropHarvestEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $CropHarvestEventDetailsTable,
                    CropHarvestEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CropHarvestEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $CropHarvestEventDetailsTable,
      CropHarvestEventDetail,
      $$CropHarvestEventDetailsTableFilterComposer,
      $$CropHarvestEventDetailsTableOrderingComposer,
      $$CropHarvestEventDetailsTableAnnotationComposer,
      $$CropHarvestEventDetailsTableCreateCompanionBuilder,
      $$CropHarvestEventDetailsTableUpdateCompanionBuilder,
      (
        CropHarvestEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $CropHarvestEventDetailsTable,
          CropHarvestEventDetail
        >,
      ),
      CropHarvestEventDetail,
      PrefetchHooks Function()
    >;
typedef $$FishCaughtEventDetailsTableCreateCompanionBuilder =
    FishCaughtEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      Value<String?> itemId,
      Value<String?> itemName,
      required int quantity,
      required int quality,
      Value<int?> fishSize,
      required bool isPerfect,
      required bool hasTreasure,
      Value<double?> durationSeconds,
    });
typedef $$FishCaughtEventDetailsTableUpdateCompanionBuilder =
    FishCaughtEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String?> itemId,
      Value<String?> itemName,
      Value<int> quantity,
      Value<int> quality,
      Value<int?> fishSize,
      Value<bool> isPerfect,
      Value<bool> hasTreasure,
      Value<double?> durationSeconds,
    });

class $$FishCaughtEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $FishCaughtEventDetailsTable> {
  $$FishCaughtEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fishSize => $composableBuilder(
    column: $table.fishSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPerfect => $composableBuilder(
    column: $table.isPerfect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasTreasure => $composableBuilder(
    column: $table.hasTreasure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FishCaughtEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $FishCaughtEventDetailsTable> {
  $$FishCaughtEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fishSize => $composableBuilder(
    column: $table.fishSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPerfect => $composableBuilder(
    column: $table.isPerfect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasTreasure => $composableBuilder(
    column: $table.hasTreasure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FishCaughtEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $FishCaughtEventDetailsTable> {
  $$FishCaughtEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<int> get fishSize =>
      $composableBuilder(column: $table.fishSize, builder: (column) => column);

  GeneratedColumn<bool> get isPerfect =>
      $composableBuilder(column: $table.isPerfect, builder: (column) => column);

  GeneratedColumn<bool> get hasTreasure => $composableBuilder(
    column: $table.hasTreasure,
    builder: (column) => column,
  );

  GeneratedColumn<double> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );
}

class $$FishCaughtEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $FishCaughtEventDetailsTable,
          FishCaughtEventDetail,
          $$FishCaughtEventDetailsTableFilterComposer,
          $$FishCaughtEventDetailsTableOrderingComposer,
          $$FishCaughtEventDetailsTableAnnotationComposer,
          $$FishCaughtEventDetailsTableCreateCompanionBuilder,
          $$FishCaughtEventDetailsTableUpdateCompanionBuilder,
          (
            FishCaughtEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $FishCaughtEventDetailsTable,
              FishCaughtEventDetail
            >,
          ),
          FishCaughtEventDetail,
          PrefetchHooks Function()
        > {
  $$FishCaughtEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $FishCaughtEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FishCaughtEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$FishCaughtEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FishCaughtEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String?> itemId = const Value.absent(),
                Value<String?> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<int?> fishSize = const Value.absent(),
                Value<bool> isPerfect = const Value.absent(),
                Value<bool> hasTreasure = const Value.absent(),
                Value<double?> durationSeconds = const Value.absent(),
              }) => FishCaughtEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                fishSize: fishSize,
                isPerfect: isPerfect,
                hasTreasure: hasTreasure,
                durationSeconds: durationSeconds,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                Value<String?> itemId = const Value.absent(),
                Value<String?> itemName = const Value.absent(),
                required int quantity,
                required int quality,
                Value<int?> fishSize = const Value.absent(),
                required bool isPerfect,
                required bool hasTreasure,
                Value<double?> durationSeconds = const Value.absent(),
              }) => FishCaughtEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                fishSize: fishSize,
                isPerfect: isPerfect,
                hasTreasure: hasTreasure,
                durationSeconds: durationSeconds,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FishCaughtEventDetailsTable,
                    FishCaughtEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $FishCaughtEventDetailsTable,
                    FishCaughtEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FishCaughtEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $FishCaughtEventDetailsTable,
      FishCaughtEventDetail,
      $$FishCaughtEventDetailsTableFilterComposer,
      $$FishCaughtEventDetailsTableOrderingComposer,
      $$FishCaughtEventDetailsTableAnnotationComposer,
      $$FishCaughtEventDetailsTableCreateCompanionBuilder,
      $$FishCaughtEventDetailsTableUpdateCompanionBuilder,
      (
        FishCaughtEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $FishCaughtEventDetailsTable,
          FishCaughtEventDetail
        >,
      ),
      FishCaughtEventDetail,
      PrefetchHooks Function()
    >;
typedef $$FishCaughtEventTreasuresTableCreateCompanionBuilder =
    FishCaughtEventTreasuresCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
    });
typedef $$FishCaughtEventTreasuresTableUpdateCompanionBuilder =
    FishCaughtEventTreasuresCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$FishCaughtEventTreasuresTableFilterComposer
    extends Composer<_$LifeLogDatabase, $FishCaughtEventTreasuresTable> {
  $$FishCaughtEventTreasuresTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FishCaughtEventTreasuresTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $FishCaughtEventTreasuresTable> {
  $$FishCaughtEventTreasuresTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FishCaughtEventTreasuresTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $FishCaughtEventTreasuresTable> {
  $$FishCaughtEventTreasuresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$FishCaughtEventTreasuresTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $FishCaughtEventTreasuresTable,
          FishCaughtEventTreasure,
          $$FishCaughtEventTreasuresTableFilterComposer,
          $$FishCaughtEventTreasuresTableOrderingComposer,
          $$FishCaughtEventTreasuresTableAnnotationComposer,
          $$FishCaughtEventTreasuresTableCreateCompanionBuilder,
          $$FishCaughtEventTreasuresTableUpdateCompanionBuilder,
          (
            FishCaughtEventTreasure,
            BaseReferences<
              _$LifeLogDatabase,
              $FishCaughtEventTreasuresTable,
              FishCaughtEventTreasure
            >,
          ),
          FishCaughtEventTreasure,
          PrefetchHooks Function()
        > {
  $$FishCaughtEventTreasuresTableTableManager(
    _$LifeLogDatabase db,
    $FishCaughtEventTreasuresTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FishCaughtEventTreasuresTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$FishCaughtEventTreasuresTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FishCaughtEventTreasuresTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => FishCaughtEventTreasuresCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
              }) => FishCaughtEventTreasuresCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $FishCaughtEventTreasuresTable,
                    FishCaughtEventTreasure
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $FishCaughtEventTreasuresTable,
                    FishCaughtEventTreasure
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FishCaughtEventTreasuresTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $FishCaughtEventTreasuresTable,
      FishCaughtEventTreasure,
      $$FishCaughtEventTreasuresTableFilterComposer,
      $$FishCaughtEventTreasuresTableOrderingComposer,
      $$FishCaughtEventTreasuresTableAnnotationComposer,
      $$FishCaughtEventTreasuresTableCreateCompanionBuilder,
      $$FishCaughtEventTreasuresTableUpdateCompanionBuilder,
      (
        FishCaughtEventTreasure,
        BaseReferences<
          _$LifeLogDatabase,
          $FishCaughtEventTreasuresTable,
          FishCaughtEventTreasure
        >,
      ),
      FishCaughtEventTreasure,
      PrefetchHooks Function()
    >;
typedef $$ForageCollectedEventDetailsTableCreateCompanionBuilder =
    ForageCollectedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
    });
typedef $$ForageCollectedEventDetailsTableUpdateCompanionBuilder =
    ForageCollectedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$ForageCollectedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $ForageCollectedEventDetailsTable> {
  $$ForageCollectedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ForageCollectedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $ForageCollectedEventDetailsTable> {
  $$ForageCollectedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ForageCollectedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $ForageCollectedEventDetailsTable> {
  $$ForageCollectedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$ForageCollectedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $ForageCollectedEventDetailsTable,
          ForageCollectedEventDetail,
          $$ForageCollectedEventDetailsTableFilterComposer,
          $$ForageCollectedEventDetailsTableOrderingComposer,
          $$ForageCollectedEventDetailsTableAnnotationComposer,
          $$ForageCollectedEventDetailsTableCreateCompanionBuilder,
          $$ForageCollectedEventDetailsTableUpdateCompanionBuilder,
          (
            ForageCollectedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $ForageCollectedEventDetailsTable,
              ForageCollectedEventDetail
            >,
          ),
          ForageCollectedEventDetail,
          PrefetchHooks Function()
        > {
  $$ForageCollectedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $ForageCollectedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ForageCollectedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ForageCollectedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ForageCollectedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => ForageCollectedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
              }) => ForageCollectedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ForageCollectedEventDetailsTable,
                    ForageCollectedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $ForageCollectedEventDetailsTable,
                    ForageCollectedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ForageCollectedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $ForageCollectedEventDetailsTable,
      ForageCollectedEventDetail,
      $$ForageCollectedEventDetailsTableFilterComposer,
      $$ForageCollectedEventDetailsTableOrderingComposer,
      $$ForageCollectedEventDetailsTableAnnotationComposer,
      $$ForageCollectedEventDetailsTableCreateCompanionBuilder,
      $$ForageCollectedEventDetailsTableUpdateCompanionBuilder,
      (
        ForageCollectedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $ForageCollectedEventDetailsTable,
          ForageCollectedEventDetail
        >,
      ),
      ForageCollectedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$TreeChoppedEventDetailsTableCreateCompanionBuilder =
    TreeChoppedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String treeType,
    });
typedef $$TreeChoppedEventDetailsTableUpdateCompanionBuilder =
    TreeChoppedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> treeType,
    });

class $$TreeChoppedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $TreeChoppedEventDetailsTable> {
  $$TreeChoppedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get treeType => $composableBuilder(
    column: $table.treeType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TreeChoppedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $TreeChoppedEventDetailsTable> {
  $$TreeChoppedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get treeType => $composableBuilder(
    column: $table.treeType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TreeChoppedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $TreeChoppedEventDetailsTable> {
  $$TreeChoppedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get treeType =>
      $composableBuilder(column: $table.treeType, builder: (column) => column);
}

class $$TreeChoppedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $TreeChoppedEventDetailsTable,
          TreeChoppedEventDetail,
          $$TreeChoppedEventDetailsTableFilterComposer,
          $$TreeChoppedEventDetailsTableOrderingComposer,
          $$TreeChoppedEventDetailsTableAnnotationComposer,
          $$TreeChoppedEventDetailsTableCreateCompanionBuilder,
          $$TreeChoppedEventDetailsTableUpdateCompanionBuilder,
          (
            TreeChoppedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $TreeChoppedEventDetailsTable,
              TreeChoppedEventDetail
            >,
          ),
          TreeChoppedEventDetail,
          PrefetchHooks Function()
        > {
  $$TreeChoppedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $TreeChoppedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreeChoppedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TreeChoppedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TreeChoppedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> treeType = const Value.absent(),
              }) => TreeChoppedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                treeType: treeType,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String treeType,
              }) => TreeChoppedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                treeType: treeType,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TreeChoppedEventDetailsTable,
                    TreeChoppedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $TreeChoppedEventDetailsTable,
                    TreeChoppedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TreeChoppedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $TreeChoppedEventDetailsTable,
      TreeChoppedEventDetail,
      $$TreeChoppedEventDetailsTableFilterComposer,
      $$TreeChoppedEventDetailsTableOrderingComposer,
      $$TreeChoppedEventDetailsTableAnnotationComposer,
      $$TreeChoppedEventDetailsTableCreateCompanionBuilder,
      $$TreeChoppedEventDetailsTableUpdateCompanionBuilder,
      (
        TreeChoppedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $TreeChoppedEventDetailsTable,
          TreeChoppedEventDetail
        >,
      ),
      TreeChoppedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$TreeChoppedEventDropsTableCreateCompanionBuilder =
    TreeChoppedEventDropsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
    });
typedef $$TreeChoppedEventDropsTableUpdateCompanionBuilder =
    TreeChoppedEventDropsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$TreeChoppedEventDropsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $TreeChoppedEventDropsTable> {
  $$TreeChoppedEventDropsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TreeChoppedEventDropsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $TreeChoppedEventDropsTable> {
  $$TreeChoppedEventDropsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TreeChoppedEventDropsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $TreeChoppedEventDropsTable> {
  $$TreeChoppedEventDropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$TreeChoppedEventDropsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $TreeChoppedEventDropsTable,
          TreeChoppedEventDrop,
          $$TreeChoppedEventDropsTableFilterComposer,
          $$TreeChoppedEventDropsTableOrderingComposer,
          $$TreeChoppedEventDropsTableAnnotationComposer,
          $$TreeChoppedEventDropsTableCreateCompanionBuilder,
          $$TreeChoppedEventDropsTableUpdateCompanionBuilder,
          (
            TreeChoppedEventDrop,
            BaseReferences<
              _$LifeLogDatabase,
              $TreeChoppedEventDropsTable,
              TreeChoppedEventDrop
            >,
          ),
          TreeChoppedEventDrop,
          PrefetchHooks Function()
        > {
  $$TreeChoppedEventDropsTableTableManager(
    _$LifeLogDatabase db,
    $TreeChoppedEventDropsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreeChoppedEventDropsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TreeChoppedEventDropsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TreeChoppedEventDropsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => TreeChoppedEventDropsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
              }) => TreeChoppedEventDropsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TreeChoppedEventDropsTable,
                    TreeChoppedEventDrop
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $TreeChoppedEventDropsTable,
                    TreeChoppedEventDrop
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TreeChoppedEventDropsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $TreeChoppedEventDropsTable,
      TreeChoppedEventDrop,
      $$TreeChoppedEventDropsTableFilterComposer,
      $$TreeChoppedEventDropsTableOrderingComposer,
      $$TreeChoppedEventDropsTableAnnotationComposer,
      $$TreeChoppedEventDropsTableCreateCompanionBuilder,
      $$TreeChoppedEventDropsTableUpdateCompanionBuilder,
      (
        TreeChoppedEventDrop,
        BaseReferences<
          _$LifeLogDatabase,
          $TreeChoppedEventDropsTable,
          TreeChoppedEventDrop
        >,
      ),
      TreeChoppedEventDrop,
      PrefetchHooks Function()
    >;
typedef $$OreMinedEventDetailsTableCreateCompanionBuilder =
    OreMinedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String stoneId,
      required String stoneType,
      required int pickaxeLevel,
    });
typedef $$OreMinedEventDetailsTableUpdateCompanionBuilder =
    OreMinedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> stoneId,
      Value<String> stoneType,
      Value<int> pickaxeLevel,
    });

class $$OreMinedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $OreMinedEventDetailsTable> {
  $$OreMinedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stoneId => $composableBuilder(
    column: $table.stoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stoneType => $composableBuilder(
    column: $table.stoneType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pickaxeLevel => $composableBuilder(
    column: $table.pickaxeLevel,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OreMinedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $OreMinedEventDetailsTable> {
  $$OreMinedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stoneId => $composableBuilder(
    column: $table.stoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stoneType => $composableBuilder(
    column: $table.stoneType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pickaxeLevel => $composableBuilder(
    column: $table.pickaxeLevel,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OreMinedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $OreMinedEventDetailsTable> {
  $$OreMinedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stoneId =>
      $composableBuilder(column: $table.stoneId, builder: (column) => column);

  GeneratedColumn<String> get stoneType =>
      $composableBuilder(column: $table.stoneType, builder: (column) => column);

  GeneratedColumn<int> get pickaxeLevel => $composableBuilder(
    column: $table.pickaxeLevel,
    builder: (column) => column,
  );
}

class $$OreMinedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $OreMinedEventDetailsTable,
          OreMinedEventDetail,
          $$OreMinedEventDetailsTableFilterComposer,
          $$OreMinedEventDetailsTableOrderingComposer,
          $$OreMinedEventDetailsTableAnnotationComposer,
          $$OreMinedEventDetailsTableCreateCompanionBuilder,
          $$OreMinedEventDetailsTableUpdateCompanionBuilder,
          (
            OreMinedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $OreMinedEventDetailsTable,
              OreMinedEventDetail
            >,
          ),
          OreMinedEventDetail,
          PrefetchHooks Function()
        > {
  $$OreMinedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $OreMinedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OreMinedEventDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OreMinedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$OreMinedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> stoneId = const Value.absent(),
                Value<String> stoneType = const Value.absent(),
                Value<int> pickaxeLevel = const Value.absent(),
              }) => OreMinedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                stoneId: stoneId,
                stoneType: stoneType,
                pickaxeLevel: pickaxeLevel,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String stoneId,
                required String stoneType,
                required int pickaxeLevel,
              }) => OreMinedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                stoneId: stoneId,
                stoneType: stoneType,
                pickaxeLevel: pickaxeLevel,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OreMinedEventDetailsTable, OreMinedEventDetail>(
                    table,
                  ),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $OreMinedEventDetailsTable,
                    OreMinedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OreMinedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $OreMinedEventDetailsTable,
      OreMinedEventDetail,
      $$OreMinedEventDetailsTableFilterComposer,
      $$OreMinedEventDetailsTableOrderingComposer,
      $$OreMinedEventDetailsTableAnnotationComposer,
      $$OreMinedEventDetailsTableCreateCompanionBuilder,
      $$OreMinedEventDetailsTableUpdateCompanionBuilder,
      (
        OreMinedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $OreMinedEventDetailsTable,
          OreMinedEventDetail
        >,
      ),
      OreMinedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$OreMinedEventDropsTableCreateCompanionBuilder =
    OreMinedEventDropsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
    });
typedef $$OreMinedEventDropsTableUpdateCompanionBuilder =
    OreMinedEventDropsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$OreMinedEventDropsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $OreMinedEventDropsTable> {
  $$OreMinedEventDropsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OreMinedEventDropsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $OreMinedEventDropsTable> {
  $$OreMinedEventDropsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OreMinedEventDropsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $OreMinedEventDropsTable> {
  $$OreMinedEventDropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$OreMinedEventDropsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $OreMinedEventDropsTable,
          OreMinedEventDrop,
          $$OreMinedEventDropsTableFilterComposer,
          $$OreMinedEventDropsTableOrderingComposer,
          $$OreMinedEventDropsTableAnnotationComposer,
          $$OreMinedEventDropsTableCreateCompanionBuilder,
          $$OreMinedEventDropsTableUpdateCompanionBuilder,
          (
            OreMinedEventDrop,
            BaseReferences<
              _$LifeLogDatabase,
              $OreMinedEventDropsTable,
              OreMinedEventDrop
            >,
          ),
          OreMinedEventDrop,
          PrefetchHooks Function()
        > {
  $$OreMinedEventDropsTableTableManager(
    _$LifeLogDatabase db,
    $OreMinedEventDropsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OreMinedEventDropsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OreMinedEventDropsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OreMinedEventDropsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => OreMinedEventDropsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
              }) => OreMinedEventDropsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OreMinedEventDropsTable, OreMinedEventDrop>(
                    table,
                  ),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $OreMinedEventDropsTable,
                    OreMinedEventDrop
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OreMinedEventDropsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $OreMinedEventDropsTable,
      OreMinedEventDrop,
      $$OreMinedEventDropsTableFilterComposer,
      $$OreMinedEventDropsTableOrderingComposer,
      $$OreMinedEventDropsTableAnnotationComposer,
      $$OreMinedEventDropsTableCreateCompanionBuilder,
      $$OreMinedEventDropsTableUpdateCompanionBuilder,
      (
        OreMinedEventDrop,
        BaseReferences<
          _$LifeLogDatabase,
          $OreMinedEventDropsTable,
          OreMinedEventDrop
        >,
      ),
      OreMinedEventDrop,
      PrefetchHooks Function()
    >;
typedef $$MuseumDonationEventDetailsTableCreateCompanionBuilder =
    MuseumDonationEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
    });
typedef $$MuseumDonationEventDetailsTableUpdateCompanionBuilder =
    MuseumDonationEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
    });

class $$MuseumDonationEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $MuseumDonationEventDetailsTable> {
  $$MuseumDonationEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MuseumDonationEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $MuseumDonationEventDetailsTable> {
  $$MuseumDonationEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MuseumDonationEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $MuseumDonationEventDetailsTable> {
  $$MuseumDonationEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);
}

class $$MuseumDonationEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $MuseumDonationEventDetailsTable,
          MuseumDonationEventDetail,
          $$MuseumDonationEventDetailsTableFilterComposer,
          $$MuseumDonationEventDetailsTableOrderingComposer,
          $$MuseumDonationEventDetailsTableAnnotationComposer,
          $$MuseumDonationEventDetailsTableCreateCompanionBuilder,
          $$MuseumDonationEventDetailsTableUpdateCompanionBuilder,
          (
            MuseumDonationEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $MuseumDonationEventDetailsTable,
              MuseumDonationEventDetail
            >,
          ),
          MuseumDonationEventDetail,
          PrefetchHooks Function()
        > {
  $$MuseumDonationEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $MuseumDonationEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MuseumDonationEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MuseumDonationEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MuseumDonationEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
              }) => MuseumDonationEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
              }) => MuseumDonationEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MuseumDonationEventDetailsTable,
                    MuseumDonationEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $MuseumDonationEventDetailsTable,
                    MuseumDonationEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MuseumDonationEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $MuseumDonationEventDetailsTable,
      MuseumDonationEventDetail,
      $$MuseumDonationEventDetailsTableFilterComposer,
      $$MuseumDonationEventDetailsTableOrderingComposer,
      $$MuseumDonationEventDetailsTableAnnotationComposer,
      $$MuseumDonationEventDetailsTableCreateCompanionBuilder,
      $$MuseumDonationEventDetailsTableUpdateCompanionBuilder,
      (
        MuseumDonationEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $MuseumDonationEventDetailsTable,
          MuseumDonationEventDetail
        >,
      ),
      MuseumDonationEventDetail,
      PrefetchHooks Function()
    >;
typedef $$MuseumDonationEventRewardTableCreateCompanionBuilder =
    MuseumDonationEventRewardCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String rewardId,
      Value<String?> rewardItemId,
      Value<String?> rewardItemName,
      required int quantity,
    });
typedef $$MuseumDonationEventRewardTableUpdateCompanionBuilder =
    MuseumDonationEventRewardCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> rewardId,
      Value<String?> rewardItemId,
      Value<String?> rewardItemName,
      Value<int> quantity,
    });

class $$MuseumDonationEventRewardTableFilterComposer
    extends Composer<_$LifeLogDatabase, $MuseumDonationEventRewardTable> {
  $$MuseumDonationEventRewardTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardId => $composableBuilder(
    column: $table.rewardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardItemId => $composableBuilder(
    column: $table.rewardItemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardItemName => $composableBuilder(
    column: $table.rewardItemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MuseumDonationEventRewardTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $MuseumDonationEventRewardTable> {
  $$MuseumDonationEventRewardTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardId => $composableBuilder(
    column: $table.rewardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardItemId => $composableBuilder(
    column: $table.rewardItemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardItemName => $composableBuilder(
    column: $table.rewardItemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MuseumDonationEventRewardTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $MuseumDonationEventRewardTable> {
  $$MuseumDonationEventRewardTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rewardId =>
      $composableBuilder(column: $table.rewardId, builder: (column) => column);

  GeneratedColumn<String> get rewardItemId => $composableBuilder(
    column: $table.rewardItemId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rewardItemName => $composableBuilder(
    column: $table.rewardItemName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);
}

class $$MuseumDonationEventRewardTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $MuseumDonationEventRewardTable,
          MuseumDonationReward,
          $$MuseumDonationEventRewardTableFilterComposer,
          $$MuseumDonationEventRewardTableOrderingComposer,
          $$MuseumDonationEventRewardTableAnnotationComposer,
          $$MuseumDonationEventRewardTableCreateCompanionBuilder,
          $$MuseumDonationEventRewardTableUpdateCompanionBuilder,
          (
            MuseumDonationReward,
            BaseReferences<
              _$LifeLogDatabase,
              $MuseumDonationEventRewardTable,
              MuseumDonationReward
            >,
          ),
          MuseumDonationReward,
          PrefetchHooks Function()
        > {
  $$MuseumDonationEventRewardTableTableManager(
    _$LifeLogDatabase db,
    $MuseumDonationEventRewardTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MuseumDonationEventRewardTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MuseumDonationEventRewardTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MuseumDonationEventRewardTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> rewardId = const Value.absent(),
                Value<String?> rewardItemId = const Value.absent(),
                Value<String?> rewardItemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
              }) => MuseumDonationEventRewardCompanion(
                id: id,
                gameEventId: gameEventId,
                rewardId: rewardId,
                rewardItemId: rewardItemId,
                rewardItemName: rewardItemName,
                quantity: quantity,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String rewardId,
                Value<String?> rewardItemId = const Value.absent(),
                Value<String?> rewardItemName = const Value.absent(),
                required int quantity,
              }) => MuseumDonationEventRewardCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                rewardId: rewardId,
                rewardItemId: rewardItemId,
                rewardItemName: rewardItemName,
                quantity: quantity,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MuseumDonationEventRewardTable,
                    MuseumDonationReward
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $MuseumDonationEventRewardTable,
                    MuseumDonationReward
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MuseumDonationEventRewardTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $MuseumDonationEventRewardTable,
      MuseumDonationReward,
      $$MuseumDonationEventRewardTableFilterComposer,
      $$MuseumDonationEventRewardTableOrderingComposer,
      $$MuseumDonationEventRewardTableAnnotationComposer,
      $$MuseumDonationEventRewardTableCreateCompanionBuilder,
      $$MuseumDonationEventRewardTableUpdateCompanionBuilder,
      (
        MuseumDonationReward,
        BaseReferences<
          _$LifeLogDatabase,
          $MuseumDonationEventRewardTable,
          MuseumDonationReward
        >,
      ),
      MuseumDonationReward,
      PrefetchHooks Function()
    >;
typedef $$QuestEventDetailsTableCreateCompanionBuilder =
    QuestEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String questId,
      required String questName,
      required String questDescription,
      required String currentObjective,
      Value<String?> npcId,
      Value<String?> npcName,
      required String status,
    });
typedef $$QuestEventDetailsTableUpdateCompanionBuilder =
    QuestEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> questId,
      Value<String> questName,
      Value<String> questDescription,
      Value<String> currentObjective,
      Value<String?> npcId,
      Value<String?> npcName,
      Value<String> status,
    });

class $$QuestEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $QuestEventDetailsTable> {
  $$QuestEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questId => $composableBuilder(
    column: $table.questId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questName => $composableBuilder(
    column: $table.questName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questDescription => $composableBuilder(
    column: $table.questDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currentObjective => $composableBuilder(
    column: $table.currentObjective,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcId => $composableBuilder(
    column: $table.npcId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QuestEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $QuestEventDetailsTable> {
  $$QuestEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questId => $composableBuilder(
    column: $table.questId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questName => $composableBuilder(
    column: $table.questName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questDescription => $composableBuilder(
    column: $table.questDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentObjective => $composableBuilder(
    column: $table.currentObjective,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcId => $composableBuilder(
    column: $table.npcId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuestEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $QuestEventDetailsTable> {
  $$QuestEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get questId =>
      $composableBuilder(column: $table.questId, builder: (column) => column);

  GeneratedColumn<String> get questName =>
      $composableBuilder(column: $table.questName, builder: (column) => column);

  GeneratedColumn<String> get questDescription => $composableBuilder(
    column: $table.questDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currentObjective => $composableBuilder(
    column: $table.currentObjective,
    builder: (column) => column,
  );

  GeneratedColumn<String> get npcId =>
      $composableBuilder(column: $table.npcId, builder: (column) => column);

  GeneratedColumn<String> get npcName =>
      $composableBuilder(column: $table.npcName, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$QuestEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $QuestEventDetailsTable,
          QuestEventDetail,
          $$QuestEventDetailsTableFilterComposer,
          $$QuestEventDetailsTableOrderingComposer,
          $$QuestEventDetailsTableAnnotationComposer,
          $$QuestEventDetailsTableCreateCompanionBuilder,
          $$QuestEventDetailsTableUpdateCompanionBuilder,
          (
            QuestEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $QuestEventDetailsTable,
              QuestEventDetail
            >,
          ),
          QuestEventDetail,
          PrefetchHooks Function()
        > {
  $$QuestEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $QuestEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuestEventDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuestEventDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuestEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> questId = const Value.absent(),
                Value<String> questName = const Value.absent(),
                Value<String> questDescription = const Value.absent(),
                Value<String> currentObjective = const Value.absent(),
                Value<String?> npcId = const Value.absent(),
                Value<String?> npcName = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => QuestEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                questId: questId,
                questName: questName,
                questDescription: questDescription,
                currentObjective: currentObjective,
                npcId: npcId,
                npcName: npcName,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String questId,
                required String questName,
                required String questDescription,
                required String currentObjective,
                Value<String?> npcId = const Value.absent(),
                Value<String?> npcName = const Value.absent(),
                required String status,
              }) => QuestEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                questId: questId,
                questName: questName,
                questDescription: questDescription,
                currentObjective: currentObjective,
                npcId: npcId,
                npcName: npcName,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuestEventDetailsTable, QuestEventDetail>(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $QuestEventDetailsTable,
                    QuestEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuestEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $QuestEventDetailsTable,
      QuestEventDetail,
      $$QuestEventDetailsTableFilterComposer,
      $$QuestEventDetailsTableOrderingComposer,
      $$QuestEventDetailsTableAnnotationComposer,
      $$QuestEventDetailsTableCreateCompanionBuilder,
      $$QuestEventDetailsTableUpdateCompanionBuilder,
      (
        QuestEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $QuestEventDetailsTable,
          QuestEventDetail
        >,
      ),
      QuestEventDetail,
      PrefetchHooks Function()
    >;
typedef $$QuestEventRewardsTableCreateCompanionBuilder =
    QuestEventRewardsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String rewardType,
      Value<String?> rewardId,
      Value<String?> rewardName,
      required int quantity,
    });
typedef $$QuestEventRewardsTableUpdateCompanionBuilder =
    QuestEventRewardsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> rewardType,
      Value<String?> rewardId,
      Value<String?> rewardName,
      Value<int> quantity,
    });

class $$QuestEventRewardsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $QuestEventRewardsTable> {
  $$QuestEventRewardsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardType => $composableBuilder(
    column: $table.rewardType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardId => $composableBuilder(
    column: $table.rewardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardName => $composableBuilder(
    column: $table.rewardName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QuestEventRewardsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $QuestEventRewardsTable> {
  $$QuestEventRewardsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardType => $composableBuilder(
    column: $table.rewardType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardId => $composableBuilder(
    column: $table.rewardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardName => $composableBuilder(
    column: $table.rewardName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuestEventRewardsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $QuestEventRewardsTable> {
  $$QuestEventRewardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rewardType => $composableBuilder(
    column: $table.rewardType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rewardId =>
      $composableBuilder(column: $table.rewardId, builder: (column) => column);

  GeneratedColumn<String> get rewardName => $composableBuilder(
    column: $table.rewardName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);
}

class $$QuestEventRewardsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $QuestEventRewardsTable,
          QuestEventReward,
          $$QuestEventRewardsTableFilterComposer,
          $$QuestEventRewardsTableOrderingComposer,
          $$QuestEventRewardsTableAnnotationComposer,
          $$QuestEventRewardsTableCreateCompanionBuilder,
          $$QuestEventRewardsTableUpdateCompanionBuilder,
          (
            QuestEventReward,
            BaseReferences<
              _$LifeLogDatabase,
              $QuestEventRewardsTable,
              QuestEventReward
            >,
          ),
          QuestEventReward,
          PrefetchHooks Function()
        > {
  $$QuestEventRewardsTableTableManager(
    _$LifeLogDatabase db,
    $QuestEventRewardsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuestEventRewardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuestEventRewardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuestEventRewardsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> rewardType = const Value.absent(),
                Value<String?> rewardId = const Value.absent(),
                Value<String?> rewardName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
              }) => QuestEventRewardsCompanion(
                id: id,
                gameEventId: gameEventId,
                rewardType: rewardType,
                rewardId: rewardId,
                rewardName: rewardName,
                quantity: quantity,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String rewardType,
                Value<String?> rewardId = const Value.absent(),
                Value<String?> rewardName = const Value.absent(),
                required int quantity,
              }) => QuestEventRewardsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                rewardType: rewardType,
                rewardId: rewardId,
                rewardName: rewardName,
                quantity: quantity,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuestEventRewardsTable, QuestEventReward>(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $QuestEventRewardsTable,
                    QuestEventReward
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuestEventRewardsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $QuestEventRewardsTable,
      QuestEventReward,
      $$QuestEventRewardsTableFilterComposer,
      $$QuestEventRewardsTableOrderingComposer,
      $$QuestEventRewardsTableAnnotationComposer,
      $$QuestEventRewardsTableCreateCompanionBuilder,
      $$QuestEventRewardsTableUpdateCompanionBuilder,
      (
        QuestEventReward,
        BaseReferences<
          _$LifeLogDatabase,
          $QuestEventRewardsTable,
          QuestEventReward
        >,
      ),
      QuestEventReward,
      PrefetchHooks Function()
    >;
typedef $$ItemCraftedEventDetailsTableCreateCompanionBuilder =
    ItemCraftedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
    });
typedef $$ItemCraftedEventDetailsTableUpdateCompanionBuilder =
    ItemCraftedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
    });

class $$ItemCraftedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $ItemCraftedEventDetailsTable> {
  $$ItemCraftedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemCraftedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $ItemCraftedEventDetailsTable> {
  $$ItemCraftedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemCraftedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $ItemCraftedEventDetailsTable> {
  $$ItemCraftedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);
}

class $$ItemCraftedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $ItemCraftedEventDetailsTable,
          ItemCraftedEventDetail,
          $$ItemCraftedEventDetailsTableFilterComposer,
          $$ItemCraftedEventDetailsTableOrderingComposer,
          $$ItemCraftedEventDetailsTableAnnotationComposer,
          $$ItemCraftedEventDetailsTableCreateCompanionBuilder,
          $$ItemCraftedEventDetailsTableUpdateCompanionBuilder,
          (
            ItemCraftedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $ItemCraftedEventDetailsTable,
              ItemCraftedEventDetail
            >,
          ),
          ItemCraftedEventDetail,
          PrefetchHooks Function()
        > {
  $$ItemCraftedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $ItemCraftedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemCraftedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ItemCraftedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ItemCraftedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
              }) => ItemCraftedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
              }) => ItemCraftedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ItemCraftedEventDetailsTable,
                    ItemCraftedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $ItemCraftedEventDetailsTable,
                    ItemCraftedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemCraftedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $ItemCraftedEventDetailsTable,
      ItemCraftedEventDetail,
      $$ItemCraftedEventDetailsTableFilterComposer,
      $$ItemCraftedEventDetailsTableOrderingComposer,
      $$ItemCraftedEventDetailsTableAnnotationComposer,
      $$ItemCraftedEventDetailsTableCreateCompanionBuilder,
      $$ItemCraftedEventDetailsTableUpdateCompanionBuilder,
      (
        ItemCraftedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $ItemCraftedEventDetailsTable,
          ItemCraftedEventDetail
        >,
      ),
      ItemCraftedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$ItemCookedEventDetailsTableCreateCompanionBuilder =
    ItemCookedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
    });
typedef $$ItemCookedEventDetailsTableUpdateCompanionBuilder =
    ItemCookedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
    });

class $$ItemCookedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $ItemCookedEventDetailsTable> {
  $$ItemCookedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemCookedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $ItemCookedEventDetailsTable> {
  $$ItemCookedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemCookedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $ItemCookedEventDetailsTable> {
  $$ItemCookedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);
}

class $$ItemCookedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $ItemCookedEventDetailsTable,
          ItemCookedEventDetail,
          $$ItemCookedEventDetailsTableFilterComposer,
          $$ItemCookedEventDetailsTableOrderingComposer,
          $$ItemCookedEventDetailsTableAnnotationComposer,
          $$ItemCookedEventDetailsTableCreateCompanionBuilder,
          $$ItemCookedEventDetailsTableUpdateCompanionBuilder,
          (
            ItemCookedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $ItemCookedEventDetailsTable,
              ItemCookedEventDetail
            >,
          ),
          ItemCookedEventDetail,
          PrefetchHooks Function()
        > {
  $$ItemCookedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $ItemCookedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemCookedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ItemCookedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ItemCookedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
              }) => ItemCookedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
              }) => ItemCookedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ItemCookedEventDetailsTable,
                    ItemCookedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $ItemCookedEventDetailsTable,
                    ItemCookedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemCookedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $ItemCookedEventDetailsTable,
      ItemCookedEventDetail,
      $$ItemCookedEventDetailsTableFilterComposer,
      $$ItemCookedEventDetailsTableOrderingComposer,
      $$ItemCookedEventDetailsTableAnnotationComposer,
      $$ItemCookedEventDetailsTableCreateCompanionBuilder,
      $$ItemCookedEventDetailsTableUpdateCompanionBuilder,
      (
        ItemCookedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $ItemCookedEventDetailsTable,
          ItemCookedEventDetail
        >,
      ),
      ItemCookedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$MonsterDefeatedEventDetailsTableCreateCompanionBuilder =
    MonsterDefeatedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String monsterId,
      required String monsterName,
      Value<int?> floorLevel,
      Value<String?> weapon,
      Value<String?> weaponId,
      required int weaponLevel,
    });
typedef $$MonsterDefeatedEventDetailsTableUpdateCompanionBuilder =
    MonsterDefeatedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> monsterId,
      Value<String> monsterName,
      Value<int?> floorLevel,
      Value<String?> weapon,
      Value<String?> weaponId,
      Value<int> weaponLevel,
    });

class $$MonsterDefeatedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $MonsterDefeatedEventDetailsTable> {
  $$MonsterDefeatedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monsterId => $composableBuilder(
    column: $table.monsterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monsterName => $composableBuilder(
    column: $table.monsterName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get floorLevel => $composableBuilder(
    column: $table.floorLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weapon => $composableBuilder(
    column: $table.weapon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weaponId => $composableBuilder(
    column: $table.weaponId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weaponLevel => $composableBuilder(
    column: $table.weaponLevel,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MonsterDefeatedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $MonsterDefeatedEventDetailsTable> {
  $$MonsterDefeatedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monsterId => $composableBuilder(
    column: $table.monsterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monsterName => $composableBuilder(
    column: $table.monsterName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get floorLevel => $composableBuilder(
    column: $table.floorLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weapon => $composableBuilder(
    column: $table.weapon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weaponId => $composableBuilder(
    column: $table.weaponId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weaponLevel => $composableBuilder(
    column: $table.weaponLevel,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MonsterDefeatedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $MonsterDefeatedEventDetailsTable> {
  $$MonsterDefeatedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get monsterId =>
      $composableBuilder(column: $table.monsterId, builder: (column) => column);

  GeneratedColumn<String> get monsterName => $composableBuilder(
    column: $table.monsterName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get floorLevel => $composableBuilder(
    column: $table.floorLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weapon =>
      $composableBuilder(column: $table.weapon, builder: (column) => column);

  GeneratedColumn<String> get weaponId =>
      $composableBuilder(column: $table.weaponId, builder: (column) => column);

  GeneratedColumn<int> get weaponLevel => $composableBuilder(
    column: $table.weaponLevel,
    builder: (column) => column,
  );
}

class $$MonsterDefeatedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $MonsterDefeatedEventDetailsTable,
          MonsterDefeatedEventDetail,
          $$MonsterDefeatedEventDetailsTableFilterComposer,
          $$MonsterDefeatedEventDetailsTableOrderingComposer,
          $$MonsterDefeatedEventDetailsTableAnnotationComposer,
          $$MonsterDefeatedEventDetailsTableCreateCompanionBuilder,
          $$MonsterDefeatedEventDetailsTableUpdateCompanionBuilder,
          (
            MonsterDefeatedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $MonsterDefeatedEventDetailsTable,
              MonsterDefeatedEventDetail
            >,
          ),
          MonsterDefeatedEventDetail,
          PrefetchHooks Function()
        > {
  $$MonsterDefeatedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $MonsterDefeatedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonsterDefeatedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MonsterDefeatedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MonsterDefeatedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> monsterId = const Value.absent(),
                Value<String> monsterName = const Value.absent(),
                Value<int?> floorLevel = const Value.absent(),
                Value<String?> weapon = const Value.absent(),
                Value<String?> weaponId = const Value.absent(),
                Value<int> weaponLevel = const Value.absent(),
              }) => MonsterDefeatedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                monsterId: monsterId,
                monsterName: monsterName,
                floorLevel: floorLevel,
                weapon: weapon,
                weaponId: weaponId,
                weaponLevel: weaponLevel,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String monsterId,
                required String monsterName,
                Value<int?> floorLevel = const Value.absent(),
                Value<String?> weapon = const Value.absent(),
                Value<String?> weaponId = const Value.absent(),
                required int weaponLevel,
              }) => MonsterDefeatedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                monsterId: monsterId,
                monsterName: monsterName,
                floorLevel: floorLevel,
                weapon: weapon,
                weaponId: weaponId,
                weaponLevel: weaponLevel,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MonsterDefeatedEventDetailsTable,
                    MonsterDefeatedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $MonsterDefeatedEventDetailsTable,
                    MonsterDefeatedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MonsterDefeatedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $MonsterDefeatedEventDetailsTable,
      MonsterDefeatedEventDetail,
      $$MonsterDefeatedEventDetailsTableFilterComposer,
      $$MonsterDefeatedEventDetailsTableOrderingComposer,
      $$MonsterDefeatedEventDetailsTableAnnotationComposer,
      $$MonsterDefeatedEventDetailsTableCreateCompanionBuilder,
      $$MonsterDefeatedEventDetailsTableUpdateCompanionBuilder,
      (
        MonsterDefeatedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $MonsterDefeatedEventDetailsTable,
          MonsterDefeatedEventDetail
        >,
      ),
      MonsterDefeatedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$MonsterDefeatedEventDropsTableCreateCompanionBuilder =
    MonsterDefeatedEventDropsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
    });
typedef $$MonsterDefeatedEventDropsTableUpdateCompanionBuilder =
    MonsterDefeatedEventDropsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$MonsterDefeatedEventDropsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $MonsterDefeatedEventDropsTable> {
  $$MonsterDefeatedEventDropsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MonsterDefeatedEventDropsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $MonsterDefeatedEventDropsTable> {
  $$MonsterDefeatedEventDropsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MonsterDefeatedEventDropsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $MonsterDefeatedEventDropsTable> {
  $$MonsterDefeatedEventDropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$MonsterDefeatedEventDropsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $MonsterDefeatedEventDropsTable,
          MonsterDefeatedEventDrop,
          $$MonsterDefeatedEventDropsTableFilterComposer,
          $$MonsterDefeatedEventDropsTableOrderingComposer,
          $$MonsterDefeatedEventDropsTableAnnotationComposer,
          $$MonsterDefeatedEventDropsTableCreateCompanionBuilder,
          $$MonsterDefeatedEventDropsTableUpdateCompanionBuilder,
          (
            MonsterDefeatedEventDrop,
            BaseReferences<
              _$LifeLogDatabase,
              $MonsterDefeatedEventDropsTable,
              MonsterDefeatedEventDrop
            >,
          ),
          MonsterDefeatedEventDrop,
          PrefetchHooks Function()
        > {
  $$MonsterDefeatedEventDropsTableTableManager(
    _$LifeLogDatabase db,
    $MonsterDefeatedEventDropsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonsterDefeatedEventDropsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MonsterDefeatedEventDropsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MonsterDefeatedEventDropsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => MonsterDefeatedEventDropsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
              }) => MonsterDefeatedEventDropsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MonsterDefeatedEventDropsTable,
                    MonsterDefeatedEventDrop
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $MonsterDefeatedEventDropsTable,
                    MonsterDefeatedEventDrop
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MonsterDefeatedEventDropsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $MonsterDefeatedEventDropsTable,
      MonsterDefeatedEventDrop,
      $$MonsterDefeatedEventDropsTableFilterComposer,
      $$MonsterDefeatedEventDropsTableOrderingComposer,
      $$MonsterDefeatedEventDropsTableAnnotationComposer,
      $$MonsterDefeatedEventDropsTableCreateCompanionBuilder,
      $$MonsterDefeatedEventDropsTableUpdateCompanionBuilder,
      (
        MonsterDefeatedEventDrop,
        BaseReferences<
          _$LifeLogDatabase,
          $MonsterDefeatedEventDropsTable,
          MonsterDefeatedEventDrop
        >,
      ),
      MonsterDefeatedEventDrop,
      PrefetchHooks Function()
    >;
typedef $$PlayerFaintedEventDetailsTableCreateCompanionBuilder =
    PlayerFaintedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      Value<int?> floorLevel,
      Value<String?> monsterId,
      Value<String?> monsterName,
      required double stamina,
      required int health,
    });
typedef $$PlayerFaintedEventDetailsTableUpdateCompanionBuilder =
    PlayerFaintedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<int?> floorLevel,
      Value<String?> monsterId,
      Value<String?> monsterName,
      Value<double> stamina,
      Value<int> health,
    });

class $$PlayerFaintedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $PlayerFaintedEventDetailsTable> {
  $$PlayerFaintedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get floorLevel => $composableBuilder(
    column: $table.floorLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monsterId => $composableBuilder(
    column: $table.monsterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monsterName => $composableBuilder(
    column: $table.monsterName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stamina => $composableBuilder(
    column: $table.stamina,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get health => $composableBuilder(
    column: $table.health,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlayerFaintedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $PlayerFaintedEventDetailsTable> {
  $$PlayerFaintedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get floorLevel => $composableBuilder(
    column: $table.floorLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monsterId => $composableBuilder(
    column: $table.monsterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monsterName => $composableBuilder(
    column: $table.monsterName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stamina => $composableBuilder(
    column: $table.stamina,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get health => $composableBuilder(
    column: $table.health,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlayerFaintedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $PlayerFaintedEventDetailsTable> {
  $$PlayerFaintedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get floorLevel => $composableBuilder(
    column: $table.floorLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get monsterId =>
      $composableBuilder(column: $table.monsterId, builder: (column) => column);

  GeneratedColumn<String> get monsterName => $composableBuilder(
    column: $table.monsterName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get stamina =>
      $composableBuilder(column: $table.stamina, builder: (column) => column);

  GeneratedColumn<int> get health =>
      $composableBuilder(column: $table.health, builder: (column) => column);
}

class $$PlayerFaintedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $PlayerFaintedEventDetailsTable,
          PlayerFaintedEventDetail,
          $$PlayerFaintedEventDetailsTableFilterComposer,
          $$PlayerFaintedEventDetailsTableOrderingComposer,
          $$PlayerFaintedEventDetailsTableAnnotationComposer,
          $$PlayerFaintedEventDetailsTableCreateCompanionBuilder,
          $$PlayerFaintedEventDetailsTableUpdateCompanionBuilder,
          (
            PlayerFaintedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $PlayerFaintedEventDetailsTable,
              PlayerFaintedEventDetail
            >,
          ),
          PlayerFaintedEventDetail,
          PrefetchHooks Function()
        > {
  $$PlayerFaintedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $PlayerFaintedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlayerFaintedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PlayerFaintedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PlayerFaintedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<int?> floorLevel = const Value.absent(),
                Value<String?> monsterId = const Value.absent(),
                Value<String?> monsterName = const Value.absent(),
                Value<double> stamina = const Value.absent(),
                Value<int> health = const Value.absent(),
              }) => PlayerFaintedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                floorLevel: floorLevel,
                monsterId: monsterId,
                monsterName: monsterName,
                stamina: stamina,
                health: health,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                Value<int?> floorLevel = const Value.absent(),
                Value<String?> monsterId = const Value.absent(),
                Value<String?> monsterName = const Value.absent(),
                required double stamina,
                required int health,
              }) => PlayerFaintedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                floorLevel: floorLevel,
                monsterId: monsterId,
                monsterName: monsterName,
                stamina: stamina,
                health: health,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PlayerFaintedEventDetailsTable,
                    PlayerFaintedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $PlayerFaintedEventDetailsTable,
                    PlayerFaintedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlayerFaintedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $PlayerFaintedEventDetailsTable,
      PlayerFaintedEventDetail,
      $$PlayerFaintedEventDetailsTableFilterComposer,
      $$PlayerFaintedEventDetailsTableOrderingComposer,
      $$PlayerFaintedEventDetailsTableAnnotationComposer,
      $$PlayerFaintedEventDetailsTableCreateCompanionBuilder,
      $$PlayerFaintedEventDetailsTableUpdateCompanionBuilder,
      (
        PlayerFaintedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $PlayerFaintedEventDetailsTable,
          PlayerFaintedEventDetail
        >,
      ),
      PlayerFaintedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$PlayerFaintedEventLostItemsTableCreateCompanionBuilder =
    PlayerFaintedEventLostItemsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
    });
typedef $$PlayerFaintedEventLostItemsTableUpdateCompanionBuilder =
    PlayerFaintedEventLostItemsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$PlayerFaintedEventLostItemsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $PlayerFaintedEventLostItemsTable> {
  $$PlayerFaintedEventLostItemsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlayerFaintedEventLostItemsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $PlayerFaintedEventLostItemsTable> {
  $$PlayerFaintedEventLostItemsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlayerFaintedEventLostItemsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $PlayerFaintedEventLostItemsTable> {
  $$PlayerFaintedEventLostItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$PlayerFaintedEventLostItemsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $PlayerFaintedEventLostItemsTable,
          PlayerFaintedEventLostItem,
          $$PlayerFaintedEventLostItemsTableFilterComposer,
          $$PlayerFaintedEventLostItemsTableOrderingComposer,
          $$PlayerFaintedEventLostItemsTableAnnotationComposer,
          $$PlayerFaintedEventLostItemsTableCreateCompanionBuilder,
          $$PlayerFaintedEventLostItemsTableUpdateCompanionBuilder,
          (
            PlayerFaintedEventLostItem,
            BaseReferences<
              _$LifeLogDatabase,
              $PlayerFaintedEventLostItemsTable,
              PlayerFaintedEventLostItem
            >,
          ),
          PlayerFaintedEventLostItem,
          PrefetchHooks Function()
        > {
  $$PlayerFaintedEventLostItemsTableTableManager(
    _$LifeLogDatabase db,
    $PlayerFaintedEventLostItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlayerFaintedEventLostItemsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PlayerFaintedEventLostItemsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PlayerFaintedEventLostItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => PlayerFaintedEventLostItemsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
              }) => PlayerFaintedEventLostItemsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PlayerFaintedEventLostItemsTable,
                    PlayerFaintedEventLostItem
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $PlayerFaintedEventLostItemsTable,
                    PlayerFaintedEventLostItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlayerFaintedEventLostItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $PlayerFaintedEventLostItemsTable,
      PlayerFaintedEventLostItem,
      $$PlayerFaintedEventLostItemsTableFilterComposer,
      $$PlayerFaintedEventLostItemsTableOrderingComposer,
      $$PlayerFaintedEventLostItemsTableAnnotationComposer,
      $$PlayerFaintedEventLostItemsTableCreateCompanionBuilder,
      $$PlayerFaintedEventLostItemsTableUpdateCompanionBuilder,
      (
        PlayerFaintedEventLostItem,
        BaseReferences<
          _$LifeLogDatabase,
          $PlayerFaintedEventLostItemsTable,
          PlayerFaintedEventLostItem
        >,
      ),
      PlayerFaintedEventLostItem,
      PrefetchHooks Function()
    >;
typedef $$MilestoneEventDetailsTableCreateCompanionBuilder =
    MilestoneEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      Value<int?> bundleId,
      Value<String?> bundleName,
      Value<int?> areaId,
      Value<String?> areaName,
      Value<String?> projectId,
      Value<String?> projectName,
    });
typedef $$MilestoneEventDetailsTableUpdateCompanionBuilder =
    MilestoneEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<int?> bundleId,
      Value<String?> bundleName,
      Value<int?> areaId,
      Value<String?> areaName,
      Value<String?> projectId,
      Value<String?> projectName,
    });

class $$MilestoneEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $MilestoneEventDetailsTable> {
  $$MilestoneEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bundleId => $composableBuilder(
    column: $table.bundleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bundleName => $composableBuilder(
    column: $table.bundleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectName => $composableBuilder(
    column: $table.projectName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MilestoneEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $MilestoneEventDetailsTable> {
  $$MilestoneEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bundleId => $composableBuilder(
    column: $table.bundleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bundleName => $composableBuilder(
    column: $table.bundleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectId => $composableBuilder(
    column: $table.projectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectName => $composableBuilder(
    column: $table.projectName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MilestoneEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $MilestoneEventDetailsTable> {
  $$MilestoneEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bundleId =>
      $composableBuilder(column: $table.bundleId, builder: (column) => column);

  GeneratedColumn<String> get bundleName => $composableBuilder(
    column: $table.bundleName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get areaId =>
      $composableBuilder(column: $table.areaId, builder: (column) => column);

  GeneratedColumn<String> get areaName =>
      $composableBuilder(column: $table.areaName, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get projectName => $composableBuilder(
    column: $table.projectName,
    builder: (column) => column,
  );
}

class $$MilestoneEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $MilestoneEventDetailsTable,
          MilestoneEventDetail,
          $$MilestoneEventDetailsTableFilterComposer,
          $$MilestoneEventDetailsTableOrderingComposer,
          $$MilestoneEventDetailsTableAnnotationComposer,
          $$MilestoneEventDetailsTableCreateCompanionBuilder,
          $$MilestoneEventDetailsTableUpdateCompanionBuilder,
          (
            MilestoneEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $MilestoneEventDetailsTable,
              MilestoneEventDetail
            >,
          ),
          MilestoneEventDetail,
          PrefetchHooks Function()
        > {
  $$MilestoneEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $MilestoneEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MilestoneEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MilestoneEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MilestoneEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<int?> bundleId = const Value.absent(),
                Value<String?> bundleName = const Value.absent(),
                Value<int?> areaId = const Value.absent(),
                Value<String?> areaName = const Value.absent(),
                Value<String?> projectId = const Value.absent(),
                Value<String?> projectName = const Value.absent(),
              }) => MilestoneEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                bundleId: bundleId,
                bundleName: bundleName,
                areaId: areaId,
                areaName: areaName,
                projectId: projectId,
                projectName: projectName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                Value<int?> bundleId = const Value.absent(),
                Value<String?> bundleName = const Value.absent(),
                Value<int?> areaId = const Value.absent(),
                Value<String?> areaName = const Value.absent(),
                Value<String?> projectId = const Value.absent(),
                Value<String?> projectName = const Value.absent(),
              }) => MilestoneEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                bundleId: bundleId,
                bundleName: bundleName,
                areaId: areaId,
                areaName: areaName,
                projectId: projectId,
                projectName: projectName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MilestoneEventDetailsTable,
                    MilestoneEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $MilestoneEventDetailsTable,
                    MilestoneEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MilestoneEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $MilestoneEventDetailsTable,
      MilestoneEventDetail,
      $$MilestoneEventDetailsTableFilterComposer,
      $$MilestoneEventDetailsTableOrderingComposer,
      $$MilestoneEventDetailsTableAnnotationComposer,
      $$MilestoneEventDetailsTableCreateCompanionBuilder,
      $$MilestoneEventDetailsTableUpdateCompanionBuilder,
      (
        MilestoneEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $MilestoneEventDetailsTable,
          MilestoneEventDetail
        >,
      ),
      MilestoneEventDetail,
      PrefetchHooks Function()
    >;
typedef $$MilestoneEventRewardsTableCreateCompanionBuilder =
    MilestoneEventRewardsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String rewardType,
      required String rewardId,
      required String rewardName,
      required int quantity,
      required int quality,
    });
typedef $$MilestoneEventRewardsTableUpdateCompanionBuilder =
    MilestoneEventRewardsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> rewardType,
      Value<String> rewardId,
      Value<String> rewardName,
      Value<int> quantity,
      Value<int> quality,
    });

class $$MilestoneEventRewardsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $MilestoneEventRewardsTable> {
  $$MilestoneEventRewardsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardType => $composableBuilder(
    column: $table.rewardType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardId => $composableBuilder(
    column: $table.rewardId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardName => $composableBuilder(
    column: $table.rewardName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MilestoneEventRewardsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $MilestoneEventRewardsTable> {
  $$MilestoneEventRewardsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardType => $composableBuilder(
    column: $table.rewardType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardId => $composableBuilder(
    column: $table.rewardId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardName => $composableBuilder(
    column: $table.rewardName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MilestoneEventRewardsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $MilestoneEventRewardsTable> {
  $$MilestoneEventRewardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rewardType => $composableBuilder(
    column: $table.rewardType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rewardId =>
      $composableBuilder(column: $table.rewardId, builder: (column) => column);

  GeneratedColumn<String> get rewardName => $composableBuilder(
    column: $table.rewardName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$MilestoneEventRewardsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $MilestoneEventRewardsTable,
          MilestoneEventReward,
          $$MilestoneEventRewardsTableFilterComposer,
          $$MilestoneEventRewardsTableOrderingComposer,
          $$MilestoneEventRewardsTableAnnotationComposer,
          $$MilestoneEventRewardsTableCreateCompanionBuilder,
          $$MilestoneEventRewardsTableUpdateCompanionBuilder,
          (
            MilestoneEventReward,
            BaseReferences<
              _$LifeLogDatabase,
              $MilestoneEventRewardsTable,
              MilestoneEventReward
            >,
          ),
          MilestoneEventReward,
          PrefetchHooks Function()
        > {
  $$MilestoneEventRewardsTableTableManager(
    _$LifeLogDatabase db,
    $MilestoneEventRewardsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MilestoneEventRewardsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MilestoneEventRewardsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MilestoneEventRewardsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> rewardType = const Value.absent(),
                Value<String> rewardId = const Value.absent(),
                Value<String> rewardName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
              }) => MilestoneEventRewardsCompanion(
                id: id,
                gameEventId: gameEventId,
                rewardType: rewardType,
                rewardId: rewardId,
                rewardName: rewardName,
                quantity: quantity,
                quality: quality,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String rewardType,
                required String rewardId,
                required String rewardName,
                required int quantity,
                required int quality,
              }) => MilestoneEventRewardsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                rewardType: rewardType,
                rewardId: rewardId,
                rewardName: rewardName,
                quantity: quantity,
                quality: quality,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MilestoneEventRewardsTable,
                    MilestoneEventReward
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $MilestoneEventRewardsTable,
                    MilestoneEventReward
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MilestoneEventRewardsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $MilestoneEventRewardsTable,
      MilestoneEventReward,
      $$MilestoneEventRewardsTableFilterComposer,
      $$MilestoneEventRewardsTableOrderingComposer,
      $$MilestoneEventRewardsTableAnnotationComposer,
      $$MilestoneEventRewardsTableCreateCompanionBuilder,
      $$MilestoneEventRewardsTableUpdateCompanionBuilder,
      (
        MilestoneEventReward,
        BaseReferences<
          _$LifeLogDatabase,
          $MilestoneEventRewardsTable,
          MilestoneEventReward
        >,
      ),
      MilestoneEventReward,
      PrefetchHooks Function()
    >;
typedef $$ArtisanGoodsHarvestEventDetailsTableCreateCompanionBuilder =
    ArtisanGoodsHarvestEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
      required String machineId,
      required String machineName,
    });
typedef $$ArtisanGoodsHarvestEventDetailsTableUpdateCompanionBuilder =
    ArtisanGoodsHarvestEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
      Value<String> machineId,
      Value<String> machineName,
    });

class $$ArtisanGoodsHarvestEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $ArtisanGoodsHarvestEventDetailsTable> {
  $$ArtisanGoodsHarvestEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get machineId => $composableBuilder(
    column: $table.machineId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get machineName => $composableBuilder(
    column: $table.machineName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ArtisanGoodsHarvestEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $ArtisanGoodsHarvestEventDetailsTable> {
  $$ArtisanGoodsHarvestEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get machineId => $composableBuilder(
    column: $table.machineId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get machineName => $composableBuilder(
    column: $table.machineName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArtisanGoodsHarvestEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $ArtisanGoodsHarvestEventDetailsTable> {
  $$ArtisanGoodsHarvestEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<String> get machineId =>
      $composableBuilder(column: $table.machineId, builder: (column) => column);

  GeneratedColumn<String> get machineName => $composableBuilder(
    column: $table.machineName,
    builder: (column) => column,
  );
}

class $$ArtisanGoodsHarvestEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $ArtisanGoodsHarvestEventDetailsTable,
          ArtisanGoodsHarvestEventDetail,
          $$ArtisanGoodsHarvestEventDetailsTableFilterComposer,
          $$ArtisanGoodsHarvestEventDetailsTableOrderingComposer,
          $$ArtisanGoodsHarvestEventDetailsTableAnnotationComposer,
          $$ArtisanGoodsHarvestEventDetailsTableCreateCompanionBuilder,
          $$ArtisanGoodsHarvestEventDetailsTableUpdateCompanionBuilder,
          (
            ArtisanGoodsHarvestEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $ArtisanGoodsHarvestEventDetailsTable,
              ArtisanGoodsHarvestEventDetail
            >,
          ),
          ArtisanGoodsHarvestEventDetail,
          PrefetchHooks Function()
        > {
  $$ArtisanGoodsHarvestEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $ArtisanGoodsHarvestEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArtisanGoodsHarvestEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ArtisanGoodsHarvestEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ArtisanGoodsHarvestEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<String> machineId = const Value.absent(),
                Value<String> machineName = const Value.absent(),
              }) => ArtisanGoodsHarvestEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                machineId: machineId,
                machineName: machineName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
                required String machineId,
                required String machineName,
              }) => ArtisanGoodsHarvestEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                machineId: machineId,
                machineName: machineName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ArtisanGoodsHarvestEventDetailsTable,
                    ArtisanGoodsHarvestEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $ArtisanGoodsHarvestEventDetailsTable,
                    ArtisanGoodsHarvestEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ArtisanGoodsHarvestEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $ArtisanGoodsHarvestEventDetailsTable,
      ArtisanGoodsHarvestEventDetail,
      $$ArtisanGoodsHarvestEventDetailsTableFilterComposer,
      $$ArtisanGoodsHarvestEventDetailsTableOrderingComposer,
      $$ArtisanGoodsHarvestEventDetailsTableAnnotationComposer,
      $$ArtisanGoodsHarvestEventDetailsTableCreateCompanionBuilder,
      $$ArtisanGoodsHarvestEventDetailsTableUpdateCompanionBuilder,
      (
        ArtisanGoodsHarvestEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $ArtisanGoodsHarvestEventDetailsTable,
          ArtisanGoodsHarvestEventDetail
        >,
      ),
      ArtisanGoodsHarvestEventDetail,
      PrefetchHooks Function()
    >;
typedef $$AnimalPettedEventDetailsTableCreateCompanionBuilder =
    AnimalPettedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String animalTypeId,
      required String animalTypeName,
      required String animalName,
      required String animalUniqueId,
      required int friendshipBefore,
      required int friendshipAfter,
    });
typedef $$AnimalPettedEventDetailsTableUpdateCompanionBuilder =
    AnimalPettedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> animalTypeId,
      Value<String> animalTypeName,
      Value<String> animalName,
      Value<String> animalUniqueId,
      Value<int> friendshipBefore,
      Value<int> friendshipAfter,
    });

class $$AnimalPettedEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $AnimalPettedEventDetailsTable> {
  $$AnimalPettedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animalTypeId => $composableBuilder(
    column: $table.animalTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animalTypeName => $composableBuilder(
    column: $table.animalTypeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animalName => $composableBuilder(
    column: $table.animalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animalUniqueId => $composableBuilder(
    column: $table.animalUniqueId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get friendshipBefore => $composableBuilder(
    column: $table.friendshipBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get friendshipAfter => $composableBuilder(
    column: $table.friendshipAfter,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnimalPettedEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $AnimalPettedEventDetailsTable> {
  $$AnimalPettedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animalTypeId => $composableBuilder(
    column: $table.animalTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animalTypeName => $composableBuilder(
    column: $table.animalTypeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animalName => $composableBuilder(
    column: $table.animalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animalUniqueId => $composableBuilder(
    column: $table.animalUniqueId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get friendshipBefore => $composableBuilder(
    column: $table.friendshipBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get friendshipAfter => $composableBuilder(
    column: $table.friendshipAfter,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnimalPettedEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $AnimalPettedEventDetailsTable> {
  $$AnimalPettedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animalTypeId => $composableBuilder(
    column: $table.animalTypeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animalTypeName => $composableBuilder(
    column: $table.animalTypeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animalName => $composableBuilder(
    column: $table.animalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animalUniqueId => $composableBuilder(
    column: $table.animalUniqueId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get friendshipBefore => $composableBuilder(
    column: $table.friendshipBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get friendshipAfter => $composableBuilder(
    column: $table.friendshipAfter,
    builder: (column) => column,
  );
}

class $$AnimalPettedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $AnimalPettedEventDetailsTable,
          AnimalPettedEventDetail,
          $$AnimalPettedEventDetailsTableFilterComposer,
          $$AnimalPettedEventDetailsTableOrderingComposer,
          $$AnimalPettedEventDetailsTableAnnotationComposer,
          $$AnimalPettedEventDetailsTableCreateCompanionBuilder,
          $$AnimalPettedEventDetailsTableUpdateCompanionBuilder,
          (
            AnimalPettedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $AnimalPettedEventDetailsTable,
              AnimalPettedEventDetail
            >,
          ),
          AnimalPettedEventDetail,
          PrefetchHooks Function()
        > {
  $$AnimalPettedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $AnimalPettedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnimalPettedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AnimalPettedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AnimalPettedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> animalTypeId = const Value.absent(),
                Value<String> animalTypeName = const Value.absent(),
                Value<String> animalName = const Value.absent(),
                Value<String> animalUniqueId = const Value.absent(),
                Value<int> friendshipBefore = const Value.absent(),
                Value<int> friendshipAfter = const Value.absent(),
              }) => AnimalPettedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                animalTypeId: animalTypeId,
                animalTypeName: animalTypeName,
                animalName: animalName,
                animalUniqueId: animalUniqueId,
                friendshipBefore: friendshipBefore,
                friendshipAfter: friendshipAfter,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String animalTypeId,
                required String animalTypeName,
                required String animalName,
                required String animalUniqueId,
                required int friendshipBefore,
                required int friendshipAfter,
              }) => AnimalPettedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                animalTypeId: animalTypeId,
                animalTypeName: animalTypeName,
                animalName: animalName,
                animalUniqueId: animalUniqueId,
                friendshipBefore: friendshipBefore,
                friendshipAfter: friendshipAfter,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AnimalPettedEventDetailsTable,
                    AnimalPettedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $AnimalPettedEventDetailsTable,
                    AnimalPettedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnimalPettedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $AnimalPettedEventDetailsTable,
      AnimalPettedEventDetail,
      $$AnimalPettedEventDetailsTableFilterComposer,
      $$AnimalPettedEventDetailsTableOrderingComposer,
      $$AnimalPettedEventDetailsTableAnnotationComposer,
      $$AnimalPettedEventDetailsTableCreateCompanionBuilder,
      $$AnimalPettedEventDetailsTableUpdateCompanionBuilder,
      (
        AnimalPettedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $AnimalPettedEventDetailsTable,
          AnimalPettedEventDetail
        >,
      ),
      AnimalPettedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$AnimalProduceCollectedEventDetailsTableCreateCompanionBuilder =
    AnimalProduceCollectedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
      required int quality,
      Value<String?> animalTypeId,
      Value<String?> animalTypeName,
      Value<String?> animalName,
      Value<String?> animalUniqueId,
    });
typedef $$AnimalProduceCollectedEventDetailsTableUpdateCompanionBuilder =
    AnimalProduceCollectedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
      Value<int> quality,
      Value<String?> animalTypeId,
      Value<String?> animalTypeName,
      Value<String?> animalName,
      Value<String?> animalUniqueId,
    });

class $$AnimalProduceCollectedEventDetailsTableFilterComposer
    extends
        Composer<_$LifeLogDatabase, $AnimalProduceCollectedEventDetailsTable> {
  $$AnimalProduceCollectedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animalTypeId => $composableBuilder(
    column: $table.animalTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animalTypeName => $composableBuilder(
    column: $table.animalTypeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animalName => $composableBuilder(
    column: $table.animalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get animalUniqueId => $composableBuilder(
    column: $table.animalUniqueId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnimalProduceCollectedEventDetailsTableOrderingComposer
    extends
        Composer<_$LifeLogDatabase, $AnimalProduceCollectedEventDetailsTable> {
  $$AnimalProduceCollectedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animalTypeId => $composableBuilder(
    column: $table.animalTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animalTypeName => $composableBuilder(
    column: $table.animalTypeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animalName => $composableBuilder(
    column: $table.animalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get animalUniqueId => $composableBuilder(
    column: $table.animalUniqueId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnimalProduceCollectedEventDetailsTableAnnotationComposer
    extends
        Composer<_$LifeLogDatabase, $AnimalProduceCollectedEventDetailsTable> {
  $$AnimalProduceCollectedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<String> get animalTypeId => $composableBuilder(
    column: $table.animalTypeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animalTypeName => $composableBuilder(
    column: $table.animalTypeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animalName => $composableBuilder(
    column: $table.animalName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get animalUniqueId => $composableBuilder(
    column: $table.animalUniqueId,
    builder: (column) => column,
  );
}

class $$AnimalProduceCollectedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $AnimalProduceCollectedEventDetailsTable,
          AnimalProduceCollectedEventDetail,
          $$AnimalProduceCollectedEventDetailsTableFilterComposer,
          $$AnimalProduceCollectedEventDetailsTableOrderingComposer,
          $$AnimalProduceCollectedEventDetailsTableAnnotationComposer,
          $$AnimalProduceCollectedEventDetailsTableCreateCompanionBuilder,
          $$AnimalProduceCollectedEventDetailsTableUpdateCompanionBuilder,
          (
            AnimalProduceCollectedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $AnimalProduceCollectedEventDetailsTable,
              AnimalProduceCollectedEventDetail
            >,
          ),
          AnimalProduceCollectedEventDetail,
          PrefetchHooks Function()
        > {
  $$AnimalProduceCollectedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $AnimalProduceCollectedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnimalProduceCollectedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AnimalProduceCollectedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AnimalProduceCollectedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<String?> animalTypeId = const Value.absent(),
                Value<String?> animalTypeName = const Value.absent(),
                Value<String?> animalName = const Value.absent(),
                Value<String?> animalUniqueId = const Value.absent(),
              }) => AnimalProduceCollectedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                animalTypeId: animalTypeId,
                animalTypeName: animalTypeName,
                animalName: animalName,
                animalUniqueId: animalUniqueId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
                required int quality,
                Value<String?> animalTypeId = const Value.absent(),
                Value<String?> animalTypeName = const Value.absent(),
                Value<String?> animalName = const Value.absent(),
                Value<String?> animalUniqueId = const Value.absent(),
              }) => AnimalProduceCollectedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
                quality: quality,
                animalTypeId: animalTypeId,
                animalTypeName: animalTypeName,
                animalName: animalName,
                animalUniqueId: animalUniqueId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AnimalProduceCollectedEventDetailsTable,
                    AnimalProduceCollectedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $AnimalProduceCollectedEventDetailsTable,
                    AnimalProduceCollectedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnimalProduceCollectedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $AnimalProduceCollectedEventDetailsTable,
      AnimalProduceCollectedEventDetail,
      $$AnimalProduceCollectedEventDetailsTableFilterComposer,
      $$AnimalProduceCollectedEventDetailsTableOrderingComposer,
      $$AnimalProduceCollectedEventDetailsTableAnnotationComposer,
      $$AnimalProduceCollectedEventDetailsTableCreateCompanionBuilder,
      $$AnimalProduceCollectedEventDetailsTableUpdateCompanionBuilder,
      (
        AnimalProduceCollectedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $AnimalProduceCollectedEventDetailsTable,
          AnimalProduceCollectedEventDetail
        >,
      ),
      AnimalProduceCollectedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$SkillLevelUpEventDetailsTableCreateCompanionBuilder =
    SkillLevelUpEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String skillId,
      required String skillName,
      required int levelBefore,
      required int levelAfter,
      Value<int?> professionId,
      Value<String?> professionName,
    });
typedef $$SkillLevelUpEventDetailsTableUpdateCompanionBuilder =
    SkillLevelUpEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> skillId,
      Value<String> skillName,
      Value<int> levelBefore,
      Value<int> levelAfter,
      Value<int?> professionId,
      Value<String?> professionName,
    });

class $$SkillLevelUpEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $SkillLevelUpEventDetailsTable> {
  $$SkillLevelUpEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skillName => $composableBuilder(
    column: $table.skillName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get levelBefore => $composableBuilder(
    column: $table.levelBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get levelAfter => $composableBuilder(
    column: $table.levelAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get professionId => $composableBuilder(
    column: $table.professionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get professionName => $composableBuilder(
    column: $table.professionName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SkillLevelUpEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $SkillLevelUpEventDetailsTable> {
  $$SkillLevelUpEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skillId => $composableBuilder(
    column: $table.skillId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skillName => $composableBuilder(
    column: $table.skillName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get levelBefore => $composableBuilder(
    column: $table.levelBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get levelAfter => $composableBuilder(
    column: $table.levelAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get professionId => $composableBuilder(
    column: $table.professionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get professionName => $composableBuilder(
    column: $table.professionName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SkillLevelUpEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $SkillLevelUpEventDetailsTable> {
  $$SkillLevelUpEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get skillId =>
      $composableBuilder(column: $table.skillId, builder: (column) => column);

  GeneratedColumn<String> get skillName =>
      $composableBuilder(column: $table.skillName, builder: (column) => column);

  GeneratedColumn<int> get levelBefore => $composableBuilder(
    column: $table.levelBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get levelAfter => $composableBuilder(
    column: $table.levelAfter,
    builder: (column) => column,
  );

  GeneratedColumn<int> get professionId => $composableBuilder(
    column: $table.professionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get professionName => $composableBuilder(
    column: $table.professionName,
    builder: (column) => column,
  );
}

class $$SkillLevelUpEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $SkillLevelUpEventDetailsTable,
          SkillLevelUpEventDetail,
          $$SkillLevelUpEventDetailsTableFilterComposer,
          $$SkillLevelUpEventDetailsTableOrderingComposer,
          $$SkillLevelUpEventDetailsTableAnnotationComposer,
          $$SkillLevelUpEventDetailsTableCreateCompanionBuilder,
          $$SkillLevelUpEventDetailsTableUpdateCompanionBuilder,
          (
            SkillLevelUpEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $SkillLevelUpEventDetailsTable,
              SkillLevelUpEventDetail
            >,
          ),
          SkillLevelUpEventDetail,
          PrefetchHooks Function()
        > {
  $$SkillLevelUpEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $SkillLevelUpEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkillLevelUpEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SkillLevelUpEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SkillLevelUpEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> skillId = const Value.absent(),
                Value<String> skillName = const Value.absent(),
                Value<int> levelBefore = const Value.absent(),
                Value<int> levelAfter = const Value.absent(),
                Value<int?> professionId = const Value.absent(),
                Value<String?> professionName = const Value.absent(),
              }) => SkillLevelUpEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                skillId: skillId,
                skillName: skillName,
                levelBefore: levelBefore,
                levelAfter: levelAfter,
                professionId: professionId,
                professionName: professionName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String skillId,
                required String skillName,
                required int levelBefore,
                required int levelAfter,
                Value<int?> professionId = const Value.absent(),
                Value<String?> professionName = const Value.absent(),
              }) => SkillLevelUpEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                skillId: skillId,
                skillName: skillName,
                levelBefore: levelBefore,
                levelAfter: levelAfter,
                professionId: professionId,
                professionName: professionName,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $SkillLevelUpEventDetailsTable,
                    SkillLevelUpEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $SkillLevelUpEventDetailsTable,
                    SkillLevelUpEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SkillLevelUpEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $SkillLevelUpEventDetailsTable,
      SkillLevelUpEventDetail,
      $$SkillLevelUpEventDetailsTableFilterComposer,
      $$SkillLevelUpEventDetailsTableOrderingComposer,
      $$SkillLevelUpEventDetailsTableAnnotationComposer,
      $$SkillLevelUpEventDetailsTableCreateCompanionBuilder,
      $$SkillLevelUpEventDetailsTableUpdateCompanionBuilder,
      (
        SkillLevelUpEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $SkillLevelUpEventDetailsTable,
          SkillLevelUpEventDetail
        >,
      ),
      SkillLevelUpEventDetail,
      PrefetchHooks Function()
    >;
typedef $$BombExplosionEventDetailsTableCreateCompanionBuilder =
    BombExplosionEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String bombId,
      required String bombName,
      required int radius,
    });
typedef $$BombExplosionEventDetailsTableUpdateCompanionBuilder =
    BombExplosionEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> bombId,
      Value<String> bombName,
      Value<int> radius,
    });

class $$BombExplosionEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $BombExplosionEventDetailsTable> {
  $$BombExplosionEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bombId => $composableBuilder(
    column: $table.bombId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bombName => $composableBuilder(
    column: $table.bombName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get radius => $composableBuilder(
    column: $table.radius,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BombExplosionEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $BombExplosionEventDetailsTable> {
  $$BombExplosionEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bombId => $composableBuilder(
    column: $table.bombId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bombName => $composableBuilder(
    column: $table.bombName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get radius => $composableBuilder(
    column: $table.radius,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BombExplosionEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $BombExplosionEventDetailsTable> {
  $$BombExplosionEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bombId =>
      $composableBuilder(column: $table.bombId, builder: (column) => column);

  GeneratedColumn<String> get bombName =>
      $composableBuilder(column: $table.bombName, builder: (column) => column);

  GeneratedColumn<int> get radius =>
      $composableBuilder(column: $table.radius, builder: (column) => column);
}

class $$BombExplosionEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $BombExplosionEventDetailsTable,
          BombExplosionEventDetail,
          $$BombExplosionEventDetailsTableFilterComposer,
          $$BombExplosionEventDetailsTableOrderingComposer,
          $$BombExplosionEventDetailsTableAnnotationComposer,
          $$BombExplosionEventDetailsTableCreateCompanionBuilder,
          $$BombExplosionEventDetailsTableUpdateCompanionBuilder,
          (
            BombExplosionEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $BombExplosionEventDetailsTable,
              BombExplosionEventDetail
            >,
          ),
          BombExplosionEventDetail,
          PrefetchHooks Function()
        > {
  $$BombExplosionEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $BombExplosionEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BombExplosionEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$BombExplosionEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$BombExplosionEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> bombId = const Value.absent(),
                Value<String> bombName = const Value.absent(),
                Value<int> radius = const Value.absent(),
              }) => BombExplosionEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                bombId: bombId,
                bombName: bombName,
                radius: radius,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String bombId,
                required String bombName,
                required int radius,
              }) => BombExplosionEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                bombId: bombId,
                bombName: bombName,
                radius: radius,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $BombExplosionEventDetailsTable,
                    BombExplosionEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $BombExplosionEventDetailsTable,
                    BombExplosionEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BombExplosionEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $BombExplosionEventDetailsTable,
      BombExplosionEventDetail,
      $$BombExplosionEventDetailsTableFilterComposer,
      $$BombExplosionEventDetailsTableOrderingComposer,
      $$BombExplosionEventDetailsTableAnnotationComposer,
      $$BombExplosionEventDetailsTableCreateCompanionBuilder,
      $$BombExplosionEventDetailsTableUpdateCompanionBuilder,
      (
        BombExplosionEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $BombExplosionEventDetailsTable,
          BombExplosionEventDetail
        >,
      ),
      BombExplosionEventDetail,
      PrefetchHooks Function()
    >;
typedef $$BombExplosionEventDestroyedObjectsTableCreateCompanionBuilder =
    BombExplosionEventDestroyedObjectsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String targetType,
      required String targetId,
      required String targetName,
      required int quantity,
    });
typedef $$BombExplosionEventDestroyedObjectsTableUpdateCompanionBuilder =
    BombExplosionEventDestroyedObjectsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> targetType,
      Value<String> targetId,
      Value<String> targetName,
      Value<int> quantity,
    });

class $$BombExplosionEventDestroyedObjectsTableFilterComposer
    extends
        Composer<_$LifeLogDatabase, $BombExplosionEventDestroyedObjectsTable> {
  $$BombExplosionEventDestroyedObjectsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetName => $composableBuilder(
    column: $table.targetName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BombExplosionEventDestroyedObjectsTableOrderingComposer
    extends
        Composer<_$LifeLogDatabase, $BombExplosionEventDestroyedObjectsTable> {
  $$BombExplosionEventDestroyedObjectsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetName => $composableBuilder(
    column: $table.targetName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BombExplosionEventDestroyedObjectsTableAnnotationComposer
    extends
        Composer<_$LifeLogDatabase, $BombExplosionEventDestroyedObjectsTable> {
  $$BombExplosionEventDestroyedObjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get targetName => $composableBuilder(
    column: $table.targetName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);
}

class $$BombExplosionEventDestroyedObjectsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $BombExplosionEventDestroyedObjectsTable,
          BombExplosionEventDestroyedObject,
          $$BombExplosionEventDestroyedObjectsTableFilterComposer,
          $$BombExplosionEventDestroyedObjectsTableOrderingComposer,
          $$BombExplosionEventDestroyedObjectsTableAnnotationComposer,
          $$BombExplosionEventDestroyedObjectsTableCreateCompanionBuilder,
          $$BombExplosionEventDestroyedObjectsTableUpdateCompanionBuilder,
          (
            BombExplosionEventDestroyedObject,
            BaseReferences<
              _$LifeLogDatabase,
              $BombExplosionEventDestroyedObjectsTable,
              BombExplosionEventDestroyedObject
            >,
          ),
          BombExplosionEventDestroyedObject,
          PrefetchHooks Function()
        > {
  $$BombExplosionEventDestroyedObjectsTableTableManager(
    _$LifeLogDatabase db,
    $BombExplosionEventDestroyedObjectsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BombExplosionEventDestroyedObjectsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$BombExplosionEventDestroyedObjectsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$BombExplosionEventDestroyedObjectsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> targetType = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<String> targetName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
              }) => BombExplosionEventDestroyedObjectsCompanion(
                id: id,
                gameEventId: gameEventId,
                targetType: targetType,
                targetId: targetId,
                targetName: targetName,
                quantity: quantity,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String targetType,
                required String targetId,
                required String targetName,
                required int quantity,
              }) => BombExplosionEventDestroyedObjectsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                targetType: targetType,
                targetId: targetId,
                targetName: targetName,
                quantity: quantity,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $BombExplosionEventDestroyedObjectsTable,
                    BombExplosionEventDestroyedObject
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $BombExplosionEventDestroyedObjectsTable,
                    BombExplosionEventDestroyedObject
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BombExplosionEventDestroyedObjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $BombExplosionEventDestroyedObjectsTable,
      BombExplosionEventDestroyedObject,
      $$BombExplosionEventDestroyedObjectsTableFilterComposer,
      $$BombExplosionEventDestroyedObjectsTableOrderingComposer,
      $$BombExplosionEventDestroyedObjectsTableAnnotationComposer,
      $$BombExplosionEventDestroyedObjectsTableCreateCompanionBuilder,
      $$BombExplosionEventDestroyedObjectsTableUpdateCompanionBuilder,
      (
        BombExplosionEventDestroyedObject,
        BaseReferences<
          _$LifeLogDatabase,
          $BombExplosionEventDestroyedObjectsTable,
          BombExplosionEventDestroyedObject
        >,
      ),
      BombExplosionEventDestroyedObject,
      PrefetchHooks Function()
    >;
typedef $$BombExplosionEventDropsTableCreateCompanionBuilder =
    BombExplosionEventDropsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String itemId,
      required String itemName,
      required int quantity,
    });
typedef $$BombExplosionEventDropsTableUpdateCompanionBuilder =
    BombExplosionEventDropsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quantity,
    });

class $$BombExplosionEventDropsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $BombExplosionEventDropsTable> {
  $$BombExplosionEventDropsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BombExplosionEventDropsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $BombExplosionEventDropsTable> {
  $$BombExplosionEventDropsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BombExplosionEventDropsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $BombExplosionEventDropsTable> {
  $$BombExplosionEventDropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);
}

class $$BombExplosionEventDropsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $BombExplosionEventDropsTable,
          BombExplosionEventDrop,
          $$BombExplosionEventDropsTableFilterComposer,
          $$BombExplosionEventDropsTableOrderingComposer,
          $$BombExplosionEventDropsTableAnnotationComposer,
          $$BombExplosionEventDropsTableCreateCompanionBuilder,
          $$BombExplosionEventDropsTableUpdateCompanionBuilder,
          (
            BombExplosionEventDrop,
            BaseReferences<
              _$LifeLogDatabase,
              $BombExplosionEventDropsTable,
              BombExplosionEventDrop
            >,
          ),
          BombExplosionEventDrop,
          PrefetchHooks Function()
        > {
  $$BombExplosionEventDropsTableTableManager(
    _$LifeLogDatabase db,
    $BombExplosionEventDropsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BombExplosionEventDropsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$BombExplosionEventDropsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$BombExplosionEventDropsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
              }) => BombExplosionEventDropsCompanion(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String itemId,
                required String itemName,
                required int quantity,
              }) => BombExplosionEventDropsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                itemId: itemId,
                itemName: itemName,
                quantity: quantity,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $BombExplosionEventDropsTable,
                    BombExplosionEventDrop
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $BombExplosionEventDropsTable,
                    BombExplosionEventDrop
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BombExplosionEventDropsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $BombExplosionEventDropsTable,
      BombExplosionEventDrop,
      $$BombExplosionEventDropsTableFilterComposer,
      $$BombExplosionEventDropsTableOrderingComposer,
      $$BombExplosionEventDropsTableAnnotationComposer,
      $$BombExplosionEventDropsTableCreateCompanionBuilder,
      $$BombExplosionEventDropsTableUpdateCompanionBuilder,
      (
        BombExplosionEventDrop,
        BaseReferences<
          _$LifeLogDatabase,
          $BombExplosionEventDropsTable,
          BombExplosionEventDrop
        >,
      ),
      BombExplosionEventDrop,
      PrefetchHooks Function()
    >;
typedef $$NpcGiftEventDetailsTableCreateCompanionBuilder =
    NpcGiftEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String npcId,
      required String npcName,
      required String itemId,
      required String itemName,
      required int quality,
      required String reaction,
      Value<String?> responseText,
    });
typedef $$NpcGiftEventDetailsTableUpdateCompanionBuilder =
    NpcGiftEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> npcId,
      Value<String> npcName,
      Value<String> itemId,
      Value<String> itemName,
      Value<int> quality,
      Value<String> reaction,
      Value<String?> responseText,
    });

class $$NpcGiftEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $NpcGiftEventDetailsTable> {
  $$NpcGiftEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcId => $composableBuilder(
    column: $table.npcId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reaction => $composableBuilder(
    column: $table.reaction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseText => $composableBuilder(
    column: $table.responseText,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NpcGiftEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $NpcGiftEventDetailsTable> {
  $$NpcGiftEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcId => $composableBuilder(
    column: $table.npcId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemName => $composableBuilder(
    column: $table.itemName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reaction => $composableBuilder(
    column: $table.reaction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseText => $composableBuilder(
    column: $table.responseText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NpcGiftEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $NpcGiftEventDetailsTable> {
  $$NpcGiftEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get npcId =>
      $composableBuilder(column: $table.npcId, builder: (column) => column);

  GeneratedColumn<String> get npcName =>
      $composableBuilder(column: $table.npcName, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get itemName =>
      $composableBuilder(column: $table.itemName, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<String> get reaction =>
      $composableBuilder(column: $table.reaction, builder: (column) => column);

  GeneratedColumn<String> get responseText => $composableBuilder(
    column: $table.responseText,
    builder: (column) => column,
  );
}

class $$NpcGiftEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $NpcGiftEventDetailsTable,
          NpcGiftEventDetail,
          $$NpcGiftEventDetailsTableFilterComposer,
          $$NpcGiftEventDetailsTableOrderingComposer,
          $$NpcGiftEventDetailsTableAnnotationComposer,
          $$NpcGiftEventDetailsTableCreateCompanionBuilder,
          $$NpcGiftEventDetailsTableUpdateCompanionBuilder,
          (
            NpcGiftEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $NpcGiftEventDetailsTable,
              NpcGiftEventDetail
            >,
          ),
          NpcGiftEventDetail,
          PrefetchHooks Function()
        > {
  $$NpcGiftEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $NpcGiftEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NpcGiftEventDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NpcGiftEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NpcGiftEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> npcId = const Value.absent(),
                Value<String> npcName = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> itemName = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<String> reaction = const Value.absent(),
                Value<String?> responseText = const Value.absent(),
              }) => NpcGiftEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                npcId: npcId,
                npcName: npcName,
                itemId: itemId,
                itemName: itemName,
                quality: quality,
                reaction: reaction,
                responseText: responseText,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String npcId,
                required String npcName,
                required String itemId,
                required String itemName,
                required int quality,
                required String reaction,
                Value<String?> responseText = const Value.absent(),
              }) => NpcGiftEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                npcId: npcId,
                npcName: npcName,
                itemId: itemId,
                itemName: itemName,
                quality: quality,
                reaction: reaction,
                responseText: responseText,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NpcGiftEventDetailsTable, NpcGiftEventDetail>(
                    table,
                  ),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $NpcGiftEventDetailsTable,
                    NpcGiftEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NpcGiftEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $NpcGiftEventDetailsTable,
      NpcGiftEventDetail,
      $$NpcGiftEventDetailsTableFilterComposer,
      $$NpcGiftEventDetailsTableOrderingComposer,
      $$NpcGiftEventDetailsTableAnnotationComposer,
      $$NpcGiftEventDetailsTableCreateCompanionBuilder,
      $$NpcGiftEventDetailsTableUpdateCompanionBuilder,
      (
        NpcGiftEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $NpcGiftEventDetailsTable,
          NpcGiftEventDetail
        >,
      ),
      NpcGiftEventDetail,
      PrefetchHooks Function()
    >;
typedef $$NpcFriendshipChangedEventDetailsTableCreateCompanionBuilder =
    NpcFriendshipChangedEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String npcId,
      required String npcName,
      required int friendshipBefore,
      required int friendshipAfter,
      required int friendshipChange,
      required String changeReason,
    });
typedef $$NpcFriendshipChangedEventDetailsTableUpdateCompanionBuilder =
    NpcFriendshipChangedEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> npcId,
      Value<String> npcName,
      Value<int> friendshipBefore,
      Value<int> friendshipAfter,
      Value<int> friendshipChange,
      Value<String> changeReason,
    });

class $$NpcFriendshipChangedEventDetailsTableFilterComposer
    extends
        Composer<_$LifeLogDatabase, $NpcFriendshipChangedEventDetailsTable> {
  $$NpcFriendshipChangedEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcId => $composableBuilder(
    column: $table.npcId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get friendshipBefore => $composableBuilder(
    column: $table.friendshipBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get friendshipAfter => $composableBuilder(
    column: $table.friendshipAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get friendshipChange => $composableBuilder(
    column: $table.friendshipChange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get changeReason => $composableBuilder(
    column: $table.changeReason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NpcFriendshipChangedEventDetailsTableOrderingComposer
    extends
        Composer<_$LifeLogDatabase, $NpcFriendshipChangedEventDetailsTable> {
  $$NpcFriendshipChangedEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcId => $composableBuilder(
    column: $table.npcId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get friendshipBefore => $composableBuilder(
    column: $table.friendshipBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get friendshipAfter => $composableBuilder(
    column: $table.friendshipAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get friendshipChange => $composableBuilder(
    column: $table.friendshipChange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get changeReason => $composableBuilder(
    column: $table.changeReason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NpcFriendshipChangedEventDetailsTableAnnotationComposer
    extends
        Composer<_$LifeLogDatabase, $NpcFriendshipChangedEventDetailsTable> {
  $$NpcFriendshipChangedEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get npcId =>
      $composableBuilder(column: $table.npcId, builder: (column) => column);

  GeneratedColumn<String> get npcName =>
      $composableBuilder(column: $table.npcName, builder: (column) => column);

  GeneratedColumn<int> get friendshipBefore => $composableBuilder(
    column: $table.friendshipBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get friendshipAfter => $composableBuilder(
    column: $table.friendshipAfter,
    builder: (column) => column,
  );

  GeneratedColumn<int> get friendshipChange => $composableBuilder(
    column: $table.friendshipChange,
    builder: (column) => column,
  );

  GeneratedColumn<String> get changeReason => $composableBuilder(
    column: $table.changeReason,
    builder: (column) => column,
  );
}

class $$NpcFriendshipChangedEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $NpcFriendshipChangedEventDetailsTable,
          NpcFriendshipChangedEventDetail,
          $$NpcFriendshipChangedEventDetailsTableFilterComposer,
          $$NpcFriendshipChangedEventDetailsTableOrderingComposer,
          $$NpcFriendshipChangedEventDetailsTableAnnotationComposer,
          $$NpcFriendshipChangedEventDetailsTableCreateCompanionBuilder,
          $$NpcFriendshipChangedEventDetailsTableUpdateCompanionBuilder,
          (
            NpcFriendshipChangedEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $NpcFriendshipChangedEventDetailsTable,
              NpcFriendshipChangedEventDetail
            >,
          ),
          NpcFriendshipChangedEventDetail,
          PrefetchHooks Function()
        > {
  $$NpcFriendshipChangedEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $NpcFriendshipChangedEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NpcFriendshipChangedEventDetailsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$NpcFriendshipChangedEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NpcFriendshipChangedEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> npcId = const Value.absent(),
                Value<String> npcName = const Value.absent(),
                Value<int> friendshipBefore = const Value.absent(),
                Value<int> friendshipAfter = const Value.absent(),
                Value<int> friendshipChange = const Value.absent(),
                Value<String> changeReason = const Value.absent(),
              }) => NpcFriendshipChangedEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                npcId: npcId,
                npcName: npcName,
                friendshipBefore: friendshipBefore,
                friendshipAfter: friendshipAfter,
                friendshipChange: friendshipChange,
                changeReason: changeReason,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String npcId,
                required String npcName,
                required int friendshipBefore,
                required int friendshipAfter,
                required int friendshipChange,
                required String changeReason,
              }) => NpcFriendshipChangedEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                npcId: npcId,
                npcName: npcName,
                friendshipBefore: friendshipBefore,
                friendshipAfter: friendshipAfter,
                friendshipChange: friendshipChange,
                changeReason: changeReason,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $NpcFriendshipChangedEventDetailsTable,
                    NpcFriendshipChangedEventDetail
                  >(table),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $NpcFriendshipChangedEventDetailsTable,
                    NpcFriendshipChangedEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NpcFriendshipChangedEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $NpcFriendshipChangedEventDetailsTable,
      NpcFriendshipChangedEventDetail,
      $$NpcFriendshipChangedEventDetailsTableFilterComposer,
      $$NpcFriendshipChangedEventDetailsTableOrderingComposer,
      $$NpcFriendshipChangedEventDetailsTableAnnotationComposer,
      $$NpcFriendshipChangedEventDetailsTableCreateCompanionBuilder,
      $$NpcFriendshipChangedEventDetailsTableUpdateCompanionBuilder,
      (
        NpcFriendshipChangedEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $NpcFriendshipChangedEventDetailsTable,
          NpcFriendshipChangedEventDetail
        >,
      ),
      NpcFriendshipChangedEventDetail,
      PrefetchHooks Function()
    >;
typedef $$NpcHeartEventDetailsTableCreateCompanionBuilder =
    NpcHeartEventDetailsCompanion Function({
      Value<int> id,
      required int gameEventId,
      required String npcId,
      required String npcName,
      required int heartPoints,
      required int heartLevelEvent,
    });
typedef $$NpcHeartEventDetailsTableUpdateCompanionBuilder =
    NpcHeartEventDetailsCompanion Function({
      Value<int> id,
      Value<int> gameEventId,
      Value<String> npcId,
      Value<String> npcName,
      Value<int> heartPoints,
      Value<int> heartLevelEvent,
    });

class $$NpcHeartEventDetailsTableFilterComposer
    extends Composer<_$LifeLogDatabase, $NpcHeartEventDetailsTable> {
  $$NpcHeartEventDetailsTableFilterComposer({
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

  ColumnFilters<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcId => $composableBuilder(
    column: $table.npcId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get heartPoints => $composableBuilder(
    column: $table.heartPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get heartLevelEvent => $composableBuilder(
    column: $table.heartLevelEvent,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NpcHeartEventDetailsTableOrderingComposer
    extends Composer<_$LifeLogDatabase, $NpcHeartEventDetailsTable> {
  $$NpcHeartEventDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcId => $composableBuilder(
    column: $table.npcId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npcName => $composableBuilder(
    column: $table.npcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get heartPoints => $composableBuilder(
    column: $table.heartPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get heartLevelEvent => $composableBuilder(
    column: $table.heartLevelEvent,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NpcHeartEventDetailsTableAnnotationComposer
    extends Composer<_$LifeLogDatabase, $NpcHeartEventDetailsTable> {
  $$NpcHeartEventDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get gameEventId => $composableBuilder(
    column: $table.gameEventId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get npcId =>
      $composableBuilder(column: $table.npcId, builder: (column) => column);

  GeneratedColumn<String> get npcName =>
      $composableBuilder(column: $table.npcName, builder: (column) => column);

  GeneratedColumn<int> get heartPoints => $composableBuilder(
    column: $table.heartPoints,
    builder: (column) => column,
  );

  GeneratedColumn<int> get heartLevelEvent => $composableBuilder(
    column: $table.heartLevelEvent,
    builder: (column) => column,
  );
}

class $$NpcHeartEventDetailsTableTableManager
    extends
        RootTableManager<
          _$LifeLogDatabase,
          $NpcHeartEventDetailsTable,
          NpcHeartEventDetail,
          $$NpcHeartEventDetailsTableFilterComposer,
          $$NpcHeartEventDetailsTableOrderingComposer,
          $$NpcHeartEventDetailsTableAnnotationComposer,
          $$NpcHeartEventDetailsTableCreateCompanionBuilder,
          $$NpcHeartEventDetailsTableUpdateCompanionBuilder,
          (
            NpcHeartEventDetail,
            BaseReferences<
              _$LifeLogDatabase,
              $NpcHeartEventDetailsTable,
              NpcHeartEventDetail
            >,
          ),
          NpcHeartEventDetail,
          PrefetchHooks Function()
        > {
  $$NpcHeartEventDetailsTableTableManager(
    _$LifeLogDatabase db,
    $NpcHeartEventDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NpcHeartEventDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NpcHeartEventDetailsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$NpcHeartEventDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> gameEventId = const Value.absent(),
                Value<String> npcId = const Value.absent(),
                Value<String> npcName = const Value.absent(),
                Value<int> heartPoints = const Value.absent(),
                Value<int> heartLevelEvent = const Value.absent(),
              }) => NpcHeartEventDetailsCompanion(
                id: id,
                gameEventId: gameEventId,
                npcId: npcId,
                npcName: npcName,
                heartPoints: heartPoints,
                heartLevelEvent: heartLevelEvent,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int gameEventId,
                required String npcId,
                required String npcName,
                required int heartPoints,
                required int heartLevelEvent,
              }) => NpcHeartEventDetailsCompanion.insert(
                id: id,
                gameEventId: gameEventId,
                npcId: npcId,
                npcName: npcName,
                heartPoints: heartPoints,
                heartLevelEvent: heartLevelEvent,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NpcHeartEventDetailsTable, NpcHeartEventDetail>(
                    table,
                  ),
                  BaseReferences<
                    _$LifeLogDatabase,
                    $NpcHeartEventDetailsTable,
                    NpcHeartEventDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NpcHeartEventDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$LifeLogDatabase,
      $NpcHeartEventDetailsTable,
      NpcHeartEventDetail,
      $$NpcHeartEventDetailsTableFilterComposer,
      $$NpcHeartEventDetailsTableOrderingComposer,
      $$NpcHeartEventDetailsTableAnnotationComposer,
      $$NpcHeartEventDetailsTableCreateCompanionBuilder,
      $$NpcHeartEventDetailsTableUpdateCompanionBuilder,
      (
        NpcHeartEventDetail,
        BaseReferences<
          _$LifeLogDatabase,
          $NpcHeartEventDetailsTable,
          NpcHeartEventDetail
        >,
      ),
      NpcHeartEventDetail,
      PrefetchHooks Function()
    >;

class $LifeLogDatabaseManager {
  final _$LifeLogDatabase _db;
  $LifeLogDatabaseManager(this._db);
  $$GameEventsTableTableManager get gameEvents =>
      $$GameEventsTableTableManager(_db, _db.gameEvents);
  $$NpcDialogueEventDetailsTableTableManager get npcDialogueEventDetails =>
      $$NpcDialogueEventDetailsTableTableManager(
        _db,
        _db.npcDialogueEventDetails,
      );
  $$HoeDiggingEventDetailsTableTableManager get hoeDiggingEventDetails =>
      $$HoeDiggingEventDetailsTableTableManager(
        _db,
        _db.hoeDiggingEventDetails,
      );
  $$HoeDiggingEventDropsTableTableManager get hoeDiggingEventDrops =>
      $$HoeDiggingEventDropsTableTableManager(_db, _db.hoeDiggingEventDrops);
  $$ItemPurchasedEventDetailsTableTableManager get itemPurchasedEventDetails =>
      $$ItemPurchasedEventDetailsTableTableManager(
        _db,
        _db.itemPurchasedEventDetails,
      );
  $$ItemSoldEventDetailsTableTableManager get itemSoldEventDetails =>
      $$ItemSoldEventDetailsTableTableManager(_db, _db.itemSoldEventDetails);
  $$TrashCanSearchEventDetailsTableTableManager
  get trashCanSearchEventDetails =>
      $$TrashCanSearchEventDetailsTableTableManager(
        _db,
        _db.trashCanSearchEventDetails,
      );
  $$CropPlantingEventDetailsTableTableManager get cropPlantingEventDetails =>
      $$CropPlantingEventDetailsTableTableManager(
        _db,
        _db.cropPlantingEventDetails,
      );
  $$CropWateringEventDetailsTableTableManager get cropWateringEventDetails =>
      $$CropWateringEventDetailsTableTableManager(
        _db,
        _db.cropWateringEventDetails,
      );
  $$CropFertilizingEventDetailsTableTableManager
  get cropFertilizingEventDetails =>
      $$CropFertilizingEventDetailsTableTableManager(
        _db,
        _db.cropFertilizingEventDetails,
      );
  $$TreePlantingEventDetailsTableTableManager get treePlantingEventDetails =>
      $$TreePlantingEventDetailsTableTableManager(
        _db,
        _db.treePlantingEventDetails,
      );
  $$GrassPlantingEventDetailsTableTableManager get grassPlantingEventDetails =>
      $$GrassPlantingEventDetailsTableTableManager(
        _db,
        _db.grassPlantingEventDetails,
      );
  $$CropHarvestEventDetailsTableTableManager get cropHarvestEventDetails =>
      $$CropHarvestEventDetailsTableTableManager(
        _db,
        _db.cropHarvestEventDetails,
      );
  $$FishCaughtEventDetailsTableTableManager get fishCaughtEventDetails =>
      $$FishCaughtEventDetailsTableTableManager(
        _db,
        _db.fishCaughtEventDetails,
      );
  $$FishCaughtEventTreasuresTableTableManager get fishCaughtEventTreasures =>
      $$FishCaughtEventTreasuresTableTableManager(
        _db,
        _db.fishCaughtEventTreasures,
      );
  $$ForageCollectedEventDetailsTableTableManager
  get forageCollectedEventDetails =>
      $$ForageCollectedEventDetailsTableTableManager(
        _db,
        _db.forageCollectedEventDetails,
      );
  $$TreeChoppedEventDetailsTableTableManager get treeChoppedEventDetails =>
      $$TreeChoppedEventDetailsTableTableManager(
        _db,
        _db.treeChoppedEventDetails,
      );
  $$TreeChoppedEventDropsTableTableManager get treeChoppedEventDrops =>
      $$TreeChoppedEventDropsTableTableManager(_db, _db.treeChoppedEventDrops);
  $$OreMinedEventDetailsTableTableManager get oreMinedEventDetails =>
      $$OreMinedEventDetailsTableTableManager(_db, _db.oreMinedEventDetails);
  $$OreMinedEventDropsTableTableManager get oreMinedEventDrops =>
      $$OreMinedEventDropsTableTableManager(_db, _db.oreMinedEventDrops);
  $$MuseumDonationEventDetailsTableTableManager
  get museumDonationEventDetails =>
      $$MuseumDonationEventDetailsTableTableManager(
        _db,
        _db.museumDonationEventDetails,
      );
  $$MuseumDonationEventRewardTableTableManager get museumDonationEventReward =>
      $$MuseumDonationEventRewardTableTableManager(
        _db,
        _db.museumDonationEventReward,
      );
  $$QuestEventDetailsTableTableManager get questEventDetails =>
      $$QuestEventDetailsTableTableManager(_db, _db.questEventDetails);
  $$QuestEventRewardsTableTableManager get questEventRewards =>
      $$QuestEventRewardsTableTableManager(_db, _db.questEventRewards);
  $$ItemCraftedEventDetailsTableTableManager get itemCraftedEventDetails =>
      $$ItemCraftedEventDetailsTableTableManager(
        _db,
        _db.itemCraftedEventDetails,
      );
  $$ItemCookedEventDetailsTableTableManager get itemCookedEventDetails =>
      $$ItemCookedEventDetailsTableTableManager(
        _db,
        _db.itemCookedEventDetails,
      );
  $$MonsterDefeatedEventDetailsTableTableManager
  get monsterDefeatedEventDetails =>
      $$MonsterDefeatedEventDetailsTableTableManager(
        _db,
        _db.monsterDefeatedEventDetails,
      );
  $$MonsterDefeatedEventDropsTableTableManager get monsterDefeatedEventDrops =>
      $$MonsterDefeatedEventDropsTableTableManager(
        _db,
        _db.monsterDefeatedEventDrops,
      );
  $$PlayerFaintedEventDetailsTableTableManager get playerFaintedEventDetails =>
      $$PlayerFaintedEventDetailsTableTableManager(
        _db,
        _db.playerFaintedEventDetails,
      );
  $$PlayerFaintedEventLostItemsTableTableManager
  get playerFaintedEventLostItems =>
      $$PlayerFaintedEventLostItemsTableTableManager(
        _db,
        _db.playerFaintedEventLostItems,
      );
  $$MilestoneEventDetailsTableTableManager get milestoneEventDetails =>
      $$MilestoneEventDetailsTableTableManager(_db, _db.milestoneEventDetails);
  $$MilestoneEventRewardsTableTableManager get milestoneEventRewards =>
      $$MilestoneEventRewardsTableTableManager(_db, _db.milestoneEventRewards);
  $$ArtisanGoodsHarvestEventDetailsTableTableManager
  get artisanGoodsHarvestEventDetails =>
      $$ArtisanGoodsHarvestEventDetailsTableTableManager(
        _db,
        _db.artisanGoodsHarvestEventDetails,
      );
  $$AnimalPettedEventDetailsTableTableManager get animalPettedEventDetails =>
      $$AnimalPettedEventDetailsTableTableManager(
        _db,
        _db.animalPettedEventDetails,
      );
  $$AnimalProduceCollectedEventDetailsTableTableManager
  get animalProduceCollectedEventDetails =>
      $$AnimalProduceCollectedEventDetailsTableTableManager(
        _db,
        _db.animalProduceCollectedEventDetails,
      );
  $$SkillLevelUpEventDetailsTableTableManager get skillLevelUpEventDetails =>
      $$SkillLevelUpEventDetailsTableTableManager(
        _db,
        _db.skillLevelUpEventDetails,
      );
  $$BombExplosionEventDetailsTableTableManager get bombExplosionEventDetails =>
      $$BombExplosionEventDetailsTableTableManager(
        _db,
        _db.bombExplosionEventDetails,
      );
  $$BombExplosionEventDestroyedObjectsTableTableManager
  get bombExplosionEventDestroyedObjects =>
      $$BombExplosionEventDestroyedObjectsTableTableManager(
        _db,
        _db.bombExplosionEventDestroyedObjects,
      );
  $$BombExplosionEventDropsTableTableManager get bombExplosionEventDrops =>
      $$BombExplosionEventDropsTableTableManager(
        _db,
        _db.bombExplosionEventDrops,
      );
  $$NpcGiftEventDetailsTableTableManager get npcGiftEventDetails =>
      $$NpcGiftEventDetailsTableTableManager(_db, _db.npcGiftEventDetails);
  $$NpcFriendshipChangedEventDetailsTableTableManager
  get npcFriendshipChangedEventDetails =>
      $$NpcFriendshipChangedEventDetailsTableTableManager(
        _db,
        _db.npcFriendshipChangedEventDetails,
      );
  $$NpcHeartEventDetailsTableTableManager get npcHeartEventDetails =>
      $$NpcHeartEventDetailsTableTableManager(_db, _db.npcHeartEventDetails);
}
