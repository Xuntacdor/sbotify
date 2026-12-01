// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ScoresTable extends Scores with TableInfo<$ScoresTable, Score> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _composerMeta = const VerificationMeta(
    'composer',
  );
  @override
  late final GeneratedColumn<String> composer = GeneratedColumn<String>(
    'composer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _formatMeta = const VerificationMeta('format');
  @override
  late final GeneratedColumn<String> format = GeneratedColumn<String>(
    'format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unknown'),
  );
  static const VerificationMeta _tempoMeta = const VerificationMeta('tempo');
  @override
  late final GeneratedColumn<double> tempo = GeneratedColumn<double>(
    'tempo',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(120),
  );
  static const VerificationMeta _totalBeatsMeta = const VerificationMeta(
    'totalBeats',
  );
  @override
  late final GeneratedColumn<double> totalBeats = GeneratedColumn<double>(
    'total_beats',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _measureCountMeta = const VerificationMeta(
    'measureCount',
  );
  @override
  late final GeneratedColumn<int> measureCount = GeneratedColumn<int>(
    'measure_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _partCountMeta = const VerificationMeta(
    'partCount',
  );
  @override
  late final GeneratedColumn<int> partCount = GeneratedColumn<int>(
    'part_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timeSignatureNumeratorMeta =
      const VerificationMeta('timeSignatureNumerator');
  @override
  late final GeneratedColumn<int> timeSignatureNumerator = GeneratedColumn<int>(
    'time_signature_numerator',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _timeSignatureDenominatorMeta =
      const VerificationMeta('timeSignatureDenominator');
  @override
  late final GeneratedColumn<int> timeSignatureDenominator =
      GeneratedColumn<int>(
        'time_signature_denominator',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(4),
      );
  static const VerificationMeta _keyFifthsMeta = const VerificationMeta(
    'keyFifths',
  );
  @override
  late final GeneratedColumn<int> keyFifths = GeneratedColumn<int>(
    'key_fifths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _keyModeMeta = const VerificationMeta(
    'keyMode',
  );
  @override
  late final GeneratedColumn<String> keyMode = GeneratedColumn<String>(
    'key_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('major'),
  );
  static const VerificationMeta _sourcePathMeta = const VerificationMeta(
    'sourcePath',
  );
  @override
  late final GeneratedColumn<String> sourcePath = GeneratedColumn<String>(
    'source_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<DateTime> importedAt = GeneratedColumn<DateTime>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastPracticedAtMeta = const VerificationMeta(
    'lastPracticedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPracticedAt =
      GeneratedColumn<DateTime>(
        'last_practiced_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _practiceCountMeta = const VerificationMeta(
    'practiceCount',
  );
  @override
  late final GeneratedColumn<int> practiceCount = GeneratedColumn<int>(
    'practice_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    composer,
    format,
    tempo,
    totalBeats,
    measureCount,
    partCount,
    timeSignatureNumerator,
    timeSignatureDenominator,
    keyFifths,
    keyMode,
    sourcePath,
    fileName,
    importedAt,
    lastPracticedAt,
    practiceCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scores';
  @override
  VerificationContext validateIntegrity(
    Insertable<Score> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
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
    if (data.containsKey('composer')) {
      context.handle(
        _composerMeta,
        composer.isAcceptableOrUnknown(data['composer']!, _composerMeta),
      );
    }
    if (data.containsKey('format')) {
      context.handle(
        _formatMeta,
        format.isAcceptableOrUnknown(data['format']!, _formatMeta),
      );
    }
    if (data.containsKey('tempo')) {
      context.handle(
        _tempoMeta,
        tempo.isAcceptableOrUnknown(data['tempo']!, _tempoMeta),
      );
    }
    if (data.containsKey('total_beats')) {
      context.handle(
        _totalBeatsMeta,
        totalBeats.isAcceptableOrUnknown(data['total_beats']!, _totalBeatsMeta),
      );
    }
    if (data.containsKey('measure_count')) {
      context.handle(
        _measureCountMeta,
        measureCount.isAcceptableOrUnknown(
          data['measure_count']!,
          _measureCountMeta,
        ),
      );
    }
    if (data.containsKey('part_count')) {
      context.handle(
        _partCountMeta,
        partCount.isAcceptableOrUnknown(data['part_count']!, _partCountMeta),
      );
    }
    if (data.containsKey('time_signature_numerator')) {
      context.handle(
        _timeSignatureNumeratorMeta,
        timeSignatureNumerator.isAcceptableOrUnknown(
          data['time_signature_numerator']!,
          _timeSignatureNumeratorMeta,
        ),
      );
    }
    if (data.containsKey('time_signature_denominator')) {
      context.handle(
        _timeSignatureDenominatorMeta,
        timeSignatureDenominator.isAcceptableOrUnknown(
          data['time_signature_denominator']!,
          _timeSignatureDenominatorMeta,
        ),
      );
    }
    if (data.containsKey('key_fifths')) {
      context.handle(
        _keyFifthsMeta,
        keyFifths.isAcceptableOrUnknown(data['key_fifths']!, _keyFifthsMeta),
      );
    }
    if (data.containsKey('key_mode')) {
      context.handle(
        _keyModeMeta,
        keyMode.isAcceptableOrUnknown(data['key_mode']!, _keyModeMeta),
      );
    }
    if (data.containsKey('source_path')) {
      context.handle(
        _sourcePathMeta,
        sourcePath.isAcceptableOrUnknown(data['source_path']!, _sourcePathMeta),
      );
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    if (data.containsKey('last_practiced_at')) {
      context.handle(
        _lastPracticedAtMeta,
        lastPracticedAt.isAcceptableOrUnknown(
          data['last_practiced_at']!,
          _lastPracticedAtMeta,
        ),
      );
    }
    if (data.containsKey('practice_count')) {
      context.handle(
        _practiceCountMeta,
        practiceCount.isAcceptableOrUnknown(
          data['practice_count']!,
          _practiceCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Score map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Score(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      composer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}composer'],
      )!,
      format: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}format'],
      )!,
      tempo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tempo'],
      )!,
      totalBeats: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_beats'],
      )!,
      measureCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}measure_count'],
      )!,
      partCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}part_count'],
      )!,
      timeSignatureNumerator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_signature_numerator'],
      )!,
      timeSignatureDenominator: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_signature_denominator'],
      )!,
      keyFifths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}key_fifths'],
      )!,
      keyMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key_mode'],
      )!,
      sourcePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_path'],
      ),
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      ),
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}imported_at'],
      )!,
      lastPracticedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_practiced_at'],
      ),
      practiceCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}practice_count'],
      )!,
    );
  }

  @override
  $ScoresTable createAlias(String alias) {
    return $ScoresTable(attachedDatabase, alias);
  }
}

class Score extends DataClass implements Insertable<Score> {
  final String id;
  final String title;
  final String composer;
  final String format;
  final double tempo;
  final double totalBeats;
  final int measureCount;
  final int partCount;
  final int timeSignatureNumerator;
  final int timeSignatureDenominator;
  final int keyFifths;
  final String keyMode;
  final String? sourcePath;
  final String? fileName;
  final DateTime importedAt;
  final DateTime? lastPracticedAt;
  final int practiceCount;
  const Score({
    required this.id,
    required this.title,
    required this.composer,
    required this.format,
    required this.tempo,
    required this.totalBeats,
    required this.measureCount,
    required this.partCount,
    required this.timeSignatureNumerator,
    required this.timeSignatureDenominator,
    required this.keyFifths,
    required this.keyMode,
    this.sourcePath,
    this.fileName,
    required this.importedAt,
    this.lastPracticedAt,
    required this.practiceCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['composer'] = Variable<String>(composer);
    map['format'] = Variable<String>(format);
    map['tempo'] = Variable<double>(tempo);
    map['total_beats'] = Variable<double>(totalBeats);
    map['measure_count'] = Variable<int>(measureCount);
    map['part_count'] = Variable<int>(partCount);
    map['time_signature_numerator'] = Variable<int>(timeSignatureNumerator);
    map['time_signature_denominator'] = Variable<int>(timeSignatureDenominator);
    map['key_fifths'] = Variable<int>(keyFifths);
    map['key_mode'] = Variable<String>(keyMode);
    if (!nullToAbsent || sourcePath != null) {
      map['source_path'] = Variable<String>(sourcePath);
    }
    if (!nullToAbsent || fileName != null) {
      map['file_name'] = Variable<String>(fileName);
    }
    map['imported_at'] = Variable<DateTime>(importedAt);
    if (!nullToAbsent || lastPracticedAt != null) {
      map['last_practiced_at'] = Variable<DateTime>(lastPracticedAt);
    }
    map['practice_count'] = Variable<int>(practiceCount);
    return map;
  }

  ScoresCompanion toCompanion(bool nullToAbsent) {
    return ScoresCompanion(
      id: Value(id),
      title: Value(title),
      composer: Value(composer),
      format: Value(format),
      tempo: Value(tempo),
      totalBeats: Value(totalBeats),
      measureCount: Value(measureCount),
      partCount: Value(partCount),
      timeSignatureNumerator: Value(timeSignatureNumerator),
      timeSignatureDenominator: Value(timeSignatureDenominator),
      keyFifths: Value(keyFifths),
      keyMode: Value(keyMode),
      sourcePath: sourcePath == null && nullToAbsent
          ? const Value.absent()
          : Value(sourcePath),
      fileName: fileName == null && nullToAbsent
          ? const Value.absent()
          : Value(fileName),
      importedAt: Value(importedAt),
      lastPracticedAt: lastPracticedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPracticedAt),
      practiceCount: Value(practiceCount),
    );
  }

