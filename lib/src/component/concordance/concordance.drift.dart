// dart format width=80
// ignore_for_file: type=lint
import 'package:drift/drift.dart' as i0;
import 'package:latin_reader/src/component/concordance/concordance.drift.dart'
    as i1;

import 'dart:typed_data' as i2;

import 'package:latin_reader/src/external/uuid_converter.dart' as i3;
import 'package:drift/internal/modular.dart' as i4;
import 'package:latin_reader/src/component/concordance/concordance_query.dart'
    as i5;
import 'package:latin_reader/src/component/concordance/grammar_values_api.dart'
    as i6;

typedef $ConcordanceDetailsCreateCompanionBuilder =
    i1.ConcordanceDetailsCompanion Function({
      required String form,
      required int item,
      required String dictionaryRef,
      required String sublemma,
    });
typedef $ConcordanceDetailsUpdateCompanionBuilder =
    i1.ConcordanceDetailsCompanion Function({
      i0.Value<String> form,
      i0.Value<int> item,
      i0.Value<String> dictionaryRef,
      i0.Value<String> sublemma,
    });

class $ConcordanceDetailsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceDetails> {
  $ConcordanceDetailsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get dictionaryRef => $composableBuilder(
    column: $table.dictionaryRef,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get sublemma => $composableBuilder(
    column: $table.sublemma,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $ConcordanceDetailsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceDetails> {
  $ConcordanceDetailsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get dictionaryRef => $composableBuilder(
    column: $table.dictionaryRef,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get sublemma => $composableBuilder(
    column: $table.sublemma,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $ConcordanceDetailsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceDetails> {
  $ConcordanceDetailsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  i0.GeneratedColumn<int> get item =>
      $composableBuilder(column: $table.item, builder: (column) => column);

  i0.GeneratedColumn<String> get dictionaryRef => $composableBuilder(
    column: $table.dictionaryRef,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get sublemma =>
      $composableBuilder(column: $table.sublemma, builder: (column) => column);
}

class $ConcordanceDetailsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.ConcordanceDetails,
          i1.ConcordanceDetail,
          i1.$ConcordanceDetailsFilterComposer,
          i1.$ConcordanceDetailsOrderingComposer,
          i1.$ConcordanceDetailsAnnotationComposer,
          $ConcordanceDetailsCreateCompanionBuilder,
          $ConcordanceDetailsUpdateCompanionBuilder,
          (
            i1.ConcordanceDetail,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.ConcordanceDetails,
              i1.ConcordanceDetail
            >,
          ),
          i1.ConcordanceDetail,
          i0.PrefetchHooks Function()
        > {
  $ConcordanceDetailsTableManager(
    i0.GeneratedDatabase db,
    i1.ConcordanceDetails table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$ConcordanceDetailsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$ConcordanceDetailsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$ConcordanceDetailsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> form = const i0.Value.absent(),
                i0.Value<int> item = const i0.Value.absent(),
                i0.Value<String> dictionaryRef = const i0.Value.absent(),
                i0.Value<String> sublemma = const i0.Value.absent(),
              }) => i1.ConcordanceDetailsCompanion(
                form: form,
                item: item,
                dictionaryRef: dictionaryRef,
                sublemma: sublemma,
              ),
          createCompanionCallback:
              ({
                required String form,
                required int item,
                required String dictionaryRef,
                required String sublemma,
              }) => i1.ConcordanceDetailsCompanion.insert(
                form: form,
                item: item,
                dictionaryRef: dictionaryRef,
                sublemma: sublemma,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.ConcordanceDetails, i1.ConcordanceDetail>(
                    table,
                  ),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.ConcordanceDetails,
                    i1.ConcordanceDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ConcordanceDetailsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.ConcordanceDetails,
      i1.ConcordanceDetail,
      i1.$ConcordanceDetailsFilterComposer,
      i1.$ConcordanceDetailsOrderingComposer,
      i1.$ConcordanceDetailsAnnotationComposer,
      $ConcordanceDetailsCreateCompanionBuilder,
      $ConcordanceDetailsUpdateCompanionBuilder,
      (
        i1.ConcordanceDetail,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.ConcordanceDetails,
          i1.ConcordanceDetail
        >,
      ),
      i1.ConcordanceDetail,
      i0.PrefetchHooks Function()
    >;
typedef $ConcordanceDetailInflectionsCreateCompanionBuilder =
    i1.ConcordanceDetailInflectionsCompanion Function({
      required String form,
      required int item,
      required int cnt,
      required String partOfSpeech,
      i0.Value<String?> gramCase,
      i0.Value<String?> number,
      i0.Value<String?> gender,
      i0.Value<String?> declension,
      i0.Value<String?> person,
      i0.Value<String?> verbForm,
      i0.Value<String?> tense,
      i0.Value<String?> voice,
    });
typedef $ConcordanceDetailInflectionsUpdateCompanionBuilder =
    i1.ConcordanceDetailInflectionsCompanion Function({
      i0.Value<String> form,
      i0.Value<int> item,
      i0.Value<int> cnt,
      i0.Value<String> partOfSpeech,
      i0.Value<String?> gramCase,
      i0.Value<String?> number,
      i0.Value<String?> gender,
      i0.Value<String?> declension,
      i0.Value<String?> person,
      i0.Value<String?> verbForm,
      i0.Value<String?> tense,
      i0.Value<String?> voice,
    });

class $ConcordanceDetailInflectionsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceDetailInflections> {
  $ConcordanceDetailInflectionsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get cnt => $composableBuilder(
    column: $table.cnt,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get gramCase => $composableBuilder(
    column: $table.gramCase,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get declension => $composableBuilder(
    column: $table.declension,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get person => $composableBuilder(
    column: $table.person,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get verbForm => $composableBuilder(
    column: $table.verbForm,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get tense => $composableBuilder(
    column: $table.tense,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get voice => $composableBuilder(
    column: $table.voice,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $ConcordanceDetailInflectionsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceDetailInflections> {
  $ConcordanceDetailInflectionsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get cnt => $composableBuilder(
    column: $table.cnt,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get gramCase => $composableBuilder(
    column: $table.gramCase,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get declension => $composableBuilder(
    column: $table.declension,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get person => $composableBuilder(
    column: $table.person,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get verbForm => $composableBuilder(
    column: $table.verbForm,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get tense => $composableBuilder(
    column: $table.tense,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get voice => $composableBuilder(
    column: $table.voice,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $ConcordanceDetailInflectionsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceDetailInflections> {
  $ConcordanceDetailInflectionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  i0.GeneratedColumn<int> get item =>
      $composableBuilder(column: $table.item, builder: (column) => column);

  i0.GeneratedColumn<int> get cnt =>
      $composableBuilder(column: $table.cnt, builder: (column) => column);

  i0.GeneratedColumn<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get gramCase =>
      $composableBuilder(column: $table.gramCase, builder: (column) => column);

  i0.GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  i0.GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  i0.GeneratedColumn<String> get declension => $composableBuilder(
    column: $table.declension,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get person =>
      $composableBuilder(column: $table.person, builder: (column) => column);

  i0.GeneratedColumn<String> get verbForm =>
      $composableBuilder(column: $table.verbForm, builder: (column) => column);

  i0.GeneratedColumn<String> get tense =>
      $composableBuilder(column: $table.tense, builder: (column) => column);

  i0.GeneratedColumn<String> get voice =>
      $composableBuilder(column: $table.voice, builder: (column) => column);
}

class $ConcordanceDetailInflectionsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.ConcordanceDetailInflections,
          i1.ConcordanceDetailInflection,
          i1.$ConcordanceDetailInflectionsFilterComposer,
          i1.$ConcordanceDetailInflectionsOrderingComposer,
          i1.$ConcordanceDetailInflectionsAnnotationComposer,
          $ConcordanceDetailInflectionsCreateCompanionBuilder,
          $ConcordanceDetailInflectionsUpdateCompanionBuilder,
          (
            i1.ConcordanceDetailInflection,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.ConcordanceDetailInflections,
              i1.ConcordanceDetailInflection
            >,
          ),
          i1.ConcordanceDetailInflection,
          i0.PrefetchHooks Function()
        > {
  $ConcordanceDetailInflectionsTableManager(
    i0.GeneratedDatabase db,
    i1.ConcordanceDetailInflections table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$ConcordanceDetailInflectionsFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              i1.$ConcordanceDetailInflectionsOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$ConcordanceDetailInflectionsAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> form = const i0.Value.absent(),
                i0.Value<int> item = const i0.Value.absent(),
                i0.Value<int> cnt = const i0.Value.absent(),
                i0.Value<String> partOfSpeech = const i0.Value.absent(),
                i0.Value<String?> gramCase = const i0.Value.absent(),
                i0.Value<String?> number = const i0.Value.absent(),
                i0.Value<String?> gender = const i0.Value.absent(),
                i0.Value<String?> declension = const i0.Value.absent(),
                i0.Value<String?> person = const i0.Value.absent(),
                i0.Value<String?> verbForm = const i0.Value.absent(),
                i0.Value<String?> tense = const i0.Value.absent(),
                i0.Value<String?> voice = const i0.Value.absent(),
              }) => i1.ConcordanceDetailInflectionsCompanion(
                form: form,
                item: item,
                cnt: cnt,
                partOfSpeech: partOfSpeech,
                gramCase: gramCase,
                number: number,
                gender: gender,
                declension: declension,
                person: person,
                verbForm: verbForm,
                tense: tense,
                voice: voice,
              ),
          createCompanionCallback:
              ({
                required String form,
                required int item,
                required int cnt,
                required String partOfSpeech,
                i0.Value<String?> gramCase = const i0.Value.absent(),
                i0.Value<String?> number = const i0.Value.absent(),
                i0.Value<String?> gender = const i0.Value.absent(),
                i0.Value<String?> declension = const i0.Value.absent(),
                i0.Value<String?> person = const i0.Value.absent(),
                i0.Value<String?> verbForm = const i0.Value.absent(),
                i0.Value<String?> tense = const i0.Value.absent(),
                i0.Value<String?> voice = const i0.Value.absent(),
              }) => i1.ConcordanceDetailInflectionsCompanion.insert(
                form: form,
                item: item,
                cnt: cnt,
                partOfSpeech: partOfSpeech,
                gramCase: gramCase,
                number: number,
                gender: gender,
                declension: declension,
                person: person,
                verbForm: verbForm,
                tense: tense,
                voice: voice,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.ConcordanceDetailInflections,
                    i1.ConcordanceDetailInflection
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.ConcordanceDetailInflections,
                    i1.ConcordanceDetailInflection
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ConcordanceDetailInflectionsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.ConcordanceDetailInflections,
      i1.ConcordanceDetailInflection,
      i1.$ConcordanceDetailInflectionsFilterComposer,
      i1.$ConcordanceDetailInflectionsOrderingComposer,
      i1.$ConcordanceDetailInflectionsAnnotationComposer,
      $ConcordanceDetailInflectionsCreateCompanionBuilder,
      $ConcordanceDetailInflectionsUpdateCompanionBuilder,
      (
        i1.ConcordanceDetailInflection,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.ConcordanceDetailInflections,
          i1.ConcordanceDetailInflection
        >,
      ),
      i1.ConcordanceDetailInflection,
      i0.PrefetchHooks Function()
    >;
typedef $ConcordanceResolvedLnsRefsCreateCompanionBuilder =
    i1.ConcordanceResolvedLnsRefsCompanion Function({
      required String dictionaryRef,
      required String lnsEntryKey,
      i0.Value<String?> partOfSpeech,
      i0.Value<String?> inflection,
    });
typedef $ConcordanceResolvedLnsRefsUpdateCompanionBuilder =
    i1.ConcordanceResolvedLnsRefsCompanion Function({
      i0.Value<String> dictionaryRef,
      i0.Value<String> lnsEntryKey,
      i0.Value<String?> partOfSpeech,
      i0.Value<String?> inflection,
    });

class $ConcordanceResolvedLnsRefsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceResolvedLnsRefs> {
  $ConcordanceResolvedLnsRefsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<String> get dictionaryRef => $composableBuilder(
    column: $table.dictionaryRef,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get lnsEntryKey => $composableBuilder(
    column: $table.lnsEntryKey,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get inflection => $composableBuilder(
    column: $table.inflection,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $ConcordanceResolvedLnsRefsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceResolvedLnsRefs> {
  $ConcordanceResolvedLnsRefsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<String> get dictionaryRef => $composableBuilder(
    column: $table.dictionaryRef,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get lnsEntryKey => $composableBuilder(
    column: $table.lnsEntryKey,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get inflection => $composableBuilder(
    column: $table.inflection,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $ConcordanceResolvedLnsRefsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceResolvedLnsRefs> {
  $ConcordanceResolvedLnsRefsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get dictionaryRef => $composableBuilder(
    column: $table.dictionaryRef,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get lnsEntryKey => $composableBuilder(
    column: $table.lnsEntryKey,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get inflection => $composableBuilder(
    column: $table.inflection,
    builder: (column) => column,
  );
}

class $ConcordanceResolvedLnsRefsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.ConcordanceResolvedLnsRefs,
          i1.ConcordanceResolvedLnsRef,
          i1.$ConcordanceResolvedLnsRefsFilterComposer,
          i1.$ConcordanceResolvedLnsRefsOrderingComposer,
          i1.$ConcordanceResolvedLnsRefsAnnotationComposer,
          $ConcordanceResolvedLnsRefsCreateCompanionBuilder,
          $ConcordanceResolvedLnsRefsUpdateCompanionBuilder,
          (
            i1.ConcordanceResolvedLnsRef,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.ConcordanceResolvedLnsRefs,
              i1.ConcordanceResolvedLnsRef
            >,
          ),
          i1.ConcordanceResolvedLnsRef,
          i0.PrefetchHooks Function()
        > {
  $ConcordanceResolvedLnsRefsTableManager(
    i0.GeneratedDatabase db,
    i1.ConcordanceResolvedLnsRefs table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$ConcordanceResolvedLnsRefsFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              i1.$ConcordanceResolvedLnsRefsOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$ConcordanceResolvedLnsRefsAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> dictionaryRef = const i0.Value.absent(),
                i0.Value<String> lnsEntryKey = const i0.Value.absent(),
                i0.Value<String?> partOfSpeech = const i0.Value.absent(),
                i0.Value<String?> inflection = const i0.Value.absent(),
              }) => i1.ConcordanceResolvedLnsRefsCompanion(
                dictionaryRef: dictionaryRef,
                lnsEntryKey: lnsEntryKey,
                partOfSpeech: partOfSpeech,
                inflection: inflection,
              ),
          createCompanionCallback:
              ({
                required String dictionaryRef,
                required String lnsEntryKey,
                i0.Value<String?> partOfSpeech = const i0.Value.absent(),
                i0.Value<String?> inflection = const i0.Value.absent(),
              }) => i1.ConcordanceResolvedLnsRefsCompanion.insert(
                dictionaryRef: dictionaryRef,
                lnsEntryKey: lnsEntryKey,
                partOfSpeech: partOfSpeech,
                inflection: inflection,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.ConcordanceResolvedLnsRefs,
                    i1.ConcordanceResolvedLnsRef
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.ConcordanceResolvedLnsRefs,
                    i1.ConcordanceResolvedLnsRef
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ConcordanceResolvedLnsRefsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.ConcordanceResolvedLnsRefs,
      i1.ConcordanceResolvedLnsRef,
      i1.$ConcordanceResolvedLnsRefsFilterComposer,
      i1.$ConcordanceResolvedLnsRefsOrderingComposer,
      i1.$ConcordanceResolvedLnsRefsAnnotationComposer,
      $ConcordanceResolvedLnsRefsCreateCompanionBuilder,
      $ConcordanceResolvedLnsRefsUpdateCompanionBuilder,
      (
        i1.ConcordanceResolvedLnsRef,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.ConcordanceResolvedLnsRefs,
          i1.ConcordanceResolvedLnsRef
        >,
      ),
      i1.ConcordanceResolvedLnsRef,
      i0.PrefetchHooks Function()
    >;
typedef $ConcordanceWorkContentsCreateCompanionBuilder =
    i1.ConcordanceWorkContentsCompanion Function({
      required String workId,
      required int idx,
      required String word,
      required String sourceReference,
      required int sentenceIdx,
      i0.Value<int?> wordIdx,
      i0.Value<String?> enclitic,
      required bool isPrintedShort,
      required String macronizedWord,
      required bool isTitle,
      i0.Value<String?> encliticHostForm,
      i0.Value<String?> macronEncliticHostForm,
      i0.Value<String?> lookupForm,
      i0.Value<String?> macronLookupForm,
    });
typedef $ConcordanceWorkContentsUpdateCompanionBuilder =
    i1.ConcordanceWorkContentsCompanion Function({
      i0.Value<String> workId,
      i0.Value<int> idx,
      i0.Value<String> word,
      i0.Value<String> sourceReference,
      i0.Value<int> sentenceIdx,
      i0.Value<int?> wordIdx,
      i0.Value<String?> enclitic,
      i0.Value<bool> isPrintedShort,
      i0.Value<String> macronizedWord,
      i0.Value<bool> isTitle,
      i0.Value<String?> encliticHostForm,
      i0.Value<String?> macronEncliticHostForm,
      i0.Value<String?> lookupForm,
      i0.Value<String?> macronLookupForm,
    });

class $ConcordanceWorkContentsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceWorkContents> {
  $ConcordanceWorkContentsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List> get workId =>
      $composableBuilder(
        column: $table.workId,
        builder: (column) => i0.ColumnWithTypeConverterFilters(column),
      );

  i0.ColumnFilters<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get sourceReference => $composableBuilder(
    column: $table.sourceReference,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get sentenceIdx => $composableBuilder(
    column: $table.sentenceIdx,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get wordIdx => $composableBuilder(
    column: $table.wordIdx,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get enclitic => $composableBuilder(
    column: $table.enclitic,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<bool> get isPrintedShort => $composableBuilder(
    column: $table.isPrintedShort,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<bool> get isTitle => $composableBuilder(
    column: $table.isTitle,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get encliticHostForm => $composableBuilder(
    column: $table.encliticHostForm,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get macronEncliticHostForm => $composableBuilder(
    column: $table.macronEncliticHostForm,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get lookupForm => $composableBuilder(
    column: $table.lookupForm,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get macronLookupForm => $composableBuilder(
    column: $table.macronLookupForm,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $ConcordanceWorkContentsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceWorkContents> {
  $ConcordanceWorkContentsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get workId => $composableBuilder(
    column: $table.workId,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get sourceReference => $composableBuilder(
    column: $table.sourceReference,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get sentenceIdx => $composableBuilder(
    column: $table.sentenceIdx,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get wordIdx => $composableBuilder(
    column: $table.wordIdx,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get enclitic => $composableBuilder(
    column: $table.enclitic,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<bool> get isPrintedShort => $composableBuilder(
    column: $table.isPrintedShort,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<bool> get isTitle => $composableBuilder(
    column: $table.isTitle,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get encliticHostForm => $composableBuilder(
    column: $table.encliticHostForm,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get macronEncliticHostForm => $composableBuilder(
    column: $table.macronEncliticHostForm,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get lookupForm => $composableBuilder(
    column: $table.lookupForm,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get macronLookupForm => $composableBuilder(
    column: $table.macronLookupForm,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $ConcordanceWorkContentsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.ConcordanceWorkContents> {
  $ConcordanceWorkContentsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get workId =>
      $composableBuilder(column: $table.workId, builder: (column) => column);

  i0.GeneratedColumn<int> get idx =>
      $composableBuilder(column: $table.idx, builder: (column) => column);

  i0.GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  i0.GeneratedColumn<String> get sourceReference => $composableBuilder(
    column: $table.sourceReference,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get sentenceIdx => $composableBuilder(
    column: $table.sentenceIdx,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get wordIdx =>
      $composableBuilder(column: $table.wordIdx, builder: (column) => column);

  i0.GeneratedColumn<String> get enclitic =>
      $composableBuilder(column: $table.enclitic, builder: (column) => column);

  i0.GeneratedColumn<bool> get isPrintedShort => $composableBuilder(
    column: $table.isPrintedShort,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => column,
  );

  i0.GeneratedColumn<bool> get isTitle =>
      $composableBuilder(column: $table.isTitle, builder: (column) => column);

  i0.GeneratedColumn<String> get encliticHostForm => $composableBuilder(
    column: $table.encliticHostForm,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get macronEncliticHostForm => $composableBuilder(
    column: $table.macronEncliticHostForm,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get lookupForm => $composableBuilder(
    column: $table.lookupForm,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get macronLookupForm => $composableBuilder(
    column: $table.macronLookupForm,
    builder: (column) => column,
  );
}

class $ConcordanceWorkContentsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.ConcordanceWorkContents,
          i1.ConcordanceWorkContent,
          i1.$ConcordanceWorkContentsFilterComposer,
          i1.$ConcordanceWorkContentsOrderingComposer,
          i1.$ConcordanceWorkContentsAnnotationComposer,
          $ConcordanceWorkContentsCreateCompanionBuilder,
          $ConcordanceWorkContentsUpdateCompanionBuilder,
          (
            i1.ConcordanceWorkContent,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.ConcordanceWorkContents,
              i1.ConcordanceWorkContent
            >,
          ),
          i1.ConcordanceWorkContent,
          i0.PrefetchHooks Function()
        > {
  $ConcordanceWorkContentsTableManager(
    i0.GeneratedDatabase db,
    i1.ConcordanceWorkContents table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$ConcordanceWorkContentsFilterComposer($db: db, $table: table),
          createOrderingComposer: () => i1
              .$ConcordanceWorkContentsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$ConcordanceWorkContentsAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> workId = const i0.Value.absent(),
                i0.Value<int> idx = const i0.Value.absent(),
                i0.Value<String> word = const i0.Value.absent(),
                i0.Value<String> sourceReference = const i0.Value.absent(),
                i0.Value<int> sentenceIdx = const i0.Value.absent(),
                i0.Value<int?> wordIdx = const i0.Value.absent(),
                i0.Value<String?> enclitic = const i0.Value.absent(),
                i0.Value<bool> isPrintedShort = const i0.Value.absent(),
                i0.Value<String> macronizedWord = const i0.Value.absent(),
                i0.Value<bool> isTitle = const i0.Value.absent(),
                i0.Value<String?> encliticHostForm = const i0.Value.absent(),
                i0.Value<String?> macronEncliticHostForm =
                    const i0.Value.absent(),
                i0.Value<String?> lookupForm = const i0.Value.absent(),
                i0.Value<String?> macronLookupForm = const i0.Value.absent(),
              }) => i1.ConcordanceWorkContentsCompanion(
                workId: workId,
                idx: idx,
                word: word,
                sourceReference: sourceReference,
                sentenceIdx: sentenceIdx,
                wordIdx: wordIdx,
                enclitic: enclitic,
                isPrintedShort: isPrintedShort,
                macronizedWord: macronizedWord,
                isTitle: isTitle,
                encliticHostForm: encliticHostForm,
                macronEncliticHostForm: macronEncliticHostForm,
                lookupForm: lookupForm,
                macronLookupForm: macronLookupForm,
              ),
          createCompanionCallback:
              ({
                required String workId,
                required int idx,
                required String word,
                required String sourceReference,
                required int sentenceIdx,
                i0.Value<int?> wordIdx = const i0.Value.absent(),
                i0.Value<String?> enclitic = const i0.Value.absent(),
                required bool isPrintedShort,
                required String macronizedWord,
                required bool isTitle,
                i0.Value<String?> encliticHostForm = const i0.Value.absent(),
                i0.Value<String?> macronEncliticHostForm =
                    const i0.Value.absent(),
                i0.Value<String?> lookupForm = const i0.Value.absent(),
                i0.Value<String?> macronLookupForm = const i0.Value.absent(),
              }) => i1.ConcordanceWorkContentsCompanion.insert(
                workId: workId,
                idx: idx,
                word: word,
                sourceReference: sourceReference,
                sentenceIdx: sentenceIdx,
                wordIdx: wordIdx,
                enclitic: enclitic,
                isPrintedShort: isPrintedShort,
                macronizedWord: macronizedWord,
                isTitle: isTitle,
                encliticHostForm: encliticHostForm,
                macronEncliticHostForm: macronEncliticHostForm,
                lookupForm: lookupForm,
                macronLookupForm: macronLookupForm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.ConcordanceWorkContents,
                    i1.ConcordanceWorkContent
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.ConcordanceWorkContents,
                    i1.ConcordanceWorkContent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ConcordanceWorkContentsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.ConcordanceWorkContents,
      i1.ConcordanceWorkContent,
      i1.$ConcordanceWorkContentsFilterComposer,
      i1.$ConcordanceWorkContentsOrderingComposer,
      i1.$ConcordanceWorkContentsAnnotationComposer,
      $ConcordanceWorkContentsCreateCompanionBuilder,
      $ConcordanceWorkContentsUpdateCompanionBuilder,
      (
        i1.ConcordanceWorkContent,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.ConcordanceWorkContents,
          i1.ConcordanceWorkContent
        >,
      ),
      i1.ConcordanceWorkContent,
      i0.PrefetchHooks Function()
    >;
typedef $ConcordanceCountableWordCandidateAnalysesCreateCompanionBuilder =
    i1.ConcordanceCountableWordCandidateAnalysesCompanion Function({
      required String workId,
      required int idx,
      required int componentOrdinal,
      required String form,
      required int item,
    });
typedef $ConcordanceCountableWordCandidateAnalysesUpdateCompanionBuilder =
    i1.ConcordanceCountableWordCandidateAnalysesCompanion Function({
      i0.Value<String> workId,
      i0.Value<int> idx,
      i0.Value<int> componentOrdinal,
      i0.Value<String> form,
      i0.Value<int> item,
    });

class $ConcordanceCountableWordCandidateAnalysesFilterComposer
    extends
        i0.Composer<
          i0.GeneratedDatabase,
          i1.ConcordanceCountableWordCandidateAnalyses
        > {
  $ConcordanceCountableWordCandidateAnalysesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List> get workId =>
      $composableBuilder(
        column: $table.workId,
        builder: (column) => i0.ColumnWithTypeConverterFilters(column),
      );

  i0.ColumnFilters<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get componentOrdinal => $composableBuilder(
    column: $table.componentOrdinal,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $ConcordanceCountableWordCandidateAnalysesOrderingComposer
    extends
        i0.Composer<
          i0.GeneratedDatabase,
          i1.ConcordanceCountableWordCandidateAnalyses
        > {
  $ConcordanceCountableWordCandidateAnalysesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get workId => $composableBuilder(
    column: $table.workId,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get componentOrdinal => $composableBuilder(
    column: $table.componentOrdinal,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $ConcordanceCountableWordCandidateAnalysesAnnotationComposer
    extends
        i0.Composer<
          i0.GeneratedDatabase,
          i1.ConcordanceCountableWordCandidateAnalyses
        > {
  $ConcordanceCountableWordCandidateAnalysesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get workId =>
      $composableBuilder(column: $table.workId, builder: (column) => column);

  i0.GeneratedColumn<int> get idx =>
      $composableBuilder(column: $table.idx, builder: (column) => column);

  i0.GeneratedColumn<int> get componentOrdinal => $composableBuilder(
    column: $table.componentOrdinal,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  i0.GeneratedColumn<int> get item =>
      $composableBuilder(column: $table.item, builder: (column) => column);
}

class $ConcordanceCountableWordCandidateAnalysesTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.ConcordanceCountableWordCandidateAnalyses,
          i1.ConcordanceCountableWordCandidateAnalyse,
          i1.$ConcordanceCountableWordCandidateAnalysesFilterComposer,
          i1.$ConcordanceCountableWordCandidateAnalysesOrderingComposer,
          i1.$ConcordanceCountableWordCandidateAnalysesAnnotationComposer,
          $ConcordanceCountableWordCandidateAnalysesCreateCompanionBuilder,
          $ConcordanceCountableWordCandidateAnalysesUpdateCompanionBuilder,
          (
            i1.ConcordanceCountableWordCandidateAnalyse,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.ConcordanceCountableWordCandidateAnalyses,
              i1.ConcordanceCountableWordCandidateAnalyse
            >,
          ),
          i1.ConcordanceCountableWordCandidateAnalyse,
          i0.PrefetchHooks Function()
        > {
  $ConcordanceCountableWordCandidateAnalysesTableManager(
    i0.GeneratedDatabase db,
    i1.ConcordanceCountableWordCandidateAnalyses table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$ConcordanceCountableWordCandidateAnalysesFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              i1.$ConcordanceCountableWordCandidateAnalysesOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$ConcordanceCountableWordCandidateAnalysesAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> workId = const i0.Value.absent(),
                i0.Value<int> idx = const i0.Value.absent(),
                i0.Value<int> componentOrdinal = const i0.Value.absent(),
                i0.Value<String> form = const i0.Value.absent(),
                i0.Value<int> item = const i0.Value.absent(),
              }) => i1.ConcordanceCountableWordCandidateAnalysesCompanion(
                workId: workId,
                idx: idx,
                componentOrdinal: componentOrdinal,
                form: form,
                item: item,
              ),
          createCompanionCallback:
              ({
                required String workId,
                required int idx,
                required int componentOrdinal,
                required String form,
                required int item,
              }) =>
                  i1.ConcordanceCountableWordCandidateAnalysesCompanion.insert(
                    workId: workId,
                    idx: idx,
                    componentOrdinal: componentOrdinal,
                    form: form,
                    item: item,
                  ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.ConcordanceCountableWordCandidateAnalyses,
                    i1.ConcordanceCountableWordCandidateAnalyse
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.ConcordanceCountableWordCandidateAnalyses,
                    i1.ConcordanceCountableWordCandidateAnalyse
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ConcordanceCountableWordCandidateAnalysesProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.ConcordanceCountableWordCandidateAnalyses,
      i1.ConcordanceCountableWordCandidateAnalyse,
      i1.$ConcordanceCountableWordCandidateAnalysesFilterComposer,
      i1.$ConcordanceCountableWordCandidateAnalysesOrderingComposer,
      i1.$ConcordanceCountableWordCandidateAnalysesAnnotationComposer,
      $ConcordanceCountableWordCandidateAnalysesCreateCompanionBuilder,
      $ConcordanceCountableWordCandidateAnalysesUpdateCompanionBuilder,
      (
        i1.ConcordanceCountableWordCandidateAnalyse,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.ConcordanceCountableWordCandidateAnalyses,
          i1.ConcordanceCountableWordCandidateAnalyse
        >,
      ),
      i1.ConcordanceCountableWordCandidateAnalyse,
      i0.PrefetchHooks Function()
    >;
typedef $ConcordanceSpellingsWithSemivowelsCreateCompanionBuilder =
    i1.ConcordanceSpellingsWithSemivowelsCompanion Function({
      required String spellingInVowelLetters,
      required String spelling,
    });
typedef $ConcordanceSpellingsWithSemivowelsUpdateCompanionBuilder =
    i1.ConcordanceSpellingsWithSemivowelsCompanion Function({
      i0.Value<String> spellingInVowelLetters,
      i0.Value<String> spelling,
    });

class $ConcordanceSpellingsWithSemivowelsFilterComposer
    extends
        i0.Composer<
          i0.GeneratedDatabase,
          i1.ConcordanceSpellingsWithSemivowels
        > {
  $ConcordanceSpellingsWithSemivowelsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<String> get spellingInVowelLetters => $composableBuilder(
    column: $table.spellingInVowelLetters,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get spelling => $composableBuilder(
    column: $table.spelling,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $ConcordanceSpellingsWithSemivowelsOrderingComposer
    extends
        i0.Composer<
          i0.GeneratedDatabase,
          i1.ConcordanceSpellingsWithSemivowels
        > {
  $ConcordanceSpellingsWithSemivowelsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<String> get spellingInVowelLetters => $composableBuilder(
    column: $table.spellingInVowelLetters,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get spelling => $composableBuilder(
    column: $table.spelling,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $ConcordanceSpellingsWithSemivowelsAnnotationComposer
    extends
        i0.Composer<
          i0.GeneratedDatabase,
          i1.ConcordanceSpellingsWithSemivowels
        > {
  $ConcordanceSpellingsWithSemivowelsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get spellingInVowelLetters => $composableBuilder(
    column: $table.spellingInVowelLetters,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get spelling =>
      $composableBuilder(column: $table.spelling, builder: (column) => column);
}

class $ConcordanceSpellingsWithSemivowelsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.ConcordanceSpellingsWithSemivowels,
          i1.ConcordanceSpellingsWithSemivowel,
          i1.$ConcordanceSpellingsWithSemivowelsFilterComposer,
          i1.$ConcordanceSpellingsWithSemivowelsOrderingComposer,
          i1.$ConcordanceSpellingsWithSemivowelsAnnotationComposer,
          $ConcordanceSpellingsWithSemivowelsCreateCompanionBuilder,
          $ConcordanceSpellingsWithSemivowelsUpdateCompanionBuilder,
          (
            i1.ConcordanceSpellingsWithSemivowel,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.ConcordanceSpellingsWithSemivowels,
              i1.ConcordanceSpellingsWithSemivowel
            >,
          ),
          i1.ConcordanceSpellingsWithSemivowel,
          i0.PrefetchHooks Function()
        > {
  $ConcordanceSpellingsWithSemivowelsTableManager(
    i0.GeneratedDatabase db,
    i1.ConcordanceSpellingsWithSemivowels table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$ConcordanceSpellingsWithSemivowelsFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              i1.$ConcordanceSpellingsWithSemivowelsOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$ConcordanceSpellingsWithSemivowelsAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> spellingInVowelLetters =
                    const i0.Value.absent(),
                i0.Value<String> spelling = const i0.Value.absent(),
              }) => i1.ConcordanceSpellingsWithSemivowelsCompanion(
                spellingInVowelLetters: spellingInVowelLetters,
                spelling: spelling,
              ),
          createCompanionCallback:
              ({
                required String spellingInVowelLetters,
                required String spelling,
              }) => i1.ConcordanceSpellingsWithSemivowelsCompanion.insert(
                spellingInVowelLetters: spellingInVowelLetters,
                spelling: spelling,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.ConcordanceSpellingsWithSemivowels,
                    i1.ConcordanceSpellingsWithSemivowel
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.ConcordanceSpellingsWithSemivowels,
                    i1.ConcordanceSpellingsWithSemivowel
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ConcordanceSpellingsWithSemivowelsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.ConcordanceSpellingsWithSemivowels,
      i1.ConcordanceSpellingsWithSemivowel,
      i1.$ConcordanceSpellingsWithSemivowelsFilterComposer,
      i1.$ConcordanceSpellingsWithSemivowelsOrderingComposer,
      i1.$ConcordanceSpellingsWithSemivowelsAnnotationComposer,
      $ConcordanceSpellingsWithSemivowelsCreateCompanionBuilder,
      $ConcordanceSpellingsWithSemivowelsUpdateCompanionBuilder,
      (
        i1.ConcordanceSpellingsWithSemivowel,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.ConcordanceSpellingsWithSemivowels,
          i1.ConcordanceSpellingsWithSemivowel
        >,
      ),
      i1.ConcordanceSpellingsWithSemivowel,
      i0.PrefetchHooks Function()
    >;

class ConcordanceDetails extends i0.Table
    with i0.TableInfo<ConcordanceDetails, i1.ConcordanceDetail> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  ConcordanceDetails(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _formMeta = const i0.VerificationMeta(
    'form',
  );
  late final i0.GeneratedColumn<String> form = i0.GeneratedColumn<String>(
    'form',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _itemMeta = const i0.VerificationMeta(
    'item',
  );
  late final i0.GeneratedColumn<int> item = i0.GeneratedColumn<int>(
    'item',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _dictionaryRefMeta =
      const i0.VerificationMeta('dictionaryRef');
  late final i0.GeneratedColumn<String> dictionaryRef =
      i0.GeneratedColumn<String>(
        'dictionaryRef',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _sublemmaMeta = const i0.VerificationMeta(
    'sublemma',
  );
  late final i0.GeneratedColumn<String> sublemma = i0.GeneratedColumn<String>(
    'sublemma',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    form,
    item,
    dictionaryRef,
    sublemma,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ConcordanceDetails';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.ConcordanceDetail> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    } else if (isInserting) {
      context.missing(_formMeta);
    }
    if (data.containsKey('item')) {
      context.handle(
        _itemMeta,
        item.isAcceptableOrUnknown(data['item']!, _itemMeta),
      );
    } else if (isInserting) {
      context.missing(_itemMeta);
    }
    if (data.containsKey('dictionaryRef')) {
      context.handle(
        _dictionaryRefMeta,
        dictionaryRef.isAcceptableOrUnknown(
          data['dictionaryRef']!,
          _dictionaryRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dictionaryRefMeta);
    }
    if (data.containsKey('sublemma')) {
      context.handle(
        _sublemmaMeta,
        sublemma.isAcceptableOrUnknown(data['sublemma']!, _sublemmaMeta),
      );
    } else if (isInserting) {
      context.missing(_sublemmaMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {form, item};
  @override
  i1.ConcordanceDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceDetail(
      form: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      item: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}item'],
      )!,
      dictionaryRef: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}dictionaryRef'],
      )!,
      sublemma: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}sublemma'],
      )!,
    );
  }

  @override
  ConcordanceDetails createAlias(String alias) {
    return ConcordanceDetails(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['PRIMARY KEY (form, item)'];
  @override
  bool get dontWriteConstraints => true;
}

class ConcordanceDetail extends i0.DataClass
    implements i0.Insertable<i1.ConcordanceDetail> {
  final String form;
  final int item;
  final String dictionaryRef;
  final String sublemma;
  const ConcordanceDetail({
    required this.form,
    required this.item,
    required this.dictionaryRef,
    required this.sublemma,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['form'] = i0.Variable<String>(form);
    map['item'] = i0.Variable<int>(item);
    map['dictionaryRef'] = i0.Variable<String>(dictionaryRef);
    map['sublemma'] = i0.Variable<String>(sublemma);
    return map;
  }

  i1.ConcordanceDetailsCompanion toCompanion(bool nullToAbsent) {
    return i1.ConcordanceDetailsCompanion(
      form: i0.Value(form),
      item: i0.Value(item),
      dictionaryRef: i0.Value(dictionaryRef),
      sublemma: i0.Value(sublemma),
    );
  }

  factory ConcordanceDetail.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceDetail(
      form: serializer.fromJson<String>(json['form']),
      item: serializer.fromJson<int>(json['item']),
      dictionaryRef: serializer.fromJson<String>(json['dictionaryRef']),
      sublemma: serializer.fromJson<String>(json['sublemma']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'form': serializer.toJson<String>(form),
      'item': serializer.toJson<int>(item),
      'dictionaryRef': serializer.toJson<String>(dictionaryRef),
      'sublemma': serializer.toJson<String>(sublemma),
    };
  }

  i1.ConcordanceDetail copyWith({
    String? form,
    int? item,
    String? dictionaryRef,
    String? sublemma,
  }) => i1.ConcordanceDetail(
    form: form ?? this.form,
    item: item ?? this.item,
    dictionaryRef: dictionaryRef ?? this.dictionaryRef,
    sublemma: sublemma ?? this.sublemma,
  );
  ConcordanceDetail copyWithCompanion(i1.ConcordanceDetailsCompanion data) {
    return ConcordanceDetail(
      form: data.form.present ? data.form.value : this.form,
      item: data.item.present ? data.item.value : this.item,
      dictionaryRef: data.dictionaryRef.present
          ? data.dictionaryRef.value
          : this.dictionaryRef,
      sublemma: data.sublemma.present ? data.sublemma.value : this.sublemma,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceDetail(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('sublemma: $sublemma')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(form, item, dictionaryRef, sublemma);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceDetail &&
          other.form == this.form &&
          other.item == this.item &&
          other.dictionaryRef == this.dictionaryRef &&
          other.sublemma == this.sublemma);
}

class ConcordanceDetailsCompanion
    extends i0.UpdateCompanion<i1.ConcordanceDetail> {
  final i0.Value<String> form;
  final i0.Value<int> item;
  final i0.Value<String> dictionaryRef;
  final i0.Value<String> sublemma;
  const ConcordanceDetailsCompanion({
    this.form = const i0.Value.absent(),
    this.item = const i0.Value.absent(),
    this.dictionaryRef = const i0.Value.absent(),
    this.sublemma = const i0.Value.absent(),
  });
  ConcordanceDetailsCompanion.insert({
    required String form,
    required int item,
    required String dictionaryRef,
    required String sublemma,
  }) : form = i0.Value(form),
       item = i0.Value(item),
       dictionaryRef = i0.Value(dictionaryRef),
       sublemma = i0.Value(sublemma);
  static i0.Insertable<i1.ConcordanceDetail> custom({
    i0.Expression<String>? form,
    i0.Expression<int>? item,
    i0.Expression<String>? dictionaryRef,
    i0.Expression<String>? sublemma,
  }) {
    return i0.RawValuesInsertable({
      if (form != null) 'form': form,
      if (item != null) 'item': item,
      if (dictionaryRef != null) 'dictionaryRef': dictionaryRef,
      if (sublemma != null) 'sublemma': sublemma,
    });
  }

  i1.ConcordanceDetailsCompanion copyWith({
    i0.Value<String>? form,
    i0.Value<int>? item,
    i0.Value<String>? dictionaryRef,
    i0.Value<String>? sublemma,
  }) {
    return i1.ConcordanceDetailsCompanion(
      form: form ?? this.form,
      item: item ?? this.item,
      dictionaryRef: dictionaryRef ?? this.dictionaryRef,
      sublemma: sublemma ?? this.sublemma,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (form.present) {
      map['form'] = i0.Variable<String>(form.value);
    }
    if (item.present) {
      map['item'] = i0.Variable<int>(item.value);
    }
    if (dictionaryRef.present) {
      map['dictionaryRef'] = i0.Variable<String>(dictionaryRef.value);
    }
    if (sublemma.present) {
      map['sublemma'] = i0.Variable<String>(sublemma.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceDetailsCompanion(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('sublemma: $sublemma')
          ..write(')'))
        .toString();
  }
}

i0.Index get concordanceDetailsDictRef => i0.Index(
  'ConcordanceDetails_DictRef',
  'CREATE INDEX ConcordanceDetails_DictRef ON ConcordanceDetails (dictionaryRef)',
);

class ConcordanceDetailInflections extends i0.Table
    with
        i0.TableInfo<
          ConcordanceDetailInflections,
          i1.ConcordanceDetailInflection
        > {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  ConcordanceDetailInflections(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _formMeta = const i0.VerificationMeta(
    'form',
  );
  late final i0.GeneratedColumn<String> form = i0.GeneratedColumn<String>(
    'form',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _itemMeta = const i0.VerificationMeta(
    'item',
  );
  late final i0.GeneratedColumn<int> item = i0.GeneratedColumn<int>(
    'item',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _cntMeta = const i0.VerificationMeta('cnt');
  late final i0.GeneratedColumn<int> cnt = i0.GeneratedColumn<int>(
    'cnt',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _partOfSpeechMeta =
      const i0.VerificationMeta('partOfSpeech');
  late final i0.GeneratedColumn<String> partOfSpeech =
      i0.GeneratedColumn<String>(
        'partOfSpeech',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _gramCaseMeta = const i0.VerificationMeta(
    'gramCase',
  );
  late final i0.GeneratedColumn<String> gramCase = i0.GeneratedColumn<String>(
    'gramCase',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _numberMeta = const i0.VerificationMeta(
    'number',
  );
  late final i0.GeneratedColumn<String> number = i0.GeneratedColumn<String>(
    'number',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _genderMeta = const i0.VerificationMeta(
    'gender',
  );
  late final i0.GeneratedColumn<String> gender = i0.GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _declensionMeta = const i0.VerificationMeta(
    'declension',
  );
  late final i0.GeneratedColumn<String> declension = i0.GeneratedColumn<String>(
    'declension',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _personMeta = const i0.VerificationMeta(
    'person',
  );
  late final i0.GeneratedColumn<String> person = i0.GeneratedColumn<String>(
    'person',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _verbFormMeta = const i0.VerificationMeta(
    'verbForm',
  );
  late final i0.GeneratedColumn<String> verbForm = i0.GeneratedColumn<String>(
    'verbForm',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _tenseMeta = const i0.VerificationMeta(
    'tense',
  );
  late final i0.GeneratedColumn<String> tense = i0.GeneratedColumn<String>(
    'tense',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _voiceMeta = const i0.VerificationMeta(
    'voice',
  );
  late final i0.GeneratedColumn<String> voice = i0.GeneratedColumn<String>(
    'voice',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    form,
    item,
    cnt,
    partOfSpeech,
    gramCase,
    number,
    gender,
    declension,
    person,
    verbForm,
    tense,
    voice,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ConcordanceDetailInflections';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.ConcordanceDetailInflection> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    } else if (isInserting) {
      context.missing(_formMeta);
    }
    if (data.containsKey('item')) {
      context.handle(
        _itemMeta,
        item.isAcceptableOrUnknown(data['item']!, _itemMeta),
      );
    } else if (isInserting) {
      context.missing(_itemMeta);
    }
    if (data.containsKey('cnt')) {
      context.handle(
        _cntMeta,
        cnt.isAcceptableOrUnknown(data['cnt']!, _cntMeta),
      );
    } else if (isInserting) {
      context.missing(_cntMeta);
    }
    if (data.containsKey('partOfSpeech')) {
      context.handle(
        _partOfSpeechMeta,
        partOfSpeech.isAcceptableOrUnknown(
          data['partOfSpeech']!,
          _partOfSpeechMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_partOfSpeechMeta);
    }
    if (data.containsKey('gramCase')) {
      context.handle(
        _gramCaseMeta,
        gramCase.isAcceptableOrUnknown(data['gramCase']!, _gramCaseMeta),
      );
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('declension')) {
      context.handle(
        _declensionMeta,
        declension.isAcceptableOrUnknown(data['declension']!, _declensionMeta),
      );
    }
    if (data.containsKey('person')) {
      context.handle(
        _personMeta,
        person.isAcceptableOrUnknown(data['person']!, _personMeta),
      );
    }
    if (data.containsKey('verbForm')) {
      context.handle(
        _verbFormMeta,
        verbForm.isAcceptableOrUnknown(data['verbForm']!, _verbFormMeta),
      );
    }
    if (data.containsKey('tense')) {
      context.handle(
        _tenseMeta,
        tense.isAcceptableOrUnknown(data['tense']!, _tenseMeta),
      );
    }
    if (data.containsKey('voice')) {
      context.handle(
        _voiceMeta,
        voice.isAcceptableOrUnknown(data['voice']!, _voiceMeta),
      );
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {form, item, cnt};
  @override
  i1.ConcordanceDetailInflection map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceDetailInflection(
      form: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      item: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}item'],
      )!,
      cnt: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}cnt'],
      )!,
      partOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}partOfSpeech'],
      )!,
      gramCase: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}gramCase'],
      ),
      number: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}number'],
      ),
      gender: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      declension: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}declension'],
      ),
      person: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}person'],
      ),
      verbForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}verbForm'],
      ),
      tense: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}tense'],
      ),
      voice: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}voice'],
      ),
    );
  }

  @override
  ConcordanceDetailInflections createAlias(String alias) {
    return ConcordanceDetailInflections(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (form, item, cnt)',
    'FOREIGN KEY (form, item) REFERENCES ConcordanceDetails(form, item)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ConcordanceDetailInflection extends i0.DataClass
    implements i0.Insertable<i1.ConcordanceDetailInflection> {
  final String form;
  final int item;
  final int cnt;
  final String partOfSpeech;
  final String? gramCase;
  final String? number;
  final String? gender;
  final String? declension;
  final String? person;
  final String? verbForm;
  final String? tense;
  final String? voice;
  const ConcordanceDetailInflection({
    required this.form,
    required this.item,
    required this.cnt,
    required this.partOfSpeech,
    this.gramCase,
    this.number,
    this.gender,
    this.declension,
    this.person,
    this.verbForm,
    this.tense,
    this.voice,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['form'] = i0.Variable<String>(form);
    map['item'] = i0.Variable<int>(item);
    map['cnt'] = i0.Variable<int>(cnt);
    map['partOfSpeech'] = i0.Variable<String>(partOfSpeech);
    if (!nullToAbsent || gramCase != null) {
      map['gramCase'] = i0.Variable<String>(gramCase);
    }
    if (!nullToAbsent || number != null) {
      map['number'] = i0.Variable<String>(number);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = i0.Variable<String>(gender);
    }
    if (!nullToAbsent || declension != null) {
      map['declension'] = i0.Variable<String>(declension);
    }
    if (!nullToAbsent || person != null) {
      map['person'] = i0.Variable<String>(person);
    }
    if (!nullToAbsent || verbForm != null) {
      map['verbForm'] = i0.Variable<String>(verbForm);
    }
    if (!nullToAbsent || tense != null) {
      map['tense'] = i0.Variable<String>(tense);
    }
    if (!nullToAbsent || voice != null) {
      map['voice'] = i0.Variable<String>(voice);
    }
    return map;
  }

  i1.ConcordanceDetailInflectionsCompanion toCompanion(bool nullToAbsent) {
    return i1.ConcordanceDetailInflectionsCompanion(
      form: i0.Value(form),
      item: i0.Value(item),
      cnt: i0.Value(cnt),
      partOfSpeech: i0.Value(partOfSpeech),
      gramCase: gramCase == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(gramCase),
      number: number == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(number),
      gender: gender == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(gender),
      declension: declension == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(declension),
      person: person == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(person),
      verbForm: verbForm == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(verbForm),
      tense: tense == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(tense),
      voice: voice == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(voice),
    );
  }

  factory ConcordanceDetailInflection.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceDetailInflection(
      form: serializer.fromJson<String>(json['form']),
      item: serializer.fromJson<int>(json['item']),
      cnt: serializer.fromJson<int>(json['cnt']),
      partOfSpeech: serializer.fromJson<String>(json['partOfSpeech']),
      gramCase: serializer.fromJson<String?>(json['gramCase']),
      number: serializer.fromJson<String?>(json['number']),
      gender: serializer.fromJson<String?>(json['gender']),
      declension: serializer.fromJson<String?>(json['declension']),
      person: serializer.fromJson<String?>(json['person']),
      verbForm: serializer.fromJson<String?>(json['verbForm']),
      tense: serializer.fromJson<String?>(json['tense']),
      voice: serializer.fromJson<String?>(json['voice']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'form': serializer.toJson<String>(form),
      'item': serializer.toJson<int>(item),
      'cnt': serializer.toJson<int>(cnt),
      'partOfSpeech': serializer.toJson<String>(partOfSpeech),
      'gramCase': serializer.toJson<String?>(gramCase),
      'number': serializer.toJson<String?>(number),
      'gender': serializer.toJson<String?>(gender),
      'declension': serializer.toJson<String?>(declension),
      'person': serializer.toJson<String?>(person),
      'verbForm': serializer.toJson<String?>(verbForm),
      'tense': serializer.toJson<String?>(tense),
      'voice': serializer.toJson<String?>(voice),
    };
  }

  i1.ConcordanceDetailInflection copyWith({
    String? form,
    int? item,
    int? cnt,
    String? partOfSpeech,
    i0.Value<String?> gramCase = const i0.Value.absent(),
    i0.Value<String?> number = const i0.Value.absent(),
    i0.Value<String?> gender = const i0.Value.absent(),
    i0.Value<String?> declension = const i0.Value.absent(),
    i0.Value<String?> person = const i0.Value.absent(),
    i0.Value<String?> verbForm = const i0.Value.absent(),
    i0.Value<String?> tense = const i0.Value.absent(),
    i0.Value<String?> voice = const i0.Value.absent(),
  }) => i1.ConcordanceDetailInflection(
    form: form ?? this.form,
    item: item ?? this.item,
    cnt: cnt ?? this.cnt,
    partOfSpeech: partOfSpeech ?? this.partOfSpeech,
    gramCase: gramCase.present ? gramCase.value : this.gramCase,
    number: number.present ? number.value : this.number,
    gender: gender.present ? gender.value : this.gender,
    declension: declension.present ? declension.value : this.declension,
    person: person.present ? person.value : this.person,
    verbForm: verbForm.present ? verbForm.value : this.verbForm,
    tense: tense.present ? tense.value : this.tense,
    voice: voice.present ? voice.value : this.voice,
  );
  ConcordanceDetailInflection copyWithCompanion(
    i1.ConcordanceDetailInflectionsCompanion data,
  ) {
    return ConcordanceDetailInflection(
      form: data.form.present ? data.form.value : this.form,
      item: data.item.present ? data.item.value : this.item,
      cnt: data.cnt.present ? data.cnt.value : this.cnt,
      partOfSpeech: data.partOfSpeech.present
          ? data.partOfSpeech.value
          : this.partOfSpeech,
      gramCase: data.gramCase.present ? data.gramCase.value : this.gramCase,
      number: data.number.present ? data.number.value : this.number,
      gender: data.gender.present ? data.gender.value : this.gender,
      declension: data.declension.present
          ? data.declension.value
          : this.declension,
      person: data.person.present ? data.person.value : this.person,
      verbForm: data.verbForm.present ? data.verbForm.value : this.verbForm,
      tense: data.tense.present ? data.tense.value : this.tense,
      voice: data.voice.present ? data.voice.value : this.voice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceDetailInflection(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('cnt: $cnt, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('gramCase: $gramCase, ')
          ..write('number: $number, ')
          ..write('gender: $gender, ')
          ..write('declension: $declension, ')
          ..write('person: $person, ')
          ..write('verbForm: $verbForm, ')
          ..write('tense: $tense, ')
          ..write('voice: $voice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    form,
    item,
    cnt,
    partOfSpeech,
    gramCase,
    number,
    gender,
    declension,
    person,
    verbForm,
    tense,
    voice,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceDetailInflection &&
          other.form == this.form &&
          other.item == this.item &&
          other.cnt == this.cnt &&
          other.partOfSpeech == this.partOfSpeech &&
          other.gramCase == this.gramCase &&
          other.number == this.number &&
          other.gender == this.gender &&
          other.declension == this.declension &&
          other.person == this.person &&
          other.verbForm == this.verbForm &&
          other.tense == this.tense &&
          other.voice == this.voice);
}

class ConcordanceDetailInflectionsCompanion
    extends i0.UpdateCompanion<i1.ConcordanceDetailInflection> {
  final i0.Value<String> form;
  final i0.Value<int> item;
  final i0.Value<int> cnt;
  final i0.Value<String> partOfSpeech;
  final i0.Value<String?> gramCase;
  final i0.Value<String?> number;
  final i0.Value<String?> gender;
  final i0.Value<String?> declension;
  final i0.Value<String?> person;
  final i0.Value<String?> verbForm;
  final i0.Value<String?> tense;
  final i0.Value<String?> voice;
  const ConcordanceDetailInflectionsCompanion({
    this.form = const i0.Value.absent(),
    this.item = const i0.Value.absent(),
    this.cnt = const i0.Value.absent(),
    this.partOfSpeech = const i0.Value.absent(),
    this.gramCase = const i0.Value.absent(),
    this.number = const i0.Value.absent(),
    this.gender = const i0.Value.absent(),
    this.declension = const i0.Value.absent(),
    this.person = const i0.Value.absent(),
    this.verbForm = const i0.Value.absent(),
    this.tense = const i0.Value.absent(),
    this.voice = const i0.Value.absent(),
  });
  ConcordanceDetailInflectionsCompanion.insert({
    required String form,
    required int item,
    required int cnt,
    required String partOfSpeech,
    this.gramCase = const i0.Value.absent(),
    this.number = const i0.Value.absent(),
    this.gender = const i0.Value.absent(),
    this.declension = const i0.Value.absent(),
    this.person = const i0.Value.absent(),
    this.verbForm = const i0.Value.absent(),
    this.tense = const i0.Value.absent(),
    this.voice = const i0.Value.absent(),
  }) : form = i0.Value(form),
       item = i0.Value(item),
       cnt = i0.Value(cnt),
       partOfSpeech = i0.Value(partOfSpeech);
  static i0.Insertable<i1.ConcordanceDetailInflection> custom({
    i0.Expression<String>? form,
    i0.Expression<int>? item,
    i0.Expression<int>? cnt,
    i0.Expression<String>? partOfSpeech,
    i0.Expression<String>? gramCase,
    i0.Expression<String>? number,
    i0.Expression<String>? gender,
    i0.Expression<String>? declension,
    i0.Expression<String>? person,
    i0.Expression<String>? verbForm,
    i0.Expression<String>? tense,
    i0.Expression<String>? voice,
  }) {
    return i0.RawValuesInsertable({
      if (form != null) 'form': form,
      if (item != null) 'item': item,
      if (cnt != null) 'cnt': cnt,
      if (partOfSpeech != null) 'partOfSpeech': partOfSpeech,
      if (gramCase != null) 'gramCase': gramCase,
      if (number != null) 'number': number,
      if (gender != null) 'gender': gender,
      if (declension != null) 'declension': declension,
      if (person != null) 'person': person,
      if (verbForm != null) 'verbForm': verbForm,
      if (tense != null) 'tense': tense,
      if (voice != null) 'voice': voice,
    });
  }

  i1.ConcordanceDetailInflectionsCompanion copyWith({
    i0.Value<String>? form,
    i0.Value<int>? item,
    i0.Value<int>? cnt,
    i0.Value<String>? partOfSpeech,
    i0.Value<String?>? gramCase,
    i0.Value<String?>? number,
    i0.Value<String?>? gender,
    i0.Value<String?>? declension,
    i0.Value<String?>? person,
    i0.Value<String?>? verbForm,
    i0.Value<String?>? tense,
    i0.Value<String?>? voice,
  }) {
    return i1.ConcordanceDetailInflectionsCompanion(
      form: form ?? this.form,
      item: item ?? this.item,
      cnt: cnt ?? this.cnt,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      gramCase: gramCase ?? this.gramCase,
      number: number ?? this.number,
      gender: gender ?? this.gender,
      declension: declension ?? this.declension,
      person: person ?? this.person,
      verbForm: verbForm ?? this.verbForm,
      tense: tense ?? this.tense,
      voice: voice ?? this.voice,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (form.present) {
      map['form'] = i0.Variable<String>(form.value);
    }
    if (item.present) {
      map['item'] = i0.Variable<int>(item.value);
    }
    if (cnt.present) {
      map['cnt'] = i0.Variable<int>(cnt.value);
    }
    if (partOfSpeech.present) {
      map['partOfSpeech'] = i0.Variable<String>(partOfSpeech.value);
    }
    if (gramCase.present) {
      map['gramCase'] = i0.Variable<String>(gramCase.value);
    }
    if (number.present) {
      map['number'] = i0.Variable<String>(number.value);
    }
    if (gender.present) {
      map['gender'] = i0.Variable<String>(gender.value);
    }
    if (declension.present) {
      map['declension'] = i0.Variable<String>(declension.value);
    }
    if (person.present) {
      map['person'] = i0.Variable<String>(person.value);
    }
    if (verbForm.present) {
      map['verbForm'] = i0.Variable<String>(verbForm.value);
    }
    if (tense.present) {
      map['tense'] = i0.Variable<String>(tense.value);
    }
    if (voice.present) {
      map['voice'] = i0.Variable<String>(voice.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceDetailInflectionsCompanion(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('cnt: $cnt, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('gramCase: $gramCase, ')
          ..write('number: $number, ')
          ..write('gender: $gender, ')
          ..write('declension: $declension, ')
          ..write('person: $person, ')
          ..write('verbForm: $verbForm, ')
          ..write('tense: $tense, ')
          ..write('voice: $voice')
          ..write(')'))
        .toString();
  }
}

class ConcordanceResolvedLnsRefs extends i0.Table
    with
        i0.TableInfo<ConcordanceResolvedLnsRefs, i1.ConcordanceResolvedLnsRef> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  ConcordanceResolvedLnsRefs(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _dictionaryRefMeta =
      const i0.VerificationMeta('dictionaryRef');
  late final i0.GeneratedColumn<String> dictionaryRef =
      i0.GeneratedColumn<String>(
        'dictionaryRef',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _lnsEntryKeyMeta = const i0.VerificationMeta(
    'lnsEntryKey',
  );
  late final i0.GeneratedColumn<String> lnsEntryKey =
      i0.GeneratedColumn<String>(
        'lnsEntryKey',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _partOfSpeechMeta =
      const i0.VerificationMeta('partOfSpeech');
  late final i0.GeneratedColumn<String> partOfSpeech =
      i0.GeneratedColumn<String>(
        'partOfSpeech',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const i0.VerificationMeta _inflectionMeta = const i0.VerificationMeta(
    'inflection',
  );
  late final i0.GeneratedColumn<String> inflection = i0.GeneratedColumn<String>(
    'inflection',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    dictionaryRef,
    lnsEntryKey,
    partOfSpeech,
    inflection,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ConcordanceResolvedLnsRefs';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.ConcordanceResolvedLnsRef> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dictionaryRef')) {
      context.handle(
        _dictionaryRefMeta,
        dictionaryRef.isAcceptableOrUnknown(
          data['dictionaryRef']!,
          _dictionaryRefMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dictionaryRefMeta);
    }
    if (data.containsKey('lnsEntryKey')) {
      context.handle(
        _lnsEntryKeyMeta,
        lnsEntryKey.isAcceptableOrUnknown(
          data['lnsEntryKey']!,
          _lnsEntryKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lnsEntryKeyMeta);
    }
    if (data.containsKey('partOfSpeech')) {
      context.handle(
        _partOfSpeechMeta,
        partOfSpeech.isAcceptableOrUnknown(
          data['partOfSpeech']!,
          _partOfSpeechMeta,
        ),
      );
    }
    if (data.containsKey('inflection')) {
      context.handle(
        _inflectionMeta,
        inflection.isAcceptableOrUnknown(data['inflection']!, _inflectionMeta),
      );
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {dictionaryRef};
  @override
  i1.ConcordanceResolvedLnsRef map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceResolvedLnsRef(
      dictionaryRef: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}dictionaryRef'],
      )!,
      lnsEntryKey: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lnsEntryKey'],
      )!,
      partOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}partOfSpeech'],
      ),
      inflection: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}inflection'],
      ),
    );
  }

  @override
  ConcordanceResolvedLnsRefs createAlias(String alias) {
    return ConcordanceResolvedLnsRefs(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['PRIMARY KEY (dictionaryRef)'];
  @override
  bool get dontWriteConstraints => true;
}

class ConcordanceResolvedLnsRef extends i0.DataClass
    implements i0.Insertable<i1.ConcordanceResolvedLnsRef> {
  final String dictionaryRef;
  final String lnsEntryKey;
  final String? partOfSpeech;
  final String? inflection;
  const ConcordanceResolvedLnsRef({
    required this.dictionaryRef,
    required this.lnsEntryKey,
    this.partOfSpeech,
    this.inflection,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['dictionaryRef'] = i0.Variable<String>(dictionaryRef);
    map['lnsEntryKey'] = i0.Variable<String>(lnsEntryKey);
    if (!nullToAbsent || partOfSpeech != null) {
      map['partOfSpeech'] = i0.Variable<String>(partOfSpeech);
    }
    if (!nullToAbsent || inflection != null) {
      map['inflection'] = i0.Variable<String>(inflection);
    }
    return map;
  }

  i1.ConcordanceResolvedLnsRefsCompanion toCompanion(bool nullToAbsent) {
    return i1.ConcordanceResolvedLnsRefsCompanion(
      dictionaryRef: i0.Value(dictionaryRef),
      lnsEntryKey: i0.Value(lnsEntryKey),
      partOfSpeech: partOfSpeech == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(partOfSpeech),
      inflection: inflection == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(inflection),
    );
  }

  factory ConcordanceResolvedLnsRef.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceResolvedLnsRef(
      dictionaryRef: serializer.fromJson<String>(json['dictionaryRef']),
      lnsEntryKey: serializer.fromJson<String>(json['lnsEntryKey']),
      partOfSpeech: serializer.fromJson<String?>(json['partOfSpeech']),
      inflection: serializer.fromJson<String?>(json['inflection']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionaryRef': serializer.toJson<String>(dictionaryRef),
      'lnsEntryKey': serializer.toJson<String>(lnsEntryKey),
      'partOfSpeech': serializer.toJson<String?>(partOfSpeech),
      'inflection': serializer.toJson<String?>(inflection),
    };
  }

  i1.ConcordanceResolvedLnsRef copyWith({
    String? dictionaryRef,
    String? lnsEntryKey,
    i0.Value<String?> partOfSpeech = const i0.Value.absent(),
    i0.Value<String?> inflection = const i0.Value.absent(),
  }) => i1.ConcordanceResolvedLnsRef(
    dictionaryRef: dictionaryRef ?? this.dictionaryRef,
    lnsEntryKey: lnsEntryKey ?? this.lnsEntryKey,
    partOfSpeech: partOfSpeech.present ? partOfSpeech.value : this.partOfSpeech,
    inflection: inflection.present ? inflection.value : this.inflection,
  );
  ConcordanceResolvedLnsRef copyWithCompanion(
    i1.ConcordanceResolvedLnsRefsCompanion data,
  ) {
    return ConcordanceResolvedLnsRef(
      dictionaryRef: data.dictionaryRef.present
          ? data.dictionaryRef.value
          : this.dictionaryRef,
      lnsEntryKey: data.lnsEntryKey.present
          ? data.lnsEntryKey.value
          : this.lnsEntryKey,
      partOfSpeech: data.partOfSpeech.present
          ? data.partOfSpeech.value
          : this.partOfSpeech,
      inflection: data.inflection.present
          ? data.inflection.value
          : this.inflection,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceResolvedLnsRef(')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('lnsEntryKey: $lnsEntryKey, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('inflection: $inflection')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dictionaryRef, lnsEntryKey, partOfSpeech, inflection);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceResolvedLnsRef &&
          other.dictionaryRef == this.dictionaryRef &&
          other.lnsEntryKey == this.lnsEntryKey &&
          other.partOfSpeech == this.partOfSpeech &&
          other.inflection == this.inflection);
}

class ConcordanceResolvedLnsRefsCompanion
    extends i0.UpdateCompanion<i1.ConcordanceResolvedLnsRef> {
  final i0.Value<String> dictionaryRef;
  final i0.Value<String> lnsEntryKey;
  final i0.Value<String?> partOfSpeech;
  final i0.Value<String?> inflection;
  const ConcordanceResolvedLnsRefsCompanion({
    this.dictionaryRef = const i0.Value.absent(),
    this.lnsEntryKey = const i0.Value.absent(),
    this.partOfSpeech = const i0.Value.absent(),
    this.inflection = const i0.Value.absent(),
  });
  ConcordanceResolvedLnsRefsCompanion.insert({
    required String dictionaryRef,
    required String lnsEntryKey,
    this.partOfSpeech = const i0.Value.absent(),
    this.inflection = const i0.Value.absent(),
  }) : dictionaryRef = i0.Value(dictionaryRef),
       lnsEntryKey = i0.Value(lnsEntryKey);
  static i0.Insertable<i1.ConcordanceResolvedLnsRef> custom({
    i0.Expression<String>? dictionaryRef,
    i0.Expression<String>? lnsEntryKey,
    i0.Expression<String>? partOfSpeech,
    i0.Expression<String>? inflection,
  }) {
    return i0.RawValuesInsertable({
      if (dictionaryRef != null) 'dictionaryRef': dictionaryRef,
      if (lnsEntryKey != null) 'lnsEntryKey': lnsEntryKey,
      if (partOfSpeech != null) 'partOfSpeech': partOfSpeech,
      if (inflection != null) 'inflection': inflection,
    });
  }

  i1.ConcordanceResolvedLnsRefsCompanion copyWith({
    i0.Value<String>? dictionaryRef,
    i0.Value<String>? lnsEntryKey,
    i0.Value<String?>? partOfSpeech,
    i0.Value<String?>? inflection,
  }) {
    return i1.ConcordanceResolvedLnsRefsCompanion(
      dictionaryRef: dictionaryRef ?? this.dictionaryRef,
      lnsEntryKey: lnsEntryKey ?? this.lnsEntryKey,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      inflection: inflection ?? this.inflection,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (dictionaryRef.present) {
      map['dictionaryRef'] = i0.Variable<String>(dictionaryRef.value);
    }
    if (lnsEntryKey.present) {
      map['lnsEntryKey'] = i0.Variable<String>(lnsEntryKey.value);
    }
    if (partOfSpeech.present) {
      map['partOfSpeech'] = i0.Variable<String>(partOfSpeech.value);
    }
    if (inflection.present) {
      map['inflection'] = i0.Variable<String>(inflection.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceResolvedLnsRefsCompanion(')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('lnsEntryKey: $lnsEntryKey, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('inflection: $inflection')
          ..write(')'))
        .toString();
  }
}

class ConcordanceWorkContents extends i0.Table
    with i0.TableInfo<ConcordanceWorkContents, i1.ConcordanceWorkContent> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  ConcordanceWorkContents(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.ConcordanceWorkContents.$converterworkId);
  static const i0.VerificationMeta _idxMeta = const i0.VerificationMeta('idx');
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _wordMeta = const i0.VerificationMeta(
    'word',
  );
  late final i0.GeneratedColumn<String> word = i0.GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _sourceReferenceMeta =
      const i0.VerificationMeta('sourceReference');
  late final i0.GeneratedColumn<String> sourceReference =
      i0.GeneratedColumn<String>(
        'sourceReference',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _sentenceIdxMeta = const i0.VerificationMeta(
    'sentenceIdx',
  );
  late final i0.GeneratedColumn<int> sentenceIdx = i0.GeneratedColumn<int>(
    'sentenceIdx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _wordIdxMeta = const i0.VerificationMeta(
    'wordIdx',
  );
  late final i0.GeneratedColumn<int> wordIdx = i0.GeneratedColumn<int>(
    'wordIdx',
    aliasedName,
    true,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _encliticMeta = const i0.VerificationMeta(
    'enclitic',
  );
  late final i0.GeneratedColumn<String> enclitic = i0.GeneratedColumn<String>(
    'enclitic',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _isPrintedShortMeta =
      const i0.VerificationMeta('isPrintedShort');
  late final i0.GeneratedColumn<bool> isPrintedShort = i0.GeneratedColumn<bool>(
    'isPrintedShort',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _macronizedWordMeta =
      const i0.VerificationMeta('macronizedWord');
  late final i0.GeneratedColumn<String> macronizedWord =
      i0.GeneratedColumn<String>(
        'macronizedWord',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _isTitleMeta = const i0.VerificationMeta(
    'isTitle',
  );
  late final i0.GeneratedColumn<bool> isTitle = i0.GeneratedColumn<bool>(
    'isTitle',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _encliticHostFormMeta =
      const i0.VerificationMeta('encliticHostForm');
  late final i0.GeneratedColumn<String> encliticHostForm =
      i0.GeneratedColumn<String>(
        'encliticHostForm',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const i0.VerificationMeta _macronEncliticHostFormMeta =
      const i0.VerificationMeta('macronEncliticHostForm');
  late final i0.GeneratedColumn<String> macronEncliticHostForm =
      i0.GeneratedColumn<String>(
        'macronEncliticHostForm',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const i0.VerificationMeta _lookupFormMeta = const i0.VerificationMeta(
    'lookupForm',
  );
  late final i0.GeneratedColumn<String> lookupForm = i0.GeneratedColumn<String>(
    'lookupForm',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _macronLookupFormMeta =
      const i0.VerificationMeta('macronLookupForm');
  late final i0.GeneratedColumn<String> macronLookupForm =
      i0.GeneratedColumn<String>(
        'macronLookupForm',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    idx,
    word,
    sourceReference,
    sentenceIdx,
    wordIdx,
    enclitic,
    isPrintedShort,
    macronizedWord,
    isTitle,
    encliticHostForm,
    macronEncliticHostForm,
    lookupForm,
    macronLookupForm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ConcordanceWorkContents';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.ConcordanceWorkContent> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('idx')) {
      context.handle(
        _idxMeta,
        idx.isAcceptableOrUnknown(data['idx']!, _idxMeta),
      );
    } else if (isInserting) {
      context.missing(_idxMeta);
    }
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
    }
    if (data.containsKey('sourceReference')) {
      context.handle(
        _sourceReferenceMeta,
        sourceReference.isAcceptableOrUnknown(
          data['sourceReference']!,
          _sourceReferenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceReferenceMeta);
    }
    if (data.containsKey('sentenceIdx')) {
      context.handle(
        _sentenceIdxMeta,
        sentenceIdx.isAcceptableOrUnknown(
          data['sentenceIdx']!,
          _sentenceIdxMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sentenceIdxMeta);
    }
    if (data.containsKey('wordIdx')) {
      context.handle(
        _wordIdxMeta,
        wordIdx.isAcceptableOrUnknown(data['wordIdx']!, _wordIdxMeta),
      );
    }
    if (data.containsKey('enclitic')) {
      context.handle(
        _encliticMeta,
        enclitic.isAcceptableOrUnknown(data['enclitic']!, _encliticMeta),
      );
    }
    if (data.containsKey('isPrintedShort')) {
      context.handle(
        _isPrintedShortMeta,
        isPrintedShort.isAcceptableOrUnknown(
          data['isPrintedShort']!,
          _isPrintedShortMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isPrintedShortMeta);
    }
    if (data.containsKey('macronizedWord')) {
      context.handle(
        _macronizedWordMeta,
        macronizedWord.isAcceptableOrUnknown(
          data['macronizedWord']!,
          _macronizedWordMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_macronizedWordMeta);
    }
    if (data.containsKey('isTitle')) {
      context.handle(
        _isTitleMeta,
        isTitle.isAcceptableOrUnknown(data['isTitle']!, _isTitleMeta),
      );
    } else if (isInserting) {
      context.missing(_isTitleMeta);
    }
    if (data.containsKey('encliticHostForm')) {
      context.handle(
        _encliticHostFormMeta,
        encliticHostForm.isAcceptableOrUnknown(
          data['encliticHostForm']!,
          _encliticHostFormMeta,
        ),
      );
    }
    if (data.containsKey('macronEncliticHostForm')) {
      context.handle(
        _macronEncliticHostFormMeta,
        macronEncliticHostForm.isAcceptableOrUnknown(
          data['macronEncliticHostForm']!,
          _macronEncliticHostFormMeta,
        ),
      );
    }
    if (data.containsKey('lookupForm')) {
      context.handle(
        _lookupFormMeta,
        lookupForm.isAcceptableOrUnknown(data['lookupForm']!, _lookupFormMeta),
      );
    }
    if (data.containsKey('macronLookupForm')) {
      context.handle(
        _macronLookupFormMeta,
        macronLookupForm.isAcceptableOrUnknown(
          data['macronLookupForm']!,
          _macronLookupFormMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {workId, idx};
  @override
  i1.ConcordanceWorkContent map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceWorkContent(
      workId: i1.ConcordanceWorkContents.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      word: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      sourceReference: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}sourceReference'],
      )!,
      sentenceIdx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}sentenceIdx'],
      )!,
      wordIdx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}wordIdx'],
      ),
      enclitic: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}enclitic'],
      ),
      isPrintedShort: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isPrintedShort'],
      )!,
      macronizedWord: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedWord'],
      )!,
      isTitle: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isTitle'],
      )!,
      encliticHostForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}encliticHostForm'],
      ),
      macronEncliticHostForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronEncliticHostForm'],
      ),
      lookupForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lookupForm'],
      ),
      macronLookupForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronLookupForm'],
      ),
    );
  }

  @override
  ConcordanceWorkContents createAlias(String alias) {
    return ConcordanceWorkContents(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['PRIMARY KEY (workId, idx)'];
  @override
  bool get dontWriteConstraints => true;
}

class ConcordanceWorkContent extends i0.DataClass
    implements i0.Insertable<i1.ConcordanceWorkContent> {
  final String workId;
  final int idx;
  final String word;
  final String sourceReference;
  final int sentenceIdx;
  final int? wordIdx;
  final String? enclitic;
  final bool isPrintedShort;
  final String macronizedWord;
  final bool isTitle;
  final String? encliticHostForm;
  final String? macronEncliticHostForm;
  final String? lookupForm;
  final String? macronLookupForm;
  const ConcordanceWorkContent({
    required this.workId,
    required this.idx,
    required this.word,
    required this.sourceReference,
    required this.sentenceIdx,
    this.wordIdx,
    this.enclitic,
    required this.isPrintedShort,
    required this.macronizedWord,
    required this.isTitle,
    this.encliticHostForm,
    this.macronEncliticHostForm,
    this.lookupForm,
    this.macronLookupForm,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.ConcordanceWorkContents.$converterworkId.toSql(workId),
      );
    }
    map['idx'] = i0.Variable<int>(idx);
    map['word'] = i0.Variable<String>(word);
    map['sourceReference'] = i0.Variable<String>(sourceReference);
    map['sentenceIdx'] = i0.Variable<int>(sentenceIdx);
    if (!nullToAbsent || wordIdx != null) {
      map['wordIdx'] = i0.Variable<int>(wordIdx);
    }
    if (!nullToAbsent || enclitic != null) {
      map['enclitic'] = i0.Variable<String>(enclitic);
    }
    map['isPrintedShort'] = i0.Variable<bool>(isPrintedShort);
    map['macronizedWord'] = i0.Variable<String>(macronizedWord);
    map['isTitle'] = i0.Variable<bool>(isTitle);
    if (!nullToAbsent || encliticHostForm != null) {
      map['encliticHostForm'] = i0.Variable<String>(encliticHostForm);
    }
    if (!nullToAbsent || macronEncliticHostForm != null) {
      map['macronEncliticHostForm'] = i0.Variable<String>(
        macronEncliticHostForm,
      );
    }
    if (!nullToAbsent || lookupForm != null) {
      map['lookupForm'] = i0.Variable<String>(lookupForm);
    }
    if (!nullToAbsent || macronLookupForm != null) {
      map['macronLookupForm'] = i0.Variable<String>(macronLookupForm);
    }
    return map;
  }

  i1.ConcordanceWorkContentsCompanion toCompanion(bool nullToAbsent) {
    return i1.ConcordanceWorkContentsCompanion(
      workId: i0.Value(workId),
      idx: i0.Value(idx),
      word: i0.Value(word),
      sourceReference: i0.Value(sourceReference),
      sentenceIdx: i0.Value(sentenceIdx),
      wordIdx: wordIdx == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(wordIdx),
      enclitic: enclitic == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(enclitic),
      isPrintedShort: i0.Value(isPrintedShort),
      macronizedWord: i0.Value(macronizedWord),
      isTitle: i0.Value(isTitle),
      encliticHostForm: encliticHostForm == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(encliticHostForm),
      macronEncliticHostForm: macronEncliticHostForm == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(macronEncliticHostForm),
      lookupForm: lookupForm == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(lookupForm),
      macronLookupForm: macronLookupForm == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(macronLookupForm),
    );
  }

  factory ConcordanceWorkContent.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceWorkContent(
      workId: serializer.fromJson<String>(json['workId']),
      idx: serializer.fromJson<int>(json['idx']),
      word: serializer.fromJson<String>(json['word']),
      sourceReference: serializer.fromJson<String>(json['sourceReference']),
      sentenceIdx: serializer.fromJson<int>(json['sentenceIdx']),
      wordIdx: serializer.fromJson<int?>(json['wordIdx']),
      enclitic: serializer.fromJson<String?>(json['enclitic']),
      isPrintedShort: serializer.fromJson<bool>(json['isPrintedShort']),
      macronizedWord: serializer.fromJson<String>(json['macronizedWord']),
      isTitle: serializer.fromJson<bool>(json['isTitle']),
      encliticHostForm: serializer.fromJson<String?>(json['encliticHostForm']),
      macronEncliticHostForm: serializer.fromJson<String?>(
        json['macronEncliticHostForm'],
      ),
      lookupForm: serializer.fromJson<String?>(json['lookupForm']),
      macronLookupForm: serializer.fromJson<String?>(json['macronLookupForm']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'idx': serializer.toJson<int>(idx),
      'word': serializer.toJson<String>(word),
      'sourceReference': serializer.toJson<String>(sourceReference),
      'sentenceIdx': serializer.toJson<int>(sentenceIdx),
      'wordIdx': serializer.toJson<int?>(wordIdx),
      'enclitic': serializer.toJson<String?>(enclitic),
      'isPrintedShort': serializer.toJson<bool>(isPrintedShort),
      'macronizedWord': serializer.toJson<String>(macronizedWord),
      'isTitle': serializer.toJson<bool>(isTitle),
      'encliticHostForm': serializer.toJson<String?>(encliticHostForm),
      'macronEncliticHostForm': serializer.toJson<String?>(
        macronEncliticHostForm,
      ),
      'lookupForm': serializer.toJson<String?>(lookupForm),
      'macronLookupForm': serializer.toJson<String?>(macronLookupForm),
    };
  }

  i1.ConcordanceWorkContent copyWith({
    String? workId,
    int? idx,
    String? word,
    String? sourceReference,
    int? sentenceIdx,
    i0.Value<int?> wordIdx = const i0.Value.absent(),
    i0.Value<String?> enclitic = const i0.Value.absent(),
    bool? isPrintedShort,
    String? macronizedWord,
    bool? isTitle,
    i0.Value<String?> encliticHostForm = const i0.Value.absent(),
    i0.Value<String?> macronEncliticHostForm = const i0.Value.absent(),
    i0.Value<String?> lookupForm = const i0.Value.absent(),
    i0.Value<String?> macronLookupForm = const i0.Value.absent(),
  }) => i1.ConcordanceWorkContent(
    workId: workId ?? this.workId,
    idx: idx ?? this.idx,
    word: word ?? this.word,
    sourceReference: sourceReference ?? this.sourceReference,
    sentenceIdx: sentenceIdx ?? this.sentenceIdx,
    wordIdx: wordIdx.present ? wordIdx.value : this.wordIdx,
    enclitic: enclitic.present ? enclitic.value : this.enclitic,
    isPrintedShort: isPrintedShort ?? this.isPrintedShort,
    macronizedWord: macronizedWord ?? this.macronizedWord,
    isTitle: isTitle ?? this.isTitle,
    encliticHostForm: encliticHostForm.present
        ? encliticHostForm.value
        : this.encliticHostForm,
    macronEncliticHostForm: macronEncliticHostForm.present
        ? macronEncliticHostForm.value
        : this.macronEncliticHostForm,
    lookupForm: lookupForm.present ? lookupForm.value : this.lookupForm,
    macronLookupForm: macronLookupForm.present
        ? macronLookupForm.value
        : this.macronLookupForm,
  );
  ConcordanceWorkContent copyWithCompanion(
    i1.ConcordanceWorkContentsCompanion data,
  ) {
    return ConcordanceWorkContent(
      workId: data.workId.present ? data.workId.value : this.workId,
      idx: data.idx.present ? data.idx.value : this.idx,
      word: data.word.present ? data.word.value : this.word,
      sourceReference: data.sourceReference.present
          ? data.sourceReference.value
          : this.sourceReference,
      sentenceIdx: data.sentenceIdx.present
          ? data.sentenceIdx.value
          : this.sentenceIdx,
      wordIdx: data.wordIdx.present ? data.wordIdx.value : this.wordIdx,
      enclitic: data.enclitic.present ? data.enclitic.value : this.enclitic,
      isPrintedShort: data.isPrintedShort.present
          ? data.isPrintedShort.value
          : this.isPrintedShort,
      macronizedWord: data.macronizedWord.present
          ? data.macronizedWord.value
          : this.macronizedWord,
      isTitle: data.isTitle.present ? data.isTitle.value : this.isTitle,
      encliticHostForm: data.encliticHostForm.present
          ? data.encliticHostForm.value
          : this.encliticHostForm,
      macronEncliticHostForm: data.macronEncliticHostForm.present
          ? data.macronEncliticHostForm.value
          : this.macronEncliticHostForm,
      lookupForm: data.lookupForm.present
          ? data.lookupForm.value
          : this.lookupForm,
      macronLookupForm: data.macronLookupForm.present
          ? data.macronLookupForm.value
          : this.macronLookupForm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceWorkContent(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('word: $word, ')
          ..write('sourceReference: $sourceReference, ')
          ..write('sentenceIdx: $sentenceIdx, ')
          ..write('wordIdx: $wordIdx, ')
          ..write('enclitic: $enclitic, ')
          ..write('isPrintedShort: $isPrintedShort, ')
          ..write('macronizedWord: $macronizedWord, ')
          ..write('isTitle: $isTitle, ')
          ..write('encliticHostForm: $encliticHostForm, ')
          ..write('macronEncliticHostForm: $macronEncliticHostForm, ')
          ..write('lookupForm: $lookupForm, ')
          ..write('macronLookupForm: $macronLookupForm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    workId,
    idx,
    word,
    sourceReference,
    sentenceIdx,
    wordIdx,
    enclitic,
    isPrintedShort,
    macronizedWord,
    isTitle,
    encliticHostForm,
    macronEncliticHostForm,
    lookupForm,
    macronLookupForm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceWorkContent &&
          other.workId == this.workId &&
          other.idx == this.idx &&
          other.word == this.word &&
          other.sourceReference == this.sourceReference &&
          other.sentenceIdx == this.sentenceIdx &&
          other.wordIdx == this.wordIdx &&
          other.enclitic == this.enclitic &&
          other.isPrintedShort == this.isPrintedShort &&
          other.macronizedWord == this.macronizedWord &&
          other.isTitle == this.isTitle &&
          other.encliticHostForm == this.encliticHostForm &&
          other.macronEncliticHostForm == this.macronEncliticHostForm &&
          other.lookupForm == this.lookupForm &&
          other.macronLookupForm == this.macronLookupForm);
}

class ConcordanceWorkContentsCompanion
    extends i0.UpdateCompanion<i1.ConcordanceWorkContent> {
  final i0.Value<String> workId;
  final i0.Value<int> idx;
  final i0.Value<String> word;
  final i0.Value<String> sourceReference;
  final i0.Value<int> sentenceIdx;
  final i0.Value<int?> wordIdx;
  final i0.Value<String?> enclitic;
  final i0.Value<bool> isPrintedShort;
  final i0.Value<String> macronizedWord;
  final i0.Value<bool> isTitle;
  final i0.Value<String?> encliticHostForm;
  final i0.Value<String?> macronEncliticHostForm;
  final i0.Value<String?> lookupForm;
  final i0.Value<String?> macronLookupForm;
  const ConcordanceWorkContentsCompanion({
    this.workId = const i0.Value.absent(),
    this.idx = const i0.Value.absent(),
    this.word = const i0.Value.absent(),
    this.sourceReference = const i0.Value.absent(),
    this.sentenceIdx = const i0.Value.absent(),
    this.wordIdx = const i0.Value.absent(),
    this.enclitic = const i0.Value.absent(),
    this.isPrintedShort = const i0.Value.absent(),
    this.macronizedWord = const i0.Value.absent(),
    this.isTitle = const i0.Value.absent(),
    this.encliticHostForm = const i0.Value.absent(),
    this.macronEncliticHostForm = const i0.Value.absent(),
    this.lookupForm = const i0.Value.absent(),
    this.macronLookupForm = const i0.Value.absent(),
  });
  ConcordanceWorkContentsCompanion.insert({
    required String workId,
    required int idx,
    required String word,
    required String sourceReference,
    required int sentenceIdx,
    this.wordIdx = const i0.Value.absent(),
    this.enclitic = const i0.Value.absent(),
    required bool isPrintedShort,
    required String macronizedWord,
    required bool isTitle,
    this.encliticHostForm = const i0.Value.absent(),
    this.macronEncliticHostForm = const i0.Value.absent(),
    this.lookupForm = const i0.Value.absent(),
    this.macronLookupForm = const i0.Value.absent(),
  }) : workId = i0.Value(workId),
       idx = i0.Value(idx),
       word = i0.Value(word),
       sourceReference = i0.Value(sourceReference),
       sentenceIdx = i0.Value(sentenceIdx),
       isPrintedShort = i0.Value(isPrintedShort),
       macronizedWord = i0.Value(macronizedWord),
       isTitle = i0.Value(isTitle);
  static i0.Insertable<i1.ConcordanceWorkContent> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<int>? idx,
    i0.Expression<String>? word,
    i0.Expression<String>? sourceReference,
    i0.Expression<int>? sentenceIdx,
    i0.Expression<int>? wordIdx,
    i0.Expression<String>? enclitic,
    i0.Expression<bool>? isPrintedShort,
    i0.Expression<String>? macronizedWord,
    i0.Expression<bool>? isTitle,
    i0.Expression<String>? encliticHostForm,
    i0.Expression<String>? macronEncliticHostForm,
    i0.Expression<String>? lookupForm,
    i0.Expression<String>? macronLookupForm,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (idx != null) 'idx': idx,
      if (word != null) 'word': word,
      if (sourceReference != null) 'sourceReference': sourceReference,
      if (sentenceIdx != null) 'sentenceIdx': sentenceIdx,
      if (wordIdx != null) 'wordIdx': wordIdx,
      if (enclitic != null) 'enclitic': enclitic,
      if (isPrintedShort != null) 'isPrintedShort': isPrintedShort,
      if (macronizedWord != null) 'macronizedWord': macronizedWord,
      if (isTitle != null) 'isTitle': isTitle,
      if (encliticHostForm != null) 'encliticHostForm': encliticHostForm,
      if (macronEncliticHostForm != null)
        'macronEncliticHostForm': macronEncliticHostForm,
      if (lookupForm != null) 'lookupForm': lookupForm,
      if (macronLookupForm != null) 'macronLookupForm': macronLookupForm,
    });
  }

  i1.ConcordanceWorkContentsCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<int>? idx,
    i0.Value<String>? word,
    i0.Value<String>? sourceReference,
    i0.Value<int>? sentenceIdx,
    i0.Value<int?>? wordIdx,
    i0.Value<String?>? enclitic,
    i0.Value<bool>? isPrintedShort,
    i0.Value<String>? macronizedWord,
    i0.Value<bool>? isTitle,
    i0.Value<String?>? encliticHostForm,
    i0.Value<String?>? macronEncliticHostForm,
    i0.Value<String?>? lookupForm,
    i0.Value<String?>? macronLookupForm,
  }) {
    return i1.ConcordanceWorkContentsCompanion(
      workId: workId ?? this.workId,
      idx: idx ?? this.idx,
      word: word ?? this.word,
      sourceReference: sourceReference ?? this.sourceReference,
      sentenceIdx: sentenceIdx ?? this.sentenceIdx,
      wordIdx: wordIdx ?? this.wordIdx,
      enclitic: enclitic ?? this.enclitic,
      isPrintedShort: isPrintedShort ?? this.isPrintedShort,
      macronizedWord: macronizedWord ?? this.macronizedWord,
      isTitle: isTitle ?? this.isTitle,
      encliticHostForm: encliticHostForm ?? this.encliticHostForm,
      macronEncliticHostForm:
          macronEncliticHostForm ?? this.macronEncliticHostForm,
      lookupForm: lookupForm ?? this.lookupForm,
      macronLookupForm: macronLookupForm ?? this.macronLookupForm,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.ConcordanceWorkContents.$converterworkId.toSql(workId.value),
      );
    }
    if (idx.present) {
      map['idx'] = i0.Variable<int>(idx.value);
    }
    if (word.present) {
      map['word'] = i0.Variable<String>(word.value);
    }
    if (sourceReference.present) {
      map['sourceReference'] = i0.Variable<String>(sourceReference.value);
    }
    if (sentenceIdx.present) {
      map['sentenceIdx'] = i0.Variable<int>(sentenceIdx.value);
    }
    if (wordIdx.present) {
      map['wordIdx'] = i0.Variable<int>(wordIdx.value);
    }
    if (enclitic.present) {
      map['enclitic'] = i0.Variable<String>(enclitic.value);
    }
    if (isPrintedShort.present) {
      map['isPrintedShort'] = i0.Variable<bool>(isPrintedShort.value);
    }
    if (macronizedWord.present) {
      map['macronizedWord'] = i0.Variable<String>(macronizedWord.value);
    }
    if (isTitle.present) {
      map['isTitle'] = i0.Variable<bool>(isTitle.value);
    }
    if (encliticHostForm.present) {
      map['encliticHostForm'] = i0.Variable<String>(encliticHostForm.value);
    }
    if (macronEncliticHostForm.present) {
      map['macronEncliticHostForm'] = i0.Variable<String>(
        macronEncliticHostForm.value,
      );
    }
    if (lookupForm.present) {
      map['lookupForm'] = i0.Variable<String>(lookupForm.value);
    }
    if (macronLookupForm.present) {
      map['macronLookupForm'] = i0.Variable<String>(macronLookupForm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceWorkContentsCompanion(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('word: $word, ')
          ..write('sourceReference: $sourceReference, ')
          ..write('sentenceIdx: $sentenceIdx, ')
          ..write('wordIdx: $wordIdx, ')
          ..write('enclitic: $enclitic, ')
          ..write('isPrintedShort: $isPrintedShort, ')
          ..write('macronizedWord: $macronizedWord, ')
          ..write('isTitle: $isTitle, ')
          ..write('encliticHostForm: $encliticHostForm, ')
          ..write('macronEncliticHostForm: $macronEncliticHostForm, ')
          ..write('lookupForm: $lookupForm, ')
          ..write('macronLookupForm: $macronLookupForm')
          ..write(')'))
        .toString();
  }
}

i0.Index get concordanceWorkContentsLookupForm => i0.Index(
  'ConcordanceWorkContents_LookupForm',
  'CREATE INDEX ConcordanceWorkContents_LookupForm ON ConcordanceWorkContents (lookupForm) WHERE lookupForm IS NOT NULL',
);
i0.Index get concordanceWorkContentsEncliticHostForm => i0.Index(
  'ConcordanceWorkContents_EncliticHostForm',
  'CREATE INDEX ConcordanceWorkContents_EncliticHostForm ON ConcordanceWorkContents (encliticHostForm) WHERE encliticHostForm IS NOT NULL',
);
i0.Index get concordanceWorkContentsEnclitic => i0.Index(
  'ConcordanceWorkContents_Enclitic',
  'CREATE INDEX ConcordanceWorkContents_Enclitic ON ConcordanceWorkContents (enclitic) WHERE enclitic IS NOT NULL',
);
i0.Index get concordanceWorkContentsWordPosition => i0.Index(
  'ConcordanceWorkContents_WordPosition',
  'CREATE INDEX ConcordanceWorkContents_WordPosition ON ConcordanceWorkContents (workId, sentenceIdx, wordIdx) WHERE wordIdx IS NOT NULL',
);

class ConcordanceCountableWordCandidateAnalyses extends i0.Table
    with
        i0.TableInfo<
          ConcordanceCountableWordCandidateAnalyses,
          i1.ConcordanceCountableWordCandidateAnalyse
        > {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  ConcordanceCountableWordCandidateAnalyses(
    this.attachedDatabase, [
    this._alias,
  ]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(
        i1.ConcordanceCountableWordCandidateAnalyses.$converterworkId,
      );
  static const i0.VerificationMeta _idxMeta = const i0.VerificationMeta('idx');
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _componentOrdinalMeta =
      const i0.VerificationMeta('componentOrdinal');
  late final i0.GeneratedColumn<int> componentOrdinal = i0.GeneratedColumn<int>(
    'componentOrdinal',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (componentOrdinal IN (0, 1))',
  );
  static const i0.VerificationMeta _formMeta = const i0.VerificationMeta(
    'form',
  );
  late final i0.GeneratedColumn<String> form = i0.GeneratedColumn<String>(
    'form',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _itemMeta = const i0.VerificationMeta(
    'item',
  );
  late final i0.GeneratedColumn<int> item = i0.GeneratedColumn<int>(
    'item',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    idx,
    componentOrdinal,
    form,
    item,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ConcordanceCountableWordCandidateAnalyses';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.ConcordanceCountableWordCandidateAnalyse> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('idx')) {
      context.handle(
        _idxMeta,
        idx.isAcceptableOrUnknown(data['idx']!, _idxMeta),
      );
    } else if (isInserting) {
      context.missing(_idxMeta);
    }
    if (data.containsKey('componentOrdinal')) {
      context.handle(
        _componentOrdinalMeta,
        componentOrdinal.isAcceptableOrUnknown(
          data['componentOrdinal']!,
          _componentOrdinalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_componentOrdinalMeta);
    }
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    } else if (isInserting) {
      context.missing(_formMeta);
    }
    if (data.containsKey('item')) {
      context.handle(
        _itemMeta,
        item.isAcceptableOrUnknown(data['item']!, _itemMeta),
      );
    } else if (isInserting) {
      context.missing(_itemMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {
    workId,
    idx,
    componentOrdinal,
    form,
    item,
  };
  @override
  i1.ConcordanceCountableWordCandidateAnalyse map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceCountableWordCandidateAnalyse(
      workId: i1.ConcordanceCountableWordCandidateAnalyses.$converterworkId
          .fromSql(
            attachedDatabase.typeMapping.read(
              i0.DriftSqlType.blob,
              data['${effectivePrefix}workId'],
            )!,
          ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      componentOrdinal: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}componentOrdinal'],
      )!,
      form: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      item: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}item'],
      )!,
    );
  }

  @override
  ConcordanceCountableWordCandidateAnalyses createAlias(String alias) {
    return ConcordanceCountableWordCandidateAnalyses(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (workId, idx, componentOrdinal, form, item)',
    'FOREIGN KEY (form, item) REFERENCES ConcordanceDetails(form, item)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ConcordanceCountableWordCandidateAnalyse extends i0.DataClass
    implements i0.Insertable<i1.ConcordanceCountableWordCandidateAnalyse> {
  final String workId;
  final int idx;
  final int componentOrdinal;

  /// 0: lookup form; 1: enclitic
  final String form;
  final int item;
  const ConcordanceCountableWordCandidateAnalyse({
    required this.workId,
    required this.idx,
    required this.componentOrdinal,
    required this.form,
    required this.item,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.ConcordanceCountableWordCandidateAnalyses.$converterworkId.toSql(
          workId,
        ),
      );
    }
    map['idx'] = i0.Variable<int>(idx);
    map['componentOrdinal'] = i0.Variable<int>(componentOrdinal);
    map['form'] = i0.Variable<String>(form);
    map['item'] = i0.Variable<int>(item);
    return map;
  }

  i1.ConcordanceCountableWordCandidateAnalysesCompanion toCompanion(
    bool nullToAbsent,
  ) {
    return i1.ConcordanceCountableWordCandidateAnalysesCompanion(
      workId: i0.Value(workId),
      idx: i0.Value(idx),
      componentOrdinal: i0.Value(componentOrdinal),
      form: i0.Value(form),
      item: i0.Value(item),
    );
  }

  factory ConcordanceCountableWordCandidateAnalyse.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceCountableWordCandidateAnalyse(
      workId: serializer.fromJson<String>(json['workId']),
      idx: serializer.fromJson<int>(json['idx']),
      componentOrdinal: serializer.fromJson<int>(json['componentOrdinal']),
      form: serializer.fromJson<String>(json['form']),
      item: serializer.fromJson<int>(json['item']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'idx': serializer.toJson<int>(idx),
      'componentOrdinal': serializer.toJson<int>(componentOrdinal),
      'form': serializer.toJson<String>(form),
      'item': serializer.toJson<int>(item),
    };
  }

  i1.ConcordanceCountableWordCandidateAnalyse copyWith({
    String? workId,
    int? idx,
    int? componentOrdinal,
    String? form,
    int? item,
  }) => i1.ConcordanceCountableWordCandidateAnalyse(
    workId: workId ?? this.workId,
    idx: idx ?? this.idx,
    componentOrdinal: componentOrdinal ?? this.componentOrdinal,
    form: form ?? this.form,
    item: item ?? this.item,
  );
  ConcordanceCountableWordCandidateAnalyse copyWithCompanion(
    i1.ConcordanceCountableWordCandidateAnalysesCompanion data,
  ) {
    return ConcordanceCountableWordCandidateAnalyse(
      workId: data.workId.present ? data.workId.value : this.workId,
      idx: data.idx.present ? data.idx.value : this.idx,
      componentOrdinal: data.componentOrdinal.present
          ? data.componentOrdinal.value
          : this.componentOrdinal,
      form: data.form.present ? data.form.value : this.form,
      item: data.item.present ? data.item.value : this.item,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceCountableWordCandidateAnalyse(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('componentOrdinal: $componentOrdinal, ')
          ..write('form: $form, ')
          ..write('item: $item')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workId, idx, componentOrdinal, form, item);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceCountableWordCandidateAnalyse &&
          other.workId == this.workId &&
          other.idx == this.idx &&
          other.componentOrdinal == this.componentOrdinal &&
          other.form == this.form &&
          other.item == this.item);
}

class ConcordanceCountableWordCandidateAnalysesCompanion
    extends i0.UpdateCompanion<i1.ConcordanceCountableWordCandidateAnalyse> {
  final i0.Value<String> workId;
  final i0.Value<int> idx;
  final i0.Value<int> componentOrdinal;
  final i0.Value<String> form;
  final i0.Value<int> item;
  const ConcordanceCountableWordCandidateAnalysesCompanion({
    this.workId = const i0.Value.absent(),
    this.idx = const i0.Value.absent(),
    this.componentOrdinal = const i0.Value.absent(),
    this.form = const i0.Value.absent(),
    this.item = const i0.Value.absent(),
  });
  ConcordanceCountableWordCandidateAnalysesCompanion.insert({
    required String workId,
    required int idx,
    required int componentOrdinal,
    required String form,
    required int item,
  }) : workId = i0.Value(workId),
       idx = i0.Value(idx),
       componentOrdinal = i0.Value(componentOrdinal),
       form = i0.Value(form),
       item = i0.Value(item);
  static i0.Insertable<i1.ConcordanceCountableWordCandidateAnalyse> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<int>? idx,
    i0.Expression<int>? componentOrdinal,
    i0.Expression<String>? form,
    i0.Expression<int>? item,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (idx != null) 'idx': idx,
      if (componentOrdinal != null) 'componentOrdinal': componentOrdinal,
      if (form != null) 'form': form,
      if (item != null) 'item': item,
    });
  }

  i1.ConcordanceCountableWordCandidateAnalysesCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<int>? idx,
    i0.Value<int>? componentOrdinal,
    i0.Value<String>? form,
    i0.Value<int>? item,
  }) {
    return i1.ConcordanceCountableWordCandidateAnalysesCompanion(
      workId: workId ?? this.workId,
      idx: idx ?? this.idx,
      componentOrdinal: componentOrdinal ?? this.componentOrdinal,
      form: form ?? this.form,
      item: item ?? this.item,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.ConcordanceCountableWordCandidateAnalyses.$converterworkId.toSql(
          workId.value,
        ),
      );
    }
    if (idx.present) {
      map['idx'] = i0.Variable<int>(idx.value);
    }
    if (componentOrdinal.present) {
      map['componentOrdinal'] = i0.Variable<int>(componentOrdinal.value);
    }
    if (form.present) {
      map['form'] = i0.Variable<String>(form.value);
    }
    if (item.present) {
      map['item'] = i0.Variable<int>(item.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceCountableWordCandidateAnalysesCompanion(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('componentOrdinal: $componentOrdinal, ')
          ..write('form: $form, ')
          ..write('item: $item')
          ..write(')'))
        .toString();
  }
}

i0.Index get concordanceCountableWordCandidateAnalysesAnalysis => i0.Index(
  'ConcordanceCountableWordCandidateAnalyses_Analysis',
  'CREATE INDEX ConcordanceCountableWordCandidateAnalyses_Analysis ON ConcordanceCountableWordCandidateAnalyses (form, item)',
);

class ConcordanceSpellingsWithSemivowels extends i0.Table
    with
        i0.TableInfo<
          ConcordanceSpellingsWithSemivowels,
          i1.ConcordanceSpellingsWithSemivowel
        > {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  ConcordanceSpellingsWithSemivowels(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _spellingInVowelLettersMeta =
      const i0.VerificationMeta('spellingInVowelLetters');
  late final i0.GeneratedColumn<String> spellingInVowelLetters =
      i0.GeneratedColumn<String>(
        'spellingInVowelLetters',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _spellingMeta = const i0.VerificationMeta(
    'spelling',
  );
  late final i0.GeneratedColumn<String> spelling = i0.GeneratedColumn<String>(
    'spelling',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [spellingInVowelLetters, spelling];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ConcordanceSpellingsWithSemivowels';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.ConcordanceSpellingsWithSemivowel> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('spellingInVowelLetters')) {
      context.handle(
        _spellingInVowelLettersMeta,
        spellingInVowelLetters.isAcceptableOrUnknown(
          data['spellingInVowelLetters']!,
          _spellingInVowelLettersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_spellingInVowelLettersMeta);
    }
    if (data.containsKey('spelling')) {
      context.handle(
        _spellingMeta,
        spelling.isAcceptableOrUnknown(data['spelling']!, _spellingMeta),
      );
    } else if (isInserting) {
      context.missing(_spellingMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {spellingInVowelLetters, spelling};
  @override
  i1.ConcordanceSpellingsWithSemivowel map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceSpellingsWithSemivowel(
      spellingInVowelLetters: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}spellingInVowelLetters'],
      )!,
      spelling: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}spelling'],
      )!,
    );
  }

  @override
  ConcordanceSpellingsWithSemivowels createAlias(String alias) {
    return ConcordanceSpellingsWithSemivowels(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (spellingInVowelLetters, spelling)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ConcordanceSpellingsWithSemivowel extends i0.DataClass
    implements i0.Insertable<i1.ConcordanceSpellingsWithSemivowel> {
  final String spellingInVowelLetters;
  final String spelling;
  const ConcordanceSpellingsWithSemivowel({
    required this.spellingInVowelLetters,
    required this.spelling,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['spellingInVowelLetters'] = i0.Variable<String>(spellingInVowelLetters);
    map['spelling'] = i0.Variable<String>(spelling);
    return map;
  }

  i1.ConcordanceSpellingsWithSemivowelsCompanion toCompanion(
    bool nullToAbsent,
  ) {
    return i1.ConcordanceSpellingsWithSemivowelsCompanion(
      spellingInVowelLetters: i0.Value(spellingInVowelLetters),
      spelling: i0.Value(spelling),
    );
  }

  factory ConcordanceSpellingsWithSemivowel.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceSpellingsWithSemivowel(
      spellingInVowelLetters: serializer.fromJson<String>(
        json['spellingInVowelLetters'],
      ),
      spelling: serializer.fromJson<String>(json['spelling']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'spellingInVowelLetters': serializer.toJson<String>(
        spellingInVowelLetters,
      ),
      'spelling': serializer.toJson<String>(spelling),
    };
  }

  i1.ConcordanceSpellingsWithSemivowel copyWith({
    String? spellingInVowelLetters,
    String? spelling,
  }) => i1.ConcordanceSpellingsWithSemivowel(
    spellingInVowelLetters:
        spellingInVowelLetters ?? this.spellingInVowelLetters,
    spelling: spelling ?? this.spelling,
  );
  ConcordanceSpellingsWithSemivowel copyWithCompanion(
    i1.ConcordanceSpellingsWithSemivowelsCompanion data,
  ) {
    return ConcordanceSpellingsWithSemivowel(
      spellingInVowelLetters: data.spellingInVowelLetters.present
          ? data.spellingInVowelLetters.value
          : this.spellingInVowelLetters,
      spelling: data.spelling.present ? data.spelling.value : this.spelling,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceSpellingsWithSemivowel(')
          ..write('spellingInVowelLetters: $spellingInVowelLetters, ')
          ..write('spelling: $spelling')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(spellingInVowelLetters, spelling);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceSpellingsWithSemivowel &&
          other.spellingInVowelLetters == this.spellingInVowelLetters &&
          other.spelling == this.spelling);
}

class ConcordanceSpellingsWithSemivowelsCompanion
    extends i0.UpdateCompanion<i1.ConcordanceSpellingsWithSemivowel> {
  final i0.Value<String> spellingInVowelLetters;
  final i0.Value<String> spelling;
  const ConcordanceSpellingsWithSemivowelsCompanion({
    this.spellingInVowelLetters = const i0.Value.absent(),
    this.spelling = const i0.Value.absent(),
  });
  ConcordanceSpellingsWithSemivowelsCompanion.insert({
    required String spellingInVowelLetters,
    required String spelling,
  }) : spellingInVowelLetters = i0.Value(spellingInVowelLetters),
       spelling = i0.Value(spelling);
  static i0.Insertable<i1.ConcordanceSpellingsWithSemivowel> custom({
    i0.Expression<String>? spellingInVowelLetters,
    i0.Expression<String>? spelling,
  }) {
    return i0.RawValuesInsertable({
      if (spellingInVowelLetters != null)
        'spellingInVowelLetters': spellingInVowelLetters,
      if (spelling != null) 'spelling': spelling,
    });
  }

  i1.ConcordanceSpellingsWithSemivowelsCompanion copyWith({
    i0.Value<String>? spellingInVowelLetters,
    i0.Value<String>? spelling,
  }) {
    return i1.ConcordanceSpellingsWithSemivowelsCompanion(
      spellingInVowelLetters:
          spellingInVowelLetters ?? this.spellingInVowelLetters,
      spelling: spelling ?? this.spelling,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (spellingInVowelLetters.present) {
      map['spellingInVowelLetters'] = i0.Variable<String>(
        spellingInVowelLetters.value,
      );
    }
    if (spelling.present) {
      map['spelling'] = i0.Variable<String>(spelling.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConcordanceSpellingsWithSemivowelsCompanion(')
          ..write('spellingInVowelLetters: $spellingInVowelLetters, ')
          ..write('spelling: $spelling')
          ..write(')'))
        .toString();
  }
}

class ConcordanceAnalysesWithOptionalInflection extends i0.DataClass {
  final String form;
  final int item;
  final String dictionaryRef;
  final String sublemma;
  final String? partOfSpeech;
  final String? gramCase;
  final String? number;
  final String? gender;
  final String? declension;
  final String? person;
  final String? verbForm;
  final String? tense;
  final String? voice;
  const ConcordanceAnalysesWithOptionalInflection({
    required this.form,
    required this.item,
    required this.dictionaryRef,
    required this.sublemma,
    this.partOfSpeech,
    this.gramCase,
    this.number,
    this.gender,
    this.declension,
    this.person,
    this.verbForm,
    this.tense,
    this.voice,
  });
  factory ConcordanceAnalysesWithOptionalInflection.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceAnalysesWithOptionalInflection(
      form: serializer.fromJson<String>(json['form']),
      item: serializer.fromJson<int>(json['item']),
      dictionaryRef: serializer.fromJson<String>(json['dictionaryRef']),
      sublemma: serializer.fromJson<String>(json['sublemma']),
      partOfSpeech: serializer.fromJson<String?>(json['partOfSpeech']),
      gramCase: serializer.fromJson<String?>(json['gramCase']),
      number: serializer.fromJson<String?>(json['number']),
      gender: serializer.fromJson<String?>(json['gender']),
      declension: serializer.fromJson<String?>(json['declension']),
      person: serializer.fromJson<String?>(json['person']),
      verbForm: serializer.fromJson<String?>(json['verbForm']),
      tense: serializer.fromJson<String?>(json['tense']),
      voice: serializer.fromJson<String?>(json['voice']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'form': serializer.toJson<String>(form),
      'item': serializer.toJson<int>(item),
      'dictionaryRef': serializer.toJson<String>(dictionaryRef),
      'sublemma': serializer.toJson<String>(sublemma),
      'partOfSpeech': serializer.toJson<String?>(partOfSpeech),
      'gramCase': serializer.toJson<String?>(gramCase),
      'number': serializer.toJson<String?>(number),
      'gender': serializer.toJson<String?>(gender),
      'declension': serializer.toJson<String?>(declension),
      'person': serializer.toJson<String?>(person),
      'verbForm': serializer.toJson<String?>(verbForm),
      'tense': serializer.toJson<String?>(tense),
      'voice': serializer.toJson<String?>(voice),
    };
  }

  i1.ConcordanceAnalysesWithOptionalInflection copyWith({
    String? form,
    int? item,
    String? dictionaryRef,
    String? sublemma,
    i0.Value<String?> partOfSpeech = const i0.Value.absent(),
    i0.Value<String?> gramCase = const i0.Value.absent(),
    i0.Value<String?> number = const i0.Value.absent(),
    i0.Value<String?> gender = const i0.Value.absent(),
    i0.Value<String?> declension = const i0.Value.absent(),
    i0.Value<String?> person = const i0.Value.absent(),
    i0.Value<String?> verbForm = const i0.Value.absent(),
    i0.Value<String?> tense = const i0.Value.absent(),
    i0.Value<String?> voice = const i0.Value.absent(),
  }) => i1.ConcordanceAnalysesWithOptionalInflection(
    form: form ?? this.form,
    item: item ?? this.item,
    dictionaryRef: dictionaryRef ?? this.dictionaryRef,
    sublemma: sublemma ?? this.sublemma,
    partOfSpeech: partOfSpeech.present ? partOfSpeech.value : this.partOfSpeech,
    gramCase: gramCase.present ? gramCase.value : this.gramCase,
    number: number.present ? number.value : this.number,
    gender: gender.present ? gender.value : this.gender,
    declension: declension.present ? declension.value : this.declension,
    person: person.present ? person.value : this.person,
    verbForm: verbForm.present ? verbForm.value : this.verbForm,
    tense: tense.present ? tense.value : this.tense,
    voice: voice.present ? voice.value : this.voice,
  );
  @override
  String toString() {
    return (StringBuffer('ConcordanceAnalysesWithOptionalInflection(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('sublemma: $sublemma, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('gramCase: $gramCase, ')
          ..write('number: $number, ')
          ..write('gender: $gender, ')
          ..write('declension: $declension, ')
          ..write('person: $person, ')
          ..write('verbForm: $verbForm, ')
          ..write('tense: $tense, ')
          ..write('voice: $voice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    form,
    item,
    dictionaryRef,
    sublemma,
    partOfSpeech,
    gramCase,
    number,
    gender,
    declension,
    person,
    verbForm,
    tense,
    voice,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceAnalysesWithOptionalInflection &&
          other.form == this.form &&
          other.item == this.item &&
          other.dictionaryRef == this.dictionaryRef &&
          other.sublemma == this.sublemma &&
          other.partOfSpeech == this.partOfSpeech &&
          other.gramCase == this.gramCase &&
          other.number == this.number &&
          other.gender == this.gender &&
          other.declension == this.declension &&
          other.person == this.person &&
          other.verbForm == this.verbForm &&
          other.tense == this.tense &&
          other.voice == this.voice);
}

class ConcordanceAnalysesWithOptionalInflections
    extends
        i0.ViewInfo<
          i1.ConcordanceAnalysesWithOptionalInflections,
          i1.ConcordanceAnalysesWithOptionalInflection
        >
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  ConcordanceAnalysesWithOptionalInflections(
    this.attachedDatabase, [
    this._alias,
  ]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    form,
    item,
    dictionaryRef,
    sublemma,
    partOfSpeech,
    gramCase,
    number,
    gender,
    declension,
    person,
    verbForm,
    tense,
    voice,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'concordance.AnalysesWithOptionalInflections';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "concordance.AnalysesWithOptionalInflections" AS SELECT Details.form, Details.item, Details.dictionaryRef, Details.sublemma, Infl.partOfSpeech, Infl.gramCase, Infl.number, Infl.gender, Infl.declension, Infl.person, Infl.verbForm, Infl.tense, Infl.voice FROM ConcordanceDetails AS Details LEFT OUTER JOIN ConcordanceDetailInflections AS Infl ON Infl.form = Details.form AND Infl.item = Details.item',
  };
  @override
  ConcordanceAnalysesWithOptionalInflections get asDslTable => this;
  @override
  i1.ConcordanceAnalysesWithOptionalInflection map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceAnalysesWithOptionalInflection(
      form: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      item: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}item'],
      )!,
      dictionaryRef: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}dictionaryRef'],
      )!,
      sublemma: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}sublemma'],
      )!,
      partOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}partOfSpeech'],
      ),
      gramCase: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}gramCase'],
      ),
      number: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}number'],
      ),
      gender: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      declension: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}declension'],
      ),
      person: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}person'],
      ),
      verbForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}verbForm'],
      ),
      tense: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}tense'],
      ),
      voice: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}voice'],
      ),
    );
  }

  late final i0.GeneratedColumn<String> form = i0.GeneratedColumn<String>(
    'form',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<int> item = i0.GeneratedColumn<int>(
    'item',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<String> dictionaryRef =
      i0.GeneratedColumn<String>(
        'dictionaryRef',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> sublemma = i0.GeneratedColumn<String>(
    'sublemma',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> partOfSpeech =
      i0.GeneratedColumn<String>(
        'partOfSpeech',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> gramCase = i0.GeneratedColumn<String>(
    'gramCase',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> number = i0.GeneratedColumn<String>(
    'number',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> gender = i0.GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> declension = i0.GeneratedColumn<String>(
    'declension',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> person = i0.GeneratedColumn<String>(
    'person',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> verbForm = i0.GeneratedColumn<String>(
    'verbForm',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> tense = i0.GeneratedColumn<String>(
    'tense',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> voice = i0.GeneratedColumn<String>(
    'voice',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  @override
  ConcordanceAnalysesWithOptionalInflections createAlias(String alias) {
    return ConcordanceAnalysesWithOptionalInflections(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'ConcordanceDetails',
    'ConcordanceDetailInflections',
  };
}

class ConcordanceLemma extends i0.DataClass {
  final String dictionaryRef;
  final String sublemma;
  final String? lnsEntryKey;
  final String? lnsPartOfSpeech;
  final String? lnsInflection;
  const ConcordanceLemma({
    required this.dictionaryRef,
    required this.sublemma,
    this.lnsEntryKey,
    this.lnsPartOfSpeech,
    this.lnsInflection,
  });
  factory ConcordanceLemma.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceLemma(
      dictionaryRef: serializer.fromJson<String>(json['dictionaryRef']),
      sublemma: serializer.fromJson<String>(json['sublemma']),
      lnsEntryKey: serializer.fromJson<String?>(json['lnsEntryKey']),
      lnsPartOfSpeech: serializer.fromJson<String?>(json['lnsPartOfSpeech']),
      lnsInflection: serializer.fromJson<String?>(json['lnsInflection']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionaryRef': serializer.toJson<String>(dictionaryRef),
      'sublemma': serializer.toJson<String>(sublemma),
      'lnsEntryKey': serializer.toJson<String?>(lnsEntryKey),
      'lnsPartOfSpeech': serializer.toJson<String?>(lnsPartOfSpeech),
      'lnsInflection': serializer.toJson<String?>(lnsInflection),
    };
  }

  i1.ConcordanceLemma copyWith({
    String? dictionaryRef,
    String? sublemma,
    i0.Value<String?> lnsEntryKey = const i0.Value.absent(),
    i0.Value<String?> lnsPartOfSpeech = const i0.Value.absent(),
    i0.Value<String?> lnsInflection = const i0.Value.absent(),
  }) => i1.ConcordanceLemma(
    dictionaryRef: dictionaryRef ?? this.dictionaryRef,
    sublemma: sublemma ?? this.sublemma,
    lnsEntryKey: lnsEntryKey.present ? lnsEntryKey.value : this.lnsEntryKey,
    lnsPartOfSpeech: lnsPartOfSpeech.present
        ? lnsPartOfSpeech.value
        : this.lnsPartOfSpeech,
    lnsInflection: lnsInflection.present
        ? lnsInflection.value
        : this.lnsInflection,
  );
  @override
  String toString() {
    return (StringBuffer('ConcordanceLemma(')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('sublemma: $sublemma, ')
          ..write('lnsEntryKey: $lnsEntryKey, ')
          ..write('lnsPartOfSpeech: $lnsPartOfSpeech, ')
          ..write('lnsInflection: $lnsInflection')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    dictionaryRef,
    sublemma,
    lnsEntryKey,
    lnsPartOfSpeech,
    lnsInflection,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceLemma &&
          other.dictionaryRef == this.dictionaryRef &&
          other.sublemma == this.sublemma &&
          other.lnsEntryKey == this.lnsEntryKey &&
          other.lnsPartOfSpeech == this.lnsPartOfSpeech &&
          other.lnsInflection == this.lnsInflection);
}

class ConcordanceLemmas
    extends i0.ViewInfo<i1.ConcordanceLemmas, i1.ConcordanceLemma>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  ConcordanceLemmas(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    dictionaryRef,
    sublemma,
    lnsEntryKey,
    lnsPartOfSpeech,
    lnsInflection,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'concordance.Lemmas';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "concordance.Lemmas" AS SELECT DISTINCT Details.dictionaryRef, Details.sublemma, Resolved.lnsEntryKey, Resolved.partOfSpeech AS lnsPartOfSpeech, Resolved.inflection AS lnsInflection FROM ConcordanceDetails AS Details LEFT OUTER JOIN ConcordanceResolvedLnsRefs AS Resolved ON Resolved.dictionaryRef = Details.dictionaryRef',
  };
  @override
  ConcordanceLemmas get asDslTable => this;
  @override
  i1.ConcordanceLemma map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceLemma(
      dictionaryRef: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}dictionaryRef'],
      )!,
      sublemma: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}sublemma'],
      )!,
      lnsEntryKey: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lnsEntryKey'],
      ),
      lnsPartOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lnsPartOfSpeech'],
      ),
      lnsInflection: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lnsInflection'],
      ),
    );
  }

  late final i0.GeneratedColumn<String> dictionaryRef =
      i0.GeneratedColumn<String>(
        'dictionaryRef',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> sublemma = i0.GeneratedColumn<String>(
    'sublemma',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> lnsEntryKey =
      i0.GeneratedColumn<String>(
        'lnsEntryKey',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> lnsPartOfSpeech =
      i0.GeneratedColumn<String>(
        'lnsPartOfSpeech',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> lnsInflection =
      i0.GeneratedColumn<String>(
        'lnsInflection',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  @override
  ConcordanceLemmas createAlias(String alias) {
    return ConcordanceLemmas(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'ConcordanceDetails',
    'ConcordanceResolvedLnsRefs',
  };
}

class ConcordanceGrammarValue extends i0.DataClass {
  final String partOfSpeech;
  final String feature;
  final String value;
  const ConcordanceGrammarValue({
    required this.partOfSpeech,
    required this.feature,
    required this.value,
  });
  factory ConcordanceGrammarValue.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return ConcordanceGrammarValue(
      partOfSpeech: serializer.fromJson<String>(json['partOfSpeech']),
      feature: serializer.fromJson<String>(json['feature']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'partOfSpeech': serializer.toJson<String>(partOfSpeech),
      'feature': serializer.toJson<String>(feature),
      'value': serializer.toJson<String>(value),
    };
  }

  i1.ConcordanceGrammarValue copyWith({
    String? partOfSpeech,
    String? feature,
    String? value,
  }) => i1.ConcordanceGrammarValue(
    partOfSpeech: partOfSpeech ?? this.partOfSpeech,
    feature: feature ?? this.feature,
    value: value ?? this.value,
  );
  @override
  String toString() {
    return (StringBuffer('ConcordanceGrammarValue(')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('feature: $feature, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(partOfSpeech, feature, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.ConcordanceGrammarValue &&
          other.partOfSpeech == this.partOfSpeech &&
          other.feature == this.feature &&
          other.value == this.value);
}

class ConcordanceGrammarValues
    extends i0.ViewInfo<i1.ConcordanceGrammarValues, i1.ConcordanceGrammarValue>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  ConcordanceGrammarValues(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [partOfSpeech, feature, value];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'concordance.GrammarValues';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "concordance.GrammarValues" AS SELECT partOfSpeech, \'partOfSpeech\' AS feature, partOfSpeech AS value FROM ConcordanceDetailInflections UNION SELECT partOfSpeech, \'gramCase\', COALESCE(gramCase, \'\') FROM ConcordanceDetailInflections WHERE gramCase IS NOT NULL UNION SELECT partOfSpeech, \'number\', COALESCE(number, \'\') FROM ConcordanceDetailInflections WHERE number IS NOT NULL UNION SELECT partOfSpeech, \'gender\', COALESCE(gender, \'\') FROM ConcordanceDetailInflections WHERE gender IS NOT NULL UNION SELECT partOfSpeech, \'declension\', COALESCE(declension, \'\') FROM ConcordanceDetailInflections WHERE declension IS NOT NULL UNION SELECT partOfSpeech, \'person\', COALESCE(person, \'\') FROM ConcordanceDetailInflections WHERE person IS NOT NULL UNION SELECT partOfSpeech, \'verbForm\', COALESCE(verbForm, \'\') FROM ConcordanceDetailInflections WHERE verbForm IS NOT NULL UNION SELECT partOfSpeech, \'tense\', COALESCE(tense, \'\') FROM ConcordanceDetailInflections WHERE tense IS NOT NULL UNION SELECT partOfSpeech, \'voice\', COALESCE(voice, \'\') FROM ConcordanceDetailInflections WHERE voice IS NOT NULL',
  };
  @override
  ConcordanceGrammarValues get asDslTable => this;
  @override
  i1.ConcordanceGrammarValue map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.ConcordanceGrammarValue(
      partOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}partOfSpeech'],
      )!,
      feature: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}feature'],
      )!,
      value: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  late final i0.GeneratedColumn<String> partOfSpeech =
      i0.GeneratedColumn<String>(
        'partOfSpeech',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> feature = i0.GeneratedColumn<String>(
    'feature',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> value = i0.GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  @override
  ConcordanceGrammarValues createAlias(String alias) {
    return ConcordanceGrammarValues(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'ConcordanceDetailInflections',
    'ConcordanceDetails',
  };
}

class ConcordanceDrift extends i4.ModularAccessor {
  ConcordanceDrift(i0.GeneratedDatabase db) : super(db);
  i0.Selectable<String> getConcordanceSpellingsWithSemivowelsOf({
    required List<String> spellingsInVowelLetters,
  }) {
    var $arrayStartIndex = 1;
    final expandedspellingsInVowelLetters = $expandVar(
      $arrayStartIndex,
      spellingsInVowelLetters.length,
    );
    $arrayStartIndex += spellingsInVowelLetters.length;
    return customSelect(
      'SELECT spelling FROM ConcordanceSpellingsWithSemivowels WHERE spellingInVowelLetters IN ($expandedspellingsInVowelLetters)',
      variables: [
        for (var $ in spellingsInVowelLetters) i0.Variable<String>($),
      ],
      readsFrom: {this.concordanceSpellingsWithSemivowels},
    ).map((i0.QueryRow row) => row.read<String>('spelling'));
  }

  i0.Selectable<i5.LemmaChoice> searchConcordanceLemmasStartingWith({
    required String prefix,
    required int limit,
  }) {
    return customSelect(
      'SELECT COALESCE(lnsEntryKey, dictionaryRef) AS entryRef, sublemma, COALESCE(GROUP_CONCAT(dictionaryRef), \'\') AS dictionaryRefs, MIN(lnsPartOfSpeech) AS partOfSpeech, MIN(lnsInflection) AS inflection FROM "concordance.Lemmas" GROUP BY COALESCE(lnsEntryKey, dictionaryRef), sublemma HAVING MAX(dictionaryRef LIKE ?1 || \'%\' OR lnsEntryKey LIKE ?1 || \'%\' OR sublemma LIKE ?1 || \'%\') ORDER BY IIF(sublemma = \'\', COALESCE(lnsEntryKey, dictionaryRef), sublemma) <> ?1, LENGTH(IIF(sublemma = \'\', COALESCE(lnsEntryKey, dictionaryRef), sublemma)), IIF(sublemma = \'\', COALESCE(lnsEntryKey, dictionaryRef), sublemma), COALESCE(lnsEntryKey, dictionaryRef) LIMIT ?2',
      variables: [i0.Variable<String>(prefix), i0.Variable<int>(limit)],
      readsFrom: {this.concordanceDetails, this.concordanceResolvedLnsRefs},
    ).map(
      (i0.QueryRow row) => i5.LemmaChoice.fromSql(
        entryRef: row.read<String>('entryRef'),
        dictionaryRefs: row.read<String>('dictionaryRefs'),
        sublemma: row.read<String>('sublemma'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        inflection: row.readNullable<String>('inflection'),
      ),
    );
  }

  i0.Selectable<i6.GrammarValueRow> getConcordanceGrammarValues() {
    return customSelect(
      'SELECT partOfSpeech, feature, value FROM "concordance.GrammarValues" ORDER BY partOfSpeech, feature, value',
      variables: [],
      readsFrom: {this.concordanceDetailInflections, this.concordanceDetails},
    ).map(
      (i0.QueryRow row) => i6.GrammarValueRow.fromSql(
        partOfSpeech: row.read<String>('partOfSpeech'),
        feature: row.read<String>('feature'),
        value: row.read<String>('value'),
      ),
    );
  }

  i0.Selectable<GetConcordanceHitsResult> getConcordanceHits({
    required String works,
    required String phrase,
    int? fromIdx,
    int? toIdx,
    required List<bool> isTitleValues,
    required int sortNeighbour,
    required int limit,
    required int offset,
  }) {
    var $arrayStartIndex = 8;
    final expandedisTitleValues = $expandVar(
      $arrayStartIndex,
      isTitleValues.length,
    );
    $arrayStartIndex += isTitleValues.length;
    return customSelect(
      'WITH WorkOrder AS (SELECT CAST(Work."key" AS INTEGER) AS position, unhex(Work.value, \'-\') AS workId FROM json_each(?1) AS Work), Criteria AS MATERIALIZED (SELECT CAST(Word."key" AS INTEGER) + 1 AS slot, IFNULL(json_extract(Word.value, \'\$.distance\'), 1000000) AS distance, CAST(json_extract(Word.value, \'\$.spellings\') AS TEXT) AS spellings, CAST(json_extract(Word.value, \'\$.macronSpellings\') AS TEXT) AS macronSpellings, CAST(json_extract(Word.value, \'\$.dictionaryRefs\') AS TEXT) AS dictionaryRefs, CAST(json_extract(Word.value, \'\$.sublemma\') AS TEXT) AS sublemma, CAST(json_extract(Word.value, \'\$.partOfSpeech\') AS TEXT) AS partOfSpeech, CAST(json_extract(Word.value, \'\$.gramCase\') AS TEXT) AS gramCase, CAST(json_extract(Word.value, \'\$.number\') AS TEXT) AS number, CAST(json_extract(Word.value, \'\$.gender\') AS TEXT) AS gender, CAST(json_extract(Word.value, \'\$.declension\') AS TEXT) AS declension, CAST(json_extract(Word.value, \'\$.person\') AS TEXT) AS person, CAST(json_extract(Word.value, \'\$.verbForm\') AS TEXT) AS verbForm, CAST(json_extract(Word.value, \'\$.tense\') AS TEXT) AS tense, CAST(json_extract(Word.value, \'\$.voice\') AS TEXT) AS voice FROM json_each(?2) AS Word), Spellings AS MATERIALIZED (SELECT Criteria.slot, Spelling.value AS form FROM Criteria, json_each(Criteria.spellings) AS Spelling), MacronSpellings AS MATERIALIZED (SELECT Criteria.slot, Spelling.value AS form FROM Criteria, json_each(Criteria.macronSpellings) AS Spelling), LemmaRefs AS MATERIALIZED (SELECT Criteria.slot, Ref.value AS dictionaryRef FROM Criteria, json_each(Criteria.dictionaryRefs) AS Ref), Analysed AS MATERIALIZED (SELECT Criteria.slot, Analyses.form, Analyses.item FROM Criteria CROSS JOIN "concordance.AnalysesWithOptionalInflections" AS Analyses WHERE Criteria.spellings IS NULL AND (Criteria.dictionaryRefs IS NULL OR (Analyses.dictionaryRef IN (SELECT dictionaryRef FROM LemmaRefs WHERE LemmaRefs.slot = Criteria.slot) AND Analyses.sublemma = Criteria.sublemma)) AND (Criteria.partOfSpeech IS NULL OR Analyses.partOfSpeech = Criteria.partOfSpeech) AND (Criteria.gramCase IS NULL OR instr(\'/\' || Analyses.gramCase || \'/\', \'/\' || Criteria.gramCase || \'/\') > 0) AND (Criteria.number IS NULL OR instr(\'/\' || Analyses.number || \'/\', \'/\' || Criteria.number || \'/\') > 0) AND (Criteria.gender IS NULL OR instr(\'/\' || Analyses.gender || \'/\', \'/\' || Criteria.gender || \'/\') > 0) AND (Criteria.declension IS NULL OR Analyses.declension = Criteria.declension) AND (Criteria.person IS NULL OR instr(\'/\' || Analyses.person || \'/\', \'/\' || Criteria.person || \'/\') > 0) AND (Criteria.verbForm IS NULL OR instr(\'/\' || Analyses.verbForm || \'/\', \'/\' || Criteria.verbForm || \'/\') > 0) AND (Criteria.tense IS NULL OR instr(\'/\' || Analyses.tense || \'/\', \'/\' || Criteria.tense || \'/\') > 0) AND (Criteria.voice IS NULL OR instr(\'/\' || Analyses.voice || \'/\', \'/\' || Criteria.voice || \'/\') > 0)), Slot1Matches AS (SELECT WorkOrder.position, Spelled.workId, Spelled.idx FROM WorkOrder CROSS JOIN ConcordanceWorkContents AS Spelled WHERE Spelled.workId = WorkOrder.workId AND +Spelled.idx BETWEEN ?3 AND ?4 AND (Spelled.lookupForm IN (SELECT form FROM Spellings WHERE slot = 1) OR Spelled.enclitic IN (SELECT form FROM Spellings WHERE slot = 1) OR Spelled.encliticHostForm IN (SELECT form FROM Spellings WHERE slot = 1)) AND (NOT EXISTS (SELECT * FROM MacronSpellings WHERE slot = 1) OR Spelled.macronLookupForm IN (SELECT form FROM MacronSpellings WHERE slot = 1) OR Spelled.enclitic IN (SELECT form FROM MacronSpellings WHERE slot = 1) OR Spelled.macronEncliticHostForm IN (SELECT form FROM MacronSpellings WHERE slot = 1)) UNION SELECT WorkOrder.position, Candidate.workId, Candidate.idx FROM WorkOrder CROSS JOIN Analysed CROSS JOIN ConcordanceCountableWordCandidateAnalyses AS Candidate WHERE Analysed.slot = 1 AND Candidate.form = Analysed.form AND Candidate.item = Analysed.item AND Candidate.workId = WorkOrder.workId AND Candidate.idx BETWEEN ?3 AND ?4), Hits AS (SELECT Slot1Matches.position, t1.workId, t1.sentenceIdx, t1.sourceReference AS reference, t1.isTitle, t1.idx AS firstIdx, COALESCE(t3.idx, t2.idx, t1.idx) AS lastIdx, t1.wordIdx AS firstWordIdx, COALESCE(t3.wordIdx, t2.wordIdx, t1.wordIdx) AS lastWordIdx, t1.idx AS slot1Idx, t2.idx AS slot2Idx, t3.idx AS slot3Idx FROM Slot1Matches CROSS JOIN ConcordanceWorkContents AS t1 LEFT OUTER JOIN ConcordanceWorkContents AS t2 ON EXISTS (SELECT * FROM Criteria WHERE slot = 2) AND t2.workId = t1.workId AND t2.sentenceIdx = t1.sentenceIdx AND t2.isTitle = t1.isTitle AND t2.wordIdx BETWEEN t1.wordIdx + 1 AND t1.wordIdx + (SELECT distance FROM Criteria WHERE slot = 2) AND t2.idx BETWEEN ?3 AND ?4 AND (t2.lookupForm IN (SELECT form FROM Spellings WHERE slot = 2) OR t2.enclitic IN (SELECT form FROM Spellings WHERE slot = 2) OR t2.encliticHostForm IN (SELECT form FROM Spellings WHERE slot = 2) OR EXISTS (SELECT * FROM ConcordanceCountableWordCandidateAnalyses AS Candidate WHERE Candidate.workId = t2.workId AND Candidate.idx = t2.idx AND (+Candidate.form, Candidate.item) IN (SELECT form, item FROM Analysed WHERE slot = 2))) AND (NOT EXISTS (SELECT * FROM MacronSpellings WHERE slot = 2) OR t2.macronLookupForm IN (SELECT form FROM MacronSpellings WHERE slot = 2) OR t2.enclitic IN (SELECT form FROM MacronSpellings WHERE slot = 2) OR t2.macronEncliticHostForm IN (SELECT form FROM MacronSpellings WHERE slot = 2)) LEFT OUTER JOIN ConcordanceWorkContents AS t3 ON EXISTS (SELECT * FROM Criteria WHERE slot = 3) AND t3.workId = t2.workId AND t3.sentenceIdx = t2.sentenceIdx AND t3.isTitle = t2.isTitle AND t3.wordIdx BETWEEN t2.wordIdx + 1 AND t2.wordIdx + (SELECT distance FROM Criteria WHERE slot = 3) AND t3.idx BETWEEN ?3 AND ?4 AND (t3.lookupForm IN (SELECT form FROM Spellings WHERE slot = 3) OR t3.enclitic IN (SELECT form FROM Spellings WHERE slot = 3) OR t3.encliticHostForm IN (SELECT form FROM Spellings WHERE slot = 3) OR EXISTS (SELECT * FROM ConcordanceCountableWordCandidateAnalyses AS Candidate WHERE Candidate.workId = t3.workId AND Candidate.idx = t3.idx AND (+Candidate.form, Candidate.item) IN (SELECT form, item FROM Analysed WHERE slot = 3))) AND (NOT EXISTS (SELECT * FROM MacronSpellings WHERE slot = 3) OR t3.macronLookupForm IN (SELECT form FROM MacronSpellings WHERE slot = 3) OR t3.enclitic IN (SELECT form FROM MacronSpellings WHERE slot = 3) OR t3.macronEncliticHostForm IN (SELECT form FROM MacronSpellings WHERE slot = 3)) WHERE t1.workId = Slot1Matches.workId AND t1.idx = Slot1Matches.idx AND t1.isTitle IN ($expandedisTitleValues) AND (t2.idx IS NOT NULL OR NOT EXISTS (SELECT * FROM Criteria WHERE slot = 2)) AND (t3.idx IS NOT NULL OR NOT EXISTS (SELECT * FROM Criteria WHERE slot = 3))), Sorted AS (SELECT Hits.*, (SELECT LOWER(Neighbour.word) FROM ConcordanceWorkContents AS Neighbour WHERE ?5 <> 0 AND Neighbour.workId = Hits.workId AND Neighbour.sentenceIdx = Hits.sentenceIdx AND Neighbour.isTitle = Hits.isTitle AND Neighbour.wordIdx = ?5 + IIF(?5 > 0, Hits.lastWordIdx, Hits.firstWordIdx)) AS sortKey FROM Hits), Page AS (SELECT Sorted.*, COUNT(*) OVER () AS totalHits FROM Sorted ORDER BY Sorted.sortKey IS NULL, Sorted.sortKey, Sorted.position, Sorted.firstIdx, Sorted.lastIdx, Sorted.slot2Idx, Sorted.slot3Idx LIMIT ?6 OFFSET ?7) SELECT Page.*, Context.idx AS contextIdx, Context.word AS contextWord, Context.macronizedWord AS contextMacronizedWord, Context.isPrintedShort AS contextIsPrintedShort, Context.sourceReference AS contextReference FROM Page CROSS JOIN ConcordanceWorkContents AS Context WHERE Context.workId = Page.workId AND Context.idx BETWEEN Page.firstIdx - 12 AND Page.lastIdx + 12 ORDER BY Page.sortKey IS NULL, Page.sortKey, Page.position, Page.firstIdx, Page.lastIdx, Page.slot2Idx, Page.slot3Idx, Context.idx',
      variables: [
        i0.Variable<String>(works),
        i0.Variable<String>(phrase),
        i0.Variable<int>(fromIdx),
        i0.Variable<int>(toIdx),
        i0.Variable<int>(sortNeighbour),
        i0.Variable<int>(limit),
        i0.Variable<int>(offset),
        for (var $ in isTitleValues) i0.Variable<bool>($),
      ],
      readsFrom: {
        this.concordanceWorkContents,
        this.concordanceCountableWordCandidateAnalyses,
        this.concordanceDetails,
        this.concordanceDetailInflections,
      },
    ).map(
      (i0.QueryRow row) => GetConcordanceHitsResult(
        position: row.read<int>('position'),
        workId: i1.ConcordanceWorkContents.$converterworkId.fromSql(
          row.read<i2.Uint8List>('workId'),
        ),
        sentenceIdx: row.read<int>('sentenceIdx'),
        reference: row.read<String>('reference'),
        isTitle: row.read<bool>('isTitle'),
        firstIdx: row.read<int>('firstIdx'),
        lastIdx: row.read<int>('lastIdx'),
        firstWordIdx: row.readNullable<int>('firstWordIdx'),
        lastWordIdx: row.readNullable<int>('lastWordIdx'),
        slot1Idx: row.read<int>('slot1Idx'),
        slot2Idx: row.readNullable<int>('slot2Idx'),
        slot3Idx: row.readNullable<int>('slot3Idx'),
        sortKey: row.readNullable<String>('sortKey'),
        totalHits: row.read<int>('totalHits'),
        contextIdx: row.read<int>('contextIdx'),
        contextWord: row.read<String>('contextWord'),
        contextMacronizedWord: row.read<String>('contextMacronizedWord'),
        contextIsPrintedShort: row.read<bool>('contextIsPrintedShort'),
        contextReference: row.read<String>('contextReference'),
      ),
    );
  }

  i1.ConcordanceSpellingsWithSemivowels
  get concordanceSpellingsWithSemivowels =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.ConcordanceSpellingsWithSemivowels>(
            'ConcordanceSpellingsWithSemivowels',
          );
  i1.ConcordanceLemmas get concordanceLemmas =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.ConcordanceLemmas>('concordance.Lemmas');
  i1.ConcordanceDetails get concordanceDetails =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.ConcordanceDetails>('ConcordanceDetails');
  i1.ConcordanceResolvedLnsRefs get concordanceResolvedLnsRefs =>
      i4.ReadDatabaseContainer(
        attachedDatabase,
      ).resultSet<i1.ConcordanceResolvedLnsRefs>('ConcordanceResolvedLnsRefs');
  i1.ConcordanceGrammarValues get concordanceGrammarValues =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.ConcordanceGrammarValues>('concordance.GrammarValues');
  i1.ConcordanceDetailInflections get concordanceDetailInflections =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.ConcordanceDetailInflections>(
            'ConcordanceDetailInflections',
          );
  i1.ConcordanceAnalysesWithOptionalInflections
  get concordanceAnalysesWithOptionalInflections =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.ConcordanceAnalysesWithOptionalInflections>(
            'concordance.AnalysesWithOptionalInflections',
          );
  i1.ConcordanceWorkContents get concordanceWorkContents =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.ConcordanceWorkContents>('ConcordanceWorkContents');
  i1.ConcordanceCountableWordCandidateAnalyses
  get concordanceCountableWordCandidateAnalyses =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.ConcordanceCountableWordCandidateAnalyses>(
            'ConcordanceCountableWordCandidateAnalyses',
          );
}

class GetConcordanceHitsResult {
  final int position;
  final String workId;
  final int sentenceIdx;
  final String reference;
  final bool isTitle;
  final int firstIdx;
  final int lastIdx;
  final int? firstWordIdx;
  final int? lastWordIdx;
  final int slot1Idx;
  final int? slot2Idx;
  final int? slot3Idx;
  final String? sortKey;
  final int totalHits;
  final int contextIdx;
  final String contextWord;
  final String contextMacronizedWord;
  final bool contextIsPrintedShort;
  final String contextReference;
  GetConcordanceHitsResult({
    required this.position,
    required this.workId,
    required this.sentenceIdx,
    required this.reference,
    required this.isTitle,
    required this.firstIdx,
    required this.lastIdx,
    this.firstWordIdx,
    this.lastWordIdx,
    required this.slot1Idx,
    this.slot2Idx,
    this.slot3Idx,
    this.sortKey,
    required this.totalHits,
    required this.contextIdx,
    required this.contextWord,
    required this.contextMacronizedWord,
    required this.contextIsPrintedShort,
    required this.contextReference,
  });
}
