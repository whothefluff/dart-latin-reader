// dart format width=80
// ignore_for_file: type=lint
import 'package:drift/drift.dart' as i0;
import 'package:latin_reader/src/external/library_versions.drift.dart' as i1;

typedef $LibraryVersionsCreateCompanionBuilder =
    i1.LibraryVersionsCompanion Function({
      required int id,
      required int bundleRevision,
      required int referenceDataRevision,
      required int importVersion,
      required int derivationVersion,
    });
typedef $LibraryVersionsUpdateCompanionBuilder =
    i1.LibraryVersionsCompanion Function({
      i0.Value<int> id,
      i0.Value<int> bundleRevision,
      i0.Value<int> referenceDataRevision,
      i0.Value<int> importVersion,
      i0.Value<int> derivationVersion,
    });

class $LibraryVersionsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.LibraryVersions> {
  $LibraryVersionsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get bundleRevision => $composableBuilder(
    column: $table.bundleRevision,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get referenceDataRevision => $composableBuilder(
    column: $table.referenceDataRevision,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get importVersion => $composableBuilder(
    column: $table.importVersion,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get derivationVersion => $composableBuilder(
    column: $table.derivationVersion,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $LibraryVersionsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.LibraryVersions> {
  $LibraryVersionsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get bundleRevision => $composableBuilder(
    column: $table.bundleRevision,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get referenceDataRevision => $composableBuilder(
    column: $table.referenceDataRevision,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get importVersion => $composableBuilder(
    column: $table.importVersion,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get derivationVersion => $composableBuilder(
    column: $table.derivationVersion,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $LibraryVersionsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.LibraryVersions> {
  $LibraryVersionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  i0.GeneratedColumn<int> get bundleRevision => $composableBuilder(
    column: $table.bundleRevision,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get referenceDataRevision => $composableBuilder(
    column: $table.referenceDataRevision,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get importVersion => $composableBuilder(
    column: $table.importVersion,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get derivationVersion => $composableBuilder(
    column: $table.derivationVersion,
    builder: (column) => column,
  );
}

class $LibraryVersionsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.LibraryVersions,
          i1.LibraryVersion,
          i1.$LibraryVersionsFilterComposer,
          i1.$LibraryVersionsOrderingComposer,
          i1.$LibraryVersionsAnnotationComposer,
          $LibraryVersionsCreateCompanionBuilder,
          $LibraryVersionsUpdateCompanionBuilder,
          (
            i1.LibraryVersion,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.LibraryVersions,
              i1.LibraryVersion
            >,
          ),
          i1.LibraryVersion,
          i0.PrefetchHooks Function()
        > {
  $LibraryVersionsTableManager(
    i0.GeneratedDatabase db,
    i1.LibraryVersions table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$LibraryVersionsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$LibraryVersionsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$LibraryVersionsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<int> id = const i0.Value.absent(),
                i0.Value<int> bundleRevision = const i0.Value.absent(),
                i0.Value<int> referenceDataRevision = const i0.Value.absent(),
                i0.Value<int> importVersion = const i0.Value.absent(),
                i0.Value<int> derivationVersion = const i0.Value.absent(),
              }) => i1.LibraryVersionsCompanion(
                id: id,
                bundleRevision: bundleRevision,
                referenceDataRevision: referenceDataRevision,
                importVersion: importVersion,
                derivationVersion: derivationVersion,
              ),
          createCompanionCallback:
              ({
                required int id,
                required int bundleRevision,
                required int referenceDataRevision,
                required int importVersion,
                required int derivationVersion,
              }) => i1.LibraryVersionsCompanion.insert(
                id: id,
                bundleRevision: bundleRevision,
                referenceDataRevision: referenceDataRevision,
                importVersion: importVersion,
                derivationVersion: derivationVersion,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.LibraryVersions, i1.LibraryVersion>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.LibraryVersions,
                    i1.LibraryVersion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $LibraryVersionsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.LibraryVersions,
      i1.LibraryVersion,
      i1.$LibraryVersionsFilterComposer,
      i1.$LibraryVersionsOrderingComposer,
      i1.$LibraryVersionsAnnotationComposer,
      $LibraryVersionsCreateCompanionBuilder,
      $LibraryVersionsUpdateCompanionBuilder,
      (
        i1.LibraryVersion,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.LibraryVersions,
          i1.LibraryVersion
        >,
      ),
      i1.LibraryVersion,
      i0.PrefetchHooks Function()
    >;

class LibraryVersions extends i0.Table
    with i0.TableInfo<LibraryVersions, i1.LibraryVersion> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  LibraryVersions(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _idMeta = const i0.VerificationMeta('id');
  late final i0.GeneratedColumn<int> id = i0.GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (id = 1)',
  );
  static const i0.VerificationMeta _bundleRevisionMeta =
      const i0.VerificationMeta('bundleRevision');
  late final i0.GeneratedColumn<int> bundleRevision = i0.GeneratedColumn<int>(
    'bundleRevision',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (bundleRevision >= 0)',
  );
  static const i0.VerificationMeta _referenceDataRevisionMeta =
      const i0.VerificationMeta('referenceDataRevision');
  late final i0.GeneratedColumn<int> referenceDataRevision =
      i0.GeneratedColumn<int>(
        'referenceDataRevision',
        aliasedName,
        false,
        type: i0.DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (referenceDataRevision >= 0)',
      );
  static const i0.VerificationMeta _importVersionMeta =
      const i0.VerificationMeta('importVersion');
  late final i0.GeneratedColumn<int> importVersion = i0.GeneratedColumn<int>(
    'importVersion',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _derivationVersionMeta =
      const i0.VerificationMeta('derivationVersion');
  late final i0.GeneratedColumn<int> derivationVersion =
      i0.GeneratedColumn<int>(
        'derivationVersion',
        aliasedName,
        false,
        type: i0.DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [
    id,
    bundleRevision,
    referenceDataRevision,
    importVersion,
    derivationVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'LibraryVersions';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.LibraryVersion> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('bundleRevision')) {
      context.handle(
        _bundleRevisionMeta,
        bundleRevision.isAcceptableOrUnknown(
          data['bundleRevision']!,
          _bundleRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bundleRevisionMeta);
    }
    if (data.containsKey('referenceDataRevision')) {
      context.handle(
        _referenceDataRevisionMeta,
        referenceDataRevision.isAcceptableOrUnknown(
          data['referenceDataRevision']!,
          _referenceDataRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_referenceDataRevisionMeta);
    }
    if (data.containsKey('importVersion')) {
      context.handle(
        _importVersionMeta,
        importVersion.isAcceptableOrUnknown(
          data['importVersion']!,
          _importVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importVersionMeta);
    }
    if (data.containsKey('derivationVersion')) {
      context.handle(
        _derivationVersionMeta,
        derivationVersion.isAcceptableOrUnknown(
          data['derivationVersion']!,
          _derivationVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_derivationVersionMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {id};
  @override
  i1.LibraryVersion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryVersion(
      id: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      bundleRevision: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}bundleRevision'],
      )!,
      referenceDataRevision: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}referenceDataRevision'],
      )!,
      importVersion: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}importVersion'],
      )!,
      derivationVersion: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}derivationVersion'],
      )!,
    );
  }

  @override
  LibraryVersions createAlias(String alias) {
    return LibraryVersions(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class LibraryVersion extends i0.DataClass
    implements i0.Insertable<i1.LibraryVersion> {
  final int id;

  /// a single row
  final int bundleRevision;

  /// 0 before any bundled database
  final int referenceDataRevision;

  /// 0 without the morphology and the dictionary
  final int importVersion;
  final int derivationVersion;
  const LibraryVersion({
    required this.id,
    required this.bundleRevision,
    required this.referenceDataRevision,
    required this.importVersion,
    required this.derivationVersion,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['id'] = i0.Variable<int>(id);
    map['bundleRevision'] = i0.Variable<int>(bundleRevision);
    map['referenceDataRevision'] = i0.Variable<int>(referenceDataRevision);
    map['importVersion'] = i0.Variable<int>(importVersion);
    map['derivationVersion'] = i0.Variable<int>(derivationVersion);
    return map;
  }

  i1.LibraryVersionsCompanion toCompanion(bool nullToAbsent) {
    return i1.LibraryVersionsCompanion(
      id: i0.Value(id),
      bundleRevision: i0.Value(bundleRevision),
      referenceDataRevision: i0.Value(referenceDataRevision),
      importVersion: i0.Value(importVersion),
      derivationVersion: i0.Value(derivationVersion),
    );
  }

  factory LibraryVersion.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryVersion(
      id: serializer.fromJson<int>(json['id']),
      bundleRevision: serializer.fromJson<int>(json['bundleRevision']),
      referenceDataRevision: serializer.fromJson<int>(
        json['referenceDataRevision'],
      ),
      importVersion: serializer.fromJson<int>(json['importVersion']),
      derivationVersion: serializer.fromJson<int>(json['derivationVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bundleRevision': serializer.toJson<int>(bundleRevision),
      'referenceDataRevision': serializer.toJson<int>(referenceDataRevision),
      'importVersion': serializer.toJson<int>(importVersion),
      'derivationVersion': serializer.toJson<int>(derivationVersion),
    };
  }

  i1.LibraryVersion copyWith({
    int? id,
    int? bundleRevision,
    int? referenceDataRevision,
    int? importVersion,
    int? derivationVersion,
  }) => i1.LibraryVersion(
    id: id ?? this.id,
    bundleRevision: bundleRevision ?? this.bundleRevision,
    referenceDataRevision: referenceDataRevision ?? this.referenceDataRevision,
    importVersion: importVersion ?? this.importVersion,
    derivationVersion: derivationVersion ?? this.derivationVersion,
  );
  LibraryVersion copyWithCompanion(i1.LibraryVersionsCompanion data) {
    return LibraryVersion(
      id: data.id.present ? data.id.value : this.id,
      bundleRevision: data.bundleRevision.present
          ? data.bundleRevision.value
          : this.bundleRevision,
      referenceDataRevision: data.referenceDataRevision.present
          ? data.referenceDataRevision.value
          : this.referenceDataRevision,
      importVersion: data.importVersion.present
          ? data.importVersion.value
          : this.importVersion,
      derivationVersion: data.derivationVersion.present
          ? data.derivationVersion.value
          : this.derivationVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LibraryVersion(')
          ..write('id: $id, ')
          ..write('bundleRevision: $bundleRevision, ')
          ..write('referenceDataRevision: $referenceDataRevision, ')
          ..write('importVersion: $importVersion, ')
          ..write('derivationVersion: $derivationVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    bundleRevision,
    referenceDataRevision,
    importVersion,
    derivationVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryVersion &&
          other.id == this.id &&
          other.bundleRevision == this.bundleRevision &&
          other.referenceDataRevision == this.referenceDataRevision &&
          other.importVersion == this.importVersion &&
          other.derivationVersion == this.derivationVersion);
}

class LibraryVersionsCompanion extends i0.UpdateCompanion<i1.LibraryVersion> {
  final i0.Value<int> id;
  final i0.Value<int> bundleRevision;
  final i0.Value<int> referenceDataRevision;
  final i0.Value<int> importVersion;
  final i0.Value<int> derivationVersion;
  const LibraryVersionsCompanion({
    this.id = const i0.Value.absent(),
    this.bundleRevision = const i0.Value.absent(),
    this.referenceDataRevision = const i0.Value.absent(),
    this.importVersion = const i0.Value.absent(),
    this.derivationVersion = const i0.Value.absent(),
  });
  LibraryVersionsCompanion.insert({
    required int id,
    required int bundleRevision,
    required int referenceDataRevision,
    required int importVersion,
    required int derivationVersion,
  }) : id = i0.Value(id),
       bundleRevision = i0.Value(bundleRevision),
       referenceDataRevision = i0.Value(referenceDataRevision),
       importVersion = i0.Value(importVersion),
       derivationVersion = i0.Value(derivationVersion);
  static i0.Insertable<i1.LibraryVersion> custom({
    i0.Expression<int>? id,
    i0.Expression<int>? bundleRevision,
    i0.Expression<int>? referenceDataRevision,
    i0.Expression<int>? importVersion,
    i0.Expression<int>? derivationVersion,
  }) {
    return i0.RawValuesInsertable({
      if (id != null) 'id': id,
      if (bundleRevision != null) 'bundleRevision': bundleRevision,
      if (referenceDataRevision != null)
        'referenceDataRevision': referenceDataRevision,
      if (importVersion != null) 'importVersion': importVersion,
      if (derivationVersion != null) 'derivationVersion': derivationVersion,
    });
  }

  i1.LibraryVersionsCompanion copyWith({
    i0.Value<int>? id,
    i0.Value<int>? bundleRevision,
    i0.Value<int>? referenceDataRevision,
    i0.Value<int>? importVersion,
    i0.Value<int>? derivationVersion,
  }) {
    return i1.LibraryVersionsCompanion(
      id: id ?? this.id,
      bundleRevision: bundleRevision ?? this.bundleRevision,
      referenceDataRevision:
          referenceDataRevision ?? this.referenceDataRevision,
      importVersion: importVersion ?? this.importVersion,
      derivationVersion: derivationVersion ?? this.derivationVersion,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (id.present) {
      map['id'] = i0.Variable<int>(id.value);
    }
    if (bundleRevision.present) {
      map['bundleRevision'] = i0.Variable<int>(bundleRevision.value);
    }
    if (referenceDataRevision.present) {
      map['referenceDataRevision'] = i0.Variable<int>(
        referenceDataRevision.value,
      );
    }
    if (importVersion.present) {
      map['importVersion'] = i0.Variable<int>(importVersion.value);
    }
    if (derivationVersion.present) {
      map['derivationVersion'] = i0.Variable<int>(derivationVersion.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LibraryVersionsCompanion(')
          ..write('id: $id, ')
          ..write('bundleRevision: $bundleRevision, ')
          ..write('referenceDataRevision: $referenceDataRevision, ')
          ..write('importVersion: $importVersion, ')
          ..write('derivationVersion: $derivationVersion')
          ..write(')'))
        .toString();
  }
}
