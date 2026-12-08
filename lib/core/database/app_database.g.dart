// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AlarmsTableTable extends AlarmsTable
    with TableInfo<$AlarmsTableTable, AlarmRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlarmsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _alarmIdMeta = const VerificationMeta(
    'alarmId',
  );
  @override
  late final GeneratedColumn<String> alarmId = GeneratedColumn<String>(
    'alarm_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<DateTime> time = GeneratedColumn<DateTime>(
    'time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String>
  repeatWeekdays = GeneratedColumn<String>(
    'repeat_weekdays',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<int>>($AlarmsTableTable.$converterrepeatWeekdays);
  static const VerificationMeta _audioTrackIdMeta = const VerificationMeta(
    'audioTrackId',
  );
  @override
  late final GeneratedColumn<String> audioTrackId = GeneratedColumn<String>(
    'audio_track_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ringtoneIdMeta = const VerificationMeta(
    'ringtoneId',
  );
  @override
  late final GeneratedColumn<String> ringtoneId = GeneratedColumn<String>(
    'ringtone_id',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _missionNameMeta = const VerificationMeta(
    'missionName',
  );
  @override
  late final GeneratedColumn<String> missionName = GeneratedColumn<String>(
    'mission_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonIdMeta = const VerificationMeta(
    'reasonId',
  );
  @override
  late final GeneratedColumn<int> reasonId = GeneratedColumn<int>(
    'reason_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _soundTrackIdMeta = const VerificationMeta(
    'soundTrackId',
  );
  @override
  late final GeneratedColumn<int> soundTrackId = GeneratedColumn<int>(
    'sound_track_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alarmSoundIdMeta = const VerificationMeta(
    'alarmSoundId',
  );
  @override
  late final GeneratedColumn<int> alarmSoundId = GeneratedColumn<int>(
    'alarm_sound_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ringAgainMeta = const VerificationMeta(
    'ringAgain',
  );
  @override
  late final GeneratedColumn<int> ringAgain = GeneratedColumn<int>(
    'ring_again',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<int, int>?, String> dayTimes =
      GeneratedColumn<String>(
        'day_times',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<int, int>?>($AlarmsTableTable.$converterdayTimesn);
  static const VerificationMeta _remoteIdMeta = const VerificationMeta(
    'remoteId',
  );
  @override
  late final GeneratedColumn<int> remoteId = GeneratedColumn<int>(
    'remote_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    alarmId,
    enabled,
    time,
    repeatWeekdays,
    audioTrackId,
    ringtoneId,
    label,
    missionName,
    reasonId,
    soundTrackId,
    alarmSoundId,
    ringAgain,
    dayTimes,
    remoteId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alarms';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlarmRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('alarm_id')) {
      context.handle(
        _alarmIdMeta,
        alarmId.isAcceptableOrUnknown(data['alarm_id']!, _alarmIdMeta),
      );
    } else if (isInserting) {
      context.missing(_alarmIdMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    } else if (isInserting) {
      context.missing(_enabledMeta);
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeMeta);
    }
    if (data.containsKey('audio_track_id')) {
      context.handle(
        _audioTrackIdMeta,
        audioTrackId.isAcceptableOrUnknown(
          data['audio_track_id']!,
          _audioTrackIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_audioTrackIdMeta);
    }
    if (data.containsKey('ringtone_id')) {
      context.handle(
        _ringtoneIdMeta,
        ringtoneId.isAcceptableOrUnknown(data['ringtone_id']!, _ringtoneIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ringtoneIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    }
    if (data.containsKey('mission_name')) {
      context.handle(
        _missionNameMeta,
        missionName.isAcceptableOrUnknown(
          data['mission_name']!,
          _missionNameMeta,
        ),
      );
    }
    if (data.containsKey('reason_id')) {
      context.handle(
        _reasonIdMeta,
        reasonId.isAcceptableOrUnknown(data['reason_id']!, _reasonIdMeta),
      );
    }
    if (data.containsKey('sound_track_id')) {
      context.handle(
        _soundTrackIdMeta,
        soundTrackId.isAcceptableOrUnknown(
          data['sound_track_id']!,
          _soundTrackIdMeta,
        ),
      );
    }
    if (data.containsKey('alarm_sound_id')) {
      context.handle(
        _alarmSoundIdMeta,
        alarmSoundId.isAcceptableOrUnknown(
          data['alarm_sound_id']!,
          _alarmSoundIdMeta,
        ),
      );
    }
    if (data.containsKey('ring_again')) {
      context.handle(
        _ringAgainMeta,
        ringAgain.isAcceptableOrUnknown(data['ring_again']!, _ringAgainMeta),
      );
    }
    if (data.containsKey('remote_id')) {
      context.handle(
        _remoteIdMeta,
        remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {alarmId};
  @override
  AlarmRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlarmRecord(
      alarmId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alarm_id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}time'],
      )!,
      repeatWeekdays: $AlarmsTableTable.$converterrepeatWeekdays.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}repeat_weekdays'],
        )!,
      ),
      audioTrackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_track_id'],
      )!,
      ringtoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ringtone_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      ),
      missionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_name'],
      ),
      reasonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reason_id'],
      ),
      soundTrackId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sound_track_id'],
      ),
      alarmSoundId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}alarm_sound_id'],
      ),
      ringAgain: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ring_again'],
      )!,
      dayTimes: $AlarmsTableTable.$converterdayTimesn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}day_times'],
        ),
      ),
      remoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remote_id'],
      ),
    );
  }

  @override
  $AlarmsTableTable createAlias(String alias) {
    return $AlarmsTableTable(attachedDatabase, alias);
  }

  static TypeConverter<List<int>, String> $converterrepeatWeekdays =
      const WeekdaysConverter();
  static TypeConverter<Map<int, int>, String> $converterdayTimes =
      const DayTimesConverter();
  static TypeConverter<Map<int, int>?, String?> $converterdayTimesn =
      NullAwareTypeConverter.wrap($converterdayTimes);
}

class AlarmRecord extends DataClass implements Insertable<AlarmRecord> {
  final String alarmId;
  final bool enabled;
  final DateTime time;
  final List<int> repeatWeekdays;
  final String audioTrackId;
  final String ringtoneId;
  final String? label;
  final String? missionName;
  final int? reasonId;
  final int? soundTrackId;
  final int? alarmSoundId;
  final int ringAgain;

  /// [Alarm.dayTimes] as JSON (`{"1": 390, ...}`), null when the days share a time.
  final Map<int, int>? dayTimes;

  /// [Alarm.remoteId]: the server's `alarm.id`, null until uploaded.
  final int? remoteId;
  const AlarmRecord({
    required this.alarmId,
    required this.enabled,
    required this.time,
    required this.repeatWeekdays,
    required this.audioTrackId,
    required this.ringtoneId,
    this.label,
    this.missionName,
    this.reasonId,
    this.soundTrackId,
    this.alarmSoundId,
    required this.ringAgain,
    this.dayTimes,
    this.remoteId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['alarm_id'] = Variable<String>(alarmId);
    map['enabled'] = Variable<bool>(enabled);
    map['time'] = Variable<DateTime>(time);
    {
      map['repeat_weekdays'] = Variable<String>(
        $AlarmsTableTable.$converterrepeatWeekdays.toSql(repeatWeekdays),
      );
    }
    map['audio_track_id'] = Variable<String>(audioTrackId);
    map['ringtone_id'] = Variable<String>(ringtoneId);
    if (!nullToAbsent || label != null) {
      map['label'] = Variable<String>(label);
    }
    if (!nullToAbsent || missionName != null) {
      map['mission_name'] = Variable<String>(missionName);
    }
    if (!nullToAbsent || reasonId != null) {
      map['reason_id'] = Variable<int>(reasonId);
    }
    if (!nullToAbsent || soundTrackId != null) {
      map['sound_track_id'] = Variable<int>(soundTrackId);
    }
    if (!nullToAbsent || alarmSoundId != null) {
      map['alarm_sound_id'] = Variable<int>(alarmSoundId);
    }
    map['ring_again'] = Variable<int>(ringAgain);
    if (!nullToAbsent || dayTimes != null) {
      map['day_times'] = Variable<String>(
        $AlarmsTableTable.$converterdayTimesn.toSql(dayTimes),
      );
    }
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<int>(remoteId);
    }
    return map;
  }

  AlarmsTableCompanion toCompanion(bool nullToAbsent) {
    return AlarmsTableCompanion(
      alarmId: Value(alarmId),
      enabled: Value(enabled),
      time: Value(time),
      repeatWeekdays: Value(repeatWeekdays),
      audioTrackId: Value(audioTrackId),
      ringtoneId: Value(ringtoneId),
      label: label == null && nullToAbsent
          ? const Value.absent()
          : Value(label),
      missionName: missionName == null && nullToAbsent
          ? const Value.absent()
          : Value(missionName),
      reasonId: reasonId == null && nullToAbsent
          ? const Value.absent()
          : Value(reasonId),
      soundTrackId: soundTrackId == null && nullToAbsent
          ? const Value.absent()
          : Value(soundTrackId),
      alarmSoundId: alarmSoundId == null && nullToAbsent
          ? const Value.absent()
          : Value(alarmSoundId),
      ringAgain: Value(ringAgain),
      dayTimes: dayTimes == null && nullToAbsent
          ? const Value.absent()
          : Value(dayTimes),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
    );
  }