  factory Score.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Score(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      composer: serializer.fromJson<String>(json['composer']),
      format: serializer.fromJson<String>(json['format']),
      tempo: serializer.fromJson<double>(json['tempo']),
      totalBeats: serializer.fromJson<double>(json['totalBeats']),
      measureCount: serializer.fromJson<int>(json['measureCount']),
      partCount: serializer.fromJson<int>(json['partCount']),
      timeSignatureNumerator: serializer.fromJson<int>(
        json['timeSignatureNumerator'],
      ),
      timeSignatureDenominator: serializer.fromJson<int>(
        json['timeSignatureDenominator'],
      ),
      keyFifths: serializer.fromJson<int>(json['keyFifths']),
      keyMode: serializer.fromJson<String>(json['keyMode']),
      sourcePath: serializer.fromJson<String?>(json['sourcePath']),
      fileName: serializer.fromJson<String?>(json['fileName']),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
      lastPracticedAt: serializer.fromJson<DateTime?>(json['lastPracticedAt']),
      practiceCount: serializer.fromJson<int>(json['practiceCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'composer': serializer.toJson<String>(composer),
      'format': serializer.toJson<String>(format),
      'tempo': serializer.toJson<double>(tempo),
      'totalBeats': serializer.toJson<double>(totalBeats),
      'measureCount': serializer.toJson<int>(measureCount),
      'partCount': serializer.toJson<int>(partCount),
      'timeSignatureNumerator': serializer.toJson<int>(timeSignatureNumerator),
      'timeSignatureDenominator': serializer.toJson<int>(
        timeSignatureDenominator,
      ),
      'keyFifths': serializer.toJson<int>(keyFifths),
      'keyMode': serializer.toJson<String>(keyMode),
      'sourcePath': serializer.toJson<String?>(sourcePath),
      'fileName': serializer.toJson<String?>(fileName),
      'importedAt': serializer.toJson<DateTime>(importedAt),
      'lastPracticedAt': serializer.toJson<DateTime?>(lastPracticedAt),
      'practiceCount': serializer.toJson<int>(practiceCount),
    };
  }

  Score copyWith({
    String? id,
    String? title,
    String? composer,
    String? format,
    double? tempo,
    double? totalBeats,
    int? measureCount,
    int? partCount,
    int? timeSignatureNumerator,
    int? timeSignatureDenominator,
    int? keyFifths,
    String? keyMode,
    Value<String?> sourcePath = const Value.absent(),
    Value<String?> fileName = const Value.absent(),
    DateTime? importedAt,
    Value<DateTime?> lastPracticedAt = const Value.absent(),
    int? practiceCount,
  }) => Score(
    id: id ?? this.id,
    title: title ?? this.title,
    composer: composer ?? this.composer,
    format: format ?? this.format,
    tempo: tempo ?? this.tempo,
    totalBeats: totalBeats ?? this.totalBeats,
    measureCount: measureCount ?? this.measureCount,
    partCount: partCount ?? this.partCount,
    timeSignatureNumerator:
        timeSignatureNumerator ?? this.timeSignatureNumerator,
    timeSignatureDenominator:
        timeSignatureDenominator ?? this.timeSignatureDenominator,
    keyFifths: keyFifths ?? this.keyFifths,
    keyMode: keyMode ?? this.keyMode,
    sourcePath: sourcePath.present ? sourcePath.value : this.sourcePath,
    fileName: fileName.present ? fileName.value : this.fileName,
    importedAt: importedAt ?? this.importedAt,
    lastPracticedAt: lastPracticedAt.present
        ? lastPracticedAt.value
        : this.lastPracticedAt,
    practiceCount: practiceCount ?? this.practiceCount,
  );
  Score copyWithCompanion(ScoresCompanion data) {
    return Score(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      composer: data.composer.present ? data.composer.value : this.composer,
      format: data.format.present ? data.format.value : this.format,
      tempo: data.tempo.present ? data.tempo.value : this.tempo,
      totalBeats: data.totalBeats.present
          ? data.totalBeats.value
          : this.totalBeats,
      measureCount: data.measureCount.present
          ? data.measureCount.value
          : this.measureCount,
      partCount: data.partCount.present ? data.partCount.value : this.partCount,
      timeSignatureNumerator: data.timeSignatureNumerator.present
          ? data.timeSignatureNumerator.value
          : this.timeSignatureNumerator,
      timeSignatureDenominator: data.timeSignatureDenominator.present
          ? data.timeSignatureDenominator.value
          : this.timeSignatureDenominator,
      keyFifths: data.keyFifths.present ? data.keyFifths.value : this.keyFifths,
      keyMode: data.keyMode.present ? data.keyMode.value : this.keyMode,
      sourcePath: data.sourcePath.present
          ? data.sourcePath.value
          : this.sourcePath,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
      lastPracticedAt: data.lastPracticedAt.present
          ? data.lastPracticedAt.value
          : this.lastPracticedAt,
      practiceCount: data.practiceCount.present
          ? data.practiceCount.value
          : this.practiceCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Score(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('composer: $composer, ')
          ..write('format: $format, ')
          ..write('tempo: $tempo, ')
          ..write('totalBeats: $totalBeats, ')
          ..write('measureCount: $measureCount, ')
          ..write('partCount: $partCount, ')
          ..write('timeSignatureNumerator: $timeSignatureNumerator, ')
          ..write('timeSignatureDenominator: $timeSignatureDenominator, ')
          ..write('keyFifths: $keyFifths, ')
          ..write('keyMode: $keyMode, ')
          ..write('sourcePath: $sourcePath, ')
          ..write('fileName: $fileName, ')
          ..write('importedAt: $importedAt, ')
          ..write('lastPracticedAt: $lastPracticedAt, ')
          ..write('practiceCount: $practiceCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    composer,
    format,
    tempo,
    totalBeats,
    measureCount,
    partCount,
    timeSignatureNumerator,
    timeSignatureDenominator,
    keyFifths,
    keyMode,
    sourcePath,
    fileName,
    importedAt,
    lastPracticedAt,
    practiceCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Score &&
          other.id == this.id &&
          other.title == this.title &&
          other.composer == this.composer &&
          other.format == this.format &&
          other.tempo == this.tempo &&
          other.totalBeats == this.totalBeats &&
          other.measureCount == this.measureCount &&
          other.partCount == this.partCount &&
          other.timeSignatureNumerator == this.timeSignatureNumerator &&
          other.timeSignatureDenominator == this.timeSignatureDenominator &&
          other.keyFifths == this.keyFifths &&
          other.keyMode == this.keyMode &&
          other.sourcePath == this.sourcePath &&
          other.fileName == this.fileName &&
          other.importedAt == this.importedAt &&
          other.lastPracticedAt == this.lastPracticedAt &&
          other.practiceCount == this.practiceCount);
}

class ScoresCompanion extends UpdateCompanion<Score> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> composer;
  final Value<String> format;
  final Value<double> tempo;
  final Value<double> totalBeats;
  final Value<int> measureCount;
  final Value<int> partCount;
  final Value<int> timeSignatureNumerator;
  final Value<int> timeSignatureDenominator;
  final Value<int> keyFifths;
  final Value<String> keyMode;
  final Value<String?> sourcePath;
  final Value<String?> fileName;
  final Value<DateTime> importedAt;
  final Value<DateTime?> lastPracticedAt;
  final Value<int> practiceCount;
  final Value<int> rowid;
  const ScoresCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.composer = const Value.absent(),
    this.format = const Value.absent(),
    this.tempo = const Value.absent(),
    this.totalBeats = const Value.absent(),
    this.measureCount = const Value.absent(),
    this.partCount = const Value.absent(),
    this.timeSignatureNumerator = const Value.absent(),
    this.timeSignatureDenominator = const Value.absent(),
    this.keyFifths = const Value.absent(),
    this.keyMode = const Value.absent(),
    this.sourcePath = const Value.absent(),
    this.fileName = const Value.absent(),
    this.importedAt = const Value.absent(),
    this.lastPracticedAt = const Value.absent(),
    this.practiceCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScoresCompanion.insert({
    required String id,
    required String title,
    this.composer = const Value.absent(),
    this.format = const Value.absent(),
    this.tempo = const Value.absent(),
    this.totalBeats = const Value.absent(),
    this.measureCount = const Value.absent(),
    this.partCount = const Value.absent(),
    this.timeSignatureNumerator = const Value.absent(),
    this.timeSignatureDenominator = const Value.absent(),
    this.keyFifths = const Value.absent(),
    this.keyMode = const Value.absent(),
    this.sourcePath = const Value.absent(),
    this.fileName = const Value.absent(),
    required DateTime importedAt,
    this.lastPracticedAt = const Value.absent(),
    this.practiceCount = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       importedAt = Value(importedAt);
  static Insertable<Score> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? composer,
    Expression<String>? format,
    Expression<double>? tempo,
    Expression<double>? totalBeats,
    Expression<int>? measureCount,
    Expression<int>? partCount,
    Expression<int>? timeSignatureNumerator,
    Expression<int>? timeSignatureDenominator,
    Expression<int>? keyFifths,
    Expression<String>? keyMode,
    Expression<String>? sourcePath,
    Expression<String>? fileName,
    Expression<DateTime>? importedAt,
    Expression<DateTime>? lastPracticedAt,
    Expression<int>? practiceCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (composer != null) 'composer': composer,
      if (format != null) 'format': format,
      if (tempo != null) 'tempo': tempo,
      if (totalBeats != null) 'total_beats': totalBeats,
      if (measureCount != null) 'measure_count': measureCount,
      if (partCount != null) 'part_count': partCount,
      if (timeSignatureNumerator != null)
        'time_signature_numerator': timeSignatureNumerator,
      if (timeSignatureDenominator != null)
        'time_signature_denominator': timeSignatureDenominator,
      if (keyFifths != null) 'key_fifths': keyFifths,
      if (keyMode != null) 'key_mode': keyMode,
      if (sourcePath != null) 'source_path': sourcePath,
      if (fileName != null) 'file_name': fileName,
      if (importedAt != null) 'imported_at': importedAt,
      if (lastPracticedAt != null) 'last_practiced_at': lastPracticedAt,
      if (practiceCount != null) 'practice_count': practiceCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScoresCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? composer,
    Value<String>? format,
    Value<double>? tempo,
    Value<double>? totalBeats,
    Value<int>? measureCount,
    Value<int>? partCount,
    Value<int>? timeSignatureNumerator,
    Value<int>? timeSignatureDenominator,
    Value<int>? keyFifths,
    Value<String>? keyMode,
    Value<String?>? sourcePath,
    Value<String?>? fileName,
    Value<DateTime>? importedAt,
    Value<DateTime?>? lastPracticedAt,
    Value<int>? practiceCount,
    Value<int>? rowid,
  }) {
    return ScoresCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      composer: composer ?? this.composer,
      format: format ?? this.format,
      tempo: tempo ?? this.tempo,
      totalBeats: totalBeats ?? this.totalBeats,
      measureCount: measureCount ?? this.measureCount,
      partCount: partCount ?? this.partCount,
      timeSignatureNumerator:
          timeSignatureNumerator ?? this.timeSignatureNumerator,
      timeSignatureDenominator:
          timeSignatureDenominator ?? this.timeSignatureDenominator,
      keyFifths: keyFifths ?? this.keyFifths,
      keyMode: keyMode ?? this.keyMode,
      sourcePath: sourcePath ?? this.sourcePath,
      fileName: fileName ?? this.fileName,
      importedAt: importedAt ?? this.importedAt,
      lastPracticedAt: lastPracticedAt ?? this.lastPracticedAt,
      practiceCount: practiceCount ?? this.practiceCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (composer.present) {
      map['composer'] = Variable<String>(composer.value);
    }
    if (format.present) {
      map['format'] = Variable<String>(format.value);
    }
    if (tempo.present) {
      map['tempo'] = Variable<double>(tempo.value);
    }
    if (totalBeats.present) {
      map['total_beats'] = Variable<double>(totalBeats.value);
    }
    if (measureCount.present) {
      map['measure_count'] = Variable<int>(measureCount.value);
    }
    if (partCount.present) {
      map['part_count'] = Variable<int>(partCount.value);
    }
    if (timeSignatureNumerator.present) {
      map['time_signature_numerator'] = Variable<int>(
        timeSignatureNumerator.value,
      );
    }
    if (timeSignatureDenominator.present) {
      map['time_signature_denominator'] = Variable<int>(
        timeSignatureDenominator.value,
      );
    }
    if (keyFifths.present) {
      map['key_fifths'] = Variable<int>(keyFifths.value);
    }
    if (keyMode.present) {
      map['key_mode'] = Variable<String>(keyMode.value);
    }
    if (sourcePath.present) {
      map['source_path'] = Variable<String>(sourcePath.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<DateTime>(importedAt.value);
    }
    if (lastPracticedAt.present) {
      map['last_practiced_at'] = Variable<DateTime>(lastPracticedAt.value);
    }
    if (practiceCount.present) {
      map['practice_count'] = Variable<int>(practiceCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScoresCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('composer: $composer, ')
          ..write('format: $format, ')
          ..write('tempo: $tempo, ')
          ..write('totalBeats: $totalBeats, ')
          ..write('measureCount: $measureCount, ')
          ..write('partCount: $partCount, ')
          ..write('timeSignatureNumerator: $timeSignatureNumerator, ')
          ..write('timeSignatureDenominator: $timeSignatureDenominator, ')
          ..write('keyFifths: $keyFifths, ')
          ..write('keyMode: $keyMode, ')
          ..write('sourcePath: $sourcePath, ')
          ..write('fileName: $fileName, ')
          ..write('importedAt: $importedAt, ')
          ..write('lastPracticedAt: $lastPracticedAt, ')
          ..write('practiceCount: $practiceCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScorePartsTable extends ScoreParts
    with TableInfo<$ScorePartsTable, ScorePart> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScorePartsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scoreIdMeta = const VerificationMeta(
    'scoreId',
  );
  @override
  late final GeneratedColumn<String> scoreId = GeneratedColumn<String>(
    'score_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES scores (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _partIndexMeta = const VerificationMeta(
    'partIndex',
  );
  @override
  late final GeneratedColumn<int> partIndex = GeneratedColumn<int>(
    'part_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partIdMeta = const VerificationMeta('partId');
  @override
  late final GeneratedColumn<String> partId = GeneratedColumn<String>(
    'part_id',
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
  static const VerificationMeta _instrumentMeta = const VerificationMeta(
    'instrument',
  );
  @override
  late final GeneratedColumn<String> instrument = GeneratedColumn<String>(
    'instrument',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _midiProgramMeta = const VerificationMeta(
    'midiProgram',
  );
  @override
  late final GeneratedColumn<int> midiProgram = GeneratedColumn<int>(
    'midi_program',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transpositionSemitonesMeta =
      const VerificationMeta('transpositionSemitones');
  @override
  late final GeneratedColumn<int> transpositionSemitones = GeneratedColumn<int>(
    'transposition_semitones',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    scoreId,
    partIndex,
    partId,
    name,
    instrument,
    midiProgram,
    transpositionSemitones,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'score_parts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScorePart> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('score_id')) {
      context.handle(
        _scoreIdMeta,
        scoreId.isAcceptableOrUnknown(data['score_id']!, _scoreIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreIdMeta);
    }
    if (data.containsKey('part_index')) {
      context.handle(
        _partIndexMeta,
        partIndex.isAcceptableOrUnknown(data['part_index']!, _partIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_partIndexMeta);
    }
    if (data.containsKey('part_id')) {
      context.handle(
        _partIdMeta,
        partId.isAcceptableOrUnknown(data['part_id']!, _partIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('instrument')) {
      context.handle(
        _instrumentMeta,
        instrument.isAcceptableOrUnknown(data['instrument']!, _instrumentMeta),
      );
    }
    if (data.containsKey('midi_program')) {
      context.handle(
        _midiProgramMeta,
        midiProgram.isAcceptableOrUnknown(
          data['midi_program']!,
          _midiProgramMeta,
        ),
      );
    }
    if (data.containsKey('transposition_semitones')) {
      context.handle(
        _transpositionSemitonesMeta,
        transpositionSemitones.isAcceptableOrUnknown(
          data['transposition_semitones']!,
          _transpositionSemitonesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scoreId, partIndex};
  @override
  ScorePart map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScorePart(
      scoreId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}score_id'],
      )!,
      partIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}part_index'],
      )!,
      partId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      instrument: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument'],
      )!,
      midiProgram: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}midi_program'],
      ),
      transpositionSemitones: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transposition_semitones'],
      )!,
    );
  }

  @override
  $ScorePartsTable createAlias(String alias) {
    return $ScorePartsTable(attachedDatabase, alias);
  }
}

class ScorePart extends DataClass implements Insertable<ScorePart> {
  final String scoreId;
  final int partIndex;
  final String partId;
  final String name;
  final String instrument;
  final int? midiProgram;
  final int transpositionSemitones;
  const ScorePart({
    required this.scoreId,
    required this.partIndex,
    required this.partId,
    required this.name,
    required this.instrument,
    this.midiProgram,
    required this.transpositionSemitones,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['score_id'] = Variable<String>(scoreId);
    map['part_index'] = Variable<int>(partIndex);
    map['part_id'] = Variable<String>(partId);
    map['name'] = Variable<String>(name);
    map['instrument'] = Variable<String>(instrument);
    if (!nullToAbsent || midiProgram != null) {
      map['midi_program'] = Variable<int>(midiProgram);
    }
    map['transposition_semitones'] = Variable<int>(transpositionSemitones);
    return map;
  }

  ScorePartsCompanion toCompanion(bool nullToAbsent) {
    return ScorePartsCompanion(
      scoreId: Value(scoreId),
      partIndex: Value(partIndex),
      partId: Value(partId),
      name: Value(name),
      instrument: Value(instrument),
      midiProgram: midiProgram == null && nullToAbsent
          ? const Value.absent()
          : Value(midiProgram),
      transpositionSemitones: Value(transpositionSemitones),
    );
  }

  factory ScorePart.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScorePart(
      scoreId: serializer.fromJson<String>(json['scoreId']),
      partIndex: serializer.fromJson<int>(json['partIndex']),
      partId: serializer.fromJson<String>(json['partId']),
      name: serializer.fromJson<String>(json['name']),
      instrument: serializer.fromJson<String>(json['instrument']),
      midiProgram: serializer.fromJson<int?>(json['midiProgram']),
      transpositionSemitones: serializer.fromJson<int>(
        json['transpositionSemitones'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scoreId': serializer.toJson<String>(scoreId),
      'partIndex': serializer.toJson<int>(partIndex),
      'partId': serializer.toJson<String>(partId),
      'name': serializer.toJson<String>(name),
      'instrument': serializer.toJson<String>(instrument),
      'midiProgram': serializer.toJson<int?>(midiProgram),
      'transpositionSemitones': serializer.toJson<int>(transpositionSemitones),
    };
  }

  ScorePart copyWith({
    String? scoreId,
    int? partIndex,
    String? partId,
    String? name,
    String? instrument,
    Value<int?> midiProgram = const Value.absent(),
    int? transpositionSemitones,
  }) => ScorePart(
    scoreId: scoreId ?? this.scoreId,
    partIndex: partIndex ?? this.partIndex,
    partId: partId ?? this.partId,
    name: name ?? this.name,
    instrument: instrument ?? this.instrument,
    midiProgram: midiProgram.present ? midiProgram.value : this.midiProgram,
    transpositionSemitones:
        transpositionSemitones ?? this.transpositionSemitones,
  );
  ScorePart copyWithCompanion(ScorePartsCompanion data) {
    return ScorePart(
      scoreId: data.scoreId.present ? data.scoreId.value : this.scoreId,
      partIndex: data.partIndex.present ? data.partIndex.value : this.partIndex,
      partId: data.partId.present ? data.partId.value : this.partId,
      name: data.name.present ? data.name.value : this.name,
      instrument: data.instrument.present
          ? data.instrument.value
          : this.instrument,
      midiProgram: data.midiProgram.present
          ? data.midiProgram.value
          : this.midiProgram,
      transpositionSemitones: data.transpositionSemitones.present
          ? data.transpositionSemitones.value
          : this.transpositionSemitones,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScorePart(')
          ..write('scoreId: $scoreId, ')
          ..write('partIndex: $partIndex, ')
          ..write('partId: $partId, ')
          ..write('name: $name, ')
          ..write('instrument: $instrument, ')
          ..write('midiProgram: $midiProgram, ')
          ..write('transpositionSemitones: $transpositionSemitones')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    scoreId,
    partIndex,
    partId,
    name,
    instrument,
    midiProgram,
    transpositionSemitones,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScorePart &&
          other.scoreId == this.scoreId &&
          other.partIndex == this.partIndex &&
          other.partId == this.partId &&
          other.name == this.name &&
          other.instrument == this.instrument &&
          other.midiProgram == this.midiProgram &&
          other.transpositionSemitones == this.transpositionSemitones);
}

class ScorePartsCompanion extends UpdateCompanion<ScorePart> {
  final Value<String> scoreId;
  final Value<int> partIndex;
  final Value<String> partId;
  final Value<String> name;
  final Value<String> instrument;
  final Value<int?> midiProgram;
  final Value<int> transpositionSemitones;
  final Value<int> rowid;
  const ScorePartsCompanion({
    this.scoreId = const Value.absent(),
    this.partIndex = const Value.absent(),
    this.partId = const Value.absent(),
    this.name = const Value.absent(),
    this.instrument = const Value.absent(),
    this.midiProgram = const Value.absent(),
    this.transpositionSemitones = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScorePartsCompanion.insert({
    required String scoreId,
    required int partIndex,
    required String partId,
    required String name,
    this.instrument = const Value.absent(),
    this.midiProgram = const Value.absent(),
    this.transpositionSemitones = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : scoreId = Value(scoreId),
       partIndex = Value(partIndex),
       partId = Value(partId),
       name = Value(name);
  static Insertable<ScorePart> custom({
    Expression<String>? scoreId,
    Expression<int>? partIndex,
    Expression<String>? partId,
    Expression<String>? name,
    Expression<String>? instrument,
    Expression<int>? midiProgram,
    Expression<int>? transpositionSemitones,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (scoreId != null) 'score_id': scoreId,
      if (partIndex != null) 'part_index': partIndex,
      if (partId != null) 'part_id': partId,
      if (name != null) 'name': name,
      if (instrument != null) 'instrument': instrument,
      if (midiProgram != null) 'midi_program': midiProgram,
      if (transpositionSemitones != null)
        'transposition_semitones': transpositionSemitones,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScorePartsCompanion copyWith({
    Value<String>? scoreId,
    Value<int>? partIndex,
    Value<String>? partId,
    Value<String>? name,
    Value<String>? instrument,
    Value<int?>? midiProgram,
    Value<int>? transpositionSemitones,
    Value<int>? rowid,
  }) {
    return ScorePartsCompanion(
      scoreId: scoreId ?? this.scoreId,
      partIndex: partIndex ?? this.partIndex,
      partId: partId ?? this.partId,
      name: name ?? this.name,
      instrument: instrument ?? this.instrument,
      midiProgram: midiProgram ?? this.midiProgram,
      transpositionSemitones:
          transpositionSemitones ?? this.transpositionSemitones,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scoreId.present) {
      map['score_id'] = Variable<String>(scoreId.value);
    }
    if (partIndex.present) {
      map['part_index'] = Variable<int>(partIndex.value);
    }
    if (partId.present) {
      map['part_id'] = Variable<String>(partId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (instrument.present) {
      map['instrument'] = Variable<String>(instrument.value);
    }
    if (midiProgram.present) {
      map['midi_program'] = Variable<int>(midiProgram.value);
    }
    if (transpositionSemitones.present) {
      map['transposition_semitones'] = Variable<int>(
        transpositionSemitones.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScorePartsCompanion(')
          ..write('scoreId: $scoreId, ')
          ..write('partIndex: $partIndex, ')
          ..write('partId: $partId, ')
          ..write('name: $name, ')
          ..write('instrument: $instrument, ')
          ..write('midiProgram: $midiProgram, ')
          ..write('transpositionSemitones: $transpositionSemitones, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScoreMeasuresTable extends ScoreMeasures
    with TableInfo<$ScoreMeasuresTable, ScoreMeasure> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScoreMeasuresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scoreIdMeta = const VerificationMeta(
    'scoreId',
  );
  @override
  late final GeneratedColumn<String> scoreId = GeneratedColumn<String>(
    'score_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES scores (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _partIndexMeta = const VerificationMeta(
    'partIndex',
  );
  @override
  late final GeneratedColumn<int> partIndex = GeneratedColumn<int>(
    'part_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measureIndexMeta = const VerificationMeta(
    'measureIndex',
  );
  @override
  late final GeneratedColumn<int> measureIndex = GeneratedColumn<int>(
    'measure_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<int> number = GeneratedColumn<int>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startBeatMeta = const VerificationMeta(
    'startBeat',
  );
  @override
  late final GeneratedColumn<double> startBeat = GeneratedColumn<double>(
    'start_beat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationBeatsMeta = const VerificationMeta(
    'durationBeats',
  );
  @override
  late final GeneratedColumn<double> durationBeats = GeneratedColumn<double>(
    'duration_beats',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _implicitMeta = const VerificationMeta(
    'implicit',
  );
  @override
  late final GeneratedColumn<bool> implicit = GeneratedColumn<bool>(
    'implicit',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("implicit" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    scoreId,
    partIndex,
    measureIndex,
    number,
    startBeat,
    durationBeats,
    implicit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'score_measures';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScoreMeasure> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('score_id')) {
      context.handle(
        _scoreIdMeta,
        scoreId.isAcceptableOrUnknown(data['score_id']!, _scoreIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreIdMeta);
    }
    if (data.containsKey('part_index')) {
      context.handle(
        _partIndexMeta,
        partIndex.isAcceptableOrUnknown(data['part_index']!, _partIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_partIndexMeta);
    }
    if (data.containsKey('measure_index')) {
      context.handle(
        _measureIndexMeta,
        measureIndex.isAcceptableOrUnknown(
          data['measure_index']!,
          _measureIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measureIndexMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('start_beat')) {
      context.handle(
        _startBeatMeta,
        startBeat.isAcceptableOrUnknown(data['start_beat']!, _startBeatMeta),
      );
    } else if (isInserting) {
      context.missing(_startBeatMeta);
    }
    if (data.containsKey('duration_beats')) {
      context.handle(
        _durationBeatsMeta,
        durationBeats.isAcceptableOrUnknown(
          data['duration_beats']!,
          _durationBeatsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationBeatsMeta);
    }
    if (data.containsKey('implicit')) {
      context.handle(
        _implicitMeta,
        implicit.isAcceptableOrUnknown(data['implicit']!, _implicitMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scoreId, partIndex, measureIndex};
  @override
  ScoreMeasure map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScoreMeasure(
      scoreId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}score_id'],
      )!,
      partIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}part_index'],
      )!,
      measureIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}measure_index'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number'],
      )!,
      startBeat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_beat'],
      )!,
      durationBeats: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}duration_beats'],
      )!,
      implicit: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}implicit'],
      )!,
    );
  }

  @override
  $ScoreMeasuresTable createAlias(String alias) {
    return $ScoreMeasuresTable(attachedDatabase, alias);
  }
}

class ScoreMeasure extends DataClass implements Insertable<ScoreMeasure> {
  final String scoreId;
  final int partIndex;
  final int measureIndex;
  final int number;
  final double startBeat;
  final double durationBeats;
  final bool implicit;
  const ScoreMeasure({
    required this.scoreId,
    required this.partIndex,
    required this.measureIndex,
    required this.number,
    required this.startBeat,
    required this.durationBeats,
    required this.implicit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['score_id'] = Variable<String>(scoreId);
    map['part_index'] = Variable<int>(partIndex);
    map['measure_index'] = Variable<int>(measureIndex);
    map['number'] = Variable<int>(number);
    map['start_beat'] = Variable<double>(startBeat);
    map['duration_beats'] = Variable<double>(durationBeats);
    map['implicit'] = Variable<bool>(implicit);
    return map;
  }

  ScoreMeasuresCompanion toCompanion(bool nullToAbsent) {
    return ScoreMeasuresCompanion(
      scoreId: Value(scoreId),
      partIndex: Value(partIndex),
      measureIndex: Value(measureIndex),
      number: Value(number),
      startBeat: Value(startBeat),
      durationBeats: Value(durationBeats),
      implicit: Value(implicit),
    );
  }

  factory ScoreMeasure.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScoreMeasure(
      scoreId: serializer.fromJson<String>(json['scoreId']),
      partIndex: serializer.fromJson<int>(json['partIndex']),
      measureIndex: serializer.fromJson<int>(json['measureIndex']),
      number: serializer.fromJson<int>(json['number']),
      startBeat: serializer.fromJson<double>(json['startBeat']),
      durationBeats: serializer.fromJson<double>(json['durationBeats']),
      implicit: serializer.fromJson<bool>(json['implicit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scoreId': serializer.toJson<String>(scoreId),
      'partIndex': serializer.toJson<int>(partIndex),
      'measureIndex': serializer.toJson<int>(measureIndex),
      'number': serializer.toJson<int>(number),
      'startBeat': serializer.toJson<double>(startBeat),
      'durationBeats': serializer.toJson<double>(durationBeats),
      'implicit': serializer.toJson<bool>(implicit),
    };
  }

  ScoreMeasure copyWith({
    String? scoreId,
    int? partIndex,
    int? measureIndex,
    int? number,
    double? startBeat,
    double? durationBeats,
    bool? implicit,
  }) => ScoreMeasure(
    scoreId: scoreId ?? this.scoreId,
    partIndex: partIndex ?? this.partIndex,
    measureIndex: measureIndex ?? this.measureIndex,
    number: number ?? this.number,
    startBeat: startBeat ?? this.startBeat,
    durationBeats: durationBeats ?? this.durationBeats,
    implicit: implicit ?? this.implicit,
  );
  ScoreMeasure copyWithCompanion(ScoreMeasuresCompanion data) {
    return ScoreMeasure(
      scoreId: data.scoreId.present ? data.scoreId.value : this.scoreId,
      partIndex: data.partIndex.present ? data.partIndex.value : this.partIndex,
      measureIndex: data.measureIndex.present
          ? data.measureIndex.value
          : this.measureIndex,
      number: data.number.present ? data.number.value : this.number,
      startBeat: data.startBeat.present ? data.startBeat.value : this.startBeat,
      durationBeats: data.durationBeats.present
          ? data.durationBeats.value
          : this.durationBeats,
      implicit: data.implicit.present ? data.implicit.value : this.implicit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScoreMeasure(')
          ..write('scoreId: $scoreId, ')
          ..write('partIndex: $partIndex, ')
          ..write('measureIndex: $measureIndex, ')
          ..write('number: $number, ')
          ..write('startBeat: $startBeat, ')
          ..write('durationBeats: $durationBeats, ')
          ..write('implicit: $implicit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    scoreId,
    partIndex,
    measureIndex,
    number,
    startBeat,
    durationBeats,
    implicit,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScoreMeasure &&
          other.scoreId == this.scoreId &&
          other.partIndex == this.partIndex &&
          other.measureIndex == this.measureIndex &&
          other.number == this.number &&
          other.startBeat == this.startBeat &&
          other.durationBeats == this.durationBeats &&
          other.implicit == this.implicit);
}

class ScoreMeasuresCompanion extends UpdateCompanion<ScoreMeasure> {
  final Value<String> scoreId;
  final Value<int> partIndex;
  final Value<int> measureIndex;
  final Value<int> number;
  final Value<double> startBeat;
  final Value<double> durationBeats;
  final Value<bool> implicit;
  final Value<int> rowid;
  const ScoreMeasuresCompanion({
    this.scoreId = const Value.absent(),
    this.partIndex = const Value.absent(),
    this.measureIndex = const Value.absent(),
    this.number = const Value.absent(),
    this.startBeat = const Value.absent(),
    this.durationBeats = const Value.absent(),
    this.implicit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScoreMeasuresCompanion.insert({
    required String scoreId,
    required int partIndex,
    required int measureIndex,
    required int number,
    required double startBeat,
    required double durationBeats,
    this.implicit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : scoreId = Value(scoreId),
       partIndex = Value(partIndex),
       measureIndex = Value(measureIndex),
       number = Value(number),
       startBeat = Value(startBeat),
       durationBeats = Value(durationBeats);
  static Insertable<ScoreMeasure> custom({
    Expression<String>? scoreId,
    Expression<int>? partIndex,
    Expression<int>? measureIndex,
    Expression<int>? number,
    Expression<double>? startBeat,
    Expression<double>? durationBeats,
    Expression<bool>? implicit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (scoreId != null) 'score_id': scoreId,
      if (partIndex != null) 'part_index': partIndex,
      if (measureIndex != null) 'measure_index': measureIndex,
      if (number != null) 'number': number,
      if (startBeat != null) 'start_beat': startBeat,
      if (durationBeats != null) 'duration_beats': durationBeats,
      if (implicit != null) 'implicit': implicit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScoreMeasuresCompanion copyWith({
    Value<String>? scoreId,
    Value<int>? partIndex,
    Value<int>? measureIndex,
    Value<int>? number,
    Value<double>? startBeat,
    Value<double>? durationBeats,
    Value<bool>? implicit,
    Value<int>? rowid,
  }) {
    return ScoreMeasuresCompanion(
      scoreId: scoreId ?? this.scoreId,
      partIndex: partIndex ?? this.partIndex,
      measureIndex: measureIndex ?? this.measureIndex,
      number: number ?? this.number,
      startBeat: startBeat ?? this.startBeat,
      durationBeats: durationBeats ?? this.durationBeats,
      implicit: implicit ?? this.implicit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scoreId.present) {
      map['score_id'] = Variable<String>(scoreId.value);
    }
    if (partIndex.present) {
      map['part_index'] = Variable<int>(partIndex.value);
    }
    if (measureIndex.present) {
      map['measure_index'] = Variable<int>(measureIndex.value);
    }
    if (number.present) {
      map['number'] = Variable<int>(number.value);
    }
    if (startBeat.present) {
      map['start_beat'] = Variable<double>(startBeat.value);
    }
    if (durationBeats.present) {
      map['duration_beats'] = Variable<double>(durationBeats.value);
    }
    if (implicit.present) {
      map['implicit'] = Variable<bool>(implicit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScoreMeasuresCompanion(')
          ..write('scoreId: $scoreId, ')
          ..write('partIndex: $partIndex, ')
          ..write('measureIndex: $measureIndex, ')
          ..write('number: $number, ')
          ..write('startBeat: $startBeat, ')
          ..write('durationBeats: $durationBeats, ')
          ..write('implicit: $implicit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScoreNotesTable extends ScoreNotes
    with TableInfo<$ScoreNotesTable, ScoreNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScoreNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scoreIdMeta = const VerificationMeta(
    'scoreId',
  );
  @override
  late final GeneratedColumn<String> scoreId = GeneratedColumn<String>(
    'score_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES scores (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _partIndexMeta = const VerificationMeta(
    'partIndex',
  );
  @override
  late final GeneratedColumn<int> partIndex = GeneratedColumn<int>(
    'part_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measureIndexMeta = const VerificationMeta(
    'measureIndex',
  );
  @override
  late final GeneratedColumn<int> measureIndex = GeneratedColumn<int>(
    'measure_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteIndexMeta = const VerificationMeta(
    'noteIndex',
  );
  @override
  late final GeneratedColumn<int> noteIndex = GeneratedColumn<int>(
    'note_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _midiMeta = const VerificationMeta('midi');
  @override
  late final GeneratedColumn<int> midi = GeneratedColumn<int>(
    'midi',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _soundingMidiMeta = const VerificationMeta(
    'soundingMidi',
  );
  @override
  late final GeneratedColumn<int> soundingMidi = GeneratedColumn<int>(
    'sounding_midi',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepMeta = const VerificationMeta('step');
  @override
  late final GeneratedColumn<String> step = GeneratedColumn<String>(
    'step',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _octaveMeta = const VerificationMeta('octave');
  @override
  late final GeneratedColumn<int> octave = GeneratedColumn<int>(
    'octave',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alterMeta = const VerificationMeta('alter');
  @override
  late final GeneratedColumn<int> alter = GeneratedColumn<int>(
    'alter',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startBeatMeta = const VerificationMeta(
    'startBeat',
  );
  @override
  late final GeneratedColumn<double> startBeat = GeneratedColumn<double>(
    'start_beat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationBeatsMeta = const VerificationMeta(
    'durationBeats',
  );
  @override
  late final GeneratedColumn<double> durationBeats = GeneratedColumn<double>(
    'duration_beats',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measureNumberMeta = const VerificationMeta(
    'measureNumber',
  );
  @override
  late final GeneratedColumn<int> measureNumber = GeneratedColumn<int>(
    'measure_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _velocityMeta = const VerificationMeta(
    'velocity',
  );
  @override
  late final GeneratedColumn<int> velocity = GeneratedColumn<int>(
    'velocity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(80),
  );
  static const VerificationMeta _voiceMeta = const VerificationMeta('voice');
  @override
  late final GeneratedColumn<int> voice = GeneratedColumn<int>(
    'voice',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _staffMeta = const VerificationMeta('staff');
  @override
  late final GeneratedColumn<int> staff = GeneratedColumn<int>(
    'staff',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _noteValueMeta = const VerificationMeta(
    'noteValue',
  );
  @override
  late final GeneratedColumn<String> noteValue = GeneratedColumn<String>(
    'note_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unknown'),
  );
  static const VerificationMeta _dotsMeta = const VerificationMeta('dots');
  @override
  late final GeneratedColumn<int> dots = GeneratedColumn<int>(
    'dots',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _tieStartMeta = const VerificationMeta(
    'tieStart',
  );
  @override
  late final GeneratedColumn<bool> tieStart = GeneratedColumn<bool>(
    'tie_start',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tie_start" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _tieStopMeta = const VerificationMeta(
    'tieStop',
  );
  @override
  late final GeneratedColumn<bool> tieStop = GeneratedColumn<bool>(
    'tie_stop',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tie_stop" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isTieContinuationMeta = const VerificationMeta(
    'isTieContinuation',
  );
  @override
  late final GeneratedColumn<bool> isTieContinuation = GeneratedColumn<bool>(
    'is_tie_continuation',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_tie_continuation" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isGraceMeta = const VerificationMeta(
    'isGrace',
  );
  @override
  late final GeneratedColumn<bool> isGrace = GeneratedColumn<bool>(
    'is_grace',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_grace" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isChordToneMeta = const VerificationMeta(
    'isChordTone',
  );
  @override
  late final GeneratedColumn<bool> isChordTone = GeneratedColumn<bool>(
    'is_chord_tone',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_chord_tone" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _accidentalOverrideMeta =
      const VerificationMeta('accidentalOverride');
  @override
  late final GeneratedColumn<int> accidentalOverride = GeneratedColumn<int>(
    'accidental_override',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    scoreId,
    partIndex,
    noteId,
    measureIndex,
    noteIndex,
    midi,
    soundingMidi,
    step,
    octave,
    alter,
    startBeat,
    durationBeats,
    measureNumber,
    velocity,
    voice,
    staff,
    noteValue,
    dots,
    tieStart,
    tieStop,
    isTieContinuation,
    isGrace,
    isChordTone,
    accidentalOverride,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'score_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScoreNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('score_id')) {
      context.handle(
        _scoreIdMeta,
        scoreId.isAcceptableOrUnknown(data['score_id']!, _scoreIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreIdMeta);
    }
    if (data.containsKey('part_index')) {
      context.handle(
        _partIndexMeta,
        partIndex.isAcceptableOrUnknown(data['part_index']!, _partIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_partIndexMeta);
    }
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_noteIdMeta);
    }
    if (data.containsKey('measure_index')) {
      context.handle(
        _measureIndexMeta,
        measureIndex.isAcceptableOrUnknown(
          data['measure_index']!,
          _measureIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measureIndexMeta);
    }
    if (data.containsKey('note_index')) {
      context.handle(
        _noteIndexMeta,
        noteIndex.isAcceptableOrUnknown(data['note_index']!, _noteIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_noteIndexMeta);
    }
    if (data.containsKey('midi')) {
      context.handle(
        _midiMeta,
        midi.isAcceptableOrUnknown(data['midi']!, _midiMeta),
      );
    }
    if (data.containsKey('sounding_midi')) {
      context.handle(
        _soundingMidiMeta,
        soundingMidi.isAcceptableOrUnknown(
          data['sounding_midi']!,
          _soundingMidiMeta,
        ),
      );
    }
    if (data.containsKey('step')) {
      context.handle(
        _stepMeta,
        step.isAcceptableOrUnknown(data['step']!, _stepMeta),
      );
    }
    if (data.containsKey('octave')) {
      context.handle(
        _octaveMeta,
        octave.isAcceptableOrUnknown(data['octave']!, _octaveMeta),
      );
    }
    if (data.containsKey('alter')) {
      context.handle(
        _alterMeta,
        alter.isAcceptableOrUnknown(data['alter']!, _alterMeta),
      );
    }
    if (data.containsKey('start_beat')) {
      context.handle(
        _startBeatMeta,
        startBeat.isAcceptableOrUnknown(data['start_beat']!, _startBeatMeta),
      );
    } else if (isInserting) {
      context.missing(_startBeatMeta);
    }
    if (data.containsKey('duration_beats')) {
      context.handle(
        _durationBeatsMeta,
        durationBeats.isAcceptableOrUnknown(
          data['duration_beats']!,
          _durationBeatsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationBeatsMeta);
    }
    if (data.containsKey('measure_number')) {
      context.handle(
        _measureNumberMeta,
        measureNumber.isAcceptableOrUnknown(
          data['measure_number']!,
          _measureNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_measureNumberMeta);
    }
    if (data.containsKey('velocity')) {
      context.handle(
        _velocityMeta,
        velocity.isAcceptableOrUnknown(data['velocity']!, _velocityMeta),
      );
    }
    if (data.containsKey('voice')) {
      context.handle(
        _voiceMeta,
        voice.isAcceptableOrUnknown(data['voice']!, _voiceMeta),
      );
    }
    if (data.containsKey('staff')) {
      context.handle(
        _staffMeta,
        staff.isAcceptableOrUnknown(data['staff']!, _staffMeta),
      );
    }
    if (data.containsKey('note_value')) {
      context.handle(
        _noteValueMeta,
        noteValue.isAcceptableOrUnknown(data['note_value']!, _noteValueMeta),
      );
    }
    if (data.containsKey('dots')) {
      context.handle(
        _dotsMeta,
        dots.isAcceptableOrUnknown(data['dots']!, _dotsMeta),
      );
    }
    if (data.containsKey('tie_start')) {
      context.handle(
        _tieStartMeta,
        tieStart.isAcceptableOrUnknown(data['tie_start']!, _tieStartMeta),
      );
    }
    if (data.containsKey('tie_stop')) {
      context.handle(
        _tieStopMeta,
        tieStop.isAcceptableOrUnknown(data['tie_stop']!, _tieStopMeta),
      );
    }
    if (data.containsKey('is_tie_continuation')) {
      context.handle(
        _isTieContinuationMeta,
        isTieContinuation.isAcceptableOrUnknown(
          data['is_tie_continuation']!,
          _isTieContinuationMeta,
        ),
      );
    }
    if (data.containsKey('is_grace')) {
      context.handle(
        _isGraceMeta,
        isGrace.isAcceptableOrUnknown(data['is_grace']!, _isGraceMeta),
      );
    }
    if (data.containsKey('is_chord_tone')) {
      context.handle(
        _isChordToneMeta,
        isChordTone.isAcceptableOrUnknown(
          data['is_chord_tone']!,
          _isChordToneMeta,
        ),
      );
    }
    if (data.containsKey('accidental_override')) {
      context.handle(
        _accidentalOverrideMeta,
        accidentalOverride.isAcceptableOrUnknown(
          data['accidental_override']!,
          _accidentalOverrideMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scoreId, partIndex, noteId};
  @override
  ScoreNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScoreNote(
      scoreId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}score_id'],
      )!,
      partIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}part_index'],
      )!,
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      )!,
      measureIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}measure_index'],
      )!,
      noteIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}note_index'],
      )!,
      midi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}midi'],
      ),
      soundingMidi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sounding_midi'],
      ),
      step: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}step'],
      ),
      octave: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}octave'],
      ),
      alter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}alter'],
      )!,
      startBeat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_beat'],
      )!,
      durationBeats: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}duration_beats'],
      )!,
      measureNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}measure_number'],
      )!,
      velocity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}velocity'],
      )!,
      voice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}voice'],
      )!,
      staff: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}staff'],
      )!,
      noteValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_value'],
      )!,
      dots: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dots'],
      )!,
      tieStart: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tie_start'],
      )!,
      tieStop: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tie_stop'],
      )!,
      isTieContinuation: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_tie_continuation'],
      )!,
      isGrace: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_grace'],
      )!,
      isChordTone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_chord_tone'],
      )!,
      accidentalOverride: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accidental_override'],
      ),
    );
  }

  @override
  $ScoreNotesTable createAlias(String alias) {
    return $ScoreNotesTable(attachedDatabase, alias);
  }
}

class ScoreNote extends DataClass implements Insertable<ScoreNote> {
  final String scoreId;
  final int partIndex;
  final String noteId;
  final int measureIndex;
  final int noteIndex;
  final int? midi;
  final int? soundingMidi;
  final String? step;
  final int? octave;
  final int alter;
  final double startBeat;
  final double durationBeats;
  final int measureNumber;
  final int velocity;
  final int voice;
  final int staff;
  final String noteValue;
  final int dots;
  final bool tieStart;
  final bool tieStop;
  final bool isTieContinuation;
  final bool isGrace;
  final bool isChordTone;
  final int? accidentalOverride;
  const ScoreNote({
    required this.scoreId,
    required this.partIndex,
    required this.noteId,
    required this.measureIndex,
    required this.noteIndex,
    this.midi,
    this.soundingMidi,
    this.step,
    this.octave,
    required this.alter,
    required this.startBeat,
    required this.durationBeats,
    required this.measureNumber,
    required this.velocity,
    required this.voice,
    required this.staff,
    required this.noteValue,
    required this.dots,
    required this.tieStart,
    required this.tieStop,
    required this.isTieContinuation,
    required this.isGrace,
    required this.isChordTone,
    this.accidentalOverride,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['score_id'] = Variable<String>(scoreId);
    map['part_index'] = Variable<int>(partIndex);
    map['note_id'] = Variable<String>(noteId);
    map['measure_index'] = Variable<int>(measureIndex);
    map['note_index'] = Variable<int>(noteIndex);
    if (!nullToAbsent || midi != null) {
      map['midi'] = Variable<int>(midi);
    }
    if (!nullToAbsent || soundingMidi != null) {
      map['sounding_midi'] = Variable<int>(soundingMidi);
    }
    if (!nullToAbsent || step != null) {
      map['step'] = Variable<String>(step);
    }
    if (!nullToAbsent || octave != null) {
      map['octave'] = Variable<int>(octave);
    }
    map['alter'] = Variable<int>(alter);
    map['start_beat'] = Variable<double>(startBeat);
    map['duration_beats'] = Variable<double>(durationBeats);
    map['measure_number'] = Variable<int>(measureNumber);
    map['velocity'] = Variable<int>(velocity);
    map['voice'] = Variable<int>(voice);
    map['staff'] = Variable<int>(staff);
    map['note_value'] = Variable<String>(noteValue);
    map['dots'] = Variable<int>(dots);
    map['tie_start'] = Variable<bool>(tieStart);
    map['tie_stop'] = Variable<bool>(tieStop);
    map['is_tie_continuation'] = Variable<bool>(isTieContinuation);
    map['is_grace'] = Variable<bool>(isGrace);
    map['is_chord_tone'] = Variable<bool>(isChordTone);
    if (!nullToAbsent || accidentalOverride != null) {
      map['accidental_override'] = Variable<int>(accidentalOverride);
    }
    return map;
  }

  ScoreNotesCompanion toCompanion(bool nullToAbsent) {
    return ScoreNotesCompanion(
      scoreId: Value(scoreId),
      partIndex: Value(partIndex),
      noteId: Value(noteId),
      measureIndex: Value(measureIndex),
      noteIndex: Value(noteIndex),
      midi: midi == null && nullToAbsent ? const Value.absent() : Value(midi),
      soundingMidi: soundingMidi == null && nullToAbsent
          ? const Value.absent()
          : Value(soundingMidi),
      step: step == null && nullToAbsent ? const Value.absent() : Value(step),
      octave: octave == null && nullToAbsent
          ? const Value.absent()
          : Value(octave),
      alter: Value(alter),
      startBeat: Value(startBeat),
      durationBeats: Value(durationBeats),
      measureNumber: Value(measureNumber),
      velocity: Value(velocity),
      voice: Value(voice),
      staff: Value(staff),
      noteValue: Value(noteValue),
      dots: Value(dots),
      tieStart: Value(tieStart),
      tieStop: Value(tieStop),
      isTieContinuation: Value(isTieContinuation),
      isGrace: Value(isGrace),
      isChordTone: Value(isChordTone),
      accidentalOverride: accidentalOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(accidentalOverride),
    );
  }

  factory ScoreNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScoreNote(
      scoreId: serializer.fromJson<String>(json['scoreId']),
      partIndex: serializer.fromJson<int>(json['partIndex']),
      noteId: serializer.fromJson<String>(json['noteId']),
      measureIndex: serializer.fromJson<int>(json['measureIndex']),
      noteIndex: serializer.fromJson<int>(json['noteIndex']),
      midi: serializer.fromJson<int?>(json['midi']),
      soundingMidi: serializer.fromJson<int?>(json['soundingMidi']),
      step: serializer.fromJson<String?>(json['step']),
      octave: serializer.fromJson<int?>(json['octave']),
      alter: serializer.fromJson<int>(json['alter']),
      startBeat: serializer.fromJson<double>(json['startBeat']),
      durationBeats: serializer.fromJson<double>(json['durationBeats']),
      measureNumber: serializer.fromJson<int>(json['measureNumber']),
      velocity: serializer.fromJson<int>(json['velocity']),
      voice: serializer.fromJson<int>(json['voice']),
      staff: serializer.fromJson<int>(json['staff']),
      noteValue: serializer.fromJson<String>(json['noteValue']),
      dots: serializer.fromJson<int>(json['dots']),
      tieStart: serializer.fromJson<bool>(json['tieStart']),
      tieStop: serializer.fromJson<bool>(json['tieStop']),
      isTieContinuation: serializer.fromJson<bool>(json['isTieContinuation']),
      isGrace: serializer.fromJson<bool>(json['isGrace']),
      isChordTone: serializer.fromJson<bool>(json['isChordTone']),
      accidentalOverride: serializer.fromJson<int?>(json['accidentalOverride']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scoreId': serializer.toJson<String>(scoreId),
      'partIndex': serializer.toJson<int>(partIndex),
      'noteId': serializer.toJson<String>(noteId),
      'measureIndex': serializer.toJson<int>(measureIndex),
      'noteIndex': serializer.toJson<int>(noteIndex),
      'midi': serializer.toJson<int?>(midi),
      'soundingMidi': serializer.toJson<int?>(soundingMidi),
      'step': serializer.toJson<String?>(step),
      'octave': serializer.toJson<int?>(octave),
      'alter': serializer.toJson<int>(alter),
      'startBeat': serializer.toJson<double>(startBeat),
      'durationBeats': serializer.toJson<double>(durationBeats),
      'measureNumber': serializer.toJson<int>(measureNumber),
      'velocity': serializer.toJson<int>(velocity),
      'voice': serializer.toJson<int>(voice),
      'staff': serializer.toJson<int>(staff),
      'noteValue': serializer.toJson<String>(noteValue),
      'dots': serializer.toJson<int>(dots),
      'tieStart': serializer.toJson<bool>(tieStart),
      'tieStop': serializer.toJson<bool>(tieStop),
      'isTieContinuation': serializer.toJson<bool>(isTieContinuation),
      'isGrace': serializer.toJson<bool>(isGrace),
      'isChordTone': serializer.toJson<bool>(isChordTone),
      'accidentalOverride': serializer.toJson<int?>(accidentalOverride),
    };
  }

  ScoreNote copyWith({
    String? scoreId,
    int? partIndex,
    String? noteId,
    int? measureIndex,
    int? noteIndex,
    Value<int?> midi = const Value.absent(),
    Value<int?> soundingMidi = const Value.absent(),
    Value<String?> step = const Value.absent(),
    Value<int?> octave = const Value.absent(),
    int? alter,
    double? startBeat,
    double? durationBeats,
    int? measureNumber,
    int? velocity,
    int? voice,
    int? staff,
    String? noteValue,
    int? dots,
    bool? tieStart,
    bool? tieStop,
    bool? isTieContinuation,
    bool? isGrace,
    bool? isChordTone,
    Value<int?> accidentalOverride = const Value.absent(),
  }) => ScoreNote(
    scoreId: scoreId ?? this.scoreId,
    partIndex: partIndex ?? this.partIndex,
    noteId: noteId ?? this.noteId,
    measureIndex: measureIndex ?? this.measureIndex,
    noteIndex: noteIndex ?? this.noteIndex,
    midi: midi.present ? midi.value : this.midi,
    soundingMidi: soundingMidi.present ? soundingMidi.value : this.soundingMidi,
    step: step.present ? step.value : this.step,
    octave: octave.present ? octave.value : this.octave,
    alter: alter ?? this.alter,
    startBeat: startBeat ?? this.startBeat,
    durationBeats: durationBeats ?? this.durationBeats,
    measureNumber: measureNumber ?? this.measureNumber,
    velocity: velocity ?? this.velocity,
    voice: voice ?? this.voice,
    staff: staff ?? this.staff,
    noteValue: noteValue ?? this.noteValue,
    dots: dots ?? this.dots,
    tieStart: tieStart ?? this.tieStart,
    tieStop: tieStop ?? this.tieStop,
    isTieContinuation: isTieContinuation ?? this.isTieContinuation,
    isGrace: isGrace ?? this.isGrace,
    isChordTone: isChordTone ?? this.isChordTone,
    accidentalOverride: accidentalOverride.present
        ? accidentalOverride.value
        : this.accidentalOverride,
  );
  ScoreNote copyWithCompanion(ScoreNotesCompanion data) {
    return ScoreNote(
      scoreId: data.scoreId.present ? data.scoreId.value : this.scoreId,
      partIndex: data.partIndex.present ? data.partIndex.value : this.partIndex,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      measureIndex: data.measureIndex.present
          ? data.measureIndex.value
          : this.measureIndex,
      noteIndex: data.noteIndex.present ? data.noteIndex.value : this.noteIndex,
      midi: data.midi.present ? data.midi.value : this.midi,
      soundingMidi: data.soundingMidi.present
          ? data.soundingMidi.value
          : this.soundingMidi,
      step: data.step.present ? data.step.value : this.step,
      octave: data.octave.present ? data.octave.value : this.octave,
      alter: data.alter.present ? data.alter.value : this.alter,
      startBeat: data.startBeat.present ? data.startBeat.value : this.startBeat,
      durationBeats: data.durationBeats.present
          ? data.durationBeats.value
          : this.durationBeats,
      measureNumber: data.measureNumber.present
          ? data.measureNumber.value
          : this.measureNumber,
      velocity: data.velocity.present ? data.velocity.value : this.velocity,
      voice: data.voice.present ? data.voice.value : this.voice,
      staff: data.staff.present ? data.staff.value : this.staff,
      noteValue: data.noteValue.present ? data.noteValue.value : this.noteValue,
      dots: data.dots.present ? data.dots.value : this.dots,
      tieStart: data.tieStart.present ? data.tieStart.value : this.tieStart,
      tieStop: data.tieStop.present ? data.tieStop.value : this.tieStop,
      isTieContinuation: data.isTieContinuation.present
          ? data.isTieContinuation.value
          : this.isTieContinuation,
      isGrace: data.isGrace.present ? data.isGrace.value : this.isGrace,
      isChordTone: data.isChordTone.present
          ? data.isChordTone.value
          : this.isChordTone,
      accidentalOverride: data.accidentalOverride.present
          ? data.accidentalOverride.value
          : this.accidentalOverride,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScoreNote(')
          ..write('scoreId: $scoreId, ')
          ..write('partIndex: $partIndex, ')
          ..write('noteId: $noteId, ')
          ..write('measureIndex: $measureIndex, ')
          ..write('noteIndex: $noteIndex, ')
          ..write('midi: $midi, ')
          ..write('soundingMidi: $soundingMidi, ')
          ..write('step: $step, ')
          ..write('octave: $octave, ')
          ..write('alter: $alter, ')
          ..write('startBeat: $startBeat, ')
          ..write('durationBeats: $durationBeats, ')
          ..write('measureNumber: $measureNumber, ')
          ..write('velocity: $velocity, ')
          ..write('voice: $voice, ')
          ..write('staff: $staff, ')
          ..write('noteValue: $noteValue, ')
          ..write('dots: $dots, ')
          ..write('tieStart: $tieStart, ')
          ..write('tieStop: $tieStop, ')
          ..write('isTieContinuation: $isTieContinuation, ')
          ..write('isGrace: $isGrace, ')
          ..write('isChordTone: $isChordTone, ')
          ..write('accidentalOverride: $accidentalOverride')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    scoreId,
    partIndex,
    noteId,
    measureIndex,
    noteIndex,
    midi,
    soundingMidi,
    step,
    octave,
    alter,
    startBeat,
    durationBeats,
    measureNumber,
    velocity,
    voice,
    staff,
    noteValue,
    dots,
    tieStart,
    tieStop,
    isTieContinuation,
    isGrace,
    isChordTone,
    accidentalOverride,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScoreNote &&
          other.scoreId == this.scoreId &&
          other.partIndex == this.partIndex &&
          other.noteId == this.noteId &&
          other.measureIndex == this.measureIndex &&
          other.noteIndex == this.noteIndex &&
          other.midi == this.midi &&
          other.soundingMidi == this.soundingMidi &&
          other.step == this.step &&
          other.octave == this.octave &&
          other.alter == this.alter &&
          other.startBeat == this.startBeat &&
          other.durationBeats == this.durationBeats &&
          other.measureNumber == this.measureNumber &&
          other.velocity == this.velocity &&
          other.voice == this.voice &&
          other.staff == this.staff &&
          other.noteValue == this.noteValue &&
          other.dots == this.dots &&
          other.tieStart == this.tieStart &&
          other.tieStop == this.tieStop &&
          other.isTieContinuation == this.isTieContinuation &&
          other.isGrace == this.isGrace &&
          other.isChordTone == this.isChordTone &&
          other.accidentalOverride == this.accidentalOverride);
}

class ScoreNotesCompanion extends UpdateCompanion<ScoreNote> {
  final Value<String> scoreId;
  final Value<int> partIndex;
  final Value<String> noteId;
  final Value<int> measureIndex;
  final Value<int> noteIndex;
  final Value<int?> midi;
  final Value<int?> soundingMidi;
  final Value<String?> step;
  final Value<int?> octave;
  final Value<int> alter;
  final Value<double> startBeat;
  final Value<double> durationBeats;
  final Value<int> measureNumber;
  final Value<int> velocity;
  final Value<int> voice;
  final Value<int> staff;
  final Value<String> noteValue;
  final Value<int> dots;
  final Value<bool> tieStart;
  final Value<bool> tieStop;
  final Value<bool> isTieContinuation;
  final Value<bool> isGrace;
  final Value<bool> isChordTone;
  final Value<int?> accidentalOverride;
  final Value<int> rowid;
  const ScoreNotesCompanion({
    this.scoreId = const Value.absent(),
    this.partIndex = const Value.absent(),
    this.noteId = const Value.absent(),
    this.measureIndex = const Value.absent(),
    this.noteIndex = const Value.absent(),
    this.midi = const Value.absent(),
    this.soundingMidi = const Value.absent(),
    this.step = const Value.absent(),
    this.octave = const Value.absent(),
    this.alter = const Value.absent(),
    this.startBeat = const Value.absent(),
    this.durationBeats = const Value.absent(),
    this.measureNumber = const Value.absent(),
    this.velocity = const Value.absent(),
    this.voice = const Value.absent(),
    this.staff = const Value.absent(),
    this.noteValue = const Value.absent(),
    this.dots = const Value.absent(),
    this.tieStart = const Value.absent(),
    this.tieStop = const Value.absent(),
    this.isTieContinuation = const Value.absent(),
    this.isGrace = const Value.absent(),
    this.isChordTone = const Value.absent(),
    this.accidentalOverride = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScoreNotesCompanion.insert({
    required String scoreId,
    required int partIndex,
    required String noteId,
    required int measureIndex,
    required int noteIndex,
    this.midi = const Value.absent(),
    this.soundingMidi = const Value.absent(),
    this.step = const Value.absent(),
    this.octave = const Value.absent(),
    this.alter = const Value.absent(),
    required double startBeat,
    required double durationBeats,
    required int measureNumber,
    this.velocity = const Value.absent(),
    this.voice = const Value.absent(),
    this.staff = const Value.absent(),
    this.noteValue = const Value.absent(),
    this.dots = const Value.absent(),
    this.tieStart = const Value.absent(),
    this.tieStop = const Value.absent(),
    this.isTieContinuation = const Value.absent(),
    this.isGrace = const Value.absent(),
    this.isChordTone = const Value.absent(),
    this.accidentalOverride = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : scoreId = Value(scoreId),
       partIndex = Value(partIndex),
       noteId = Value(noteId),
       measureIndex = Value(measureIndex),
       noteIndex = Value(noteIndex),
       startBeat = Value(startBeat),
       durationBeats = Value(durationBeats),
       measureNumber = Value(measureNumber);
  static Insertable<ScoreNote> custom({
    Expression<String>? scoreId,
    Expression<int>? partIndex,
    Expression<String>? noteId,
    Expression<int>? measureIndex,
    Expression<int>? noteIndex,
    Expression<int>? midi,
    Expression<int>? soundingMidi,
    Expression<String>? step,
    Expression<int>? octave,
    Expression<int>? alter,
    Expression<double>? startBeat,
    Expression<double>? durationBeats,
    Expression<int>? measureNumber,
    Expression<int>? velocity,
    Expression<int>? voice,
    Expression<int>? staff,
    Expression<String>? noteValue,
    Expression<int>? dots,
    Expression<bool>? tieStart,
    Expression<bool>? tieStop,
    Expression<bool>? isTieContinuation,
    Expression<bool>? isGrace,
    Expression<bool>? isChordTone,
    Expression<int>? accidentalOverride,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (scoreId != null) 'score_id': scoreId,
      if (partIndex != null) 'part_index': partIndex,
      if (noteId != null) 'note_id': noteId,
      if (measureIndex != null) 'measure_index': measureIndex,
      if (noteIndex != null) 'note_index': noteIndex,
      if (midi != null) 'midi': midi,
      if (soundingMidi != null) 'sounding_midi': soundingMidi,
      if (step != null) 'step': step,
      if (octave != null) 'octave': octave,
      if (alter != null) 'alter': alter,
      if (startBeat != null) 'start_beat': startBeat,
      if (durationBeats != null) 'duration_beats': durationBeats,
      if (measureNumber != null) 'measure_number': measureNumber,
      if (velocity != null) 'velocity': velocity,
      if (voice != null) 'voice': voice,
      if (staff != null) 'staff': staff,
      if (noteValue != null) 'note_value': noteValue,
      if (dots != null) 'dots': dots,
      if (tieStart != null) 'tie_start': tieStart,
      if (tieStop != null) 'tie_stop': tieStop,
      if (isTieContinuation != null) 'is_tie_continuation': isTieContinuation,
      if (isGrace != null) 'is_grace': isGrace,
      if (isChordTone != null) 'is_chord_tone': isChordTone,
      if (accidentalOverride != null) 'accidental_override': accidentalOverride,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScoreNotesCompanion copyWith({
    Value<String>? scoreId,
    Value<int>? partIndex,
    Value<String>? noteId,
    Value<int>? measureIndex,
    Value<int>? noteIndex,
    Value<int?>? midi,
    Value<int?>? soundingMidi,
    Value<String?>? step,
    Value<int?>? octave,
    Value<int>? alter,
    Value<double>? startBeat,
    Value<double>? durationBeats,
    Value<int>? measureNumber,
    Value<int>? velocity,
    Value<int>? voice,
    Value<int>? staff,
    Value<String>? noteValue,
    Value<int>? dots,
    Value<bool>? tieStart,
    Value<bool>? tieStop,
    Value<bool>? isTieContinuation,
    Value<bool>? isGrace,
    Value<bool>? isChordTone,
    Value<int?>? accidentalOverride,
    Value<int>? rowid,
  }) {
    return ScoreNotesCompanion(
      scoreId: scoreId ?? this.scoreId,
      partIndex: partIndex ?? this.partIndex,
      noteId: noteId ?? this.noteId,
      measureIndex: measureIndex ?? this.measureIndex,
      noteIndex: noteIndex ?? this.noteIndex,
      midi: midi ?? this.midi,
      soundingMidi: soundingMidi ?? this.soundingMidi,
      step: step ?? this.step,
      octave: octave ?? this.octave,
      alter: alter ?? this.alter,
      startBeat: startBeat ?? this.startBeat,
      durationBeats: durationBeats ?? this.durationBeats,
      measureNumber: measureNumber ?? this.measureNumber,
      velocity: velocity ?? this.velocity,
      voice: voice ?? this.voice,
      staff: staff ?? this.staff,
      noteValue: noteValue ?? this.noteValue,
      dots: dots ?? this.dots,
      tieStart: tieStart ?? this.tieStart,
      tieStop: tieStop ?? this.tieStop,
      isTieContinuation: isTieContinuation ?? this.isTieContinuation,
      isGrace: isGrace ?? this.isGrace,
      isChordTone: isChordTone ?? this.isChordTone,
      accidentalOverride: accidentalOverride ?? this.accidentalOverride,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scoreId.present) {
      map['score_id'] = Variable<String>(scoreId.value);
    }
    if (partIndex.present) {
      map['part_index'] = Variable<int>(partIndex.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (measureIndex.present) {
      map['measure_index'] = Variable<int>(measureIndex.value);
    }
    if (noteIndex.present) {
      map['note_index'] = Variable<int>(noteIndex.value);
    }
    if (midi.present) {
      map['midi'] = Variable<int>(midi.value);
    }
    if (soundingMidi.present) {
      map['sounding_midi'] = Variable<int>(soundingMidi.value);
    }
    if (step.present) {
      map['step'] = Variable<String>(step.value);
    }
    if (octave.present) {
      map['octave'] = Variable<int>(octave.value);
    }
    if (alter.present) {
      map['alter'] = Variable<int>(alter.value);
    }
    if (startBeat.present) {
      map['start_beat'] = Variable<double>(startBeat.value);
    }
    if (durationBeats.present) {
      map['duration_beats'] = Variable<double>(durationBeats.value);
    }
    if (measureNumber.present) {
      map['measure_number'] = Variable<int>(measureNumber.value);
    }
    if (velocity.present) {
      map['velocity'] = Variable<int>(velocity.value);
    }
    if (voice.present) {
      map['voice'] = Variable<int>(voice.value);
    }
    if (staff.present) {
      map['staff'] = Variable<int>(staff.value);
    }
    if (noteValue.present) {
      map['note_value'] = Variable<String>(noteValue.value);
    }
    if (dots.present) {
      map['dots'] = Variable<int>(dots.value);
    }
    if (tieStart.present) {
      map['tie_start'] = Variable<bool>(tieStart.value);
    }
    if (tieStop.present) {
      map['tie_stop'] = Variable<bool>(tieStop.value);
    }
    if (isTieContinuation.present) {
      map['is_tie_continuation'] = Variable<bool>(isTieContinuation.value);
    }
    if (isGrace.present) {
      map['is_grace'] = Variable<bool>(isGrace.value);
    }
    if (isChordTone.present) {
      map['is_chord_tone'] = Variable<bool>(isChordTone.value);
    }
    if (accidentalOverride.present) {
      map['accidental_override'] = Variable<int>(accidentalOverride.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScoreNotesCompanion(')
          ..write('scoreId: $scoreId, ')
          ..write('partIndex: $partIndex, ')
          ..write('noteId: $noteId, ')
          ..write('measureIndex: $measureIndex, ')
          ..write('noteIndex: $noteIndex, ')
          ..write('midi: $midi, ')
          ..write('soundingMidi: $soundingMidi, ')
          ..write('step: $step, ')
          ..write('octave: $octave, ')
          ..write('alter: $alter, ')
          ..write('startBeat: $startBeat, ')
          ..write('durationBeats: $durationBeats, ')
          ..write('measureNumber: $measureNumber, ')
          ..write('velocity: $velocity, ')
          ..write('voice: $voice, ')
          ..write('staff: $staff, ')
          ..write('noteValue: $noteValue, ')
          ..write('dots: $dots, ')
          ..write('tieStart: $tieStart, ')
          ..write('tieStop: $tieStop, ')
          ..write('isTieContinuation: $isTieContinuation, ')
          ..write('isGrace: $isGrace, ')
          ..write('isChordTone: $isChordTone, ')
          ..write('accidentalOverride: $accidentalOverride, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstrumentsTable extends Instruments
    with TableInfo<$InstrumentsTable, Instrument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstrumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _minMidiMeta = const VerificationMeta(
    'minMidi',
  );
  @override
  late final GeneratedColumn<int> minMidi = GeneratedColumn<int>(
    'min_midi',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxMidiMeta = const VerificationMeta(
    'maxMidi',
  );
  @override
  late final GeneratedColumn<int> maxMidi = GeneratedColumn<int>(
    'max_midi',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _strategyMeta = const VerificationMeta(
    'strategy',
  );
  @override
  late final GeneratedColumn<String> strategy = GeneratedColumn<String>(
    'strategy',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedPolyphonyMeta = const VerificationMeta(
    'expectedPolyphony',
  );
  @override
  late final GeneratedColumn<int> expectedPolyphony = GeneratedColumn<int>(
    'expected_polyphony',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _preferredSampleRateMeta =
      const VerificationMeta('preferredSampleRate');
  @override
  late final GeneratedColumn<int> preferredSampleRate = GeneratedColumn<int>(
    'preferred_sample_rate',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(44100),
  );
  static const VerificationMeta _confidenceThresholdMeta =
      const VerificationMeta('confidenceThreshold');
  @override
  late final GeneratedColumn<double> confidenceThreshold =
      GeneratedColumn<double>(
        'confidence_threshold',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.6),
      );
  static const VerificationMeta _transpositionSemitonesMeta =
      const VerificationMeta('transpositionSemitones');
  @override
  late final GeneratedColumn<int> transpositionSemitones = GeneratedColumn<int>(
    'transposition_semitones',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _minAmplitudeMeta = const VerificationMeta(
    'minAmplitude',
  );
  @override
  late final GeneratedColumn<double> minAmplitude = GeneratedColumn<double>(
    'min_amplitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.005),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    minMidi,
    maxMidi,
    strategy,
    expectedPolyphony,
    preferredSampleRate,
    confidenceThreshold,
    transpositionSemitones,
    minAmplitude,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'instruments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Instrument> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('min_midi')) {
      context.handle(
        _minMidiMeta,
        minMidi.isAcceptableOrUnknown(data['min_midi']!, _minMidiMeta),
      );
    } else if (isInserting) {
      context.missing(_minMidiMeta);
    }
    if (data.containsKey('max_midi')) {
      context.handle(
        _maxMidiMeta,
        maxMidi.isAcceptableOrUnknown(data['max_midi']!, _maxMidiMeta),
      );
    } else if (isInserting) {
      context.missing(_maxMidiMeta);
    }
    if (data.containsKey('strategy')) {
      context.handle(
        _strategyMeta,
        strategy.isAcceptableOrUnknown(data['strategy']!, _strategyMeta),
      );
    } else if (isInserting) {
      context.missing(_strategyMeta);
    }
    if (data.containsKey('expected_polyphony')) {
      context.handle(
        _expectedPolyphonyMeta,
        expectedPolyphony.isAcceptableOrUnknown(
          data['expected_polyphony']!,
          _expectedPolyphonyMeta,
        ),
      );
    }
    if (data.containsKey('preferred_sample_rate')) {
      context.handle(
        _preferredSampleRateMeta,
        preferredSampleRate.isAcceptableOrUnknown(
          data['preferred_sample_rate']!,
          _preferredSampleRateMeta,
        ),
      );
    }
    if (data.containsKey('confidence_threshold')) {
      context.handle(
        _confidenceThresholdMeta,
        confidenceThreshold.isAcceptableOrUnknown(
          data['confidence_threshold']!,
          _confidenceThresholdMeta,
        ),
      );
    }
    if (data.containsKey('transposition_semitones')) {
      context.handle(
        _transpositionSemitonesMeta,
        transpositionSemitones.isAcceptableOrUnknown(
          data['transposition_semitones']!,
          _transpositionSemitonesMeta,
        ),
      );
    }
    if (data.containsKey('min_amplitude')) {
      context.handle(
        _minAmplitudeMeta,
        minAmplitude.isAcceptableOrUnknown(
          data['min_amplitude']!,
          _minAmplitudeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Instrument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Instrument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      minMidi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_midi'],
      )!,
      maxMidi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_midi'],
      )!,
      strategy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}strategy'],
      )!,
      expectedPolyphony: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_polyphony'],
      )!,
      preferredSampleRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}preferred_sample_rate'],
      )!,
      confidenceThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence_threshold'],
      )!,
      transpositionSemitones: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transposition_semitones'],
      )!,
      minAmplitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_amplitude'],
      )!,
    );
  }

  @override
  $InstrumentsTable createAlias(String alias) {
    return $InstrumentsTable(attachedDatabase, alias);
  }
}

class Instrument extends DataClass implements Insertable<Instrument> {
  final String id;
  final String name;
  final int minMidi;
  final int maxMidi;
  final String strategy;
  final int expectedPolyphony;
  final int preferredSampleRate;
  final double confidenceThreshold;
  final int transpositionSemitones;
  final double minAmplitude;
  const Instrument({
    required this.id,
    required this.name,
    required this.minMidi,
    required this.maxMidi,
    required this.strategy,
    required this.expectedPolyphony,
    required this.preferredSampleRate,
    required this.confidenceThreshold,
    required this.transpositionSemitones,
    required this.minAmplitude,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['min_midi'] = Variable<int>(minMidi);
    map['max_midi'] = Variable<int>(maxMidi);
    map['strategy'] = Variable<String>(strategy);
    map['expected_polyphony'] = Variable<int>(expectedPolyphony);
    map['preferred_sample_rate'] = Variable<int>(preferredSampleRate);
    map['confidence_threshold'] = Variable<double>(confidenceThreshold);
    map['transposition_semitones'] = Variable<int>(transpositionSemitones);
    map['min_amplitude'] = Variable<double>(minAmplitude);
    return map;
  }

  InstrumentsCompanion toCompanion(bool nullToAbsent) {
    return InstrumentsCompanion(
      id: Value(id),
      name: Value(name),
      minMidi: Value(minMidi),
      maxMidi: Value(maxMidi),
      strategy: Value(strategy),
      expectedPolyphony: Value(expectedPolyphony),
      preferredSampleRate: Value(preferredSampleRate),
      confidenceThreshold: Value(confidenceThreshold),
      transpositionSemitones: Value(transpositionSemitones),
      minAmplitude: Value(minAmplitude),
    );
  }

  factory Instrument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Instrument(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      minMidi: serializer.fromJson<int>(json['minMidi']),
      maxMidi: serializer.fromJson<int>(json['maxMidi']),
      strategy: serializer.fromJson<String>(json['strategy']),
      expectedPolyphony: serializer.fromJson<int>(json['expectedPolyphony']),
      preferredSampleRate: serializer.fromJson<int>(
        json['preferredSampleRate'],
      ),
      confidenceThreshold: serializer.fromJson<double>(
        json['confidenceThreshold'],
      ),
      transpositionSemitones: serializer.fromJson<int>(
        json['transpositionSemitones'],
      ),
      minAmplitude: serializer.fromJson<double>(json['minAmplitude']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'minMidi': serializer.toJson<int>(minMidi),
      'maxMidi': serializer.toJson<int>(maxMidi),
      'strategy': serializer.toJson<String>(strategy),
      'expectedPolyphony': serializer.toJson<int>(expectedPolyphony),
      'preferredSampleRate': serializer.toJson<int>(preferredSampleRate),
      'confidenceThreshold': serializer.toJson<double>(confidenceThreshold),
      'transpositionSemitones': serializer.toJson<int>(transpositionSemitones),
      'minAmplitude': serializer.toJson<double>(minAmplitude),
    };
  }

  Instrument copyWith({
    String? id,
    String? name,
    int? minMidi,
    int? maxMidi,
    String? strategy,
    int? expectedPolyphony,
    int? preferredSampleRate,
    double? confidenceThreshold,
    int? transpositionSemitones,
    double? minAmplitude,
  }) => Instrument(
    id: id ?? this.id,
    name: name ?? this.name,
    minMidi: minMidi ?? this.minMidi,
    maxMidi: maxMidi ?? this.maxMidi,
    strategy: strategy ?? this.strategy,
    expectedPolyphony: expectedPolyphony ?? this.expectedPolyphony,
    preferredSampleRate: preferredSampleRate ?? this.preferredSampleRate,
    confidenceThreshold: confidenceThreshold ?? this.confidenceThreshold,
    transpositionSemitones:
        transpositionSemitones ?? this.transpositionSemitones,
    minAmplitude: minAmplitude ?? this.minAmplitude,
  );
  Instrument copyWithCompanion(InstrumentsCompanion data) {
    return Instrument(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      minMidi: data.minMidi.present ? data.minMidi.value : this.minMidi,
      maxMidi: data.maxMidi.present ? data.maxMidi.value : this.maxMidi,
      strategy: data.strategy.present ? data.strategy.value : this.strategy,
      expectedPolyphony: data.expectedPolyphony.present
          ? data.expectedPolyphony.value
          : this.expectedPolyphony,
      preferredSampleRate: data.preferredSampleRate.present
          ? data.preferredSampleRate.value
          : this.preferredSampleRate,
      confidenceThreshold: data.confidenceThreshold.present
          ? data.confidenceThreshold.value
          : this.confidenceThreshold,
      transpositionSemitones: data.transpositionSemitones.present
          ? data.transpositionSemitones.value
          : this.transpositionSemitones,
      minAmplitude: data.minAmplitude.present
          ? data.minAmplitude.value
          : this.minAmplitude,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Instrument(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('minMidi: $minMidi, ')
          ..write('maxMidi: $maxMidi, ')
          ..write('strategy: $strategy, ')
          ..write('expectedPolyphony: $expectedPolyphony, ')
          ..write('preferredSampleRate: $preferredSampleRate, ')
          ..write('confidenceThreshold: $confidenceThreshold, ')
          ..write('transpositionSemitones: $transpositionSemitones, ')
          ..write('minAmplitude: $minAmplitude')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    minMidi,
    maxMidi,
    strategy,
    expectedPolyphony,
    preferredSampleRate,
    confidenceThreshold,
    transpositionSemitones,
    minAmplitude,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Instrument &&
          other.id == this.id &&
          other.name == this.name &&
          other.minMidi == this.minMidi &&
          other.maxMidi == this.maxMidi &&
          other.strategy == this.strategy &&
          other.expectedPolyphony == this.expectedPolyphony &&
          other.preferredSampleRate == this.preferredSampleRate &&
          other.confidenceThreshold == this.confidenceThreshold &&
          other.transpositionSemitones == this.transpositionSemitones &&
          other.minAmplitude == this.minAmplitude);
}

class InstrumentsCompanion extends UpdateCompanion<Instrument> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> minMidi;
  final Value<int> maxMidi;
  final Value<String> strategy;
  final Value<int> expectedPolyphony;
  final Value<int> preferredSampleRate;
  final Value<double> confidenceThreshold;
  final Value<int> transpositionSemitones;
  final Value<double> minAmplitude;
  final Value<int> rowid;
  const InstrumentsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.minMidi = const Value.absent(),
    this.maxMidi = const Value.absent(),
    this.strategy = const Value.absent(),
    this.expectedPolyphony = const Value.absent(),
    this.preferredSampleRate = const Value.absent(),
    this.confidenceThreshold = const Value.absent(),
    this.transpositionSemitones = const Value.absent(),
    this.minAmplitude = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstrumentsCompanion.insert({
    required String id,
    required String name,
    required int minMidi,
    required int maxMidi,
    required String strategy,
    this.expectedPolyphony = const Value.absent(),
    this.preferredSampleRate = const Value.absent(),
    this.confidenceThreshold = const Value.absent(),
    this.transpositionSemitones = const Value.absent(),
    this.minAmplitude = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       minMidi = Value(minMidi),
       maxMidi = Value(maxMidi),
       strategy = Value(strategy);
  static Insertable<Instrument> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? minMidi,
    Expression<int>? maxMidi,
    Expression<String>? strategy,
    Expression<int>? expectedPolyphony,
    Expression<int>? preferredSampleRate,
    Expression<double>? confidenceThreshold,
    Expression<int>? transpositionSemitones,
    Expression<double>? minAmplitude,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (minMidi != null) 'min_midi': minMidi,
      if (maxMidi != null) 'max_midi': maxMidi,
      if (strategy != null) 'strategy': strategy,
      if (expectedPolyphony != null) 'expected_polyphony': expectedPolyphony,
      if (preferredSampleRate != null)
        'preferred_sample_rate': preferredSampleRate,
      if (confidenceThreshold != null)
        'confidence_threshold': confidenceThreshold,
      if (transpositionSemitones != null)
        'transposition_semitones': transpositionSemitones,
      if (minAmplitude != null) 'min_amplitude': minAmplitude,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstrumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? minMidi,
    Value<int>? maxMidi,
    Value<String>? strategy,
    Value<int>? expectedPolyphony,
    Value<int>? preferredSampleRate,
    Value<double>? confidenceThreshold,
    Value<int>? transpositionSemitones,
    Value<double>? minAmplitude,
    Value<int>? rowid,
  }) {
    return InstrumentsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      minMidi: minMidi ?? this.minMidi,
      maxMidi: maxMidi ?? this.maxMidi,
      strategy: strategy ?? this.strategy,
      expectedPolyphony: expectedPolyphony ?? this.expectedPolyphony,
      preferredSampleRate: preferredSampleRate ?? this.preferredSampleRate,
      confidenceThreshold: confidenceThreshold ?? this.confidenceThreshold,
      transpositionSemitones:
          transpositionSemitones ?? this.transpositionSemitones,
      minAmplitude: minAmplitude ?? this.minAmplitude,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (minMidi.present) {
      map['min_midi'] = Variable<int>(minMidi.value);
    }
    if (maxMidi.present) {
      map['max_midi'] = Variable<int>(maxMidi.value);
    }
    if (strategy.present) {
      map['strategy'] = Variable<String>(strategy.value);
    }
    if (expectedPolyphony.present) {
      map['expected_polyphony'] = Variable<int>(expectedPolyphony.value);
    }
    if (preferredSampleRate.present) {
      map['preferred_sample_rate'] = Variable<int>(preferredSampleRate.value);
    }
    if (confidenceThreshold.present) {
      map['confidence_threshold'] = Variable<double>(confidenceThreshold.value);
    }
    if (transpositionSemitones.present) {
      map['transposition_semitones'] = Variable<int>(
        transpositionSemitones.value,
      );
    }
    if (minAmplitude.present) {
      map['min_amplitude'] = Variable<double>(minAmplitude.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstrumentsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('minMidi: $minMidi, ')
          ..write('maxMidi: $maxMidi, ')
          ..write('strategy: $strategy, ')
          ..write('expectedPolyphony: $expectedPolyphony, ')
          ..write('preferredSampleRate: $preferredSampleRate, ')
          ..write('confidenceThreshold: $confidenceThreshold, ')
          ..write('transpositionSemitones: $transpositionSemitones, ')
          ..write('minAmplitude: $minAmplitude, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PracticeSessionsTable extends PracticeSessions
    with TableInfo<$PracticeSessionsTable, PracticeSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PracticeSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scoreIdMeta = const VerificationMeta(
    'scoreId',
  );
  @override
  late final GeneratedColumn<String> scoreId = GeneratedColumn<String>(
    'score_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES scores (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _scoreTitleMeta = const VerificationMeta(
    'scoreTitle',
  );
  @override
  late final GeneratedColumn<String> scoreTitle = GeneratedColumn<String>(
    'score_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentIdMeta = const VerificationMeta(
    'instrumentId',
  );
  @override
  late final GeneratedColumn<String> instrumentId = GeneratedColumn<String>(
    'instrument_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentNameMeta = const VerificationMeta(
    'instrumentName',
  );
  @override
  late final GeneratedColumn<String> instrumentName = GeneratedColumn<String>(
    'instrument_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<double> durationSeconds = GeneratedColumn<double>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _expectedNotesMeta = const VerificationMeta(
    'expectedNotes',
  );
  @override
  late final GeneratedColumn<int> expectedNotes = GeneratedColumn<int>(
    'expected_notes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _correctNotesMeta = const VerificationMeta(
    'correctNotes',
  );
  @override
  late final GeneratedColumn<int> correctNotes = GeneratedColumn<int>(
    'correct_notes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _uncertainNotesMeta = const VerificationMeta(
    'uncertainNotes',
  );
  @override
  late final GeneratedColumn<int> uncertainNotes = GeneratedColumn<int>(
    'uncertain_notes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _missedNotesMeta = const VerificationMeta(
    'missedNotes',
  );
  @override
  late final GeneratedColumn<int> missedNotes = GeneratedColumn<int>(
    'missed_notes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _incorrectNotesMeta = const VerificationMeta(
    'incorrectNotes',
  );
  @override
  late final GeneratedColumn<int> incorrectNotes = GeneratedColumn<int>(
    'incorrect_notes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _accuracyPercentMeta = const VerificationMeta(
    'accuracyPercent',
  );
  @override
  late final GeneratedColumn<double> accuracyPercent = GeneratedColumn<double>(
    'accuracy_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timingMeanAbsMsMeta = const VerificationMeta(
    'timingMeanAbsMs',
  );
  @override
  late final GeneratedColumn<double> timingMeanAbsMs = GeneratedColumn<double>(
    'timing_mean_abs_ms',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timingStdDevMsMeta = const VerificationMeta(
    'timingStdDevMs',
  );
  @override
  late final GeneratedColumn<double> timingStdDevMs = GeneratedColumn<double>(
    'timing_std_dev_ms',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    scoreId,
    scoreTitle,
    instrumentId,
    instrumentName,
    startedAt,
    endedAt,
    durationSeconds,
    expectedNotes,
    correctNotes,
    uncertainNotes,
    missedNotes,
    incorrectNotes,
    accuracyPercent,
    timingMeanAbsMs,
    timingStdDevMs,
    completed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'practice_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PracticeSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('score_id')) {
      context.handle(
        _scoreIdMeta,
        scoreId.isAcceptableOrUnknown(data['score_id']!, _scoreIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreIdMeta);
    }
    if (data.containsKey('score_title')) {
      context.handle(
        _scoreTitleMeta,
        scoreTitle.isAcceptableOrUnknown(data['score_title']!, _scoreTitleMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreTitleMeta);
    }
    if (data.containsKey('instrument_id')) {
      context.handle(
        _instrumentIdMeta,
        instrumentId.isAcceptableOrUnknown(
          data['instrument_id']!,
          _instrumentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentIdMeta);
    }
    if (data.containsKey('instrument_name')) {
      context.handle(
        _instrumentNameMeta,
        instrumentName.isAcceptableOrUnknown(
          data['instrument_name']!,
          _instrumentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentNameMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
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
    if (data.containsKey('expected_notes')) {
      context.handle(
        _expectedNotesMeta,
        expectedNotes.isAcceptableOrUnknown(
          data['expected_notes']!,
          _expectedNotesMeta,
        ),
      );
    }
    if (data.containsKey('correct_notes')) {
      context.handle(
        _correctNotesMeta,
        correctNotes.isAcceptableOrUnknown(
          data['correct_notes']!,
          _correctNotesMeta,
        ),
      );
    }
    if (data.containsKey('uncertain_notes')) {
      context.handle(
        _uncertainNotesMeta,
        uncertainNotes.isAcceptableOrUnknown(
          data['uncertain_notes']!,
          _uncertainNotesMeta,
        ),
      );
    }
    if (data.containsKey('missed_notes')) {
      context.handle(
        _missedNotesMeta,
        missedNotes.isAcceptableOrUnknown(
          data['missed_notes']!,
          _missedNotesMeta,
        ),
      );
    }
    if (data.containsKey('incorrect_notes')) {
      context.handle(
        _incorrectNotesMeta,
        incorrectNotes.isAcceptableOrUnknown(
          data['incorrect_notes']!,
          _incorrectNotesMeta,
        ),
      );
    }
    if (data.containsKey('accuracy_percent')) {
      context.handle(
        _accuracyPercentMeta,
        accuracyPercent.isAcceptableOrUnknown(
          data['accuracy_percent']!,
          _accuracyPercentMeta,
        ),
      );
    }
    if (data.containsKey('timing_mean_abs_ms')) {
      context.handle(
        _timingMeanAbsMsMeta,
        timingMeanAbsMs.isAcceptableOrUnknown(
          data['timing_mean_abs_ms']!,
          _timingMeanAbsMsMeta,
        ),
      );
    }
    if (data.containsKey('timing_std_dev_ms')) {
      context.handle(
        _timingStdDevMsMeta,
        timingStdDevMs.isAcceptableOrUnknown(
          data['timing_std_dev_ms']!,
          _timingStdDevMsMeta,
        ),
      );
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PracticeSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PracticeSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      scoreId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}score_id'],
      )!,
      scoreTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}score_title'],
      )!,
      instrumentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_id'],
      )!,
      instrumentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_name'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}duration_seconds'],
      )!,
      expectedNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_notes'],
      )!,
      correctNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_notes'],
      )!,
      uncertainNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uncertain_notes'],
      )!,
      missedNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}missed_notes'],
      )!,
      incorrectNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}incorrect_notes'],
      )!,
      accuracyPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy_percent'],
      )!,
      timingMeanAbsMs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}timing_mean_abs_ms'],
      )!,
      timingStdDevMs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}timing_std_dev_ms'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
    );
  }

  @override
  $PracticeSessionsTable createAlias(String alias) {
    return $PracticeSessionsTable(attachedDatabase, alias);
  }
}

class PracticeSession extends DataClass implements Insertable<PracticeSession> {
  final String id;
  final String scoreId;
  final String scoreTitle;
  final String instrumentId;
  final String instrumentName;
  final DateTime startedAt;
  final DateTime endedAt;
  final double durationSeconds;
  final int expectedNotes;
  final int correctNotes;
  final int uncertainNotes;
  final int missedNotes;
  final int incorrectNotes;
  final double accuracyPercent;
  final double timingMeanAbsMs;
  final double timingStdDevMs;
  final bool completed;
  const PracticeSession({
    required this.id,
    required this.scoreId,
    required this.scoreTitle,
    required this.instrumentId,
    required this.instrumentName,
    required this.startedAt,
    required this.endedAt,
    required this.durationSeconds,
    required this.expectedNotes,
    required this.correctNotes,
    required this.uncertainNotes,
    required this.missedNotes,
    required this.incorrectNotes,
    required this.accuracyPercent,
    required this.timingMeanAbsMs,
    required this.timingStdDevMs,
    required this.completed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['score_id'] = Variable<String>(scoreId);
    map['score_title'] = Variable<String>(scoreTitle);
    map['instrument_id'] = Variable<String>(instrumentId);
    map['instrument_name'] = Variable<String>(instrumentName);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['ended_at'] = Variable<DateTime>(endedAt);
    map['duration_seconds'] = Variable<double>(durationSeconds);
    map['expected_notes'] = Variable<int>(expectedNotes);
    map['correct_notes'] = Variable<int>(correctNotes);
    map['uncertain_notes'] = Variable<int>(uncertainNotes);
    map['missed_notes'] = Variable<int>(missedNotes);
    map['incorrect_notes'] = Variable<int>(incorrectNotes);
    map['accuracy_percent'] = Variable<double>(accuracyPercent);
    map['timing_mean_abs_ms'] = Variable<double>(timingMeanAbsMs);
    map['timing_std_dev_ms'] = Variable<double>(timingStdDevMs);
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  PracticeSessionsCompanion toCompanion(bool nullToAbsent) {
    return PracticeSessionsCompanion(
      id: Value(id),
      scoreId: Value(scoreId),
      scoreTitle: Value(scoreTitle),
      instrumentId: Value(instrumentId),
      instrumentName: Value(instrumentName),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      durationSeconds: Value(durationSeconds),
      expectedNotes: Value(expectedNotes),
      correctNotes: Value(correctNotes),
      uncertainNotes: Value(uncertainNotes),
      missedNotes: Value(missedNotes),
      incorrectNotes: Value(incorrectNotes),
      accuracyPercent: Value(accuracyPercent),
      timingMeanAbsMs: Value(timingMeanAbsMs),
      timingStdDevMs: Value(timingStdDevMs),
      completed: Value(completed),
    );
  }

  factory PracticeSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PracticeSession(
      id: serializer.fromJson<String>(json['id']),
      scoreId: serializer.fromJson<String>(json['scoreId']),
      scoreTitle: serializer.fromJson<String>(json['scoreTitle']),
      instrumentId: serializer.fromJson<String>(json['instrumentId']),
      instrumentName: serializer.fromJson<String>(json['instrumentName']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime>(json['endedAt']),
      durationSeconds: serializer.fromJson<double>(json['durationSeconds']),
      expectedNotes: serializer.fromJson<int>(json['expectedNotes']),
      correctNotes: serializer.fromJson<int>(json['correctNotes']),
      uncertainNotes: serializer.fromJson<int>(json['uncertainNotes']),
      missedNotes: serializer.fromJson<int>(json['missedNotes']),
      incorrectNotes: serializer.fromJson<int>(json['incorrectNotes']),
      accuracyPercent: serializer.fromJson<double>(json['accuracyPercent']),
      timingMeanAbsMs: serializer.fromJson<double>(json['timingMeanAbsMs']),
      timingStdDevMs: serializer.fromJson<double>(json['timingStdDevMs']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scoreId': serializer.toJson<String>(scoreId),
      'scoreTitle': serializer.toJson<String>(scoreTitle),
      'instrumentId': serializer.toJson<String>(instrumentId),
      'instrumentName': serializer.toJson<String>(instrumentName),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime>(endedAt),
      'durationSeconds': serializer.toJson<double>(durationSeconds),
      'expectedNotes': serializer.toJson<int>(expectedNotes),
      'correctNotes': serializer.toJson<int>(correctNotes),
      'uncertainNotes': serializer.toJson<int>(uncertainNotes),
      'missedNotes': serializer.toJson<int>(missedNotes),
      'incorrectNotes': serializer.toJson<int>(incorrectNotes),
      'accuracyPercent': serializer.toJson<double>(accuracyPercent),
      'timingMeanAbsMs': serializer.toJson<double>(timingMeanAbsMs),
      'timingStdDevMs': serializer.toJson<double>(timingStdDevMs),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  PracticeSession copyWith({
    String? id,
    String? scoreId,
    String? scoreTitle,
    String? instrumentId,
    String? instrumentName,
    DateTime? startedAt,
    DateTime? endedAt,
    double? durationSeconds,
    int? expectedNotes,
    int? correctNotes,
    int? uncertainNotes,
    int? missedNotes,
    int? incorrectNotes,
    double? accuracyPercent,
    double? timingMeanAbsMs,
    double? timingStdDevMs,
    bool? completed,
  }) => PracticeSession(
    id: id ?? this.id,
    scoreId: scoreId ?? this.scoreId,
    scoreTitle: scoreTitle ?? this.scoreTitle,
    instrumentId: instrumentId ?? this.instrumentId,
    instrumentName: instrumentName ?? this.instrumentName,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    expectedNotes: expectedNotes ?? this.expectedNotes,
    correctNotes: correctNotes ?? this.correctNotes,
    uncertainNotes: uncertainNotes ?? this.uncertainNotes,
    missedNotes: missedNotes ?? this.missedNotes,
    incorrectNotes: incorrectNotes ?? this.incorrectNotes,
    accuracyPercent: accuracyPercent ?? this.accuracyPercent,
    timingMeanAbsMs: timingMeanAbsMs ?? this.timingMeanAbsMs,
    timingStdDevMs: timingStdDevMs ?? this.timingStdDevMs,
    completed: completed ?? this.completed,
  );
  PracticeSession copyWithCompanion(PracticeSessionsCompanion data) {
    return PracticeSession(
      id: data.id.present ? data.id.value : this.id,
      scoreId: data.scoreId.present ? data.scoreId.value : this.scoreId,
      scoreTitle: data.scoreTitle.present
          ? data.scoreTitle.value
          : this.scoreTitle,
      instrumentId: data.instrumentId.present
          ? data.instrumentId.value
          : this.instrumentId,
      instrumentName: data.instrumentName.present
          ? data.instrumentName.value
          : this.instrumentName,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      expectedNotes: data.expectedNotes.present
          ? data.expectedNotes.value
          : this.expectedNotes,
      correctNotes: data.correctNotes.present
          ? data.correctNotes.value
          : this.correctNotes,
      uncertainNotes: data.uncertainNotes.present
          ? data.uncertainNotes.value
          : this.uncertainNotes,
      missedNotes: data.missedNotes.present
          ? data.missedNotes.value
          : this.missedNotes,
      incorrectNotes: data.incorrectNotes.present
          ? data.incorrectNotes.value
          : this.incorrectNotes,
      accuracyPercent: data.accuracyPercent.present
          ? data.accuracyPercent.value
          : this.accuracyPercent,
      timingMeanAbsMs: data.timingMeanAbsMs.present
          ? data.timingMeanAbsMs.value
          : this.timingMeanAbsMs,
      timingStdDevMs: data.timingStdDevMs.present
          ? data.timingStdDevMs.value
          : this.timingStdDevMs,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PracticeSession(')
          ..write('id: $id, ')
          ..write('scoreId: $scoreId, ')
          ..write('scoreTitle: $scoreTitle, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('instrumentName: $instrumentName, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('expectedNotes: $expectedNotes, ')
          ..write('correctNotes: $correctNotes, ')
          ..write('uncertainNotes: $uncertainNotes, ')
          ..write('missedNotes: $missedNotes, ')
          ..write('incorrectNotes: $incorrectNotes, ')
          ..write('accuracyPercent: $accuracyPercent, ')
          ..write('timingMeanAbsMs: $timingMeanAbsMs, ')
          ..write('timingStdDevMs: $timingStdDevMs, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    scoreId,
    scoreTitle,
    instrumentId,
    instrumentName,
    startedAt,
    endedAt,
    durationSeconds,
    expectedNotes,
    correctNotes,
    uncertainNotes,
    missedNotes,
    incorrectNotes,
    accuracyPercent,
    timingMeanAbsMs,
    timingStdDevMs,
    completed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PracticeSession &&
          other.id == this.id &&
          other.scoreId == this.scoreId &&
          other.scoreTitle == this.scoreTitle &&
          other.instrumentId == this.instrumentId &&
          other.instrumentName == this.instrumentName &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.durationSeconds == this.durationSeconds &&
          other.expectedNotes == this.expectedNotes &&
          other.correctNotes == this.correctNotes &&
          other.uncertainNotes == this.uncertainNotes &&
          other.missedNotes == this.missedNotes &&
          other.incorrectNotes == this.incorrectNotes &&
          other.accuracyPercent == this.accuracyPercent &&
          other.timingMeanAbsMs == this.timingMeanAbsMs &&
          other.timingStdDevMs == this.timingStdDevMs &&
          other.completed == this.completed);
}

class PracticeSessionsCompanion extends UpdateCompanion<PracticeSession> {
  final Value<String> id;
  final Value<String> scoreId;
  final Value<String> scoreTitle;
  final Value<String> instrumentId;
  final Value<String> instrumentName;
  final Value<DateTime> startedAt;
  final Value<DateTime> endedAt;
  final Value<double> durationSeconds;
  final Value<int> expectedNotes;
  final Value<int> correctNotes;
  final Value<int> uncertainNotes;
  final Value<int> missedNotes;
  final Value<int> incorrectNotes;
  final Value<double> accuracyPercent;
  final Value<double> timingMeanAbsMs;
  final Value<double> timingStdDevMs;
  final Value<bool> completed;
  final Value<int> rowid;
  const PracticeSessionsCompanion({
    this.id = const Value.absent(),
    this.scoreId = const Value.absent(),
    this.scoreTitle = const Value.absent(),
    this.instrumentId = const Value.absent(),
    this.instrumentName = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.expectedNotes = const Value.absent(),
    this.correctNotes = const Value.absent(),
    this.uncertainNotes = const Value.absent(),
    this.missedNotes = const Value.absent(),
    this.incorrectNotes = const Value.absent(),
    this.accuracyPercent = const Value.absent(),
    this.timingMeanAbsMs = const Value.absent(),
    this.timingStdDevMs = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PracticeSessionsCompanion.insert({
    required String id,
    required String scoreId,
    required String scoreTitle,
    required String instrumentId,
    required String instrumentName,
    required DateTime startedAt,
    required DateTime endedAt,
    this.durationSeconds = const Value.absent(),
    this.expectedNotes = const Value.absent(),
    this.correctNotes = const Value.absent(),
    this.uncertainNotes = const Value.absent(),
    this.missedNotes = const Value.absent(),
    this.incorrectNotes = const Value.absent(),
    this.accuracyPercent = const Value.absent(),
    this.timingMeanAbsMs = const Value.absent(),
    this.timingStdDevMs = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       scoreId = Value(scoreId),
       scoreTitle = Value(scoreTitle),
       instrumentId = Value(instrumentId),
       instrumentName = Value(instrumentName),
       startedAt = Value(startedAt),
       endedAt = Value(endedAt);
  static Insertable<PracticeSession> custom({
    Expression<String>? id,
    Expression<String>? scoreId,
    Expression<String>? scoreTitle,
    Expression<String>? instrumentId,
    Expression<String>? instrumentName,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<double>? durationSeconds,
    Expression<int>? expectedNotes,
    Expression<int>? correctNotes,
    Expression<int>? uncertainNotes,
    Expression<int>? missedNotes,
    Expression<int>? incorrectNotes,
    Expression<double>? accuracyPercent,
    Expression<double>? timingMeanAbsMs,
    Expression<double>? timingStdDevMs,
    Expression<bool>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scoreId != null) 'score_id': scoreId,
      if (scoreTitle != null) 'score_title': scoreTitle,
      if (instrumentId != null) 'instrument_id': instrumentId,
      if (instrumentName != null) 'instrument_name': instrumentName,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (expectedNotes != null) 'expected_notes': expectedNotes,
      if (correctNotes != null) 'correct_notes': correctNotes,
      if (uncertainNotes != null) 'uncertain_notes': uncertainNotes,
      if (missedNotes != null) 'missed_notes': missedNotes,
      if (incorrectNotes != null) 'incorrect_notes': incorrectNotes,
      if (accuracyPercent != null) 'accuracy_percent': accuracyPercent,
      if (timingMeanAbsMs != null) 'timing_mean_abs_ms': timingMeanAbsMs,
      if (timingStdDevMs != null) 'timing_std_dev_ms': timingStdDevMs,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PracticeSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? scoreId,
    Value<String>? scoreTitle,
    Value<String>? instrumentId,
    Value<String>? instrumentName,
    Value<DateTime>? startedAt,
    Value<DateTime>? endedAt,
    Value<double>? durationSeconds,
    Value<int>? expectedNotes,
    Value<int>? correctNotes,
    Value<int>? uncertainNotes,
    Value<int>? missedNotes,
    Value<int>? incorrectNotes,
    Value<double>? accuracyPercent,
    Value<double>? timingMeanAbsMs,
    Value<double>? timingStdDevMs,
    Value<bool>? completed,
    Value<int>? rowid,
  }) {
    return PracticeSessionsCompanion(
      id: id ?? this.id,
      scoreId: scoreId ?? this.scoreId,
      scoreTitle: scoreTitle ?? this.scoreTitle,
      instrumentId: instrumentId ?? this.instrumentId,
      instrumentName: instrumentName ?? this.instrumentName,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      expectedNotes: expectedNotes ?? this.expectedNotes,
      correctNotes: correctNotes ?? this.correctNotes,
      uncertainNotes: uncertainNotes ?? this.uncertainNotes,
      missedNotes: missedNotes ?? this.missedNotes,
      incorrectNotes: incorrectNotes ?? this.incorrectNotes,
      accuracyPercent: accuracyPercent ?? this.accuracyPercent,
      timingMeanAbsMs: timingMeanAbsMs ?? this.timingMeanAbsMs,
      timingStdDevMs: timingStdDevMs ?? this.timingStdDevMs,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scoreId.present) {
      map['score_id'] = Variable<String>(scoreId.value);
    }
    if (scoreTitle.present) {
      map['score_title'] = Variable<String>(scoreTitle.value);
    }
    if (instrumentId.present) {
      map['instrument_id'] = Variable<String>(instrumentId.value);
    }
    if (instrumentName.present) {
      map['instrument_name'] = Variable<String>(instrumentName.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<double>(durationSeconds.value);
    }
    if (expectedNotes.present) {
      map['expected_notes'] = Variable<int>(expectedNotes.value);
    }
    if (correctNotes.present) {
      map['correct_notes'] = Variable<int>(correctNotes.value);
    }
    if (uncertainNotes.present) {
      map['uncertain_notes'] = Variable<int>(uncertainNotes.value);
    }
    if (missedNotes.present) {
      map['missed_notes'] = Variable<int>(missedNotes.value);
    }
    if (incorrectNotes.present) {
      map['incorrect_notes'] = Variable<int>(incorrectNotes.value);
    }
    if (accuracyPercent.present) {
      map['accuracy_percent'] = Variable<double>(accuracyPercent.value);
    }
    if (timingMeanAbsMs.present) {
      map['timing_mean_abs_ms'] = Variable<double>(timingMeanAbsMs.value);
    }
    if (timingStdDevMs.present) {
      map['timing_std_dev_ms'] = Variable<double>(timingStdDevMs.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PracticeSessionsCompanion(')
          ..write('id: $id, ')
          ..write('scoreId: $scoreId, ')
          ..write('scoreTitle: $scoreTitle, ')
          ..write('instrumentId: $instrumentId, ')
          ..write('instrumentName: $instrumentName, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('expectedNotes: $expectedNotes, ')
          ..write('correctNotes: $correctNotes, ')
          ..write('uncertainNotes: $uncertainNotes, ')
          ..write('missedNotes: $missedNotes, ')
          ..write('incorrectNotes: $incorrectNotes, ')
          ..write('accuracyPercent: $accuracyPercent, ')
          ..write('timingMeanAbsMs: $timingMeanAbsMs, ')
          ..write('timingStdDevMs: $timingStdDevMs, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PracticeEventsTable extends PracticeEvents
    with TableInfo<$PracticeEventsTable, PracticeEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PracticeEventsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES practice_sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _expectedNoteIdMeta = const VerificationMeta(
    'expectedNoteId',
  );
  @override
  late final GeneratedColumn<String> expectedNoteId = GeneratedColumn<String>(
    'expected_note_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedMidiMeta = const VerificationMeta(
    'expectedMidi',
  );
  @override
  late final GeneratedColumn<int> expectedMidi = GeneratedColumn<int>(
    'expected_midi',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detectedMidisMeta = const VerificationMeta(
    'detectedMidis',
  );
  @override
  late final GeneratedColumn<String> detectedMidis = GeneratedColumn<String>(
    'detected_midis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timingErrorMsMeta = const VerificationMeta(
    'timingErrorMs',
  );
  @override
  late final GeneratedColumn<double> timingErrorMs = GeneratedColumn<double>(
    'timing_error_ms',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _measureNumberMeta = const VerificationMeta(
    'measureNumber',
  );
  @override
  late final GeneratedColumn<int> measureNumber = GeneratedColumn<int>(
    'measure_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _stepIndexMeta = const VerificationMeta(
    'stepIndex',
  );
  @override
  late final GeneratedColumn<int> stepIndex = GeneratedColumn<int>(
    'step_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timestampUsMeta = const VerificationMeta(
    'timestampUs',
  );
  @override
  late final GeneratedColumn<int> timestampUs = GeneratedColumn<int>(
    'timestamp_us',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    expectedNoteId,
    expectedMidi,
    detectedMidis,
    status,
    confidence,
    timingErrorMs,
    measureNumber,
    stepIndex,
    timestampUs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'practice_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<PracticeEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('expected_note_id')) {
      context.handle(
        _expectedNoteIdMeta,
        expectedNoteId.isAcceptableOrUnknown(
          data['expected_note_id']!,
          _expectedNoteIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedNoteIdMeta);
    }
    if (data.containsKey('expected_midi')) {
      context.handle(
        _expectedMidiMeta,
        expectedMidi.isAcceptableOrUnknown(
          data['expected_midi']!,
          _expectedMidiMeta,
        ),
      );
    }
    if (data.containsKey('detected_midis')) {
      context.handle(
        _detectedMidisMeta,
        detectedMidis.isAcceptableOrUnknown(
          data['detected_midis']!,
          _detectedMidisMeta,
        ),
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
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('timing_error_ms')) {
      context.handle(
        _timingErrorMsMeta,
        timingErrorMs.isAcceptableOrUnknown(
          data['timing_error_ms']!,
          _timingErrorMsMeta,
        ),
      );
    }
    if (data.containsKey('measure_number')) {
      context.handle(
        _measureNumberMeta,
        measureNumber.isAcceptableOrUnknown(
          data['measure_number']!,
          _measureNumberMeta,
        ),
      );
    }
    if (data.containsKey('step_index')) {
      context.handle(
        _stepIndexMeta,
        stepIndex.isAcceptableOrUnknown(data['step_index']!, _stepIndexMeta),
      );
    }
    if (data.containsKey('timestamp_us')) {
      context.handle(
        _timestampUsMeta,
        timestampUs.isAcceptableOrUnknown(
          data['timestamp_us']!,
          _timestampUsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PracticeEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PracticeEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      expectedNoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expected_note_id'],
      )!,
      expectedMidi: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_midi'],
      ),
      detectedMidis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detected_midis'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      timingErrorMs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}timing_error_ms'],
      )!,
      measureNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}measure_number'],
      )!,
      stepIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step_index'],
      )!,
      timestampUs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_us'],
      )!,
    );
  }

  @override
  $PracticeEventsTable createAlias(String alias) {
    return $PracticeEventsTable(attachedDatabase, alias);
  }
}

class PracticeEvent extends DataClass implements Insertable<PracticeEvent> {
  final int id;
  final String sessionId;
  final String expectedNoteId;
  final int? expectedMidi;
  final String detectedMidis;
  final String status;
  final double confidence;
  final double timingErrorMs;
  final int measureNumber;
  final int stepIndex;
  final int timestampUs;
  const PracticeEvent({
    required this.id,
    required this.sessionId,
    required this.expectedNoteId,
    this.expectedMidi,
    required this.detectedMidis,
    required this.status,
    required this.confidence,
    required this.timingErrorMs,
    required this.measureNumber,
    required this.stepIndex,
    required this.timestampUs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['expected_note_id'] = Variable<String>(expectedNoteId);
    if (!nullToAbsent || expectedMidi != null) {
      map['expected_midi'] = Variable<int>(expectedMidi);
    }
    map['detected_midis'] = Variable<String>(detectedMidis);
    map['status'] = Variable<String>(status);
    map['confidence'] = Variable<double>(confidence);
    map['timing_error_ms'] = Variable<double>(timingErrorMs);
    map['measure_number'] = Variable<int>(measureNumber);
    map['step_index'] = Variable<int>(stepIndex);
    map['timestamp_us'] = Variable<int>(timestampUs);
    return map;
  }

  PracticeEventsCompanion toCompanion(bool nullToAbsent) {
    return PracticeEventsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      expectedNoteId: Value(expectedNoteId),
      expectedMidi: expectedMidi == null && nullToAbsent
          ? const Value.absent()
          : Value(expectedMidi),
      detectedMidis: Value(detectedMidis),
      status: Value(status),
      confidence: Value(confidence),
      timingErrorMs: Value(timingErrorMs),
      measureNumber: Value(measureNumber),
      stepIndex: Value(stepIndex),
      timestampUs: Value(timestampUs),
    );
  }

  factory PracticeEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PracticeEvent(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      expectedNoteId: serializer.fromJson<String>(json['expectedNoteId']),
      expectedMidi: serializer.fromJson<int?>(json['expectedMidi']),
      detectedMidis: serializer.fromJson<String>(json['detectedMidis']),
      status: serializer.fromJson<String>(json['status']),
      confidence: serializer.fromJson<double>(json['confidence']),
      timingErrorMs: serializer.fromJson<double>(json['timingErrorMs']),
      measureNumber: serializer.fromJson<int>(json['measureNumber']),
      stepIndex: serializer.fromJson<int>(json['stepIndex']),
      timestampUs: serializer.fromJson<int>(json['timestampUs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'expectedNoteId': serializer.toJson<String>(expectedNoteId),
      'expectedMidi': serializer.toJson<int?>(expectedMidi),
      'detectedMidis': serializer.toJson<String>(detectedMidis),
      'status': serializer.toJson<String>(status),
      'confidence': serializer.toJson<double>(confidence),
      'timingErrorMs': serializer.toJson<double>(timingErrorMs),
      'measureNumber': serializer.toJson<int>(measureNumber),
      'stepIndex': serializer.toJson<int>(stepIndex),
      'timestampUs': serializer.toJson<int>(timestampUs),
    };
  }

  PracticeEvent copyWith({
    int? id,
    String? sessionId,
    String? expectedNoteId,
    Value<int?> expectedMidi = const Value.absent(),
    String? detectedMidis,
    String? status,
    double? confidence,
    double? timingErrorMs,
    int? measureNumber,
    int? stepIndex,
    int? timestampUs,
  }) => PracticeEvent(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    expectedNoteId: expectedNoteId ?? this.expectedNoteId,
    expectedMidi: expectedMidi.present ? expectedMidi.value : this.expectedMidi,
    detectedMidis: detectedMidis ?? this.detectedMidis,
    status: status ?? this.status,
    confidence: confidence ?? this.confidence,
    timingErrorMs: timingErrorMs ?? this.timingErrorMs,
    measureNumber: measureNumber ?? this.measureNumber,
    stepIndex: stepIndex ?? this.stepIndex,
    timestampUs: timestampUs ?? this.timestampUs,
  );
  PracticeEvent copyWithCompanion(PracticeEventsCompanion data) {
    return PracticeEvent(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      expectedNoteId: data.expectedNoteId.present
          ? data.expectedNoteId.value
          : this.expectedNoteId,
      expectedMidi: data.expectedMidi.present
          ? data.expectedMidi.value
          : this.expectedMidi,
      detectedMidis: data.detectedMidis.present
          ? data.detectedMidis.value
          : this.detectedMidis,
      status: data.status.present ? data.status.value : this.status,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      timingErrorMs: data.timingErrorMs.present
          ? data.timingErrorMs.value
          : this.timingErrorMs,
      measureNumber: data.measureNumber.present
          ? data.measureNumber.value
          : this.measureNumber,
      stepIndex: data.stepIndex.present ? data.stepIndex.value : this.stepIndex,
      timestampUs: data.timestampUs.present
          ? data.timestampUs.value
          : this.timestampUs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PracticeEvent(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('expectedNoteId: $expectedNoteId, ')
          ..write('expectedMidi: $expectedMidi, ')
          ..write('detectedMidis: $detectedMidis, ')
          ..write('status: $status, ')
          ..write('confidence: $confidence, ')
          ..write('timingErrorMs: $timingErrorMs, ')
          ..write('measureNumber: $measureNumber, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('timestampUs: $timestampUs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    expectedNoteId,
    expectedMidi,
    detectedMidis,
    status,
    confidence,
    timingErrorMs,
    measureNumber,
    stepIndex,
    timestampUs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PracticeEvent &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.expectedNoteId == this.expectedNoteId &&
          other.expectedMidi == this.expectedMidi &&
          other.detectedMidis == this.detectedMidis &&
          other.status == this.status &&
          other.confidence == this.confidence &&
          other.timingErrorMs == this.timingErrorMs &&
          other.measureNumber == this.measureNumber &&
          other.stepIndex == this.stepIndex &&
          other.timestampUs == this.timestampUs);
}

class PracticeEventsCompanion extends UpdateCompanion<PracticeEvent> {
  final Value<int> id;
  final Value<String> sessionId;
  final Value<String> expectedNoteId;
  final Value<int?> expectedMidi;
  final Value<String> detectedMidis;
  final Value<String> status;
  final Value<double> confidence;
  final Value<double> timingErrorMs;
  final Value<int> measureNumber;
  final Value<int> stepIndex;
  final Value<int> timestampUs;
  const PracticeEventsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.expectedNoteId = const Value.absent(),
    this.expectedMidi = const Value.absent(),
    this.detectedMidis = const Value.absent(),
    this.status = const Value.absent(),
    this.confidence = const Value.absent(),
    this.timingErrorMs = const Value.absent(),
    this.measureNumber = const Value.absent(),
    this.stepIndex = const Value.absent(),
    this.timestampUs = const Value.absent(),
  });
  PracticeEventsCompanion.insert({
    this.id = const Value.absent(),
    required String sessionId,
    required String expectedNoteId,
    this.expectedMidi = const Value.absent(),
    this.detectedMidis = const Value.absent(),
    required String status,
    this.confidence = const Value.absent(),
    this.timingErrorMs = const Value.absent(),
    this.measureNumber = const Value.absent(),
    this.stepIndex = const Value.absent(),
    this.timestampUs = const Value.absent(),
  }) : sessionId = Value(sessionId),
       expectedNoteId = Value(expectedNoteId),
       status = Value(status);
  static Insertable<PracticeEvent> custom({
    Expression<int>? id,
    Expression<String>? sessionId,
    Expression<String>? expectedNoteId,
    Expression<int>? expectedMidi,
    Expression<String>? detectedMidis,
    Expression<String>? status,
    Expression<double>? confidence,
    Expression<double>? timingErrorMs,
    Expression<int>? measureNumber,
    Expression<int>? stepIndex,
    Expression<int>? timestampUs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (expectedNoteId != null) 'expected_note_id': expectedNoteId,
      if (expectedMidi != null) 'expected_midi': expectedMidi,
      if (detectedMidis != null) 'detected_midis': detectedMidis,
      if (status != null) 'status': status,
      if (confidence != null) 'confidence': confidence,
      if (timingErrorMs != null) 'timing_error_ms': timingErrorMs,
      if (measureNumber != null) 'measure_number': measureNumber,
      if (stepIndex != null) 'step_index': stepIndex,
      if (timestampUs != null) 'timestamp_us': timestampUs,
    });
  }

  PracticeEventsCompanion copyWith({
    Value<int>? id,
    Value<String>? sessionId,
    Value<String>? expectedNoteId,
    Value<int?>? expectedMidi,
    Value<String>? detectedMidis,
    Value<String>? status,
    Value<double>? confidence,
    Value<double>? timingErrorMs,
    Value<int>? measureNumber,
    Value<int>? stepIndex,
    Value<int>? timestampUs,
  }) {
    return PracticeEventsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      expectedNoteId: expectedNoteId ?? this.expectedNoteId,
      expectedMidi: expectedMidi ?? this.expectedMidi,
      detectedMidis: detectedMidis ?? this.detectedMidis,
      status: status ?? this.status,
      confidence: confidence ?? this.confidence,
      timingErrorMs: timingErrorMs ?? this.timingErrorMs,
      measureNumber: measureNumber ?? this.measureNumber,
      stepIndex: stepIndex ?? this.stepIndex,
      timestampUs: timestampUs ?? this.timestampUs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (expectedNoteId.present) {
      map['expected_note_id'] = Variable<String>(expectedNoteId.value);
    }
    if (expectedMidi.present) {
      map['expected_midi'] = Variable<int>(expectedMidi.value);
    }
    if (detectedMidis.present) {
      map['detected_midis'] = Variable<String>(detectedMidis.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (timingErrorMs.present) {
      map['timing_error_ms'] = Variable<double>(timingErrorMs.value);
    }
    if (measureNumber.present) {
      map['measure_number'] = Variable<int>(measureNumber.value);
    }
    if (stepIndex.present) {
      map['step_index'] = Variable<int>(stepIndex.value);
    }
    if (timestampUs.present) {
      map['timestamp_us'] = Variable<int>(timestampUs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PracticeEventsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('expectedNoteId: $expectedNoteId, ')
          ..write('expectedMidi: $expectedMidi, ')
          ..write('detectedMidis: $detectedMidis, ')
          ..write('status: $status, ')
          ..write('confidence: $confidence, ')
          ..write('timingErrorMs: $timingErrorMs, ')
          ..write('measureNumber: $measureNumber, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('timestampUs: $timestampUs')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ScoresTable scores = $ScoresTable(this);
  late final $ScorePartsTable scoreParts = $ScorePartsTable(this);
  late final $ScoreMeasuresTable scoreMeasures = $ScoreMeasuresTable(this);
  late final $ScoreNotesTable scoreNotes = $ScoreNotesTable(this);
  late final $InstrumentsTable instruments = $InstrumentsTable(this);
  late final $PracticeSessionsTable practiceSessions = $PracticeSessionsTable(
    this,
  );
  late final $PracticeEventsTable practiceEvents = $PracticeEventsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    scores,
    scoreParts,
    scoreMeasures,
    scoreNotes,
    instruments,
    practiceSessions,
    practiceEvents,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'scores',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('score_parts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'scores',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('score_measures', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'scores',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('score_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'scores',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('practice_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'practice_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('practice_events', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ScoresTableCreateCompanionBuilder =
    ScoresCompanion Function({
      required String id,
      required String title,
      Value<String> composer,
      Value<String> format,
      Value<double> tempo,
      Value<double> totalBeats,
      Value<int> measureCount,
      Value<int> partCount,
      Value<int> timeSignatureNumerator,
      Value<int> timeSignatureDenominator,
      Value<int> keyFifths,
      Value<String> keyMode,
      Value<String?> sourcePath,
      Value<String?> fileName,
      required DateTime importedAt,
      Value<DateTime?> lastPracticedAt,
      Value<int> practiceCount,
      Value<int> rowid,
    });
typedef $$ScoresTableUpdateCompanionBuilder =
    ScoresCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> composer,
      Value<String> format,
      Value<double> tempo,
      Value<double> totalBeats,
      Value<int> measureCount,
      Value<int> partCount,
      Value<int> timeSignatureNumerator,
      Value<int> timeSignatureDenominator,
      Value<int> keyFifths,
      Value<String> keyMode,
      Value<String?> sourcePath,
      Value<String?> fileName,
      Value<DateTime> importedAt,
      Value<DateTime?> lastPracticedAt,
      Value<int> practiceCount,
      Value<int> rowid,
    });

final class $$ScoresTableReferences
    extends BaseReferences<_$AppDatabase, $ScoresTable, Score> {
  $$ScoresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ScorePartsTable, List<ScorePart>>
  _scorePartsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.scoreParts,
    aliasName: 'scores__id__score_parts__score_id',
  );

  $$ScorePartsTableProcessedTableManager get scorePartsRefs {
    final manager = $$ScorePartsTableTableManager(
      $_db,
      $_db.scoreParts,
    ).filter((f) => f.scoreId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_scorePartsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ScoreMeasuresTable, List<ScoreMeasure>>
  _scoreMeasuresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.scoreMeasures,
    aliasName: 'scores__id__score_measures__score_id',
  );

  $$ScoreMeasuresTableProcessedTableManager get scoreMeasuresRefs {
    final manager = $$ScoreMeasuresTableTableManager(
      $_db,
      $_db.scoreMeasures,
    ).filter((f) => f.scoreId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_scoreMeasuresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ScoreNotesTable, List<ScoreNote>>
  _scoreNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.scoreNotes,
    aliasName: 'scores__id__score_notes__score_id',
  );

  $$ScoreNotesTableProcessedTableManager get scoreNotesRefs {
    final manager = $$ScoreNotesTableTableManager(
      $_db,
      $_db.scoreNotes,
    ).filter((f) => f.scoreId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_scoreNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PracticeSessionsTable, List<PracticeSession>>
  _practiceSessionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.practiceSessions,
    aliasName: 'scores__id__practice_sessions__score_id',
  );

  $$PracticeSessionsTableProcessedTableManager get practiceSessionsRefs {
    final manager = $$PracticeSessionsTableTableManager(
      $_db,
      $_db.practiceSessions,
    ).filter((f) => f.scoreId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _practiceSessionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ScoresTableFilterComposer
    extends Composer<_$AppDatabase, $ScoresTable> {
  $$ScoresTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get composer => $composableBuilder(
    column: $table.composer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tempo => $composableBuilder(
    column: $table.tempo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalBeats => $composableBuilder(
    column: $table.totalBeats,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get measureCount => $composableBuilder(
    column: $table.measureCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partCount => $composableBuilder(
    column: $table.partCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeSignatureNumerator => $composableBuilder(
    column: $table.timeSignatureNumerator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeSignatureDenominator => $composableBuilder(
    column: $table.timeSignatureDenominator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get keyFifths => $composableBuilder(
    column: $table.keyFifths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keyMode => $composableBuilder(
    column: $table.keyMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourcePath => $composableBuilder(
    column: $table.sourcePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPracticedAt => $composableBuilder(
    column: $table.lastPracticedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get practiceCount => $composableBuilder(
    column: $table.practiceCount,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> scorePartsRefs(
    Expression<bool> Function($$ScorePartsTableFilterComposer f) f,
  ) {
    final $$ScorePartsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scoreParts,
      getReferencedColumn: (t) => t.scoreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScorePartsTableFilterComposer(
            $db: $db,
            $table: $db.scoreParts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> scoreMeasuresRefs(
    Expression<bool> Function($$ScoreMeasuresTableFilterComposer f) f,
  ) {
    final $$ScoreMeasuresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scoreMeasures,
      getReferencedColumn: (t) => t.scoreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoreMeasuresTableFilterComposer(
            $db: $db,
            $table: $db.scoreMeasures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> scoreNotesRefs(
    Expression<bool> Function($$ScoreNotesTableFilterComposer f) f,
  ) {
    final $$ScoreNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scoreNotes,
      getReferencedColumn: (t) => t.scoreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoreNotesTableFilterComposer(
            $db: $db,
            $table: $db.scoreNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> practiceSessionsRefs(
    Expression<bool> Function($$PracticeSessionsTableFilterComposer f) f,
  ) {
    final $$PracticeSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.practiceSessions,
      getReferencedColumn: (t) => t.scoreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PracticeSessionsTableFilterComposer(
            $db: $db,
            $table: $db.practiceSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ScoresTableOrderingComposer
    extends Composer<_$AppDatabase, $ScoresTable> {
  $$ScoresTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get composer => $composableBuilder(
    column: $table.composer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tempo => $composableBuilder(
    column: $table.tempo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalBeats => $composableBuilder(
    column: $table.totalBeats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get measureCount => $composableBuilder(
    column: $table.measureCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partCount => $composableBuilder(
    column: $table.partCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeSignatureNumerator => $composableBuilder(
    column: $table.timeSignatureNumerator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeSignatureDenominator => $composableBuilder(
    column: $table.timeSignatureDenominator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get keyFifths => $composableBuilder(
    column: $table.keyFifths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keyMode => $composableBuilder(
    column: $table.keyMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourcePath => $composableBuilder(
    column: $table.sourcePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPracticedAt => $composableBuilder(
    column: $table.lastPracticedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get practiceCount => $composableBuilder(
    column: $table.practiceCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ScoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScoresTable> {
  $$ScoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get composer =>
      $composableBuilder(column: $table.composer, builder: (column) => column);

  GeneratedColumn<String> get format =>
      $composableBuilder(column: $table.format, builder: (column) => column);

  GeneratedColumn<double> get tempo =>
      $composableBuilder(column: $table.tempo, builder: (column) => column);

  GeneratedColumn<double> get totalBeats => $composableBuilder(
    column: $table.totalBeats,
    builder: (column) => column,
  );

  GeneratedColumn<int> get measureCount => $composableBuilder(
    column: $table.measureCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get partCount =>
      $composableBuilder(column: $table.partCount, builder: (column) => column);

  GeneratedColumn<int> get timeSignatureNumerator => $composableBuilder(
    column: $table.timeSignatureNumerator,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timeSignatureDenominator => $composableBuilder(
    column: $table.timeSignatureDenominator,
    builder: (column) => column,
  );

  GeneratedColumn<int> get keyFifths =>
      $composableBuilder(column: $table.keyFifths, builder: (column) => column);

  GeneratedColumn<String> get keyMode =>
      $composableBuilder(column: $table.keyMode, builder: (column) => column);

  GeneratedColumn<String> get sourcePath => $composableBuilder(
    column: $table.sourcePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPracticedAt => $composableBuilder(
    column: $table.lastPracticedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get practiceCount => $composableBuilder(
    column: $table.practiceCount,
    builder: (column) => column,
  );

  Expression<T> scorePartsRefs<T extends Object>(
    Expression<T> Function($$ScorePartsTableAnnotationComposer a) f,
  ) {
    final $$ScorePartsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scoreParts,
      getReferencedColumn: (t) => t.scoreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScorePartsTableAnnotationComposer(
            $db: $db,
            $table: $db.scoreParts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> scoreMeasuresRefs<T extends Object>(
    Expression<T> Function($$ScoreMeasuresTableAnnotationComposer a) f,
  ) {
    final $$ScoreMeasuresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scoreMeasures,
      getReferencedColumn: (t) => t.scoreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoreMeasuresTableAnnotationComposer(
            $db: $db,
            $table: $db.scoreMeasures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> scoreNotesRefs<T extends Object>(
    Expression<T> Function($$ScoreNotesTableAnnotationComposer a) f,
  ) {
    final $$ScoreNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scoreNotes,
      getReferencedColumn: (t) => t.scoreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoreNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.scoreNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> practiceSessionsRefs<T extends Object>(
    Expression<T> Function($$PracticeSessionsTableAnnotationComposer a) f,
  ) {
    final $$PracticeSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.practiceSessions,
      getReferencedColumn: (t) => t.scoreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PracticeSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.practiceSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ScoresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScoresTable,
          Score,
          $$ScoresTableFilterComposer,
          $$ScoresTableOrderingComposer,
          $$ScoresTableAnnotationComposer,
          $$ScoresTableCreateCompanionBuilder,
          $$ScoresTableUpdateCompanionBuilder,
          (Score, $$ScoresTableReferences),
          Score,
          PrefetchHooks Function({
            bool scorePartsRefs,
            bool scoreMeasuresRefs,
            bool scoreNotesRefs,
            bool practiceSessionsRefs,
          })
        > {
  $$ScoresTableTableManager(_$AppDatabase db, $ScoresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> composer = const Value.absent(),
                Value<String> format = const Value.absent(),
                Value<double> tempo = const Value.absent(),
                Value<double> totalBeats = const Value.absent(),
                Value<int> measureCount = const Value.absent(),
                Value<int> partCount = const Value.absent(),
                Value<int> timeSignatureNumerator = const Value.absent(),
                Value<int> timeSignatureDenominator = const Value.absent(),
                Value<int> keyFifths = const Value.absent(),
                Value<String> keyMode = const Value.absent(),
                Value<String?> sourcePath = const Value.absent(),
                Value<String?> fileName = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
                Value<DateTime?> lastPracticedAt = const Value.absent(),
                Value<int> practiceCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScoresCompanion(
                id: id,
                title: title,
                composer: composer,
                format: format,
                tempo: tempo,
                totalBeats: totalBeats,
                measureCount: measureCount,
                partCount: partCount,
                timeSignatureNumerator: timeSignatureNumerator,
                timeSignatureDenominator: timeSignatureDenominator,
                keyFifths: keyFifths,
                keyMode: keyMode,
                sourcePath: sourcePath,
                fileName: fileName,
                importedAt: importedAt,
                lastPracticedAt: lastPracticedAt,
                practiceCount: practiceCount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String> composer = const Value.absent(),
                Value<String> format = const Value.absent(),
                Value<double> tempo = const Value.absent(),
                Value<double> totalBeats = const Value.absent(),
                Value<int> measureCount = const Value.absent(),
                Value<int> partCount = const Value.absent(),
                Value<int> timeSignatureNumerator = const Value.absent(),
                Value<int> timeSignatureDenominator = const Value.absent(),
                Value<int> keyFifths = const Value.absent(),
                Value<String> keyMode = const Value.absent(),
                Value<String?> sourcePath = const Value.absent(),
                Value<String?> fileName = const Value.absent(),
                required DateTime importedAt,
                Value<DateTime?> lastPracticedAt = const Value.absent(),
                Value<int> practiceCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScoresCompanion.insert(
                id: id,
                title: title,
                composer: composer,
                format: format,
                tempo: tempo,
                totalBeats: totalBeats,
                measureCount: measureCount,
                partCount: partCount,
                timeSignatureNumerator: timeSignatureNumerator,
                timeSignatureDenominator: timeSignatureDenominator,
                keyFifths: keyFifths,
                keyMode: keyMode,
                sourcePath: sourcePath,
                fileName: fileName,
                importedAt: importedAt,
                lastPracticedAt: lastPracticedAt,
                practiceCount: practiceCount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ScoresTable, Score>(table),
                  $$ScoresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                scorePartsRefs = false,
                scoreMeasuresRefs = false,
                scoreNotesRefs = false,
                practiceSessionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (scorePartsRefs) db.scoreParts,
                    if (scoreMeasuresRefs) db.scoreMeasures,
                    if (scoreNotesRefs) db.scoreNotes,
                    if (practiceSessionsRefs) db.practiceSessions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (scorePartsRefs)
                        await $_getPrefetchedDataByColumns<
                          Score,
                          $ScoresTable,
                          ScorePart,
                          $ScorePartsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ScoresTableReferences
                              ._scorePartsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ScoresTableReferences(
                                db,
                                table,
                                p0,
                              ).scorePartsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'score_id',
                          typedResults: items,
                        ),
                      if (scoreMeasuresRefs)
                        await $_getPrefetchedDataByColumns<
                          Score,
                          $ScoresTable,
                          ScoreMeasure,
                          $ScoreMeasuresTable
                        >(
                          currentTable: table,
                          referencedTable: $$ScoresTableReferences
                              ._scoreMeasuresRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ScoresTableReferences(
                                db,
                                table,
                                p0,
                              ).scoreMeasuresRefs,
                          currentColumn: 'id',
                          referencedColumn: 'score_id',
                          typedResults: items,
                        ),
                      if (scoreNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          Score,
                          $ScoresTable,
                          ScoreNote,
                          $ScoreNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ScoresTableReferences
                              ._scoreNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ScoresTableReferences(
                                db,
                                table,
                                p0,
                              ).scoreNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'score_id',
                          typedResults: items,
                        ),
                      if (practiceSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Score,
                          $ScoresTable,
                          PracticeSession,
                          $PracticeSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ScoresTableReferences
                              ._practiceSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ScoresTableReferences(
                                db,
                                table,
                                p0,
                              ).practiceSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'score_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ScoresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScoresTable,
      Score,
      $$ScoresTableFilterComposer,
      $$ScoresTableOrderingComposer,
      $$ScoresTableAnnotationComposer,
      $$ScoresTableCreateCompanionBuilder,
      $$ScoresTableUpdateCompanionBuilder,
      (Score, $$ScoresTableReferences),
      Score,
      PrefetchHooks Function({
        bool scorePartsRefs,
        bool scoreMeasuresRefs,
        bool scoreNotesRefs,
        bool practiceSessionsRefs,
      })
    >;
typedef $$ScorePartsTableCreateCompanionBuilder =
    ScorePartsCompanion Function({
      required String scoreId,
      required int partIndex,
      required String partId,
      required String name,
      Value<String> instrument,
      Value<int?> midiProgram,
      Value<int> transpositionSemitones,
      Value<int> rowid,
    });
typedef $$ScorePartsTableUpdateCompanionBuilder =
    ScorePartsCompanion Function({
      Value<String> scoreId,
      Value<int> partIndex,
      Value<String> partId,
      Value<String> name,
      Value<String> instrument,
      Value<int?> midiProgram,
      Value<int> transpositionSemitones,
      Value<int> rowid,
    });

final class $$ScorePartsTableReferences
    extends BaseReferences<_$AppDatabase, $ScorePartsTable, ScorePart> {
  $$ScorePartsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ScoresTable _scoreIdTable(_$AppDatabase db) =>
      db.scores.createAlias('score_parts__score_id__scores__id');

  $$ScoresTableProcessedTableManager get scoreId {
    final $_column = $_itemColumn<String>('score_id')!;

    final manager = $$ScoresTableTableManager(
      $_db,
      $_db.scores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scoreIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScorePartsTableFilterComposer
    extends Composer<_$AppDatabase, $ScorePartsTable> {
  $$ScorePartsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get partIndex => $composableBuilder(
    column: $table.partIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partId => $composableBuilder(
    column: $table.partId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrument => $composableBuilder(
    column: $table.instrument,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get midiProgram => $composableBuilder(
    column: $table.midiProgram,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get transpositionSemitones => $composableBuilder(
    column: $table.transpositionSemitones,
    builder: (column) => ColumnFilters(column),
  );

  $$ScoresTableFilterComposer get scoreId {
    final $$ScoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableFilterComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScorePartsTableOrderingComposer
    extends Composer<_$AppDatabase, $ScorePartsTable> {
  $$ScorePartsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get partIndex => $composableBuilder(
    column: $table.partIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partId => $composableBuilder(
    column: $table.partId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrument => $composableBuilder(
    column: $table.instrument,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get midiProgram => $composableBuilder(
    column: $table.midiProgram,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get transpositionSemitones => $composableBuilder(
    column: $table.transpositionSemitones,
    builder: (column) => ColumnOrderings(column),
  );

  $$ScoresTableOrderingComposer get scoreId {
    final $$ScoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableOrderingComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScorePartsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScorePartsTable> {
  $$ScorePartsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get partIndex =>
      $composableBuilder(column: $table.partIndex, builder: (column) => column);

  GeneratedColumn<String> get partId =>
      $composableBuilder(column: $table.partId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get instrument => $composableBuilder(
    column: $table.instrument,
    builder: (column) => column,
  );

  GeneratedColumn<int> get midiProgram => $composableBuilder(
    column: $table.midiProgram,
    builder: (column) => column,
  );

  GeneratedColumn<int> get transpositionSemitones => $composableBuilder(
    column: $table.transpositionSemitones,
    builder: (column) => column,
  );

  $$ScoresTableAnnotationComposer get scoreId {
    final $$ScoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableAnnotationComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScorePartsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScorePartsTable,
          ScorePart,
          $$ScorePartsTableFilterComposer,
          $$ScorePartsTableOrderingComposer,
          $$ScorePartsTableAnnotationComposer,
          $$ScorePartsTableCreateCompanionBuilder,
          $$ScorePartsTableUpdateCompanionBuilder,
          (ScorePart, $$ScorePartsTableReferences),
          ScorePart,
          PrefetchHooks Function({bool scoreId})
        > {
  $$ScorePartsTableTableManager(_$AppDatabase db, $ScorePartsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScorePartsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScorePartsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScorePartsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scoreId = const Value.absent(),
                Value<int> partIndex = const Value.absent(),
                Value<String> partId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> instrument = const Value.absent(),
                Value<int?> midiProgram = const Value.absent(),
                Value<int> transpositionSemitones = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScorePartsCompanion(
                scoreId: scoreId,
                partIndex: partIndex,
                partId: partId,
                name: name,
                instrument: instrument,
                midiProgram: midiProgram,
                transpositionSemitones: transpositionSemitones,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String scoreId,
                required int partIndex,
                required String partId,
                required String name,
                Value<String> instrument = const Value.absent(),
                Value<int?> midiProgram = const Value.absent(),
                Value<int> transpositionSemitones = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScorePartsCompanion.insert(
                scoreId: scoreId,
                partIndex: partIndex,
                partId: partId,
                name: name,
                instrument: instrument,
                midiProgram: midiProgram,
                transpositionSemitones: transpositionSemitones,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ScorePartsTable, ScorePart>(table),
                  $$ScorePartsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scoreId = false}) {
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
                    if (scoreId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.scoreId,
                                referencedTable: $$ScorePartsTableReferences
                                    ._scoreIdTable(db),
                                referencedColumn: $$ScorePartsTableReferences
                                    ._scoreIdTable(db)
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

typedef $$ScorePartsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScorePartsTable,
      ScorePart,
      $$ScorePartsTableFilterComposer,
      $$ScorePartsTableOrderingComposer,
      $$ScorePartsTableAnnotationComposer,
      $$ScorePartsTableCreateCompanionBuilder,
      $$ScorePartsTableUpdateCompanionBuilder,
      (ScorePart, $$ScorePartsTableReferences),
      ScorePart,
      PrefetchHooks Function({bool scoreId})
    >;
typedef $$ScoreMeasuresTableCreateCompanionBuilder =
    ScoreMeasuresCompanion Function({
      required String scoreId,
      required int partIndex,
      required int measureIndex,
      required int number,
      required double startBeat,
      required double durationBeats,
      Value<bool> implicit,
      Value<int> rowid,
    });
typedef $$ScoreMeasuresTableUpdateCompanionBuilder =
    ScoreMeasuresCompanion Function({
      Value<String> scoreId,
      Value<int> partIndex,
      Value<int> measureIndex,
      Value<int> number,
      Value<double> startBeat,
      Value<double> durationBeats,
      Value<bool> implicit,
      Value<int> rowid,
    });

final class $$ScoreMeasuresTableReferences
    extends BaseReferences<_$AppDatabase, $ScoreMeasuresTable, ScoreMeasure> {
  $$ScoreMeasuresTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ScoresTable _scoreIdTable(_$AppDatabase db) =>
      db.scores.createAlias('score_measures__score_id__scores__id');

  $$ScoresTableProcessedTableManager get scoreId {
    final $_column = $_itemColumn<String>('score_id')!;

    final manager = $$ScoresTableTableManager(
      $_db,
      $_db.scores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scoreIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScoreMeasuresTableFilterComposer
    extends Composer<_$AppDatabase, $ScoreMeasuresTable> {
  $$ScoreMeasuresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get partIndex => $composableBuilder(
    column: $table.partIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get measureIndex => $composableBuilder(
    column: $table.measureIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startBeat => $composableBuilder(
    column: $table.startBeat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get durationBeats => $composableBuilder(
    column: $table.durationBeats,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get implicit => $composableBuilder(
    column: $table.implicit,
    builder: (column) => ColumnFilters(column),
  );

  $$ScoresTableFilterComposer get scoreId {
    final $$ScoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableFilterComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScoreMeasuresTableOrderingComposer
    extends Composer<_$AppDatabase, $ScoreMeasuresTable> {
  $$ScoreMeasuresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get partIndex => $composableBuilder(
    column: $table.partIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get measureIndex => $composableBuilder(
    column: $table.measureIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startBeat => $composableBuilder(
    column: $table.startBeat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get durationBeats => $composableBuilder(
    column: $table.durationBeats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get implicit => $composableBuilder(
    column: $table.implicit,
    builder: (column) => ColumnOrderings(column),
  );

  $$ScoresTableOrderingComposer get scoreId {
    final $$ScoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableOrderingComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScoreMeasuresTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScoreMeasuresTable> {
  $$ScoreMeasuresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get partIndex =>
      $composableBuilder(column: $table.partIndex, builder: (column) => column);

  GeneratedColumn<int> get measureIndex => $composableBuilder(
    column: $table.measureIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<double> get startBeat =>
      $composableBuilder(column: $table.startBeat, builder: (column) => column);

  GeneratedColumn<double> get durationBeats => $composableBuilder(
    column: $table.durationBeats,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get implicit =>
      $composableBuilder(column: $table.implicit, builder: (column) => column);

  $$ScoresTableAnnotationComposer get scoreId {
    final $$ScoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableAnnotationComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScoreMeasuresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScoreMeasuresTable,
          ScoreMeasure,
          $$ScoreMeasuresTableFilterComposer,
          $$ScoreMeasuresTableOrderingComposer,
          $$ScoreMeasuresTableAnnotationComposer,
          $$ScoreMeasuresTableCreateCompanionBuilder,
          $$ScoreMeasuresTableUpdateCompanionBuilder,
          (ScoreMeasure, $$ScoreMeasuresTableReferences),
          ScoreMeasure,
          PrefetchHooks Function({bool scoreId})
        > {
  $$ScoreMeasuresTableTableManager(_$AppDatabase db, $ScoreMeasuresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScoreMeasuresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScoreMeasuresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScoreMeasuresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scoreId = const Value.absent(),
                Value<int> partIndex = const Value.absent(),
                Value<int> measureIndex = const Value.absent(),
                Value<int> number = const Value.absent(),
                Value<double> startBeat = const Value.absent(),
                Value<double> durationBeats = const Value.absent(),
                Value<bool> implicit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScoreMeasuresCompanion(
                scoreId: scoreId,
                partIndex: partIndex,
                measureIndex: measureIndex,
                number: number,
                startBeat: startBeat,
                durationBeats: durationBeats,
                implicit: implicit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String scoreId,
                required int partIndex,
                required int measureIndex,
                required int number,
                required double startBeat,
                required double durationBeats,
                Value<bool> implicit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScoreMeasuresCompanion.insert(
                scoreId: scoreId,
                partIndex: partIndex,
                measureIndex: measureIndex,
                number: number,
                startBeat: startBeat,
                durationBeats: durationBeats,
                implicit: implicit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ScoreMeasuresTable, ScoreMeasure>(table),
                  $$ScoreMeasuresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scoreId = false}) {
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
                    if (scoreId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.scoreId,
                                referencedTable: $$ScoreMeasuresTableReferences
                                    ._scoreIdTable(db),
                                referencedColumn: $$ScoreMeasuresTableReferences
                                    ._scoreIdTable(db)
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

typedef $$ScoreMeasuresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScoreMeasuresTable,
      ScoreMeasure,
      $$ScoreMeasuresTableFilterComposer,
      $$ScoreMeasuresTableOrderingComposer,
      $$ScoreMeasuresTableAnnotationComposer,
      $$ScoreMeasuresTableCreateCompanionBuilder,
      $$ScoreMeasuresTableUpdateCompanionBuilder,
      (ScoreMeasure, $$ScoreMeasuresTableReferences),
      ScoreMeasure,
      PrefetchHooks Function({bool scoreId})
    >;
typedef $$ScoreNotesTableCreateCompanionBuilder =
    ScoreNotesCompanion Function({
      required String scoreId,
      required int partIndex,
      required String noteId,
      required int measureIndex,
      required int noteIndex,
      Value<int?> midi,
      Value<int?> soundingMidi,
      Value<String?> step,
      Value<int?> octave,
      Value<int> alter,
      required double startBeat,
      required double durationBeats,
      required int measureNumber,
      Value<int> velocity,
      Value<int> voice,
      Value<int> staff,
      Value<String> noteValue,
      Value<int> dots,
      Value<bool> tieStart,
      Value<bool> tieStop,
      Value<bool> isTieContinuation,
      Value<bool> isGrace,
      Value<bool> isChordTone,
      Value<int?> accidentalOverride,
      Value<int> rowid,
    });
typedef $$ScoreNotesTableUpdateCompanionBuilder =
    ScoreNotesCompanion Function({
      Value<String> scoreId,
      Value<int> partIndex,
      Value<String> noteId,
      Value<int> measureIndex,
      Value<int> noteIndex,
      Value<int?> midi,
      Value<int?> soundingMidi,
      Value<String?> step,
      Value<int?> octave,
      Value<int> alter,
      Value<double> startBeat,
      Value<double> durationBeats,
      Value<int> measureNumber,
      Value<int> velocity,
      Value<int> voice,
      Value<int> staff,
      Value<String> noteValue,
      Value<int> dots,
      Value<bool> tieStart,
      Value<bool> tieStop,
      Value<bool> isTieContinuation,
      Value<bool> isGrace,
      Value<bool> isChordTone,
      Value<int?> accidentalOverride,
      Value<int> rowid,
    });

final class $$ScoreNotesTableReferences
    extends BaseReferences<_$AppDatabase, $ScoreNotesTable, ScoreNote> {
  $$ScoreNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ScoresTable _scoreIdTable(_$AppDatabase db) =>
      db.scores.createAlias('score_notes__score_id__scores__id');

  $$ScoresTableProcessedTableManager get scoreId {
    final $_column = $_itemColumn<String>('score_id')!;

    final manager = $$ScoresTableTableManager(
      $_db,
      $_db.scores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scoreIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScoreNotesTableFilterComposer
    extends Composer<_$AppDatabase, $ScoreNotesTable> {
  $$ScoreNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get partIndex => $composableBuilder(
    column: $table.partIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get measureIndex => $composableBuilder(
    column: $table.measureIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noteIndex => $composableBuilder(
    column: $table.noteIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get midi => $composableBuilder(
    column: $table.midi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get soundingMidi => $composableBuilder(
    column: $table.soundingMidi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get octave => $composableBuilder(
    column: $table.octave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get alter => $composableBuilder(
    column: $table.alter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startBeat => $composableBuilder(
    column: $table.startBeat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get durationBeats => $composableBuilder(
    column: $table.durationBeats,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get measureNumber => $composableBuilder(
    column: $table.measureNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get velocity => $composableBuilder(
    column: $table.velocity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get voice => $composableBuilder(
    column: $table.voice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get staff => $composableBuilder(
    column: $table.staff,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteValue => $composableBuilder(
    column: $table.noteValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dots => $composableBuilder(
    column: $table.dots,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tieStart => $composableBuilder(
    column: $table.tieStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tieStop => $composableBuilder(
    column: $table.tieStop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isTieContinuation => $composableBuilder(
    column: $table.isTieContinuation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGrace => $composableBuilder(
    column: $table.isGrace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isChordTone => $composableBuilder(
    column: $table.isChordTone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accidentalOverride => $composableBuilder(
    column: $table.accidentalOverride,
    builder: (column) => ColumnFilters(column),
  );

  $$ScoresTableFilterComposer get scoreId {
    final $$ScoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableFilterComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScoreNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $ScoreNotesTable> {
  $$ScoreNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get partIndex => $composableBuilder(
    column: $table.partIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteId => $composableBuilder(
    column: $table.noteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get measureIndex => $composableBuilder(
    column: $table.measureIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noteIndex => $composableBuilder(
    column: $table.noteIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get midi => $composableBuilder(
    column: $table.midi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get soundingMidi => $composableBuilder(
    column: $table.soundingMidi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get octave => $composableBuilder(
    column: $table.octave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get alter => $composableBuilder(
    column: $table.alter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startBeat => $composableBuilder(
    column: $table.startBeat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get durationBeats => $composableBuilder(
    column: $table.durationBeats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get measureNumber => $composableBuilder(
    column: $table.measureNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get velocity => $composableBuilder(
    column: $table.velocity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voice => $composableBuilder(
    column: $table.voice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get staff => $composableBuilder(
    column: $table.staff,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteValue => $composableBuilder(
    column: $table.noteValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dots => $composableBuilder(
    column: $table.dots,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tieStart => $composableBuilder(
    column: $table.tieStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tieStop => $composableBuilder(
    column: $table.tieStop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isTieContinuation => $composableBuilder(
    column: $table.isTieContinuation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGrace => $composableBuilder(
    column: $table.isGrace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isChordTone => $composableBuilder(
    column: $table.isChordTone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accidentalOverride => $composableBuilder(
    column: $table.accidentalOverride,
    builder: (column) => ColumnOrderings(column),
  );

  $$ScoresTableOrderingComposer get scoreId {
    final $$ScoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableOrderingComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScoreNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScoreNotesTable> {
  $$ScoreNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get partIndex =>
      $composableBuilder(column: $table.partIndex, builder: (column) => column);

  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<int> get measureIndex => $composableBuilder(
    column: $table.measureIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get noteIndex =>
      $composableBuilder(column: $table.noteIndex, builder: (column) => column);

  GeneratedColumn<int> get midi =>
      $composableBuilder(column: $table.midi, builder: (column) => column);

  GeneratedColumn<int> get soundingMidi => $composableBuilder(
    column: $table.soundingMidi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get step =>
      $composableBuilder(column: $table.step, builder: (column) => column);

  GeneratedColumn<int> get octave =>
      $composableBuilder(column: $table.octave, builder: (column) => column);

  GeneratedColumn<int> get alter =>
      $composableBuilder(column: $table.alter, builder: (column) => column);

  GeneratedColumn<double> get startBeat =>
      $composableBuilder(column: $table.startBeat, builder: (column) => column);

  GeneratedColumn<double> get durationBeats => $composableBuilder(
    column: $table.durationBeats,
    builder: (column) => column,
  );

  GeneratedColumn<int> get measureNumber => $composableBuilder(
    column: $table.measureNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get velocity =>
      $composableBuilder(column: $table.velocity, builder: (column) => column);

  GeneratedColumn<int> get voice =>
      $composableBuilder(column: $table.voice, builder: (column) => column);

  GeneratedColumn<int> get staff =>
      $composableBuilder(column: $table.staff, builder: (column) => column);

  GeneratedColumn<String> get noteValue =>
      $composableBuilder(column: $table.noteValue, builder: (column) => column);

  GeneratedColumn<int> get dots =>
      $composableBuilder(column: $table.dots, builder: (column) => column);

  GeneratedColumn<bool> get tieStart =>
      $composableBuilder(column: $table.tieStart, builder: (column) => column);

  GeneratedColumn<bool> get tieStop =>
      $composableBuilder(column: $table.tieStop, builder: (column) => column);

  GeneratedColumn<bool> get isTieContinuation => $composableBuilder(
    column: $table.isTieContinuation,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isGrace =>
      $composableBuilder(column: $table.isGrace, builder: (column) => column);

  GeneratedColumn<bool> get isChordTone => $composableBuilder(
    column: $table.isChordTone,
    builder: (column) => column,
  );

  GeneratedColumn<int> get accidentalOverride => $composableBuilder(
    column: $table.accidentalOverride,
    builder: (column) => column,
  );

  $$ScoresTableAnnotationComposer get scoreId {
    final $$ScoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableAnnotationComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScoreNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScoreNotesTable,
          ScoreNote,
          $$ScoreNotesTableFilterComposer,
          $$ScoreNotesTableOrderingComposer,
          $$ScoreNotesTableAnnotationComposer,
          $$ScoreNotesTableCreateCompanionBuilder,
          $$ScoreNotesTableUpdateCompanionBuilder,
          (ScoreNote, $$ScoreNotesTableReferences),
          ScoreNote,
          PrefetchHooks Function({bool scoreId})
        > {
  $$ScoreNotesTableTableManager(_$AppDatabase db, $ScoreNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScoreNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScoreNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScoreNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scoreId = const Value.absent(),
                Value<int> partIndex = const Value.absent(),
                Value<String> noteId = const Value.absent(),
                Value<int> measureIndex = const Value.absent(),
                Value<int> noteIndex = const Value.absent(),
                Value<int?> midi = const Value.absent(),
                Value<int?> soundingMidi = const Value.absent(),
                Value<String?> step = const Value.absent(),
                Value<int?> octave = const Value.absent(),
                Value<int> alter = const Value.absent(),
                Value<double> startBeat = const Value.absent(),
                Value<double> durationBeats = const Value.absent(),
                Value<int> measureNumber = const Value.absent(),
                Value<int> velocity = const Value.absent(),
                Value<int> voice = const Value.absent(),
                Value<int> staff = const Value.absent(),
                Value<String> noteValue = const Value.absent(),
                Value<int> dots = const Value.absent(),
                Value<bool> tieStart = const Value.absent(),
                Value<bool> tieStop = const Value.absent(),
                Value<bool> isTieContinuation = const Value.absent(),
                Value<bool> isGrace = const Value.absent(),
                Value<bool> isChordTone = const Value.absent(),
                Value<int?> accidentalOverride = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScoreNotesCompanion(
                scoreId: scoreId,
                partIndex: partIndex,
                noteId: noteId,
                measureIndex: measureIndex,
                noteIndex: noteIndex,
                midi: midi,
                soundingMidi: soundingMidi,
                step: step,
                octave: octave,
                alter: alter,
                startBeat: startBeat,
                durationBeats: durationBeats,
                measureNumber: measureNumber,
                velocity: velocity,
                voice: voice,
                staff: staff,
                noteValue: noteValue,
                dots: dots,
                tieStart: tieStart,
                tieStop: tieStop,
                isTieContinuation: isTieContinuation,
                isGrace: isGrace,
                isChordTone: isChordTone,
                accidentalOverride: accidentalOverride,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String scoreId,
                required int partIndex,
                required String noteId,
                required int measureIndex,
                required int noteIndex,
                Value<int?> midi = const Value.absent(),
                Value<int?> soundingMidi = const Value.absent(),
                Value<String?> step = const Value.absent(),
                Value<int?> octave = const Value.absent(),
                Value<int> alter = const Value.absent(),
                required double startBeat,
                required double durationBeats,
                required int measureNumber,
                Value<int> velocity = const Value.absent(),
                Value<int> voice = const Value.absent(),
                Value<int> staff = const Value.absent(),
                Value<String> noteValue = const Value.absent(),
                Value<int> dots = const Value.absent(),
                Value<bool> tieStart = const Value.absent(),
                Value<bool> tieStop = const Value.absent(),
                Value<bool> isTieContinuation = const Value.absent(),
                Value<bool> isGrace = const Value.absent(),
                Value<bool> isChordTone = const Value.absent(),
                Value<int?> accidentalOverride = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScoreNotesCompanion.insert(
                scoreId: scoreId,
                partIndex: partIndex,
                noteId: noteId,
                measureIndex: measureIndex,
                noteIndex: noteIndex,
                midi: midi,
                soundingMidi: soundingMidi,
                step: step,
                octave: octave,
                alter: alter,
                startBeat: startBeat,
                durationBeats: durationBeats,
                measureNumber: measureNumber,
                velocity: velocity,
                voice: voice,
                staff: staff,
                noteValue: noteValue,
                dots: dots,
                tieStart: tieStart,
                tieStop: tieStop,
                isTieContinuation: isTieContinuation,
                isGrace: isGrace,
                isChordTone: isChordTone,
                accidentalOverride: accidentalOverride,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ScoreNotesTable, ScoreNote>(table),
                  $$ScoreNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scoreId = false}) {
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
                    if (scoreId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.scoreId,
                                referencedTable: $$ScoreNotesTableReferences
                                    ._scoreIdTable(db),
                                referencedColumn: $$ScoreNotesTableReferences
                                    ._scoreIdTable(db)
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

typedef $$ScoreNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScoreNotesTable,
      ScoreNote,
      $$ScoreNotesTableFilterComposer,
      $$ScoreNotesTableOrderingComposer,
      $$ScoreNotesTableAnnotationComposer,
      $$ScoreNotesTableCreateCompanionBuilder,
      $$ScoreNotesTableUpdateCompanionBuilder,
      (ScoreNote, $$ScoreNotesTableReferences),
      ScoreNote,
      PrefetchHooks Function({bool scoreId})
    >;
typedef $$InstrumentsTableCreateCompanionBuilder =
    InstrumentsCompanion Function({
      required String id,
      required String name,
      required int minMidi,
      required int maxMidi,
      required String strategy,
      Value<int> expectedPolyphony,
      Value<int> preferredSampleRate,
      Value<double> confidenceThreshold,
      Value<int> transpositionSemitones,
      Value<double> minAmplitude,
      Value<int> rowid,
    });
typedef $$InstrumentsTableUpdateCompanionBuilder =
    InstrumentsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> minMidi,
      Value<int> maxMidi,
      Value<String> strategy,
      Value<int> expectedPolyphony,
      Value<int> preferredSampleRate,
      Value<double> confidenceThreshold,
      Value<int> transpositionSemitones,
      Value<double> minAmplitude,
      Value<int> rowid,
    });

class $$InstrumentsTableFilterComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minMidi => $composableBuilder(
    column: $table.minMidi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxMidi => $composableBuilder(
    column: $table.maxMidi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get strategy => $composableBuilder(
    column: $table.strategy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedPolyphony => $composableBuilder(
    column: $table.expectedPolyphony,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get preferredSampleRate => $composableBuilder(
    column: $table.preferredSampleRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidenceThreshold => $composableBuilder(
    column: $table.confidenceThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get transpositionSemitones => $composableBuilder(
    column: $table.transpositionSemitones,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minAmplitude => $composableBuilder(
    column: $table.minAmplitude,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InstrumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minMidi => $composableBuilder(
    column: $table.minMidi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxMidi => $composableBuilder(
    column: $table.maxMidi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get strategy => $composableBuilder(
    column: $table.strategy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedPolyphony => $composableBuilder(
    column: $table.expectedPolyphony,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get preferredSampleRate => $composableBuilder(
    column: $table.preferredSampleRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidenceThreshold => $composableBuilder(
    column: $table.confidenceThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get transpositionSemitones => $composableBuilder(
    column: $table.transpositionSemitones,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minAmplitude => $composableBuilder(
    column: $table.minAmplitude,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstrumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstrumentsTable> {
  $$InstrumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get minMidi =>
      $composableBuilder(column: $table.minMidi, builder: (column) => column);

  GeneratedColumn<int> get maxMidi =>
      $composableBuilder(column: $table.maxMidi, builder: (column) => column);

  GeneratedColumn<String> get strategy =>
      $composableBuilder(column: $table.strategy, builder: (column) => column);

  GeneratedColumn<int> get expectedPolyphony => $composableBuilder(
    column: $table.expectedPolyphony,
    builder: (column) => column,
  );

  GeneratedColumn<int> get preferredSampleRate => $composableBuilder(
    column: $table.preferredSampleRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get confidenceThreshold => $composableBuilder(
    column: $table.confidenceThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<int> get transpositionSemitones => $composableBuilder(
    column: $table.transpositionSemitones,
    builder: (column) => column,
  );

  GeneratedColumn<double> get minAmplitude => $composableBuilder(
    column: $table.minAmplitude,
    builder: (column) => column,
  );
}

class $$InstrumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstrumentsTable,
          Instrument,
          $$InstrumentsTableFilterComposer,
          $$InstrumentsTableOrderingComposer,
          $$InstrumentsTableAnnotationComposer,
          $$InstrumentsTableCreateCompanionBuilder,
          $$InstrumentsTableUpdateCompanionBuilder,
          (
            Instrument,
            BaseReferences<_$AppDatabase, $InstrumentsTable, Instrument>,
          ),
          Instrument,
          PrefetchHooks Function()
        > {
  $$InstrumentsTableTableManager(_$AppDatabase db, $InstrumentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstrumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstrumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstrumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> minMidi = const Value.absent(),
                Value<int> maxMidi = const Value.absent(),
                Value<String> strategy = const Value.absent(),
                Value<int> expectedPolyphony = const Value.absent(),
                Value<int> preferredSampleRate = const Value.absent(),
                Value<double> confidenceThreshold = const Value.absent(),
                Value<int> transpositionSemitones = const Value.absent(),
                Value<double> minAmplitude = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstrumentsCompanion(
                id: id,
                name: name,
                minMidi: minMidi,
                maxMidi: maxMidi,
                strategy: strategy,
                expectedPolyphony: expectedPolyphony,
                preferredSampleRate: preferredSampleRate,
                confidenceThreshold: confidenceThreshold,
                transpositionSemitones: transpositionSemitones,
                minAmplitude: minAmplitude,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int minMidi,
                required int maxMidi,
                required String strategy,
                Value<int> expectedPolyphony = const Value.absent(),
                Value<int> preferredSampleRate = const Value.absent(),
                Value<double> confidenceThreshold = const Value.absent(),
                Value<int> transpositionSemitones = const Value.absent(),
                Value<double> minAmplitude = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstrumentsCompanion.insert(
                id: id,
                name: name,
                minMidi: minMidi,
                maxMidi: maxMidi,
                strategy: strategy,
                expectedPolyphony: expectedPolyphony,
                preferredSampleRate: preferredSampleRate,
                confidenceThreshold: confidenceThreshold,
                transpositionSemitones: transpositionSemitones,
                minAmplitude: minAmplitude,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstrumentsTable, Instrument>(table),
                  BaseReferences<_$AppDatabase, $InstrumentsTable, Instrument>(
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

typedef $$InstrumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstrumentsTable,
      Instrument,
      $$InstrumentsTableFilterComposer,
      $$InstrumentsTableOrderingComposer,
      $$InstrumentsTableAnnotationComposer,
      $$InstrumentsTableCreateCompanionBuilder,
      $$InstrumentsTableUpdateCompanionBuilder,
      (
        Instrument,
        BaseReferences<_$AppDatabase, $InstrumentsTable, Instrument>,
      ),
      Instrument,
      PrefetchHooks Function()
    >;
typedef $$PracticeSessionsTableCreateCompanionBuilder =
    PracticeSessionsCompanion Function({
      required String id,
      required String scoreId,
      required String scoreTitle,
      required String instrumentId,
      required String instrumentName,
      required DateTime startedAt,
      required DateTime endedAt,
      Value<double> durationSeconds,
      Value<int> expectedNotes,
      Value<int> correctNotes,
      Value<int> uncertainNotes,
      Value<int> missedNotes,
      Value<int> incorrectNotes,
      Value<double> accuracyPercent,
      Value<double> timingMeanAbsMs,
      Value<double> timingStdDevMs,
      Value<bool> completed,
      Value<int> rowid,
    });
typedef $$PracticeSessionsTableUpdateCompanionBuilder =
    PracticeSessionsCompanion Function({
      Value<String> id,
      Value<String> scoreId,
      Value<String> scoreTitle,
      Value<String> instrumentId,
      Value<String> instrumentName,
      Value<DateTime> startedAt,
      Value<DateTime> endedAt,
      Value<double> durationSeconds,
      Value<int> expectedNotes,
      Value<int> correctNotes,
      Value<int> uncertainNotes,
      Value<int> missedNotes,
      Value<int> incorrectNotes,
      Value<double> accuracyPercent,
      Value<double> timingMeanAbsMs,
      Value<double> timingStdDevMs,
      Value<bool> completed,
      Value<int> rowid,
    });

final class $$PracticeSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PracticeSessionsTable, PracticeSession> {
  $$PracticeSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ScoresTable _scoreIdTable(_$AppDatabase db) =>
      db.scores.createAlias('practice_sessions__score_id__scores__id');

  $$ScoresTableProcessedTableManager get scoreId {
    final $_column = $_itemColumn<String>('score_id')!;

    final manager = $$ScoresTableTableManager(
      $_db,
      $_db.scores,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_scoreIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PracticeEventsTable, List<PracticeEvent>>
  _practiceEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.practiceEvents,
    aliasName: 'practice_sessions__id__practice_events__session_id',
  );

  $$PracticeEventsTableProcessedTableManager get practiceEventsRefs {
    final manager = $$PracticeEventsTableTableManager(
      $_db,
      $_db.practiceEvents,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_practiceEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PracticeSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $PracticeSessionsTable> {
  $$PracticeSessionsTableFilterComposer({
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

  ColumnFilters<String> get scoreTitle => $composableBuilder(
    column: $table.scoreTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentId => $composableBuilder(
    column: $table.instrumentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedNotes => $composableBuilder(
    column: $table.expectedNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctNotes => $composableBuilder(
    column: $table.correctNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uncertainNotes => $composableBuilder(
    column: $table.uncertainNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get missedNotes => $composableBuilder(
    column: $table.missedNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get incorrectNotes => $composableBuilder(
    column: $table.incorrectNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracyPercent => $composableBuilder(
    column: $table.accuracyPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get timingMeanAbsMs => $composableBuilder(
    column: $table.timingMeanAbsMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get timingStdDevMs => $composableBuilder(
    column: $table.timingStdDevMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  $$ScoresTableFilterComposer get scoreId {
    final $$ScoresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableFilterComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> practiceEventsRefs(
    Expression<bool> Function($$PracticeEventsTableFilterComposer f) f,
  ) {
    final $$PracticeEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.practiceEvents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PracticeEventsTableFilterComposer(
            $db: $db,
            $table: $db.practiceEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PracticeSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PracticeSessionsTable> {
  $$PracticeSessionsTableOrderingComposer({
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

  ColumnOrderings<String> get scoreTitle => $composableBuilder(
    column: $table.scoreTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentId => $composableBuilder(
    column: $table.instrumentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedNotes => $composableBuilder(
    column: $table.expectedNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctNotes => $composableBuilder(
    column: $table.correctNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uncertainNotes => $composableBuilder(
    column: $table.uncertainNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get missedNotes => $composableBuilder(
    column: $table.missedNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get incorrectNotes => $composableBuilder(
    column: $table.incorrectNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracyPercent => $composableBuilder(
    column: $table.accuracyPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get timingMeanAbsMs => $composableBuilder(
    column: $table.timingMeanAbsMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get timingStdDevMs => $composableBuilder(
    column: $table.timingStdDevMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  $$ScoresTableOrderingComposer get scoreId {
    final $$ScoresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableOrderingComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PracticeSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PracticeSessionsTable> {
  $$PracticeSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get scoreTitle => $composableBuilder(
    column: $table.scoreTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentId => $composableBuilder(
    column: $table.instrumentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instrumentName => $composableBuilder(
    column: $table.instrumentName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<double> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedNotes => $composableBuilder(
    column: $table.expectedNotes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get correctNotes => $composableBuilder(
    column: $table.correctNotes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get uncertainNotes => $composableBuilder(
    column: $table.uncertainNotes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get missedNotes => $composableBuilder(
    column: $table.missedNotes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get incorrectNotes => $composableBuilder(
    column: $table.incorrectNotes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get accuracyPercent => $composableBuilder(
    column: $table.accuracyPercent,
    builder: (column) => column,
  );

  GeneratedColumn<double> get timingMeanAbsMs => $composableBuilder(
    column: $table.timingMeanAbsMs,
    builder: (column) => column,
  );

  GeneratedColumn<double> get timingStdDevMs => $composableBuilder(
    column: $table.timingStdDevMs,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  $$ScoresTableAnnotationComposer get scoreId {
    final $$ScoresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.scoreId,
      referencedTable: $db.scores,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScoresTableAnnotationComposer(
            $db: $db,
            $table: $db.scores,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> practiceEventsRefs<T extends Object>(
    Expression<T> Function($$PracticeEventsTableAnnotationComposer a) f,
  ) {
    final $$PracticeEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.practiceEvents,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PracticeEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.practiceEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PracticeSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PracticeSessionsTable,
          PracticeSession,
          $$PracticeSessionsTableFilterComposer,
          $$PracticeSessionsTableOrderingComposer,
          $$PracticeSessionsTableAnnotationComposer,
          $$PracticeSessionsTableCreateCompanionBuilder,
          $$PracticeSessionsTableUpdateCompanionBuilder,
          (PracticeSession, $$PracticeSessionsTableReferences),
          PracticeSession,
          PrefetchHooks Function({bool scoreId, bool practiceEventsRefs})
        > {
  $$PracticeSessionsTableTableManager(
    _$AppDatabase db,
    $PracticeSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PracticeSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PracticeSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PracticeSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> scoreId = const Value.absent(),
                Value<String> scoreTitle = const Value.absent(),
                Value<String> instrumentId = const Value.absent(),
                Value<String> instrumentName = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> endedAt = const Value.absent(),
                Value<double> durationSeconds = const Value.absent(),
                Value<int> expectedNotes = const Value.absent(),
                Value<int> correctNotes = const Value.absent(),
                Value<int> uncertainNotes = const Value.absent(),
                Value<int> missedNotes = const Value.absent(),
                Value<int> incorrectNotes = const Value.absent(),
                Value<double> accuracyPercent = const Value.absent(),
                Value<double> timingMeanAbsMs = const Value.absent(),
                Value<double> timingStdDevMs = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PracticeSessionsCompanion(
                id: id,
                scoreId: scoreId,
                scoreTitle: scoreTitle,
                instrumentId: instrumentId,
                instrumentName: instrumentName,
                startedAt: startedAt,
                endedAt: endedAt,
                durationSeconds: durationSeconds,
                expectedNotes: expectedNotes,
                correctNotes: correctNotes,
                uncertainNotes: uncertainNotes,
                missedNotes: missedNotes,
                incorrectNotes: incorrectNotes,
                accuracyPercent: accuracyPercent,
                timingMeanAbsMs: timingMeanAbsMs,
                timingStdDevMs: timingStdDevMs,
                completed: completed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String scoreId,
                required String scoreTitle,
                required String instrumentId,
                required String instrumentName,
                required DateTime startedAt,
                required DateTime endedAt,
                Value<double> durationSeconds = const Value.absent(),
                Value<int> expectedNotes = const Value.absent(),
                Value<int> correctNotes = const Value.absent(),
                Value<int> uncertainNotes = const Value.absent(),
                Value<int> missedNotes = const Value.absent(),
                Value<int> incorrectNotes = const Value.absent(),
                Value<double> accuracyPercent = const Value.absent(),
                Value<double> timingMeanAbsMs = const Value.absent(),
                Value<double> timingStdDevMs = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PracticeSessionsCompanion.insert(
                id: id,
                scoreId: scoreId,
                scoreTitle: scoreTitle,
                instrumentId: instrumentId,
                instrumentName: instrumentName,
                startedAt: startedAt,
                endedAt: endedAt,
                durationSeconds: durationSeconds,
                expectedNotes: expectedNotes,
                correctNotes: correctNotes,
                uncertainNotes: uncertainNotes,
                missedNotes: missedNotes,
                incorrectNotes: incorrectNotes,
                accuracyPercent: accuracyPercent,
                timingMeanAbsMs: timingMeanAbsMs,
                timingStdDevMs: timingStdDevMs,
                completed: completed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PracticeSessionsTable, PracticeSession>(table),
                  $$PracticeSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({scoreId = false, practiceEventsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (practiceEventsRefs) db.practiceEvents,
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
                        if (scoreId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.scoreId,
                                    referencedTable:
                                        $$PracticeSessionsTableReferences
                                            ._scoreIdTable(db),
                                    referencedColumn:
                                        $$PracticeSessionsTableReferences
                                            ._scoreIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (practiceEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          PracticeSession,
                          $PracticeSessionsTable,
                          PracticeEvent,
                          $PracticeEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PracticeSessionsTableReferences
                              ._practiceEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PracticeSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).practiceEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'session_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PracticeSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PracticeSessionsTable,
      PracticeSession,
      $$PracticeSessionsTableFilterComposer,
      $$PracticeSessionsTableOrderingComposer,
      $$PracticeSessionsTableAnnotationComposer,
      $$PracticeSessionsTableCreateCompanionBuilder,
      $$PracticeSessionsTableUpdateCompanionBuilder,
      (PracticeSession, $$PracticeSessionsTableReferences),
      PracticeSession,
      PrefetchHooks Function({bool scoreId, bool practiceEventsRefs})
    >;
typedef $$PracticeEventsTableCreateCompanionBuilder =
    PracticeEventsCompanion Function({
      Value<int> id,
      required String sessionId,
      required String expectedNoteId,
      Value<int?> expectedMidi,
      Value<String> detectedMidis,
      required String status,
      Value<double> confidence,
      Value<double> timingErrorMs,
      Value<int> measureNumber,
      Value<int> stepIndex,
      Value<int> timestampUs,
    });
typedef $$PracticeEventsTableUpdateCompanionBuilder =
    PracticeEventsCompanion Function({
      Value<int> id,
      Value<String> sessionId,
      Value<String> expectedNoteId,
      Value<int?> expectedMidi,
      Value<String> detectedMidis,
      Value<String> status,
      Value<double> confidence,
      Value<double> timingErrorMs,
      Value<int> measureNumber,
      Value<int> stepIndex,
      Value<int> timestampUs,
    });

final class $$PracticeEventsTableReferences
    extends BaseReferences<_$AppDatabase, $PracticeEventsTable, PracticeEvent> {
  $$PracticeEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PracticeSessionsTable _sessionIdTable(_$AppDatabase db) => db
      .practiceSessions
      .createAlias('practice_events__session_id__practice_sessions__id');

  $$PracticeSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$PracticeSessionsTableTableManager(
      $_db,
      $_db.practiceSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PracticeEventsTableFilterComposer
    extends Composer<_$AppDatabase, $PracticeEventsTable> {
  $$PracticeEventsTableFilterComposer({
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

  ColumnFilters<String> get expectedNoteId => $composableBuilder(
    column: $table.expectedNoteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedMidi => $composableBuilder(
    column: $table.expectedMidi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detectedMidis => $composableBuilder(
    column: $table.detectedMidis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get timingErrorMs => $composableBuilder(
    column: $table.timingErrorMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get measureNumber => $composableBuilder(
    column: $table.measureNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampUs => $composableBuilder(
    column: $table.timestampUs,
    builder: (column) => ColumnFilters(column),
  );

  $$PracticeSessionsTableFilterComposer get sessionId {
    final $$PracticeSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.practiceSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PracticeSessionsTableFilterComposer(
            $db: $db,
            $table: $db.practiceSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PracticeEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $PracticeEventsTable> {
  $$PracticeEventsTableOrderingComposer({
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

  ColumnOrderings<String> get expectedNoteId => $composableBuilder(
    column: $table.expectedNoteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedMidi => $composableBuilder(
    column: $table.expectedMidi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detectedMidis => $composableBuilder(
    column: $table.detectedMidis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get timingErrorMs => $composableBuilder(
    column: $table.timingErrorMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get measureNumber => $composableBuilder(
    column: $table.measureNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampUs => $composableBuilder(
    column: $table.timestampUs,
    builder: (column) => ColumnOrderings(column),
  );

  $$PracticeSessionsTableOrderingComposer get sessionId {
    final $$PracticeSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.practiceSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PracticeSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.practiceSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PracticeEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PracticeEventsTable> {
  $$PracticeEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get expectedNoteId => $composableBuilder(
    column: $table.expectedNoteId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedMidi => $composableBuilder(
    column: $table.expectedMidi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get detectedMidis => $composableBuilder(
    column: $table.detectedMidis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<double> get timingErrorMs => $composableBuilder(
    column: $table.timingErrorMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get measureNumber => $composableBuilder(
    column: $table.measureNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stepIndex =>
      $composableBuilder(column: $table.stepIndex, builder: (column) => column);

  GeneratedColumn<int> get timestampUs => $composableBuilder(
    column: $table.timestampUs,
    builder: (column) => column,
  );

  $$PracticeSessionsTableAnnotationComposer get sessionId {
    final $$PracticeSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.practiceSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PracticeSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.practiceSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PracticeEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PracticeEventsTable,
          PracticeEvent,
          $$PracticeEventsTableFilterComposer,
          $$PracticeEventsTableOrderingComposer,
          $$PracticeEventsTableAnnotationComposer,
          $$PracticeEventsTableCreateCompanionBuilder,
          $$PracticeEventsTableUpdateCompanionBuilder,
          (PracticeEvent, $$PracticeEventsTableReferences),
          PracticeEvent,
          PrefetchHooks Function({bool sessionId})
        > {
  $$PracticeEventsTableTableManager(
    _$AppDatabase db,
    $PracticeEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PracticeEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PracticeEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PracticeEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> expectedNoteId = const Value.absent(),
                Value<int?> expectedMidi = const Value.absent(),
                Value<String> detectedMidis = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<double> timingErrorMs = const Value.absent(),
                Value<int> measureNumber = const Value.absent(),
                Value<int> stepIndex = const Value.absent(),
                Value<int> timestampUs = const Value.absent(),
              }) => PracticeEventsCompanion(
                id: id,
                sessionId: sessionId,
                expectedNoteId: expectedNoteId,
                expectedMidi: expectedMidi,
                detectedMidis: detectedMidis,
                status: status,
                confidence: confidence,
                timingErrorMs: timingErrorMs,
                measureNumber: measureNumber,
                stepIndex: stepIndex,
                timestampUs: timestampUs,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sessionId,
                required String expectedNoteId,
                Value<int?> expectedMidi = const Value.absent(),
                Value<String> detectedMidis = const Value.absent(),
                required String status,
                Value<double> confidence = const Value.absent(),
                Value<double> timingErrorMs = const Value.absent(),
                Value<int> measureNumber = const Value.absent(),
                Value<int> stepIndex = const Value.absent(),
                Value<int> timestampUs = const Value.absent(),
              }) => PracticeEventsCompanion.insert(
                id: id,
                sessionId: sessionId,
                expectedNoteId: expectedNoteId,
                expectedMidi: expectedMidi,
                detectedMidis: detectedMidis,
                status: status,
                confidence: confidence,
                timingErrorMs: timingErrorMs,
                measureNumber: measureNumber,
                stepIndex: stepIndex,
                timestampUs: timestampUs,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PracticeEventsTable, PracticeEvent>(table),
                  $$PracticeEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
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
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$PracticeEventsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn:
                                    $$PracticeEventsTableReferences
                                        ._sessionIdTable(db)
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

typedef $$PracticeEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PracticeEventsTable,
      PracticeEvent,
      $$PracticeEventsTableFilterComposer,
      $$PracticeEventsTableOrderingComposer,
      $$PracticeEventsTableAnnotationComposer,
      $$PracticeEventsTableCreateCompanionBuilder,
      $$PracticeEventsTableUpdateCompanionBuilder,
      (PracticeEvent, $$PracticeEventsTableReferences),
      PracticeEvent,
      PrefetchHooks Function({bool sessionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ScoresTableTableManager get scores =>
      $$ScoresTableTableManager(_db, _db.scores);
  $$ScorePartsTableTableManager get scoreParts =>
      $$ScorePartsTableTableManager(_db, _db.scoreParts);
  $$ScoreMeasuresTableTableManager get scoreMeasures =>
      $$ScoreMeasuresTableTableManager(_db, _db.scoreMeasures);
  $$ScoreNotesTableTableManager get scoreNotes =>
      $$ScoreNotesTableTableManager(_db, _db.scoreNotes);
  $$InstrumentsTableTableManager get instruments =>
      $$InstrumentsTableTableManager(_db, _db.instruments);
  $$PracticeSessionsTableTableManager get practiceSessions =>
      $$PracticeSessionsTableTableManager(_db, _db.practiceSessions);
  $$PracticeEventsTableTableManager get practiceEvents =>
      $$PracticeEventsTableTableManager(_db, _db.practiceEvents);
}