  factory AlarmRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlarmRecord(
      alarmId: serializer.fromJson<String>(json['alarmId']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      time: serializer.fromJson<DateTime>(json['time']),
      repeatWeekdays: serializer.fromJson<List<int>>(json['repeatWeekdays']),
      audioTrackId: serializer.fromJson<String>(json['audioTrackId']),
      ringtoneId: serializer.fromJson<String>(json['ringtoneId']),
      label: serializer.fromJson<String?>(json['label']),
      missionName: serializer.fromJson<String?>(json['missionName']),
      reasonId: serializer.fromJson<int?>(json['reasonId']),
      soundTrackId: serializer.fromJson<int?>(json['soundTrackId']),
      alarmSoundId: serializer.fromJson<int?>(json['alarmSoundId']),
      ringAgain: serializer.fromJson<int>(json['ringAgain']),
      dayTimes: serializer.fromJson<Map<int, int>?>(json['dayTimes']),
      remoteId: serializer.fromJson<int?>(json['remoteId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'alarmId': serializer.toJson<String>(alarmId),
      'enabled': serializer.toJson<bool>(enabled),
      'time': serializer.toJson<DateTime>(time),
      'repeatWeekdays': serializer.toJson<List<int>>(repeatWeekdays),
      'audioTrackId': serializer.toJson<String>(audioTrackId),
      'ringtoneId': serializer.toJson<String>(ringtoneId),
      'label': serializer.toJson<String?>(label),
      'missionName': serializer.toJson<String?>(missionName),
      'reasonId': serializer.toJson<int?>(reasonId),
      'soundTrackId': serializer.toJson<int?>(soundTrackId),
      'alarmSoundId': serializer.toJson<int?>(alarmSoundId),
      'ringAgain': serializer.toJson<int>(ringAgain),
      'dayTimes': serializer.toJson<Map<int, int>?>(dayTimes),
      'remoteId': serializer.toJson<int?>(remoteId),
    };
  }

  AlarmRecord copyWith({
    String? alarmId,
    bool? enabled,
    DateTime? time,
    List<int>? repeatWeekdays,
    String? audioTrackId,
    String? ringtoneId,
    Value<String?> label = const Value.absent(),
    Value<String?> missionName = const Value.absent(),
    Value<int?> reasonId = const Value.absent(),
    Value<int?> soundTrackId = const Value.absent(),
    Value<int?> alarmSoundId = const Value.absent(),
    int? ringAgain,
    Value<Map<int, int>?> dayTimes = const Value.absent(),
    Value<int?> remoteId = const Value.absent(),
  }) => AlarmRecord(
    alarmId: alarmId ?? this.alarmId,
    enabled: enabled ?? this.enabled,
    time: time ?? this.time,
    repeatWeekdays: repeatWeekdays ?? this.repeatWeekdays,
    audioTrackId: audioTrackId ?? this.audioTrackId,
    ringtoneId: ringtoneId ?? this.ringtoneId,
    label: label.present ? label.value : this.label,
    missionName: missionName.present ? missionName.value : this.missionName,
    reasonId: reasonId.present ? reasonId.value : this.reasonId,
    soundTrackId: soundTrackId.present ? soundTrackId.value : this.soundTrackId,
    alarmSoundId: alarmSoundId.present ? alarmSoundId.value : this.alarmSoundId,
    ringAgain: ringAgain ?? this.ringAgain,
    dayTimes: dayTimes.present ? dayTimes.value : this.dayTimes,
    remoteId: remoteId.present ? remoteId.value : this.remoteId,
  );
  AlarmRecord copyWithCompanion(AlarmsTableCompanion data) {
    return AlarmRecord(
      alarmId: data.alarmId.present ? data.alarmId.value : this.alarmId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      time: data.time.present ? data.time.value : this.time,
      repeatWeekdays: data.repeatWeekdays.present
          ? data.repeatWeekdays.value
          : this.repeatWeekdays,
      audioTrackId: data.audioTrackId.present
          ? data.audioTrackId.value
          : this.audioTrackId,
      ringtoneId: data.ringtoneId.present
          ? data.ringtoneId.value
          : this.ringtoneId,
      label: data.label.present ? data.label.value : this.label,
      missionName: data.missionName.present
          ? data.missionName.value
          : this.missionName,
      reasonId: data.reasonId.present ? data.reasonId.value : this.reasonId,
      soundTrackId: data.soundTrackId.present
          ? data.soundTrackId.value
          : this.soundTrackId,
      alarmSoundId: data.alarmSoundId.present
          ? data.alarmSoundId.value
          : this.alarmSoundId,
      ringAgain: data.ringAgain.present ? data.ringAgain.value : this.ringAgain,
      dayTimes: data.dayTimes.present ? data.dayTimes.value : this.dayTimes,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlarmRecord(')
          ..write('alarmId: $alarmId, ')
          ..write('enabled: $enabled, ')
          ..write('time: $time, ')
          ..write('repeatWeekdays: $repeatWeekdays, ')
          ..write('audioTrackId: $audioTrackId, ')
          ..write('ringtoneId: $ringtoneId, ')
          ..write('label: $label, ')
          ..write('missionName: $missionName, ')
          ..write('reasonId: $reasonId, ')
          ..write('soundTrackId: $soundTrackId, ')
          ..write('alarmSoundId: $alarmSoundId, ')
          ..write('ringAgain: $ringAgain, ')
          ..write('dayTimes: $dayTimes, ')
          ..write('remoteId: $remoteId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    alarmId,
    enabled,
    time,
    repeatWeekdays,
    audioTrackId,
    ringtoneId,
    label,
    missionName,
    reasonId,
    soundTrackId,
    alarmSoundId,
    ringAgain,
    dayTimes,
    remoteId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlarmRecord &&
          other.alarmId == this.alarmId &&
          other.enabled == this.enabled &&
          other.time == this.time &&
          other.repeatWeekdays == this.repeatWeekdays &&
          other.audioTrackId == this.audioTrackId &&
          other.ringtoneId == this.ringtoneId &&
          other.label == this.label &&
          other.missionName == this.missionName &&
          other.reasonId == this.reasonId &&
          other.soundTrackId == this.soundTrackId &&
          other.alarmSoundId == this.alarmSoundId &&
          other.ringAgain == this.ringAgain &&
          other.dayTimes == this.dayTimes &&
          other.remoteId == this.remoteId);
}

class AlarmsTableCompanion extends UpdateCompanion<AlarmRecord> {
  final Value<String> alarmId;
  final Value<bool> enabled;
  final Value<DateTime> time;
  final Value<List<int>> repeatWeekdays;
  final Value<String> audioTrackId;
  final Value<String> ringtoneId;
  final Value<String?> label;
  final Value<String?> missionName;
  final Value<int?> reasonId;
  final Value<int?> soundTrackId;
  final Value<int?> alarmSoundId;
  final Value<int> ringAgain;
  final Value<Map<int, int>?> dayTimes;
  final Value<int?> remoteId;
  final Value<int> rowid;
  const AlarmsTableCompanion({
    this.alarmId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.time = const Value.absent(),
    this.repeatWeekdays = const Value.absent(),
    this.audioTrackId = const Value.absent(),
    this.ringtoneId = const Value.absent(),
    this.label = const Value.absent(),
    this.missionName = const Value.absent(),
    this.reasonId = const Value.absent(),
    this.soundTrackId = const Value.absent(),
    this.alarmSoundId = const Value.absent(),
    this.ringAgain = const Value.absent(),
    this.dayTimes = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlarmsTableCompanion.insert({
    required String alarmId,
    required bool enabled,
    required DateTime time,
    this.repeatWeekdays = const Value.absent(),
    required String audioTrackId,
    required String ringtoneId,
    this.label = const Value.absent(),
    this.missionName = const Value.absent(),
    this.reasonId = const Value.absent(),
    this.soundTrackId = const Value.absent(),
    this.alarmSoundId = const Value.absent(),
    this.ringAgain = const Value.absent(),
    this.dayTimes = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : alarmId = Value(alarmId),
       enabled = Value(enabled),
       time = Value(time),
       audioTrackId = Value(audioTrackId),
       ringtoneId = Value(ringtoneId);
  static Insertable<AlarmRecord> custom({
    Expression<String>? alarmId,
    Expression<bool>? enabled,
    Expression<DateTime>? time,
    Expression<String>? repeatWeekdays,
    Expression<String>? audioTrackId,
    Expression<String>? ringtoneId,
    Expression<String>? label,
    Expression<String>? missionName,
    Expression<int>? reasonId,
    Expression<int>? soundTrackId,
    Expression<int>? alarmSoundId,
    Expression<int>? ringAgain,
    Expression<String>? dayTimes,
    Expression<int>? remoteId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (alarmId != null) 'alarm_id': alarmId,
      if (enabled != null) 'enabled': enabled,
      if (time != null) 'time': time,
      if (repeatWeekdays != null) 'repeat_weekdays': repeatWeekdays,
      if (audioTrackId != null) 'audio_track_id': audioTrackId,
      if (ringtoneId != null) 'ringtone_id': ringtoneId,
      if (label != null) 'label': label,
      if (missionName != null) 'mission_name': missionName,
      if (reasonId != null) 'reason_id': reasonId,
      if (soundTrackId != null) 'sound_track_id': soundTrackId,
      if (alarmSoundId != null) 'alarm_sound_id': alarmSoundId,
      if (ringAgain != null) 'ring_again': ringAgain,
      if (dayTimes != null) 'day_times': dayTimes,
      if (remoteId != null) 'remote_id': remoteId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlarmsTableCompanion copyWith({
    Value<String>? alarmId,
    Value<bool>? enabled,
    Value<DateTime>? time,
    Value<List<int>>? repeatWeekdays,
    Value<String>? audioTrackId,
    Value<String>? ringtoneId,
    Value<String?>? label,
    Value<String?>? missionName,
    Value<int?>? reasonId,
    Value<int?>? soundTrackId,
    Value<int?>? alarmSoundId,
    Value<int>? ringAgain,
    Value<Map<int, int>?>? dayTimes,
    Value<int?>? remoteId,
    Value<int>? rowid,
  }) {
    return AlarmsTableCompanion(
      alarmId: alarmId ?? this.alarmId,
      enabled: enabled ?? this.enabled,
      time: time ?? this.time,
      repeatWeekdays: repeatWeekdays ?? this.repeatWeekdays,
      audioTrackId: audioTrackId ?? this.audioTrackId,
      ringtoneId: ringtoneId ?? this.ringtoneId,
      label: label ?? this.label,
      missionName: missionName ?? this.missionName,
      reasonId: reasonId ?? this.reasonId,
      soundTrackId: soundTrackId ?? this.soundTrackId,
      alarmSoundId: alarmSoundId ?? this.alarmSoundId,
      ringAgain: ringAgain ?? this.ringAgain,
      dayTimes: dayTimes ?? this.dayTimes,
      remoteId: remoteId ?? this.remoteId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (alarmId.present) {
      map['alarm_id'] = Variable<String>(alarmId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (time.present) {
      map['time'] = Variable<DateTime>(time.value);
    }
    if (repeatWeekdays.present) {
      map['repeat_weekdays'] = Variable<String>(
        $AlarmsTableTable.$converterrepeatWeekdays.toSql(repeatWeekdays.value),
      );
    }
    if (audioTrackId.present) {
      map['audio_track_id'] = Variable<String>(audioTrackId.value);
    }
    if (ringtoneId.present) {
      map['ringtone_id'] = Variable<String>(ringtoneId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (missionName.present) {
      map['mission_name'] = Variable<String>(missionName.value);
    }
    if (reasonId.present) {
      map['reason_id'] = Variable<int>(reasonId.value);
    }
    if (soundTrackId.present) {
      map['sound_track_id'] = Variable<int>(soundTrackId.value);
    }
    if (alarmSoundId.present) {
      map['alarm_sound_id'] = Variable<int>(alarmSoundId.value);
    }
    if (ringAgain.present) {
      map['ring_again'] = Variable<int>(ringAgain.value);
    }
    if (dayTimes.present) {
      map['day_times'] = Variable<String>(
        $AlarmsTableTable.$converterdayTimesn.toSql(dayTimes.value),
      );
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<int>(remoteId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlarmsTableCompanion(')
          ..write('alarmId: $alarmId, ')
          ..write('enabled: $enabled, ')
          ..write('time: $time, ')
          ..write('repeatWeekdays: $repeatWeekdays, ')
          ..write('audioTrackId: $audioTrackId, ')
          ..write('ringtoneId: $ringtoneId, ')
          ..write('label: $label, ')
          ..write('missionName: $missionName, ')
          ..write('reasonId: $reasonId, ')
          ..write('soundTrackId: $soundTrackId, ')
          ..write('alarmSoundId: $alarmSoundId, ')
          ..write('ringAgain: $ringAgain, ')
          ..write('dayTimes: $dayTimes, ')
          ..write('remoteId: $remoteId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReasonsTableTable extends ReasonsTable
    with TableInfo<$ReasonsTableTable, ReasonRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReasonsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, createdAt, data];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reasons';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReasonRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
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
  ReasonRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReasonRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
    );
  }

  @override
  $ReasonsTableTable createAlias(String alias) {
    return $ReasonsTableTable(attachedDatabase, alias);
  }
}

class ReasonRecord extends DataClass implements Insertable<ReasonRecord> {
  final int id;
  final DateTime? createdAt;
  final String data;
  const ReasonRecord({required this.id, this.createdAt, required this.data});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['data'] = Variable<String>(data);
    return map;
  }

  ReasonsTableCompanion toCompanion(bool nullToAbsent) {
    return ReasonsTableCompanion(
      id: Value(id),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      data: Value(data),
    );
  }

  factory ReasonRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReasonRecord(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      data: serializer.fromJson<String>(json['data']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'data': serializer.toJson<String>(data),
    };
  }

  ReasonRecord copyWith({
    int? id,
    Value<DateTime?> createdAt = const Value.absent(),
    String? data,
  }) => ReasonRecord(
    id: id ?? this.id,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    data: data ?? this.data,
  );
  ReasonRecord copyWithCompanion(ReasonsTableCompanion data) {
    return ReasonRecord(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      data: data.data.present ? data.data.value : this.data,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReasonRecord(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, data);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReasonRecord &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.data == this.data);
}

class ReasonsTableCompanion extends UpdateCompanion<ReasonRecord> {
  final Value<int> id;
  final Value<DateTime?> createdAt;
  final Value<String> data;
  const ReasonsTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.data = const Value.absent(),
  });
  ReasonsTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    required String data,
  }) : data = Value(data);
  static Insertable<ReasonRecord> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? data,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (data != null) 'data': data,
    });
  }

  ReasonsTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime?>? createdAt,
    Value<String>? data,
  }) {
    return ReasonsTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      data: data ?? this.data,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReasonsTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }
}

class $SettingsTableTable extends SettingsTable
    with TableInfo<$SettingsTableTable, SettingsRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _notifyBillingMeta = const VerificationMeta(
    'notifyBilling',
  );
  @override
  late final GeneratedColumn<bool> notifyBilling = GeneratedColumn<bool>(
    'notify_billing',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_billing" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyAlarmsMeta = const VerificationMeta(
    'notifyAlarms',
  );
  @override
  late final GeneratedColumn<bool> notifyAlarms = GeneratedColumn<bool>(
    'notify_alarms',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_alarms" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notifyQuotesMeta = const VerificationMeta(
    'notifyQuotes',
  );
  @override
  late final GeneratedColumn<bool> notifyQuotes = GeneratedColumn<bool>(
    'notify_quotes',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notify_quotes" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    notifyBilling,
    notifyAlarms,
    notifyQuotes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('notify_billing')) {
      context.handle(
        _notifyBillingMeta,
        notifyBilling.isAcceptableOrUnknown(
          data['notify_billing']!,
          _notifyBillingMeta,
        ),
      );
    }
    if (data.containsKey('notify_alarms')) {
      context.handle(
        _notifyAlarmsMeta,
        notifyAlarms.isAcceptableOrUnknown(
          data['notify_alarms']!,
          _notifyAlarmsMeta,
        ),
      );
    }
    if (data.containsKey('notify_quotes')) {
      context.handle(
        _notifyQuotesMeta,
        notifyQuotes.isAcceptableOrUnknown(
          data['notify_quotes']!,
          _notifyQuotesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      notifyBilling: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_billing'],
      )!,
      notifyAlarms: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_alarms'],
      )!,
      notifyQuotes: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notify_quotes'],
      )!,
    );
  }

  @override
  $SettingsTableTable createAlias(String alias) {
    return $SettingsTableTable(attachedDatabase, alias);
  }
}

class SettingsRecord extends DataClass implements Insertable<SettingsRecord> {
  final int id;
  final bool notifyBilling;
  final bool notifyAlarms;
  final bool notifyQuotes;
  const SettingsRecord({
    required this.id,
    required this.notifyBilling,
    required this.notifyAlarms,
    required this.notifyQuotes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['notify_billing'] = Variable<bool>(notifyBilling);
    map['notify_alarms'] = Variable<bool>(notifyAlarms);
    map['notify_quotes'] = Variable<bool>(notifyQuotes);
    return map;
  }

  SettingsTableCompanion toCompanion(bool nullToAbsent) {
    return SettingsTableCompanion(
      id: Value(id),
      notifyBilling: Value(notifyBilling),
      notifyAlarms: Value(notifyAlarms),
      notifyQuotes: Value(notifyQuotes),
    );
  }

  factory SettingsRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsRecord(
      id: serializer.fromJson<int>(json['id']),
      notifyBilling: serializer.fromJson<bool>(json['notifyBilling']),
      notifyAlarms: serializer.fromJson<bool>(json['notifyAlarms']),
      notifyQuotes: serializer.fromJson<bool>(json['notifyQuotes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'notifyBilling': serializer.toJson<bool>(notifyBilling),
      'notifyAlarms': serializer.toJson<bool>(notifyAlarms),
      'notifyQuotes': serializer.toJson<bool>(notifyQuotes),
    };
  }

  SettingsRecord copyWith({
    int? id,
    bool? notifyBilling,
    bool? notifyAlarms,
    bool? notifyQuotes,
  }) => SettingsRecord(
    id: id ?? this.id,
    notifyBilling: notifyBilling ?? this.notifyBilling,
    notifyAlarms: notifyAlarms ?? this.notifyAlarms,
    notifyQuotes: notifyQuotes ?? this.notifyQuotes,
  );
  SettingsRecord copyWithCompanion(SettingsTableCompanion data) {
    return SettingsRecord(
      id: data.id.present ? data.id.value : this.id,
      notifyBilling: data.notifyBilling.present
          ? data.notifyBilling.value
          : this.notifyBilling,
      notifyAlarms: data.notifyAlarms.present
          ? data.notifyAlarms.value
          : this.notifyAlarms,
      notifyQuotes: data.notifyQuotes.present
          ? data.notifyQuotes.value
          : this.notifyQuotes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsRecord(')
          ..write('id: $id, ')
          ..write('notifyBilling: $notifyBilling, ')
          ..write('notifyAlarms: $notifyAlarms, ')
          ..write('notifyQuotes: $notifyQuotes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, notifyBilling, notifyAlarms, notifyQuotes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsRecord &&
          other.id == this.id &&
          other.notifyBilling == this.notifyBilling &&
          other.notifyAlarms == this.notifyAlarms &&
          other.notifyQuotes == this.notifyQuotes);
}

class SettingsTableCompanion extends UpdateCompanion<SettingsRecord> {
  final Value<int> id;
  final Value<bool> notifyBilling;
  final Value<bool> notifyAlarms;
  final Value<bool> notifyQuotes;
  const SettingsTableCompanion({
    this.id = const Value.absent(),
    this.notifyBilling = const Value.absent(),
    this.notifyAlarms = const Value.absent(),
    this.notifyQuotes = const Value.absent(),
  });
  SettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.notifyBilling = const Value.absent(),
    this.notifyAlarms = const Value.absent(),
    this.notifyQuotes = const Value.absent(),
  });
  static Insertable<SettingsRecord> custom({
    Expression<int>? id,
    Expression<bool>? notifyBilling,
    Expression<bool>? notifyAlarms,
    Expression<bool>? notifyQuotes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (notifyBilling != null) 'notify_billing': notifyBilling,
      if (notifyAlarms != null) 'notify_alarms': notifyAlarms,
      if (notifyQuotes != null) 'notify_quotes': notifyQuotes,
    });
  }

  SettingsTableCompanion copyWith({
    Value<int>? id,
    Value<bool>? notifyBilling,
    Value<bool>? notifyAlarms,
    Value<bool>? notifyQuotes,
  }) {
    return SettingsTableCompanion(
      id: id ?? this.id,
      notifyBilling: notifyBilling ?? this.notifyBilling,
      notifyAlarms: notifyAlarms ?? this.notifyAlarms,
      notifyQuotes: notifyQuotes ?? this.notifyQuotes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (notifyBilling.present) {
      map['notify_billing'] = Variable<bool>(notifyBilling.value);
    }
    if (notifyAlarms.present) {
      map['notify_alarms'] = Variable<bool>(notifyAlarms.value);
    }
    if (notifyQuotes.present) {
      map['notify_quotes'] = Variable<bool>(notifyQuotes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('notifyBilling: $notifyBilling, ')
          ..write('notifyAlarms: $notifyAlarms, ')
          ..write('notifyQuotes: $notifyQuotes')
          ..write(')'))
        .toString();
  }
}

class $AreasOfLifeTableTable extends AreasOfLifeTable
    with TableInfo<$AreasOfLifeTableTable, AreaOfLifeRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AreasOfLifeTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    title,
    description,
    icon,
    color,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'areas_of_life';
  @override
  VerificationContext validateIntegrity(
    Insertable<AreaOfLifeRecord> instance, {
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
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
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
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AreaOfLifeRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AreaOfLifeRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      ),
    );
  }

  @override
  $AreasOfLifeTableTable createAlias(String alias) {
    return $AreasOfLifeTableTable(attachedDatabase, alias);
  }
}

class AreaOfLifeRecord extends DataClass
    implements Insertable<AreaOfLifeRecord> {
  final int id;
  final String name;
  final String title;
  final String? description;
  final String? icon;
  final int? color;
  const AreaOfLifeRecord({
    required this.id,
    required this.name,
    required this.title,
    this.description,
    this.icon,
    this.color,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<int>(color);
    }
    return map;
  }

  AreasOfLifeTableCompanion toCompanion(bool nullToAbsent) {
    return AreasOfLifeTableCompanion(
      id: Value(id),
      name: Value(name),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
    );
  }

  factory AreaOfLifeRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AreaOfLifeRecord(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      icon: serializer.fromJson<String?>(json['icon']),
      color: serializer.fromJson<int?>(json['color']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'icon': serializer.toJson<String?>(icon),
      'color': serializer.toJson<int?>(color),
    };
  }

  AreaOfLifeRecord copyWith({
    int? id,
    String? name,
    String? title,
    Value<String?> description = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    Value<int?> color = const Value.absent(),
  }) => AreaOfLifeRecord(
    id: id ?? this.id,
    name: name ?? this.name,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    icon: icon.present ? icon.value : this.icon,
    color: color.present ? color.value : this.color,
  );
  AreaOfLifeRecord copyWithCompanion(AreasOfLifeTableCompanion data) {
    return AreaOfLifeRecord(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      icon: data.icon.present ? data.icon.value : this.icon,
      color: data.color.present ? data.color.value : this.color,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AreaOfLifeRecord(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, title, description, icon, color);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AreaOfLifeRecord &&
          other.id == this.id &&
          other.name == this.name &&
          other.title == this.title &&
          other.description == this.description &&
          other.icon == this.icon &&
          other.color == this.color);
}

class AreasOfLifeTableCompanion extends UpdateCompanion<AreaOfLifeRecord> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> title;
  final Value<String?> description;
  final Value<String?> icon;
  final Value<int?> color;
  const AreasOfLifeTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
  });
  AreasOfLifeTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String title,
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
  }) : name = Value(name),
       title = Value(title);
  static Insertable<AreaOfLifeRecord> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? icon,
    Expression<int>? color,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
    });
  }

  AreasOfLifeTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? title,
    Value<String?>? description,
    Value<String?>? icon,
    Value<int?>? color,
  }) {
    return AreasOfLifeTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      color: color ?? this.color,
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
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AreasOfLifeTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }
}

class $VoicesTableTable extends VoicesTable
    with TableInfo<$VoicesTableTable, VoiceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoicesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _voiceIdMeta = const VerificationMeta(
    'voiceId',
  );
  @override
  late final GeneratedColumn<String> voiceId = GeneratedColumn<String>(
    'voice_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _audioMeta = const VerificationMeta('audio');
  @override
  late final GeneratedColumn<String> audio = GeneratedColumn<String>(
    'audio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avatarMeta = const VerificationMeta('avatar');
  @override
  late final GeneratedColumn<String> avatar = GeneratedColumn<String>(
    'avatar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _groupTitleMeta = const VerificationMeta(
    'groupTitle',
  );
  @override
  late final GeneratedColumn<String> groupTitle = GeneratedColumn<String>(
    'group_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _groupDescriptionMeta = const VerificationMeta(
    'groupDescription',
  );
  @override
  late final GeneratedColumn<String> groupDescription = GeneratedColumn<String>(
    'group_description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accentMeta = const VerificationMeta('accent');
  @override
  late final GeneratedColumn<String> accent = GeneratedColumn<String>(
    'accent',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _traitsMeta = const VerificationMeta('traits');
  @override
  late final GeneratedColumn<String> traits = GeneratedColumn<String>(
    'traits',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPremiumMeta = const VerificationMeta(
    'isPremium',
  );
  @override
  late final GeneratedColumn<bool> isPremium = GeneratedColumn<bool>(
    'is_premium',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_premium" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    voiceId,
    audio,
    avatar,
    groupId,
    groupTitle,
    groupDescription,
    gender,
    accent,
    traits,
    color,
    isPremium,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voices';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoiceRecord> instance, {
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
    if (data.containsKey('voice_id')) {
      context.handle(
        _voiceIdMeta,
        voiceId.isAcceptableOrUnknown(data['voice_id']!, _voiceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_voiceIdMeta);
    }
    if (data.containsKey('audio')) {
      context.handle(
        _audioMeta,
        audio.isAcceptableOrUnknown(data['audio']!, _audioMeta),
      );
    }
    if (data.containsKey('avatar')) {
      context.handle(
        _avatarMeta,
        avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta),
      );
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    }
    if (data.containsKey('group_title')) {
      context.handle(
        _groupTitleMeta,
        groupTitle.isAcceptableOrUnknown(data['group_title']!, _groupTitleMeta),
      );
    }
    if (data.containsKey('group_description')) {
      context.handle(
        _groupDescriptionMeta,
        groupDescription.isAcceptableOrUnknown(
          data['group_description']!,
          _groupDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('accent')) {
      context.handle(
        _accentMeta,
        accent.isAcceptableOrUnknown(data['accent']!, _accentMeta),
      );
    }
    if (data.containsKey('traits')) {
      context.handle(
        _traitsMeta,
        traits.isAcceptableOrUnknown(data['traits']!, _traitsMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('is_premium')) {
      context.handle(
        _isPremiumMeta,
        isPremium.isAcceptableOrUnknown(data['is_premium']!, _isPremiumMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoiceRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoiceRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      voiceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voice_id'],
      )!,
      audio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio'],
      ),
      avatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar'],
      ),
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      ),
      groupTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_title'],
      ),
      groupDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_description'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      accent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accent'],
      ),
      traits: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}traits'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      ),
      isPremium: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_premium'],
      )!,
    );
  }

  @override
  $VoicesTableTable createAlias(String alias) {
    return $VoicesTableTable(attachedDatabase, alias);
  }
}

class VoiceRecord extends DataClass implements Insertable<VoiceRecord> {
  final int id;
  final String name;
  final String voiceId;
  final String? audio;
  final String? avatar;
  final int? groupId;
  final String? groupTitle;
  final String? groupDescription;
  final String? gender;
  final String? accent;
  final String? traits;
  final int? color;
  final bool isPremium;
  const VoiceRecord({
    required this.id,
    required this.name,
    required this.voiceId,
    this.audio,
    this.avatar,
    this.groupId,
    this.groupTitle,
    this.groupDescription,
    this.gender,
    this.accent,
    this.traits,
    this.color,
    required this.isPremium,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['voice_id'] = Variable<String>(voiceId);
    if (!nullToAbsent || audio != null) {
      map['audio'] = Variable<String>(audio);
    }
    if (!nullToAbsent || avatar != null) {
      map['avatar'] = Variable<String>(avatar);
    }
    if (!nullToAbsent || groupId != null) {
      map['group_id'] = Variable<int>(groupId);
    }
    if (!nullToAbsent || groupTitle != null) {
      map['group_title'] = Variable<String>(groupTitle);
    }
    if (!nullToAbsent || groupDescription != null) {
      map['group_description'] = Variable<String>(groupDescription);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || accent != null) {
      map['accent'] = Variable<String>(accent);
    }
    if (!nullToAbsent || traits != null) {
      map['traits'] = Variable<String>(traits);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<int>(color);
    }
    map['is_premium'] = Variable<bool>(isPremium);
    return map;
  }

  VoicesTableCompanion toCompanion(bool nullToAbsent) {
    return VoicesTableCompanion(
      id: Value(id),
      name: Value(name),
      voiceId: Value(voiceId),
      audio: audio == null && nullToAbsent
          ? const Value.absent()
          : Value(audio),
      avatar: avatar == null && nullToAbsent
          ? const Value.absent()
          : Value(avatar),
      groupId: groupId == null && nullToAbsent
          ? const Value.absent()
          : Value(groupId),
      groupTitle: groupTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(groupTitle),
      groupDescription: groupDescription == null && nullToAbsent
          ? const Value.absent()
          : Value(groupDescription),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      accent: accent == null && nullToAbsent
          ? const Value.absent()
          : Value(accent),
      traits: traits == null && nullToAbsent
          ? const Value.absent()
          : Value(traits),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      isPremium: Value(isPremium),
    );
  }

  factory VoiceRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoiceRecord(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      voiceId: serializer.fromJson<String>(json['voiceId']),
      audio: serializer.fromJson<String?>(json['audio']),
      avatar: serializer.fromJson<String?>(json['avatar']),
      groupId: serializer.fromJson<int?>(json['groupId']),
      groupTitle: serializer.fromJson<String?>(json['groupTitle']),
      groupDescription: serializer.fromJson<String?>(json['groupDescription']),
      gender: serializer.fromJson<String?>(json['gender']),
      accent: serializer.fromJson<String?>(json['accent']),
      traits: serializer.fromJson<String?>(json['traits']),
      color: serializer.fromJson<int?>(json['color']),
      isPremium: serializer.fromJson<bool>(json['isPremium']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'voiceId': serializer.toJson<String>(voiceId),
      'audio': serializer.toJson<String?>(audio),
      'avatar': serializer.toJson<String?>(avatar),
      'groupId': serializer.toJson<int?>(groupId),
      'groupTitle': serializer.toJson<String?>(groupTitle),
      'groupDescription': serializer.toJson<String?>(groupDescription),
      'gender': serializer.toJson<String?>(gender),
      'accent': serializer.toJson<String?>(accent),
      'traits': serializer.toJson<String?>(traits),
      'color': serializer.toJson<int?>(color),
      'isPremium': serializer.toJson<bool>(isPremium),
    };
  }

  VoiceRecord copyWith({
    int? id,
    String? name,
    String? voiceId,
    Value<String?> audio = const Value.absent(),
    Value<String?> avatar = const Value.absent(),
    Value<int?> groupId = const Value.absent(),
    Value<String?> groupTitle = const Value.absent(),
    Value<String?> groupDescription = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    Value<String?> accent = const Value.absent(),
    Value<String?> traits = const Value.absent(),
    Value<int?> color = const Value.absent(),
    bool? isPremium,
  }) => VoiceRecord(
    id: id ?? this.id,
    name: name ?? this.name,
    voiceId: voiceId ?? this.voiceId,
    audio: audio.present ? audio.value : this.audio,
    avatar: avatar.present ? avatar.value : this.avatar,
    groupId: groupId.present ? groupId.value : this.groupId,
    groupTitle: groupTitle.present ? groupTitle.value : this.groupTitle,
    groupDescription: groupDescription.present
        ? groupDescription.value
        : this.groupDescription,
    gender: gender.present ? gender.value : this.gender,
    accent: accent.present ? accent.value : this.accent,
    traits: traits.present ? traits.value : this.traits,
    color: color.present ? color.value : this.color,
    isPremium: isPremium ?? this.isPremium,
  );
  VoiceRecord copyWithCompanion(VoicesTableCompanion data) {
    return VoiceRecord(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      voiceId: data.voiceId.present ? data.voiceId.value : this.voiceId,
      audio: data.audio.present ? data.audio.value : this.audio,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      groupTitle: data.groupTitle.present
          ? data.groupTitle.value
          : this.groupTitle,
      groupDescription: data.groupDescription.present
          ? data.groupDescription.value
          : this.groupDescription,
      gender: data.gender.present ? data.gender.value : this.gender,
      accent: data.accent.present ? data.accent.value : this.accent,
      traits: data.traits.present ? data.traits.value : this.traits,
      color: data.color.present ? data.color.value : this.color,
      isPremium: data.isPremium.present ? data.isPremium.value : this.isPremium,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoiceRecord(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('voiceId: $voiceId, ')
          ..write('audio: $audio, ')
          ..write('avatar: $avatar, ')
          ..write('groupId: $groupId, ')
          ..write('groupTitle: $groupTitle, ')
          ..write('groupDescription: $groupDescription, ')
          ..write('gender: $gender, ')
          ..write('accent: $accent, ')
          ..write('traits: $traits, ')
          ..write('color: $color, ')
          ..write('isPremium: $isPremium')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    voiceId,
    audio,
    avatar,
    groupId,
    groupTitle,
    groupDescription,
    gender,
    accent,
    traits,
    color,
    isPremium,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoiceRecord &&
          other.id == this.id &&
          other.name == this.name &&
          other.voiceId == this.voiceId &&
          other.audio == this.audio &&
          other.avatar == this.avatar &&
          other.groupId == this.groupId &&
          other.groupTitle == this.groupTitle &&
          other.groupDescription == this.groupDescription &&
          other.gender == this.gender &&
          other.accent == this.accent &&
          other.traits == this.traits &&
          other.color == this.color &&
          other.isPremium == this.isPremium);
}

class VoicesTableCompanion extends UpdateCompanion<VoiceRecord> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> voiceId;
  final Value<String?> audio;
  final Value<String?> avatar;
  final Value<int?> groupId;
  final Value<String?> groupTitle;
  final Value<String?> groupDescription;
  final Value<String?> gender;
  final Value<String?> accent;
  final Value<String?> traits;
  final Value<int?> color;
  final Value<bool> isPremium;
  const VoicesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.voiceId = const Value.absent(),
    this.audio = const Value.absent(),
    this.avatar = const Value.absent(),
    this.groupId = const Value.absent(),
    this.groupTitle = const Value.absent(),
    this.groupDescription = const Value.absent(),
    this.gender = const Value.absent(),
    this.accent = const Value.absent(),
    this.traits = const Value.absent(),
    this.color = const Value.absent(),
    this.isPremium = const Value.absent(),
  });
  VoicesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String voiceId,
    this.audio = const Value.absent(),
    this.avatar = const Value.absent(),
    this.groupId = const Value.absent(),
    this.groupTitle = const Value.absent(),
    this.groupDescription = const Value.absent(),
    this.gender = const Value.absent(),
    this.accent = const Value.absent(),
    this.traits = const Value.absent(),
    this.color = const Value.absent(),
    this.isPremium = const Value.absent(),
  }) : name = Value(name),
       voiceId = Value(voiceId);
  static Insertable<VoiceRecord> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? voiceId,
    Expression<String>? audio,
    Expression<String>? avatar,
    Expression<int>? groupId,
    Expression<String>? groupTitle,
    Expression<String>? groupDescription,
    Expression<String>? gender,
    Expression<String>? accent,
    Expression<String>? traits,
    Expression<int>? color,
    Expression<bool>? isPremium,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (voiceId != null) 'voice_id': voiceId,
      if (audio != null) 'audio': audio,
      if (avatar != null) 'avatar': avatar,
      if (groupId != null) 'group_id': groupId,
      if (groupTitle != null) 'group_title': groupTitle,
      if (groupDescription != null) 'group_description': groupDescription,
      if (gender != null) 'gender': gender,
      if (accent != null) 'accent': accent,
      if (traits != null) 'traits': traits,
      if (color != null) 'color': color,
      if (isPremium != null) 'is_premium': isPremium,
    });
  }

  VoicesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? voiceId,
    Value<String?>? audio,
    Value<String?>? avatar,
    Value<int?>? groupId,
    Value<String?>? groupTitle,
    Value<String?>? groupDescription,
    Value<String?>? gender,
    Value<String?>? accent,
    Value<String?>? traits,
    Value<int?>? color,
    Value<bool>? isPremium,
  }) {
    return VoicesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      voiceId: voiceId ?? this.voiceId,
      audio: audio ?? this.audio,
      avatar: avatar ?? this.avatar,
      groupId: groupId ?? this.groupId,
      groupTitle: groupTitle ?? this.groupTitle,
      groupDescription: groupDescription ?? this.groupDescription,
      gender: gender ?? this.gender,
      accent: accent ?? this.accent,
      traits: traits ?? this.traits,
      color: color ?? this.color,
      isPremium: isPremium ?? this.isPremium,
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
    if (voiceId.present) {
      map['voice_id'] = Variable<String>(voiceId.value);
    }
    if (audio.present) {
      map['audio'] = Variable<String>(audio.value);
    }
    if (avatar.present) {
      map['avatar'] = Variable<String>(avatar.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (groupTitle.present) {
      map['group_title'] = Variable<String>(groupTitle.value);
    }
    if (groupDescription.present) {
      map['group_description'] = Variable<String>(groupDescription.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (accent.present) {
      map['accent'] = Variable<String>(accent.value);
    }
    if (traits.present) {
      map['traits'] = Variable<String>(traits.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (isPremium.present) {
      map['is_premium'] = Variable<bool>(isPremium.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoicesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('voiceId: $voiceId, ')
          ..write('audio: $audio, ')
          ..write('avatar: $avatar, ')
          ..write('groupId: $groupId, ')
          ..write('groupTitle: $groupTitle, ')
          ..write('groupDescription: $groupDescription, ')
          ..write('gender: $gender, ')
          ..write('accent: $accent, ')
          ..write('traits: $traits, ')
          ..write('color: $color, ')
          ..write('isPremium: $isPremium')
          ..write(')'))
        .toString();
  }
}

class $AlarmAudiosTableTable extends AlarmAudiosTable
    with TableInfo<$AlarmAudiosTableTable, AlarmAudioRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlarmAudiosTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _audioMeta = const VerificationMeta('audio');
  @override
  late final GeneratedColumn<String> audio = GeneratedColumn<String>(
    'audio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconFileMeta = const VerificationMeta(
    'iconFile',
  );
  @override
  late final GeneratedColumn<String> iconFile = GeneratedColumn<String>(
    'icon_file',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _audioFileMeta = const VerificationMeta(
    'audioFile',
  );
  @override
  late final GeneratedColumn<String> audioFile = GeneratedColumn<String>(
    'audio_file',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    kind,
    id,
    title,
    description,
    icon,
    color,
    audio,
    iconFile,
    audioFile,
    isDefault,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alarm_audios';
  @override
  VerificationContext validateIntegrity(
    Insertable<AlarmAudioRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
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
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('audio')) {
      context.handle(
        _audioMeta,
        audio.isAcceptableOrUnknown(data['audio']!, _audioMeta),
      );
    }
    if (data.containsKey('icon_file')) {
      context.handle(
        _iconFileMeta,
        iconFile.isAcceptableOrUnknown(data['icon_file']!, _iconFileMeta),
      );
    }
    if (data.containsKey('audio_file')) {
      context.handle(
        _audioFileMeta,
        audioFile.isAcceptableOrUnknown(data['audio_file']!, _audioFileMeta),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kind, id};
  @override
  AlarmAudioRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AlarmAudioRecord(
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      ),
      audio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio'],
      ),
      iconFile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_file'],
      ),
      audioFile: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_file'],
      ),
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
    );
  }

  @override
  $AlarmAudiosTableTable createAlias(String alias) {
    return $AlarmAudiosTableTable(attachedDatabase, alias);
  }
}

class AlarmAudioRecord extends DataClass
    implements Insertable<AlarmAudioRecord> {
  final String kind;
  final int id;
  final String title;
  final String? description;
  final String? icon;
  final int? color;
  final String? audio;
  final String? iconFile;
  final String? audioFile;
  final bool isDefault;
  const AlarmAudioRecord({
    required this.kind,
    required this.id,
    required this.title,
    this.description,
    this.icon,
    this.color,
    this.audio,
    this.iconFile,
    this.audioFile,
    required this.isDefault,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kind'] = Variable<String>(kind);
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<int>(color);
    }
    if (!nullToAbsent || audio != null) {
      map['audio'] = Variable<String>(audio);
    }
    if (!nullToAbsent || iconFile != null) {
      map['icon_file'] = Variable<String>(iconFile);
    }
    if (!nullToAbsent || audioFile != null) {
      map['audio_file'] = Variable<String>(audioFile);
    }
    map['is_default'] = Variable<bool>(isDefault);
    return map;
  }

  AlarmAudiosTableCompanion toCompanion(bool nullToAbsent) {
    return AlarmAudiosTableCompanion(
      kind: Value(kind),
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      audio: audio == null && nullToAbsent
          ? const Value.absent()
          : Value(audio),
      iconFile: iconFile == null && nullToAbsent
          ? const Value.absent()
          : Value(iconFile),
      audioFile: audioFile == null && nullToAbsent
          ? const Value.absent()
          : Value(audioFile),
      isDefault: Value(isDefault),
    );
  }

  factory AlarmAudioRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AlarmAudioRecord(
      kind: serializer.fromJson<String>(json['kind']),
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      icon: serializer.fromJson<String?>(json['icon']),
      color: serializer.fromJson<int?>(json['color']),
      audio: serializer.fromJson<String?>(json['audio']),
      iconFile: serializer.fromJson<String?>(json['iconFile']),
      audioFile: serializer.fromJson<String?>(json['audioFile']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kind': serializer.toJson<String>(kind),
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'icon': serializer.toJson<String?>(icon),
      'color': serializer.toJson<int?>(color),
      'audio': serializer.toJson<String?>(audio),
      'iconFile': serializer.toJson<String?>(iconFile),
      'audioFile': serializer.toJson<String?>(audioFile),
      'isDefault': serializer.toJson<bool>(isDefault),
    };
  }

  AlarmAudioRecord copyWith({
    String? kind,
    int? id,
    String? title,
    Value<String?> description = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    Value<int?> color = const Value.absent(),
    Value<String?> audio = const Value.absent(),
    Value<String?> iconFile = const Value.absent(),
    Value<String?> audioFile = const Value.absent(),
    bool? isDefault,
  }) => AlarmAudioRecord(
    kind: kind ?? this.kind,
    id: id ?? this.id,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    icon: icon.present ? icon.value : this.icon,
    color: color.present ? color.value : this.color,
    audio: audio.present ? audio.value : this.audio,
    iconFile: iconFile.present ? iconFile.value : this.iconFile,
    audioFile: audioFile.present ? audioFile.value : this.audioFile,
    isDefault: isDefault ?? this.isDefault,
  );
  AlarmAudioRecord copyWithCompanion(AlarmAudiosTableCompanion data) {
    return AlarmAudioRecord(
      kind: data.kind.present ? data.kind.value : this.kind,
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      icon: data.icon.present ? data.icon.value : this.icon,
      color: data.color.present ? data.color.value : this.color,
      audio: data.audio.present ? data.audio.value : this.audio,
      iconFile: data.iconFile.present ? data.iconFile.value : this.iconFile,
      audioFile: data.audioFile.present ? data.audioFile.value : this.audioFile,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AlarmAudioRecord(')
          ..write('kind: $kind, ')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('audio: $audio, ')
          ..write('iconFile: $iconFile, ')
          ..write('audioFile: $audioFile, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kind,
    id,
    title,
    description,
    icon,
    color,
    audio,
    iconFile,
    audioFile,
    isDefault,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AlarmAudioRecord &&
          other.kind == this.kind &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.icon == this.icon &&
          other.color == this.color &&
          other.audio == this.audio &&
          other.iconFile == this.iconFile &&
          other.audioFile == this.audioFile &&
          other.isDefault == this.isDefault);
}

class AlarmAudiosTableCompanion extends UpdateCompanion<AlarmAudioRecord> {
  final Value<String> kind;
  final Value<int> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<String?> icon;
  final Value<int?> color;
  final Value<String?> audio;
  final Value<String?> iconFile;
  final Value<String?> audioFile;
  final Value<bool> isDefault;
  final Value<int> rowid;
  const AlarmAudiosTableCompanion({
    this.kind = const Value.absent(),
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.audio = const Value.absent(),
    this.iconFile = const Value.absent(),
    this.audioFile = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AlarmAudiosTableCompanion.insert({
    required String kind,
    required int id,
    required String title,
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.audio = const Value.absent(),
    this.iconFile = const Value.absent(),
    this.audioFile = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kind = Value(kind),
       id = Value(id),
       title = Value(title);
  static Insertable<AlarmAudioRecord> custom({
    Expression<String>? kind,
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? icon,
    Expression<int>? color,
    Expression<String>? audio,
    Expression<String>? iconFile,
    Expression<String>? audioFile,
    Expression<bool>? isDefault,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kind != null) 'kind': kind,
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
      if (audio != null) 'audio': audio,
      if (iconFile != null) 'icon_file': iconFile,
      if (audioFile != null) 'audio_file': audioFile,
      if (isDefault != null) 'is_default': isDefault,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AlarmAudiosTableCompanion copyWith({
    Value<String>? kind,
    Value<int>? id,
    Value<String>? title,
    Value<String?>? description,
    Value<String?>? icon,
    Value<int?>? color,
    Value<String?>? audio,
    Value<String?>? iconFile,
    Value<String?>? audioFile,
    Value<bool>? isDefault,
    Value<int>? rowid,
  }) {
    return AlarmAudiosTableCompanion(
      kind: kind ?? this.kind,
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      audio: audio ?? this.audio,
      iconFile: iconFile ?? this.iconFile,
      audioFile: audioFile ?? this.audioFile,
      isDefault: isDefault ?? this.isDefault,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (audio.present) {
      map['audio'] = Variable<String>(audio.value);
    }
    if (iconFile.present) {
      map['icon_file'] = Variable<String>(iconFile.value);
    }
    if (audioFile.present) {
      map['audio_file'] = Variable<String>(audioFile.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlarmAudiosTableCompanion(')
          ..write('kind: $kind, ')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('audio: $audio, ')
          ..write('iconFile: $iconFile, ')
          ..write('audioFile: $audioFile, ')
          ..write('isDefault: $isDefault, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalTopicsTableTable extends GoalTopicsTable
    with TableInfo<$GoalTopicsTableTable, GoalTopicRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalTopicsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gentleMeta = const VerificationMeta('gentle');
  @override
  late final GeneratedColumn<bool> gentle = GeneratedColumn<bool>(
    'gentle',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("gentle" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _keywordsMeta = const VerificationMeta(
    'keywords',
  );
  @override
  late final GeneratedColumn<String> keywords = GeneratedColumn<String>(
    'keywords',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _goalsJsonMeta = const VerificationMeta(
    'goalsJson',
  );
  @override
  late final GeneratedColumn<String> goalsJson = GeneratedColumn<String>(
    'goals_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _whysJsonMeta = const VerificationMeta(
    'whysJson',
  );
  @override
  late final GeneratedColumn<String> whysJson = GeneratedColumn<String>(
    'whys_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    gentle,
    keywords,
    sortOrder,
    goalsJson,
    whysJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goal_topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalTopicRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('gentle')) {
      context.handle(
        _gentleMeta,
        gentle.isAcceptableOrUnknown(data['gentle']!, _gentleMeta),
      );
    }
    if (data.containsKey('keywords')) {
      context.handle(
        _keywordsMeta,
        keywords.isAcceptableOrUnknown(data['keywords']!, _keywordsMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('goals_json')) {
      context.handle(
        _goalsJsonMeta,
        goalsJson.isAcceptableOrUnknown(data['goals_json']!, _goalsJsonMeta),
      );
    }
    if (data.containsKey('whys_json')) {
      context.handle(
        _whysJsonMeta,
        whysJson.isAcceptableOrUnknown(data['whys_json']!, _whysJsonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GoalTopicRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalTopicRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      gentle: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}gentle'],
      )!,
      keywords: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keywords'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      goalsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goals_json'],
      )!,
      whysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}whys_json'],
      )!,
    );
  }

  @override
  $GoalTopicsTableTable createAlias(String alias) {
    return $GoalTopicsTableTable(attachedDatabase, alias);
  }
}

class GoalTopicRecord extends DataClass implements Insertable<GoalTopicRecord> {
  final int id;
  final String label;
  final bool gentle;
  final String keywords;
  final int sortOrder;
  final String goalsJson;
  final String whysJson;
  const GoalTopicRecord({
    required this.id,
    required this.label,
    required this.gentle,
    required this.keywords,
    required this.sortOrder,
    required this.goalsJson,
    required this.whysJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['label'] = Variable<String>(label);
    map['gentle'] = Variable<bool>(gentle);
    map['keywords'] = Variable<String>(keywords);
    map['sort_order'] = Variable<int>(sortOrder);
    map['goals_json'] = Variable<String>(goalsJson);
    map['whys_json'] = Variable<String>(whysJson);
    return map;
  }

  GoalTopicsTableCompanion toCompanion(bool nullToAbsent) {
    return GoalTopicsTableCompanion(
      id: Value(id),
      label: Value(label),
      gentle: Value(gentle),
      keywords: Value(keywords),
      sortOrder: Value(sortOrder),
      goalsJson: Value(goalsJson),
      whysJson: Value(whysJson),
    );
  }

  factory GoalTopicRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalTopicRecord(
      id: serializer.fromJson<int>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      gentle: serializer.fromJson<bool>(json['gentle']),
      keywords: serializer.fromJson<String>(json['keywords']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      goalsJson: serializer.fromJson<String>(json['goalsJson']),
      whysJson: serializer.fromJson<String>(json['whysJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'label': serializer.toJson<String>(label),
      'gentle': serializer.toJson<bool>(gentle),
      'keywords': serializer.toJson<String>(keywords),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'goalsJson': serializer.toJson<String>(goalsJson),
      'whysJson': serializer.toJson<String>(whysJson),
    };
  }

  GoalTopicRecord copyWith({
    int? id,
    String? label,
    bool? gentle,
    String? keywords,
    int? sortOrder,
    String? goalsJson,
    String? whysJson,
  }) => GoalTopicRecord(
    id: id ?? this.id,
    label: label ?? this.label,
    gentle: gentle ?? this.gentle,
    keywords: keywords ?? this.keywords,
    sortOrder: sortOrder ?? this.sortOrder,
    goalsJson: goalsJson ?? this.goalsJson,
    whysJson: whysJson ?? this.whysJson,
  );
  GoalTopicRecord copyWithCompanion(GoalTopicsTableCompanion data) {
    return GoalTopicRecord(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      gentle: data.gentle.present ? data.gentle.value : this.gentle,
      keywords: data.keywords.present ? data.keywords.value : this.keywords,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      goalsJson: data.goalsJson.present ? data.goalsJson.value : this.goalsJson,
      whysJson: data.whysJson.present ? data.whysJson.value : this.whysJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalTopicRecord(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('gentle: $gentle, ')
          ..write('keywords: $keywords, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('goalsJson: $goalsJson, ')
          ..write('whysJson: $whysJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, label, gentle, keywords, sortOrder, goalsJson, whysJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalTopicRecord &&
          other.id == this.id &&
          other.label == this.label &&
          other.gentle == this.gentle &&
          other.keywords == this.keywords &&
          other.sortOrder == this.sortOrder &&
          other.goalsJson == this.goalsJson &&
          other.whysJson == this.whysJson);
}

class GoalTopicsTableCompanion extends UpdateCompanion<GoalTopicRecord> {
  final Value<int> id;
  final Value<String> label;
  final Value<bool> gentle;
  final Value<String> keywords;
  final Value<int> sortOrder;
  final Value<String> goalsJson;
  final Value<String> whysJson;
  const GoalTopicsTableCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.gentle = const Value.absent(),
    this.keywords = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.goalsJson = const Value.absent(),
    this.whysJson = const Value.absent(),
  });
  GoalTopicsTableCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    this.gentle = const Value.absent(),
    this.keywords = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.goalsJson = const Value.absent(),
    this.whysJson = const Value.absent(),
  }) : label = Value(label);
  static Insertable<GoalTopicRecord> custom({
    Expression<int>? id,
    Expression<String>? label,
    Expression<bool>? gentle,
    Expression<String>? keywords,
    Expression<int>? sortOrder,
    Expression<String>? goalsJson,
    Expression<String>? whysJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (gentle != null) 'gentle': gentle,
      if (keywords != null) 'keywords': keywords,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (goalsJson != null) 'goals_json': goalsJson,
      if (whysJson != null) 'whys_json': whysJson,
    });
  }

  GoalTopicsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? label,
    Value<bool>? gentle,
    Value<String>? keywords,
    Value<int>? sortOrder,
    Value<String>? goalsJson,
    Value<String>? whysJson,
  }) {
    return GoalTopicsTableCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      gentle: gentle ?? this.gentle,
      keywords: keywords ?? this.keywords,
      sortOrder: sortOrder ?? this.sortOrder,
      goalsJson: goalsJson ?? this.goalsJson,
      whysJson: whysJson ?? this.whysJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (gentle.present) {
      map['gentle'] = Variable<bool>(gentle.value);
    }
    if (keywords.present) {
      map['keywords'] = Variable<String>(keywords.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (goalsJson.present) {
      map['goals_json'] = Variable<String>(goalsJson.value);
    }
    if (whysJson.present) {
      map['whys_json'] = Variable<String>(whysJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalTopicsTableCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('gentle: $gentle, ')
          ..write('keywords: $keywords, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('goalsJson: $goalsJson, ')
          ..write('whysJson: $whysJson')
          ..write(')'))
        .toString();
  }
}

class $GeneralWhysTableTable extends GeneralWhysTable
    with TableInfo<$GeneralWhysTableTable, GeneralWhyRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GeneralWhysTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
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
  List<GeneratedColumn> get $columns => [id, content, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'general_whys';
  @override
  VerificationContext validateIntegrity(
    Insertable<GeneralWhyRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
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
  GeneralWhyRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GeneralWhyRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $GeneralWhysTableTable createAlias(String alias) {
    return $GeneralWhysTableTable(attachedDatabase, alias);
  }
}

class GeneralWhyRecord extends DataClass
    implements Insertable<GeneralWhyRecord> {
  final int id;
  final String content;
  final int sortOrder;
  const GeneralWhyRecord({
    required this.id,
    required this.content,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content'] = Variable<String>(content);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  GeneralWhysTableCompanion toCompanion(bool nullToAbsent) {
    return GeneralWhysTableCompanion(
      id: Value(id),
      content: Value(content),
      sortOrder: Value(sortOrder),
    );
  }

  factory GeneralWhyRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GeneralWhyRecord(
      id: serializer.fromJson<int>(json['id']),
      content: serializer.fromJson<String>(json['content']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'content': serializer.toJson<String>(content),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  GeneralWhyRecord copyWith({int? id, String? content, int? sortOrder}) =>
      GeneralWhyRecord(
        id: id ?? this.id,
        content: content ?? this.content,
        sortOrder: sortOrder ?? this.sortOrder,
      );
  GeneralWhyRecord copyWithCompanion(GeneralWhysTableCompanion data) {
    return GeneralWhyRecord(
      id: data.id.present ? data.id.value : this.id,
      content: data.content.present ? data.content.value : this.content,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GeneralWhyRecord(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, content, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GeneralWhyRecord &&
          other.id == this.id &&
          other.content == this.content &&
          other.sortOrder == this.sortOrder);
}

class GeneralWhysTableCompanion extends UpdateCompanion<GeneralWhyRecord> {
  final Value<int> id;
  final Value<String> content;
  final Value<int> sortOrder;
  const GeneralWhysTableCompanion({
    this.id = const Value.absent(),
    this.content = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  GeneralWhysTableCompanion.insert({
    this.id = const Value.absent(),
    required String content,
    this.sortOrder = const Value.absent(),
  }) : content = Value(content);
  static Insertable<GeneralWhyRecord> custom({
    Expression<int>? id,
    Expression<String>? content,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (content != null) 'content': content,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  GeneralWhysTableCompanion copyWith({
    Value<int>? id,
    Value<String>? content,
    Value<int>? sortOrder,
  }) {
    return GeneralWhysTableCompanion(
      id: id ?? this.id,
      content: content ?? this.content,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GeneralWhysTableCompanion(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $OnboardingTableTable extends OnboardingTable
    with TableInfo<$OnboardingTableTable, OnboardingRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OnboardingTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _answersMeta = const VerificationMeta(
    'answers',
  );
  @override
  late final GeneratedColumn<String> answers = GeneratedColumn<String>(
    'answers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _uploadedMeta = const VerificationMeta(
    'uploaded',
  );
  @override
  late final GeneratedColumn<bool> uploaded = GeneratedColumn<bool>(
    'uploaded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("uploaded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, answers, uploaded];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'onboarding';
  @override
  VerificationContext validateIntegrity(
    Insertable<OnboardingRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('answers')) {
      context.handle(
        _answersMeta,
        answers.isAcceptableOrUnknown(data['answers']!, _answersMeta),
      );
    }
    if (data.containsKey('uploaded')) {
      context.handle(
        _uploadedMeta,
        uploaded.isAcceptableOrUnknown(data['uploaded']!, _uploadedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OnboardingRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OnboardingRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      answers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answers'],
      )!,
      uploaded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}uploaded'],
      )!,
    );
  }

  @override
  $OnboardingTableTable createAlias(String alias) {
    return $OnboardingTableTable(attachedDatabase, alias);
  }
}

class OnboardingRecord extends DataClass
    implements Insertable<OnboardingRecord> {
  final int id;
  final String answers;
  final bool uploaded;
  const OnboardingRecord({
    required this.id,
    required this.answers,
    required this.uploaded,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['answers'] = Variable<String>(answers);
    map['uploaded'] = Variable<bool>(uploaded);
    return map;
  }

  OnboardingTableCompanion toCompanion(bool nullToAbsent) {
    return OnboardingTableCompanion(
      id: Value(id),
      answers: Value(answers),
      uploaded: Value(uploaded),
    );
  }

  factory OnboardingRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OnboardingRecord(
      id: serializer.fromJson<int>(json['id']),
      answers: serializer.fromJson<String>(json['answers']),
      uploaded: serializer.fromJson<bool>(json['uploaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'answers': serializer.toJson<String>(answers),
      'uploaded': serializer.toJson<bool>(uploaded),
    };
  }

  OnboardingRecord copyWith({int? id, String? answers, bool? uploaded}) =>
      OnboardingRecord(
        id: id ?? this.id,
        answers: answers ?? this.answers,
        uploaded: uploaded ?? this.uploaded,
      );
  OnboardingRecord copyWithCompanion(OnboardingTableCompanion data) {
    return OnboardingRecord(
      id: data.id.present ? data.id.value : this.id,
      answers: data.answers.present ? data.answers.value : this.answers,
      uploaded: data.uploaded.present ? data.uploaded.value : this.uploaded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OnboardingRecord(')
          ..write('id: $id, ')
          ..write('answers: $answers, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, answers, uploaded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OnboardingRecord &&
          other.id == this.id &&
          other.answers == this.answers &&
          other.uploaded == this.uploaded);
}

class OnboardingTableCompanion extends UpdateCompanion<OnboardingRecord> {
  final Value<int> id;
  final Value<String> answers;
  final Value<bool> uploaded;
  const OnboardingTableCompanion({
    this.id = const Value.absent(),
    this.answers = const Value.absent(),
    this.uploaded = const Value.absent(),
  });
  OnboardingTableCompanion.insert({
    this.id = const Value.absent(),
    this.answers = const Value.absent(),
    this.uploaded = const Value.absent(),
  });
  static Insertable<OnboardingRecord> custom({
    Expression<int>? id,
    Expression<String>? answers,
    Expression<bool>? uploaded,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (answers != null) 'answers': answers,
      if (uploaded != null) 'uploaded': uploaded,
    });
  }

  OnboardingTableCompanion copyWith({
    Value<int>? id,
    Value<String>? answers,
    Value<bool>? uploaded,
  }) {
    return OnboardingTableCompanion(
      id: id ?? this.id,
      answers: answers ?? this.answers,
      uploaded: uploaded ?? this.uploaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (answers.present) {
      map['answers'] = Variable<String>(answers.value);
    }
    if (uploaded.present) {
      map['uploaded'] = Variable<bool>(uploaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OnboardingTableCompanion(')
          ..write('id: $id, ')
          ..write('answers: $answers, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }
}

class $FeelingsTableTable extends FeelingsTable
    with TableInfo<$FeelingsTableTable, FeelingRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeelingsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _meaningMeta = const VerificationMeta(
    'meaning',
  );
  @override
  late final GeneratedColumn<String> meaning = GeneratedColumn<String>(
    'meaning',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconFilledMeta = const VerificationMeta(
    'iconFilled',
  );
  @override
  late final GeneratedColumn<String> iconFilled = GeneratedColumn<String>(
    'icon_filled',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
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
    name,
    title,
    meaning,
    icon,
    iconFilled,
    color,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feelings';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeelingRecord> instance, {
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
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('meaning')) {
      context.handle(
        _meaningMeta,
        meaning.isAcceptableOrUnknown(data['meaning']!, _meaningMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('icon_filled')) {
      context.handle(
        _iconFilledMeta,
        iconFilled.isAcceptableOrUnknown(data['icon_filled']!, _iconFilledMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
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
  FeelingRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeelingRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      meaning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      iconFilled: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_filled'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $FeelingsTableTable createAlias(String alias) {
    return $FeelingsTableTable(attachedDatabase, alias);
  }
}

class FeelingRecord extends DataClass implements Insertable<FeelingRecord> {
  final int id;
  final String name;
  final String title;
  final String? meaning;
  final String? icon;
  final String? iconFilled;
  final int? color;
  final int sortOrder;
  const FeelingRecord({
    required this.id,
    required this.name,
    required this.title,
    this.meaning,
    this.icon,
    this.iconFilled,
    this.color,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || meaning != null) {
      map['meaning'] = Variable<String>(meaning);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || iconFilled != null) {
      map['icon_filled'] = Variable<String>(iconFilled);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<int>(color);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  FeelingsTableCompanion toCompanion(bool nullToAbsent) {
    return FeelingsTableCompanion(
      id: Value(id),
      name: Value(name),
      title: Value(title),
      meaning: meaning == null && nullToAbsent
          ? const Value.absent()
          : Value(meaning),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      iconFilled: iconFilled == null && nullToAbsent
          ? const Value.absent()
          : Value(iconFilled),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      sortOrder: Value(sortOrder),
    );
  }

  factory FeelingRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeelingRecord(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      title: serializer.fromJson<String>(json['title']),
      meaning: serializer.fromJson<String?>(json['meaning']),
      icon: serializer.fromJson<String?>(json['icon']),
      iconFilled: serializer.fromJson<String?>(json['iconFilled']),
      color: serializer.fromJson<int?>(json['color']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'title': serializer.toJson<String>(title),
      'meaning': serializer.toJson<String?>(meaning),
      'icon': serializer.toJson<String?>(icon),
      'iconFilled': serializer.toJson<String?>(iconFilled),
      'color': serializer.toJson<int?>(color),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  FeelingRecord copyWith({
    int? id,
    String? name,
    String? title,
    Value<String?> meaning = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    Value<String?> iconFilled = const Value.absent(),
    Value<int?> color = const Value.absent(),
    int? sortOrder,
  }) => FeelingRecord(
    id: id ?? this.id,
    name: name ?? this.name,
    title: title ?? this.title,
    meaning: meaning.present ? meaning.value : this.meaning,
    icon: icon.present ? icon.value : this.icon,
    iconFilled: iconFilled.present ? iconFilled.value : this.iconFilled,
    color: color.present ? color.value : this.color,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  FeelingRecord copyWithCompanion(FeelingsTableCompanion data) {
    return FeelingRecord(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      title: data.title.present ? data.title.value : this.title,
      meaning: data.meaning.present ? data.meaning.value : this.meaning,
      icon: data.icon.present ? data.icon.value : this.icon,
      iconFilled: data.iconFilled.present
          ? data.iconFilled.value
          : this.iconFilled,
      color: data.color.present ? data.color.value : this.color,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeelingRecord(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('meaning: $meaning, ')
          ..write('icon: $icon, ')
          ..write('iconFilled: $iconFilled, ')
          ..write('color: $color, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, title, meaning, icon, iconFilled, color, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeelingRecord &&
          other.id == this.id &&
          other.name == this.name &&
          other.title == this.title &&
          other.meaning == this.meaning &&
          other.icon == this.icon &&
          other.iconFilled == this.iconFilled &&
          other.color == this.color &&
          other.sortOrder == this.sortOrder);
}

class FeelingsTableCompanion extends UpdateCompanion<FeelingRecord> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> title;
  final Value<String?> meaning;
  final Value<String?> icon;
  final Value<String?> iconFilled;
  final Value<int?> color;
  final Value<int> sortOrder;
  const FeelingsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.title = const Value.absent(),
    this.meaning = const Value.absent(),
    this.icon = const Value.absent(),
    this.iconFilled = const Value.absent(),
    this.color = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  FeelingsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String title,
    this.meaning = const Value.absent(),
    this.icon = const Value.absent(),
    this.iconFilled = const Value.absent(),
    this.color = const Value.absent(),
    this.sortOrder = const Value.absent(),
  }) : name = Value(name),
       title = Value(title);
  static Insertable<FeelingRecord> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? title,
    Expression<String>? meaning,
    Expression<String>? icon,
    Expression<String>? iconFilled,
    Expression<int>? color,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (title != null) 'title': title,
      if (meaning != null) 'meaning': meaning,
      if (icon != null) 'icon': icon,
      if (iconFilled != null) 'icon_filled': iconFilled,
      if (color != null) 'color': color,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  FeelingsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? title,
    Value<String?>? meaning,
    Value<String?>? icon,
    Value<String?>? iconFilled,
    Value<int?>? color,
    Value<int>? sortOrder,
  }) {
    return FeelingsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      title: title ?? this.title,
      meaning: meaning ?? this.meaning,
      icon: icon ?? this.icon,
      iconFilled: iconFilled ?? this.iconFilled,
      color: color ?? this.color,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (meaning.present) {
      map['meaning'] = Variable<String>(meaning.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (iconFilled.present) {
      map['icon_filled'] = Variable<String>(iconFilled.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeelingsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('meaning: $meaning, ')
          ..write('icon: $icon, ')
          ..write('iconFilled: $iconFilled, ')
          ..write('color: $color, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AlarmsTableTable alarmsTable = $AlarmsTableTable(this);
  late final $ReasonsTableTable reasonsTable = $ReasonsTableTable(this);
  late final $SettingsTableTable settingsTable = $SettingsTableTable(this);
  late final $AreasOfLifeTableTable areasOfLifeTable = $AreasOfLifeTableTable(
    this,
  );
  late final $VoicesTableTable voicesTable = $VoicesTableTable(this);
  late final $AlarmAudiosTableTable alarmAudiosTable = $AlarmAudiosTableTable(
    this,
  );
  late final $GoalTopicsTableTable goalTopicsTable = $GoalTopicsTableTable(
    this,
  );
  late final $GeneralWhysTableTable generalWhysTable = $GeneralWhysTableTable(
    this,
  );
  late final $OnboardingTableTable onboardingTable = $OnboardingTableTable(
    this,
  );
  late final $FeelingsTableTable feelingsTable = $FeelingsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    alarmsTable,
    reasonsTable,
    settingsTable,
    areasOfLifeTable,
    voicesTable,
    alarmAudiosTable,
    goalTopicsTable,
    generalWhysTable,
    onboardingTable,
    feelingsTable,
  ];
}

typedef $$AlarmsTableTableCreateCompanionBuilder =
    AlarmsTableCompanion Function({
      required String alarmId,
      required bool enabled,
      required DateTime time,
      Value<List<int>> repeatWeekdays,
      required String audioTrackId,
      required String ringtoneId,
      Value<String?> label,
      Value<String?> missionName,
      Value<int?> reasonId,
      Value<int?> soundTrackId,
      Value<int?> alarmSoundId,
      Value<int> ringAgain,
      Value<Map<int, int>?> dayTimes,
      Value<int?> remoteId,
      Value<int> rowid,
    });
typedef $$AlarmsTableTableUpdateCompanionBuilder =
    AlarmsTableCompanion Function({
      Value<String> alarmId,
      Value<bool> enabled,
      Value<DateTime> time,
      Value<List<int>> repeatWeekdays,
      Value<String> audioTrackId,
      Value<String> ringtoneId,
      Value<String?> label,
      Value<String?> missionName,
      Value<int?> reasonId,
      Value<int?> soundTrackId,
      Value<int?> alarmSoundId,
      Value<int> ringAgain,
      Value<Map<int, int>?> dayTimes,
      Value<int?> remoteId,
      Value<int> rowid,
    });

class $$AlarmsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AlarmsTableTable> {
  $$AlarmsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get alarmId => $composableBuilder(
    column: $table.alarmId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<int>, List<int>, String>
  get repeatWeekdays => $composableBuilder(
    column: $table.repeatWeekdays,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get audioTrackId => $composableBuilder(
    column: $table.audioTrackId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ringtoneId => $composableBuilder(
    column: $table.ringtoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get missionName => $composableBuilder(
    column: $table.missionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reasonId => $composableBuilder(
    column: $table.reasonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get soundTrackId => $composableBuilder(
    column: $table.soundTrackId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get alarmSoundId => $composableBuilder(
    column: $table.alarmSoundId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ringAgain => $composableBuilder(
    column: $table.ringAgain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<int, int>?, Map<int, int>, String>
  get dayTimes => $composableBuilder(
    column: $table.dayTimes,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AlarmsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AlarmsTableTable> {
  $$AlarmsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get alarmId => $composableBuilder(
    column: $table.alarmId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeatWeekdays => $composableBuilder(
    column: $table.repeatWeekdays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioTrackId => $composableBuilder(
    column: $table.audioTrackId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ringtoneId => $composableBuilder(
    column: $table.ringtoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get missionName => $composableBuilder(
    column: $table.missionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reasonId => $composableBuilder(
    column: $table.reasonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get soundTrackId => $composableBuilder(
    column: $table.soundTrackId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get alarmSoundId => $composableBuilder(
    column: $table.alarmSoundId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ringAgain => $composableBuilder(
    column: $table.ringAgain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dayTimes => $composableBuilder(
    column: $table.dayTimes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remoteId => $composableBuilder(
    column: $table.remoteId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlarmsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlarmsTableTable> {
  $$AlarmsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get alarmId =>
      $composableBuilder(column: $table.alarmId, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<int>, String> get repeatWeekdays =>
      $composableBuilder(
        column: $table.repeatWeekdays,
        builder: (column) => column,
      );

  GeneratedColumn<String> get audioTrackId => $composableBuilder(
    column: $table.audioTrackId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ringtoneId => $composableBuilder(
    column: $table.ringtoneId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get missionName => $composableBuilder(
    column: $table.missionName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reasonId =>
      $composableBuilder(column: $table.reasonId, builder: (column) => column);

  GeneratedColumn<int> get soundTrackId => $composableBuilder(
    column: $table.soundTrackId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get alarmSoundId => $composableBuilder(
    column: $table.alarmSoundId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ringAgain =>
      $composableBuilder(column: $table.ringAgain, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<int, int>?, String> get dayTimes =>
      $composableBuilder(column: $table.dayTimes, builder: (column) => column);

  GeneratedColumn<int> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);
}

class $$AlarmsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlarmsTableTable,
          AlarmRecord,
          $$AlarmsTableTableFilterComposer,
          $$AlarmsTableTableOrderingComposer,
          $$AlarmsTableTableAnnotationComposer,
          $$AlarmsTableTableCreateCompanionBuilder,
          $$AlarmsTableTableUpdateCompanionBuilder,
          (
            AlarmRecord,
            BaseReferences<_$AppDatabase, $AlarmsTableTable, AlarmRecord>,
          ),
          AlarmRecord,
          PrefetchHooks Function()
        > {
  $$AlarmsTableTableTableManager(_$AppDatabase db, $AlarmsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlarmsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlarmsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlarmsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> alarmId = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> time = const Value.absent(),
                Value<List<int>> repeatWeekdays = const Value.absent(),
                Value<String> audioTrackId = const Value.absent(),
                Value<String> ringtoneId = const Value.absent(),
                Value<String?> label = const Value.absent(),
                Value<String?> missionName = const Value.absent(),
                Value<int?> reasonId = const Value.absent(),
                Value<int?> soundTrackId = const Value.absent(),
                Value<int?> alarmSoundId = const Value.absent(),
                Value<int> ringAgain = const Value.absent(),
                Value<Map<int, int>?> dayTimes = const Value.absent(),
                Value<int?> remoteId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlarmsTableCompanion(
                alarmId: alarmId,
                enabled: enabled,
                time: time,
                repeatWeekdays: repeatWeekdays,
                audioTrackId: audioTrackId,
                ringtoneId: ringtoneId,
                label: label,
                missionName: missionName,
                reasonId: reasonId,
                soundTrackId: soundTrackId,
                alarmSoundId: alarmSoundId,
                ringAgain: ringAgain,
                dayTimes: dayTimes,
                remoteId: remoteId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String alarmId,
                required bool enabled,
                required DateTime time,
                Value<List<int>> repeatWeekdays = const Value.absent(),
                required String audioTrackId,
                required String ringtoneId,
                Value<String?> label = const Value.absent(),
                Value<String?> missionName = const Value.absent(),
                Value<int?> reasonId = const Value.absent(),
                Value<int?> soundTrackId = const Value.absent(),
                Value<int?> alarmSoundId = const Value.absent(),
                Value<int> ringAgain = const Value.absent(),
                Value<Map<int, int>?> dayTimes = const Value.absent(),
                Value<int?> remoteId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlarmsTableCompanion.insert(
                alarmId: alarmId,
                enabled: enabled,
                time: time,
                repeatWeekdays: repeatWeekdays,
                audioTrackId: audioTrackId,
                ringtoneId: ringtoneId,
                label: label,
                missionName: missionName,
                reasonId: reasonId,
                soundTrackId: soundTrackId,
                alarmSoundId: alarmSoundId,
                ringAgain: ringAgain,
                dayTimes: dayTimes,
                remoteId: remoteId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlarmsTableTable, AlarmRecord>(table),
                  BaseReferences<_$AppDatabase, $AlarmsTableTable, AlarmRecord>(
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

typedef $$AlarmsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlarmsTableTable,
      AlarmRecord,
      $$AlarmsTableTableFilterComposer,
      $$AlarmsTableTableOrderingComposer,
      $$AlarmsTableTableAnnotationComposer,
      $$AlarmsTableTableCreateCompanionBuilder,
      $$AlarmsTableTableUpdateCompanionBuilder,
      (
        AlarmRecord,
        BaseReferences<_$AppDatabase, $AlarmsTableTable, AlarmRecord>,
      ),
      AlarmRecord,
      PrefetchHooks Function()
    >;
typedef $$ReasonsTableTableCreateCompanionBuilder =
    ReasonsTableCompanion Function({
      Value<int> id,
      Value<DateTime?> createdAt,
      required String data,
    });
typedef $$ReasonsTableTableUpdateCompanionBuilder =
    ReasonsTableCompanion Function({
      Value<int> id,
      Value<DateTime?> createdAt,
      Value<String> data,
    });

class $$ReasonsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReasonsTableTable> {
  $$ReasonsTableTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReasonsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReasonsTableTable> {
  $$ReasonsTableTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReasonsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReasonsTableTable> {
  $$ReasonsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);
}

class $$ReasonsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReasonsTableTable,
          ReasonRecord,
          $$ReasonsTableTableFilterComposer,
          $$ReasonsTableTableOrderingComposer,
          $$ReasonsTableTableAnnotationComposer,
          $$ReasonsTableTableCreateCompanionBuilder,
          $$ReasonsTableTableUpdateCompanionBuilder,
          (
            ReasonRecord,
            BaseReferences<_$AppDatabase, $ReasonsTableTable, ReasonRecord>,
          ),
          ReasonRecord,
          PrefetchHooks Function()
        > {
  $$ReasonsTableTableTableManager(_$AppDatabase db, $ReasonsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReasonsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReasonsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReasonsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime?> createdAt = const Value.absent(),
            Value<String> data = const Value.absent(),
          }) => ReasonsTableCompanion(id: id, createdAt: createdAt, data: data),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                required String data,
              }) => ReasonsTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                data: data,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReasonsTableTable, ReasonRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReasonsTableTable,
                    ReasonRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReasonsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReasonsTableTable,
      ReasonRecord,
      $$ReasonsTableTableFilterComposer,
      $$ReasonsTableTableOrderingComposer,
      $$ReasonsTableTableAnnotationComposer,
      $$ReasonsTableTableCreateCompanionBuilder,
      $$ReasonsTableTableUpdateCompanionBuilder,
      (
        ReasonRecord,
        BaseReferences<_$AppDatabase, $ReasonsTableTable, ReasonRecord>,
      ),
      ReasonRecord,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableTableCreateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<int> id,
      Value<bool> notifyBilling,
      Value<bool> notifyAlarms,
      Value<bool> notifyQuotes,
    });
typedef $$SettingsTableTableUpdateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<int> id,
      Value<bool> notifyBilling,
      Value<bool> notifyAlarms,
      Value<bool> notifyQuotes,
    });

class $$SettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableFilterComposer({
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

  ColumnFilters<bool> get notifyBilling => $composableBuilder(
    column: $table.notifyBilling,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyAlarms => $composableBuilder(
    column: $table.notifyAlarms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notifyQuotes => $composableBuilder(
    column: $table.notifyQuotes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableOrderingComposer({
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

  ColumnOrderings<bool> get notifyBilling => $composableBuilder(
    column: $table.notifyBilling,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyAlarms => $composableBuilder(
    column: $table.notifyAlarms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notifyQuotes => $composableBuilder(
    column: $table.notifyQuotes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get notifyBilling => $composableBuilder(
    column: $table.notifyBilling,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyAlarms => $composableBuilder(
    column: $table.notifyAlarms,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notifyQuotes => $composableBuilder(
    column: $table.notifyQuotes,
    builder: (column) => column,
  );
}

class $$SettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTableTable,
          SettingsRecord,
          $$SettingsTableTableFilterComposer,
          $$SettingsTableTableOrderingComposer,
          $$SettingsTableTableAnnotationComposer,
          $$SettingsTableTableCreateCompanionBuilder,
          $$SettingsTableTableUpdateCompanionBuilder,
          (
            SettingsRecord,
            BaseReferences<_$AppDatabase, $SettingsTableTable, SettingsRecord>,
          ),
          SettingsRecord,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableTableManager(_$AppDatabase db, $SettingsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> notifyBilling = const Value.absent(),
                Value<bool> notifyAlarms = const Value.absent(),
                Value<bool> notifyQuotes = const Value.absent(),
              }) => SettingsTableCompanion(
                id: id,
                notifyBilling: notifyBilling,
                notifyAlarms: notifyAlarms,
                notifyQuotes: notifyQuotes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> notifyBilling = const Value.absent(),
                Value<bool> notifyAlarms = const Value.absent(),
                Value<bool> notifyQuotes = const Value.absent(),
              }) => SettingsTableCompanion.insert(
                id: id,
                notifyBilling: notifyBilling,
                notifyAlarms: notifyAlarms,
                notifyQuotes: notifyQuotes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTableTable, SettingsRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SettingsTableTable,
                    SettingsRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTableTable,
      SettingsRecord,
      $$SettingsTableTableFilterComposer,
      $$SettingsTableTableOrderingComposer,
      $$SettingsTableTableAnnotationComposer,
      $$SettingsTableTableCreateCompanionBuilder,
      $$SettingsTableTableUpdateCompanionBuilder,
      (
        SettingsRecord,
        BaseReferences<_$AppDatabase, $SettingsTableTable, SettingsRecord>,
      ),
      SettingsRecord,
      PrefetchHooks Function()
    >;
typedef $$AreasOfLifeTableTableCreateCompanionBuilder =
    AreasOfLifeTableCompanion Function({
      Value<int> id,
      required String name,
      required String title,
      Value<String?> description,
      Value<String?> icon,
      Value<int?> color,
    });
typedef $$AreasOfLifeTableTableUpdateCompanionBuilder =
    AreasOfLifeTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> title,
      Value<String?> description,
      Value<String?> icon,
      Value<int?> color,
    });

class $$AreasOfLifeTableTableFilterComposer
    extends Composer<_$AppDatabase, $AreasOfLifeTableTable> {
  $$AreasOfLifeTableTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AreasOfLifeTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AreasOfLifeTableTable> {
  $$AreasOfLifeTableTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AreasOfLifeTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AreasOfLifeTableTable> {
  $$AreasOfLifeTableTableAnnotationComposer({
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

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);
}

class $$AreasOfLifeTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AreasOfLifeTableTable,
          AreaOfLifeRecord,
          $$AreasOfLifeTableTableFilterComposer,
          $$AreasOfLifeTableTableOrderingComposer,
          $$AreasOfLifeTableTableAnnotationComposer,
          $$AreasOfLifeTableTableCreateCompanionBuilder,
          $$AreasOfLifeTableTableUpdateCompanionBuilder,
          (
            AreaOfLifeRecord,
            BaseReferences<
              _$AppDatabase,
              $AreasOfLifeTableTable,
              AreaOfLifeRecord
            >,
          ),
          AreaOfLifeRecord,
          PrefetchHooks Function()
        > {
  $$AreasOfLifeTableTableTableManager(
    _$AppDatabase db,
    $AreasOfLifeTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AreasOfLifeTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AreasOfLifeTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AreasOfLifeTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int?> color = const Value.absent(),
              }) => AreasOfLifeTableCompanion(
                id: id,
                name: name,
                title: title,
                description: description,
                icon: icon,
                color: color,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String title,
                Value<String?> description = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int?> color = const Value.absent(),
              }) => AreasOfLifeTableCompanion.insert(
                id: id,
                name: name,
                title: title,
                description: description,
                icon: icon,
                color: color,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AreasOfLifeTableTable, AreaOfLifeRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AreasOfLifeTableTable,
                    AreaOfLifeRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AreasOfLifeTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AreasOfLifeTableTable,
      AreaOfLifeRecord,
      $$AreasOfLifeTableTableFilterComposer,
      $$AreasOfLifeTableTableOrderingComposer,
      $$AreasOfLifeTableTableAnnotationComposer,
      $$AreasOfLifeTableTableCreateCompanionBuilder,
      $$AreasOfLifeTableTableUpdateCompanionBuilder,
      (
        AreaOfLifeRecord,
        BaseReferences<_$AppDatabase, $AreasOfLifeTableTable, AreaOfLifeRecord>,
      ),
      AreaOfLifeRecord,
      PrefetchHooks Function()
    >;
typedef $$VoicesTableTableCreateCompanionBuilder =
    VoicesTableCompanion Function({
      Value<int> id,
      required String name,
      required String voiceId,
      Value<String?> audio,
      Value<String?> avatar,
      Value<int?> groupId,
      Value<String?> groupTitle,
      Value<String?> groupDescription,
      Value<String?> gender,
      Value<String?> accent,
      Value<String?> traits,
      Value<int?> color,
      Value<bool> isPremium,
    });
typedef $$VoicesTableTableUpdateCompanionBuilder =
    VoicesTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> voiceId,
      Value<String?> audio,
      Value<String?> avatar,
      Value<int?> groupId,
      Value<String?> groupTitle,
      Value<String?> groupDescription,
      Value<String?> gender,
      Value<String?> accent,
      Value<String?> traits,
      Value<int?> color,
      Value<bool> isPremium,
    });

class $$VoicesTableTableFilterComposer
    extends Composer<_$AppDatabase, $VoicesTableTable> {
  $$VoicesTableTableFilterComposer({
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

  ColumnFilters<String> get voiceId => $composableBuilder(
    column: $table.voiceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupTitle => $composableBuilder(
    column: $table.groupTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupDescription => $composableBuilder(
    column: $table.groupDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accent => $composableBuilder(
    column: $table.accent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPremium => $composableBuilder(
    column: $table.isPremium,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VoicesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $VoicesTableTable> {
  $$VoicesTableTableOrderingComposer({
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

  ColumnOrderings<String> get voiceId => $composableBuilder(
    column: $table.voiceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupTitle => $composableBuilder(
    column: $table.groupTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupDescription => $composableBuilder(
    column: $table.groupDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accent => $composableBuilder(
    column: $table.accent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPremium => $composableBuilder(
    column: $table.isPremium,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VoicesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoicesTableTable> {
  $$VoicesTableTableAnnotationComposer({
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

  GeneratedColumn<String> get voiceId =>
      $composableBuilder(column: $table.voiceId, builder: (column) => column);

  GeneratedColumn<String> get audio =>
      $composableBuilder(column: $table.audio, builder: (column) => column);

  GeneratedColumn<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get groupTitle => $composableBuilder(
    column: $table.groupTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get groupDescription => $composableBuilder(
    column: $table.groupDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get accent =>
      $composableBuilder(column: $table.accent, builder: (column) => column);

  GeneratedColumn<String> get traits =>
      $composableBuilder(column: $table.traits, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get isPremium =>
      $composableBuilder(column: $table.isPremium, builder: (column) => column);
}

class $$VoicesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VoicesTableTable,
          VoiceRecord,
          $$VoicesTableTableFilterComposer,
          $$VoicesTableTableOrderingComposer,
          $$VoicesTableTableAnnotationComposer,
          $$VoicesTableTableCreateCompanionBuilder,
          $$VoicesTableTableUpdateCompanionBuilder,
          (
            VoiceRecord,
            BaseReferences<_$AppDatabase, $VoicesTableTable, VoiceRecord>,
          ),
          VoiceRecord,
          PrefetchHooks Function()
        > {
  $$VoicesTableTableTableManager(_$AppDatabase db, $VoicesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoicesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoicesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoicesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> voiceId = const Value.absent(),
                Value<String?> audio = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<String?> groupTitle = const Value.absent(),
                Value<String?> groupDescription = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> accent = const Value.absent(),
                Value<String?> traits = const Value.absent(),
                Value<int?> color = const Value.absent(),
                Value<bool> isPremium = const Value.absent(),
              }) => VoicesTableCompanion(
                id: id,
                name: name,
                voiceId: voiceId,
                audio: audio,
                avatar: avatar,
                groupId: groupId,
                groupTitle: groupTitle,
                groupDescription: groupDescription,
                gender: gender,
                accent: accent,
                traits: traits,
                color: color,
                isPremium: isPremium,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String voiceId,
                Value<String?> audio = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<int?> groupId = const Value.absent(),
                Value<String?> groupTitle = const Value.absent(),
                Value<String?> groupDescription = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> accent = const Value.absent(),
                Value<String?> traits = const Value.absent(),
                Value<int?> color = const Value.absent(),
                Value<bool> isPremium = const Value.absent(),
              }) => VoicesTableCompanion.insert(
                id: id,
                name: name,
                voiceId: voiceId,
                audio: audio,
                avatar: avatar,
                groupId: groupId,
                groupTitle: groupTitle,
                groupDescription: groupDescription,
                gender: gender,
                accent: accent,
                traits: traits,
                color: color,
                isPremium: isPremium,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VoicesTableTable, VoiceRecord>(table),
                  BaseReferences<_$AppDatabase, $VoicesTableTable, VoiceRecord>(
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

typedef $$VoicesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VoicesTableTable,
      VoiceRecord,
      $$VoicesTableTableFilterComposer,
      $$VoicesTableTableOrderingComposer,
      $$VoicesTableTableAnnotationComposer,
      $$VoicesTableTableCreateCompanionBuilder,
      $$VoicesTableTableUpdateCompanionBuilder,
      (
        VoiceRecord,
        BaseReferences<_$AppDatabase, $VoicesTableTable, VoiceRecord>,
      ),
      VoiceRecord,
      PrefetchHooks Function()
    >;
typedef $$AlarmAudiosTableTableCreateCompanionBuilder =
    AlarmAudiosTableCompanion Function({
      required String kind,
      required int id,
      required String title,
      Value<String?> description,
      Value<String?> icon,
      Value<int?> color,
      Value<String?> audio,
      Value<String?> iconFile,
      Value<String?> audioFile,
      Value<bool> isDefault,
      Value<int> rowid,
    });
typedef $$AlarmAudiosTableTableUpdateCompanionBuilder =
    AlarmAudiosTableCompanion Function({
      Value<String> kind,
      Value<int> id,
      Value<String> title,
      Value<String?> description,
      Value<String?> icon,
      Value<int?> color,
      Value<String?> audio,
      Value<String?> iconFile,
      Value<String?> audioFile,
      Value<bool> isDefault,
      Value<int> rowid,
    });

class $$AlarmAudiosTableTableFilterComposer
    extends Composer<_$AppDatabase, $AlarmAudiosTableTable> {
  $$AlarmAudiosTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconFile => $composableBuilder(
    column: $table.iconFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioFile => $composableBuilder(
    column: $table.audioFile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AlarmAudiosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AlarmAudiosTableTable> {
  $$AlarmAudiosTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconFile => $composableBuilder(
    column: $table.iconFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioFile => $composableBuilder(
    column: $table.audioFile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AlarmAudiosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AlarmAudiosTableTable> {
  $$AlarmAudiosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get audio =>
      $composableBuilder(column: $table.audio, builder: (column) => column);

  GeneratedColumn<String> get iconFile =>
      $composableBuilder(column: $table.iconFile, builder: (column) => column);

  GeneratedColumn<String> get audioFile =>
      $composableBuilder(column: $table.audioFile, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);
}

class $$AlarmAudiosTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlarmAudiosTableTable,
          AlarmAudioRecord,
          $$AlarmAudiosTableTableFilterComposer,
          $$AlarmAudiosTableTableOrderingComposer,
          $$AlarmAudiosTableTableAnnotationComposer,
          $$AlarmAudiosTableTableCreateCompanionBuilder,
          $$AlarmAudiosTableTableUpdateCompanionBuilder,
          (
            AlarmAudioRecord,
            BaseReferences<
              _$AppDatabase,
              $AlarmAudiosTableTable,
              AlarmAudioRecord
            >,
          ),
          AlarmAudioRecord,
          PrefetchHooks Function()
        > {
  $$AlarmAudiosTableTableTableManager(
    _$AppDatabase db,
    $AlarmAudiosTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AlarmAudiosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AlarmAudiosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AlarmAudiosTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kind = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int?> color = const Value.absent(),
                Value<String?> audio = const Value.absent(),
                Value<String?> iconFile = const Value.absent(),
                Value<String?> audioFile = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlarmAudiosTableCompanion(
                kind: kind,
                id: id,
                title: title,
                description: description,
                icon: icon,
                color: color,
                audio: audio,
                iconFile: iconFile,
                audioFile: audioFile,
                isDefault: isDefault,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kind,
                required int id,
                required String title,
                Value<String?> description = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int?> color = const Value.absent(),
                Value<String?> audio = const Value.absent(),
                Value<String?> iconFile = const Value.absent(),
                Value<String?> audioFile = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AlarmAudiosTableCompanion.insert(
                kind: kind,
                id: id,
                title: title,
                description: description,
                icon: icon,
                color: color,
                audio: audio,
                iconFile: iconFile,
                audioFile: audioFile,
                isDefault: isDefault,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AlarmAudiosTableTable, AlarmAudioRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AlarmAudiosTableTable,
                    AlarmAudioRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AlarmAudiosTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlarmAudiosTableTable,
      AlarmAudioRecord,
      $$AlarmAudiosTableTableFilterComposer,
      $$AlarmAudiosTableTableOrderingComposer,
      $$AlarmAudiosTableTableAnnotationComposer,
      $$AlarmAudiosTableTableCreateCompanionBuilder,
      $$AlarmAudiosTableTableUpdateCompanionBuilder,
      (
        AlarmAudioRecord,
        BaseReferences<_$AppDatabase, $AlarmAudiosTableTable, AlarmAudioRecord>,
      ),
      AlarmAudioRecord,
      PrefetchHooks Function()
    >;
typedef $$GoalTopicsTableTableCreateCompanionBuilder =
    GoalTopicsTableCompanion Function({
      Value<int> id,
      required String label,
      Value<bool> gentle,
      Value<String> keywords,
      Value<int> sortOrder,
      Value<String> goalsJson,
      Value<String> whysJson,
    });
typedef $$GoalTopicsTableTableUpdateCompanionBuilder =
    GoalTopicsTableCompanion Function({
      Value<int> id,
      Value<String> label,
      Value<bool> gentle,
      Value<String> keywords,
      Value<int> sortOrder,
      Value<String> goalsJson,
      Value<String> whysJson,
    });

class $$GoalTopicsTableTableFilterComposer
    extends Composer<_$AppDatabase, $GoalTopicsTableTable> {
  $$GoalTopicsTableTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get gentle => $composableBuilder(
    column: $table.gentle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keywords => $composableBuilder(
    column: $table.keywords,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalsJson => $composableBuilder(
    column: $table.goalsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get whysJson => $composableBuilder(
    column: $table.whysJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GoalTopicsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GoalTopicsTableTable> {
  $$GoalTopicsTableTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get gentle => $composableBuilder(
    column: $table.gentle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keywords => $composableBuilder(
    column: $table.keywords,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalsJson => $composableBuilder(
    column: $table.goalsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get whysJson => $composableBuilder(
    column: $table.whysJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GoalTopicsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GoalTopicsTableTable> {
  $$GoalTopicsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<bool> get gentle =>
      $composableBuilder(column: $table.gentle, builder: (column) => column);

  GeneratedColumn<String> get keywords =>
      $composableBuilder(column: $table.keywords, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get goalsJson =>
      $composableBuilder(column: $table.goalsJson, builder: (column) => column);

  GeneratedColumn<String> get whysJson =>
      $composableBuilder(column: $table.whysJson, builder: (column) => column);
}

class $$GoalTopicsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GoalTopicsTableTable,
          GoalTopicRecord,
          $$GoalTopicsTableTableFilterComposer,
          $$GoalTopicsTableTableOrderingComposer,
          $$GoalTopicsTableTableAnnotationComposer,
          $$GoalTopicsTableTableCreateCompanionBuilder,
          $$GoalTopicsTableTableUpdateCompanionBuilder,
          (
            GoalTopicRecord,
            BaseReferences<
              _$AppDatabase,
              $GoalTopicsTableTable,
              GoalTopicRecord
            >,
          ),
          GoalTopicRecord,
          PrefetchHooks Function()
        > {
  $$GoalTopicsTableTableTableManager(
    _$AppDatabase db,
    $GoalTopicsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalTopicsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalTopicsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalTopicsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<bool> gentle = const Value.absent(),
                Value<String> keywords = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> goalsJson = const Value.absent(),
                Value<String> whysJson = const Value.absent(),
              }) => GoalTopicsTableCompanion(
                id: id,
                label: label,
                gentle: gentle,
                keywords: keywords,
                sortOrder: sortOrder,
                goalsJson: goalsJson,
                whysJson: whysJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String label,
                Value<bool> gentle = const Value.absent(),
                Value<String> keywords = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> goalsJson = const Value.absent(),
                Value<String> whysJson = const Value.absent(),
              }) => GoalTopicsTableCompanion.insert(
                id: id,
                label: label,
                gentle: gentle,
                keywords: keywords,
                sortOrder: sortOrder,
                goalsJson: goalsJson,
                whysJson: whysJson,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GoalTopicsTableTable, GoalTopicRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $GoalTopicsTableTable,
                    GoalTopicRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GoalTopicsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GoalTopicsTableTable,
      GoalTopicRecord,
      $$GoalTopicsTableTableFilterComposer,
      $$GoalTopicsTableTableOrderingComposer,
      $$GoalTopicsTableTableAnnotationComposer,
      $$GoalTopicsTableTableCreateCompanionBuilder,
      $$GoalTopicsTableTableUpdateCompanionBuilder,
      (
        GoalTopicRecord,
        BaseReferences<_$AppDatabase, $GoalTopicsTableTable, GoalTopicRecord>,
      ),
      GoalTopicRecord,
      PrefetchHooks Function()
    >;
typedef $$GeneralWhysTableTableCreateCompanionBuilder =
    GeneralWhysTableCompanion Function({
      Value<int> id,
      required String content,
      Value<int> sortOrder,
    });
typedef $$GeneralWhysTableTableUpdateCompanionBuilder =
    GeneralWhysTableCompanion Function({
      Value<int> id,
      Value<String> content,
      Value<int> sortOrder,
    });

class $$GeneralWhysTableTableFilterComposer
    extends Composer<_$AppDatabase, $GeneralWhysTableTable> {
  $$GeneralWhysTableTableFilterComposer({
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

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GeneralWhysTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GeneralWhysTableTable> {
  $$GeneralWhysTableTableOrderingComposer({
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

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GeneralWhysTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GeneralWhysTableTable> {
  $$GeneralWhysTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$GeneralWhysTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GeneralWhysTableTable,
          GeneralWhyRecord,
          $$GeneralWhysTableTableFilterComposer,
          $$GeneralWhysTableTableOrderingComposer,
          $$GeneralWhysTableTableAnnotationComposer,
          $$GeneralWhysTableTableCreateCompanionBuilder,
          $$GeneralWhysTableTableUpdateCompanionBuilder,
          (
            GeneralWhyRecord,
            BaseReferences<
              _$AppDatabase,
              $GeneralWhysTableTable,
              GeneralWhyRecord
            >,
          ),
          GeneralWhyRecord,
          PrefetchHooks Function()
        > {
  $$GeneralWhysTableTableTableManager(
    _$AppDatabase db,
    $GeneralWhysTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GeneralWhysTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GeneralWhysTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GeneralWhysTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => GeneralWhysTableCompanion(
                id: id,
                content: content,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String content,
                Value<int> sortOrder = const Value.absent(),
              }) => GeneralWhysTableCompanion.insert(
                id: id,
                content: content,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GeneralWhysTableTable, GeneralWhyRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $GeneralWhysTableTable,
                    GeneralWhyRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GeneralWhysTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GeneralWhysTableTable,
      GeneralWhyRecord,
      $$GeneralWhysTableTableFilterComposer,
      $$GeneralWhysTableTableOrderingComposer,
      $$GeneralWhysTableTableAnnotationComposer,
      $$GeneralWhysTableTableCreateCompanionBuilder,
      $$GeneralWhysTableTableUpdateCompanionBuilder,
      (
        GeneralWhyRecord,
        BaseReferences<_$AppDatabase, $GeneralWhysTableTable, GeneralWhyRecord>,
      ),
      GeneralWhyRecord,
      PrefetchHooks Function()
    >;
typedef $$OnboardingTableTableCreateCompanionBuilder =
    OnboardingTableCompanion Function({
      Value<int> id,
      Value<String> answers,
      Value<bool> uploaded,
    });
typedef $$OnboardingTableTableUpdateCompanionBuilder =
    OnboardingTableCompanion Function({
      Value<int> id,
      Value<String> answers,
      Value<bool> uploaded,
    });

class $$OnboardingTableTableFilterComposer
    extends Composer<_$AppDatabase, $OnboardingTableTable> {
  $$OnboardingTableTableFilterComposer({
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

  ColumnFilters<String> get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OnboardingTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OnboardingTableTable> {
  $$OnboardingTableTableOrderingComposer({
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

  ColumnOrderings<String> get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OnboardingTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OnboardingTableTable> {
  $$OnboardingTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get answers =>
      $composableBuilder(column: $table.answers, builder: (column) => column);

  GeneratedColumn<bool> get uploaded =>
      $composableBuilder(column: $table.uploaded, builder: (column) => column);
}

class $$OnboardingTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OnboardingTableTable,
          OnboardingRecord,
          $$OnboardingTableTableFilterComposer,
          $$OnboardingTableTableOrderingComposer,
          $$OnboardingTableTableAnnotationComposer,
          $$OnboardingTableTableCreateCompanionBuilder,
          $$OnboardingTableTableUpdateCompanionBuilder,
          (
            OnboardingRecord,
            BaseReferences<
              _$AppDatabase,
              $OnboardingTableTable,
              OnboardingRecord
            >,
          ),
          OnboardingRecord,
          PrefetchHooks Function()
        > {
  $$OnboardingTableTableTableManager(
    _$AppDatabase db,
    $OnboardingTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OnboardingTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OnboardingTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OnboardingTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> answers = const Value.absent(),
                Value<bool> uploaded = const Value.absent(),
              }) => OnboardingTableCompanion(
                id: id,
                answers: answers,
                uploaded: uploaded,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> answers = const Value.absent(),
                Value<bool> uploaded = const Value.absent(),
              }) => OnboardingTableCompanion.insert(
                id: id,
                answers: answers,
                uploaded: uploaded,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OnboardingTableTable, OnboardingRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $OnboardingTableTable,
                    OnboardingRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OnboardingTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OnboardingTableTable,
      OnboardingRecord,
      $$OnboardingTableTableFilterComposer,
      $$OnboardingTableTableOrderingComposer,
      $$OnboardingTableTableAnnotationComposer,
      $$OnboardingTableTableCreateCompanionBuilder,
      $$OnboardingTableTableUpdateCompanionBuilder,
      (
        OnboardingRecord,
        BaseReferences<_$AppDatabase, $OnboardingTableTable, OnboardingRecord>,
      ),
      OnboardingRecord,
      PrefetchHooks Function()
    >;
typedef $$FeelingsTableTableCreateCompanionBuilder =
    FeelingsTableCompanion Function({
      Value<int> id,
      required String name,
      required String title,
      Value<String?> meaning,
      Value<String?> icon,
      Value<String?> iconFilled,
      Value<int?> color,
      Value<int> sortOrder,
    });
typedef $$FeelingsTableTableUpdateCompanionBuilder =
    FeelingsTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> title,
      Value<String?> meaning,
      Value<String?> icon,
      Value<String?> iconFilled,
      Value<int?> color,
      Value<int> sortOrder,
    });

class $$FeelingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FeelingsTableTable> {
  $$FeelingsTableTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconFilled => $composableBuilder(
    column: $table.iconFilled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FeelingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FeelingsTableTable> {
  $$FeelingsTableTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconFilled => $composableBuilder(
    column: $table.iconFilled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FeelingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeelingsTableTable> {
  $$FeelingsTableTableAnnotationComposer({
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

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get meaning =>
      $composableBuilder(column: $table.meaning, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get iconFilled => $composableBuilder(
    column: $table.iconFilled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$FeelingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeelingsTableTable,
          FeelingRecord,
          $$FeelingsTableTableFilterComposer,
          $$FeelingsTableTableOrderingComposer,
          $$FeelingsTableTableAnnotationComposer,
          $$FeelingsTableTableCreateCompanionBuilder,
          $$FeelingsTableTableUpdateCompanionBuilder,
          (
            FeelingRecord,
            BaseReferences<_$AppDatabase, $FeelingsTableTable, FeelingRecord>,
          ),
          FeelingRecord,
          PrefetchHooks Function()
        > {
  $$FeelingsTableTableTableManager(_$AppDatabase db, $FeelingsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeelingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeelingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeelingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> meaning = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<String?> iconFilled = const Value.absent(),
                Value<int?> color = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => FeelingsTableCompanion(
                id: id,
                name: name,
                title: title,
                meaning: meaning,
                icon: icon,
                iconFilled: iconFilled,
                color: color,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String title,
                Value<String?> meaning = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<String?> iconFilled = const Value.absent(),
                Value<int?> color = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => FeelingsTableCompanion.insert(
                id: id,
                name: name,
                title: title,
                meaning: meaning,
                icon: icon,
                iconFilled: iconFilled,
                color: color,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeelingsTableTable, FeelingRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FeelingsTableTable,
                    FeelingRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FeelingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeelingsTableTable,
      FeelingRecord,
      $$FeelingsTableTableFilterComposer,
      $$FeelingsTableTableOrderingComposer,
      $$FeelingsTableTableAnnotationComposer,
      $$FeelingsTableTableCreateCompanionBuilder,
      $$FeelingsTableTableUpdateCompanionBuilder,
      (
        FeelingRecord,
        BaseReferences<_$AppDatabase, $FeelingsTableTable, FeelingRecord>,
      ),
      FeelingRecord,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AlarmsTableTableTableManager get alarmsTable =>
      $$AlarmsTableTableTableManager(_db, _db.alarmsTable);
  $$ReasonsTableTableTableManager get reasonsTable =>
      $$ReasonsTableTableTableManager(_db, _db.reasonsTable);
  $$SettingsTableTableTableManager get settingsTable =>
      $$SettingsTableTableTableManager(_db, _db.settingsTable);
  $$AreasOfLifeTableTableTableManager get areasOfLifeTable =>
      $$AreasOfLifeTableTableTableManager(_db, _db.areasOfLifeTable);
  $$VoicesTableTableTableManager get voicesTable =>
      $$VoicesTableTableTableManager(_db, _db.voicesTable);
  $$AlarmAudiosTableTableTableManager get alarmAudiosTable =>
      $$AlarmAudiosTableTableTableManager(_db, _db.alarmAudiosTable);
  $$GoalTopicsTableTableTableManager get goalTopicsTable =>
      $$GoalTopicsTableTableTableManager(_db, _db.goalTopicsTable);
  $$GeneralWhysTableTableTableManager get generalWhysTable =>
      $$GeneralWhysTableTableTableManager(_db, _db.generalWhysTable);
  $$OnboardingTableTableTableManager get onboardingTable =>
      $$OnboardingTableTableTableManager(_db, _db.onboardingTable);
  $$FeelingsTableTableTableManager get feelingsTable =>
      $$FeelingsTableTableTableManager(_db, _db.feelingsTable);
}
