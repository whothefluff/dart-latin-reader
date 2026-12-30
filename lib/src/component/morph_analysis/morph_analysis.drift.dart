// dart format width=80
// ignore_for_file: type=lint
import 'package:drift/drift.dart' as i0;
import 'package:latin_reader/src/component/morph_analysis/morph_analysis.drift.dart'
    as i1;

import 'dart:typed_data' as i2;

import 'package:latin_reader/src/external/uuid_converter.dart' as i3;
import 'package:latin_reader/src/component/morph_analysis/morphological_details_api.dart'
    as i4;
import 'package:drift/internal/modular.dart' as i5;
import 'package:latin_reader/src/component/morph_analysis/morphological_search_api.dart'
    as i6;

typedef $MorphologicalDetailsCreateCompanionBuilder =
    i1.MorphologicalDetailsCompanion Function({
      required String form,
      required int item,
      required String dictionaryRef,
      required String sublemma,
      required bool isNumberWord,
    });
typedef $MorphologicalDetailsUpdateCompanionBuilder =
    i1.MorphologicalDetailsCompanion Function({
      i0.Value<String> form,
      i0.Value<int> item,
      i0.Value<String> dictionaryRef,
      i0.Value<String> sublemma,
      i0.Value<bool> isNumberWord,
    });

class $MorphologicalDetailsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.MorphologicalDetails> {
  $MorphologicalDetailsFilterComposer({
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

  i0.ColumnFilters<bool> get isNumberWord => $composableBuilder(
    column: $table.isNumberWord,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $MorphologicalDetailsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.MorphologicalDetails> {
  $MorphologicalDetailsOrderingComposer({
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

  i0.ColumnOrderings<bool> get isNumberWord => $composableBuilder(
    column: $table.isNumberWord,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $MorphologicalDetailsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.MorphologicalDetails> {
  $MorphologicalDetailsAnnotationComposer({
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

  i0.GeneratedColumn<bool> get isNumberWord => $composableBuilder(
    column: $table.isNumberWord,
    builder: (column) => column,
  );
}

class $MorphologicalDetailsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.MorphologicalDetails,
          i1.MorphologicalDetail,
          i1.$MorphologicalDetailsFilterComposer,
          i1.$MorphologicalDetailsOrderingComposer,
          i1.$MorphologicalDetailsAnnotationComposer,
          $MorphologicalDetailsCreateCompanionBuilder,
          $MorphologicalDetailsUpdateCompanionBuilder,
          (
            i1.MorphologicalDetail,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.MorphologicalDetails,
              i1.MorphologicalDetail
            >,
          ),
          i1.MorphologicalDetail,
          i0.PrefetchHooks Function()
        > {
  $MorphologicalDetailsTableManager(
    i0.GeneratedDatabase db,
    i1.MorphologicalDetails table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$MorphologicalDetailsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$MorphologicalDetailsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => i1
              .$MorphologicalDetailsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> form = const i0.Value.absent(),
                i0.Value<int> item = const i0.Value.absent(),
                i0.Value<String> dictionaryRef = const i0.Value.absent(),
                i0.Value<String> sublemma = const i0.Value.absent(),
                i0.Value<bool> isNumberWord = const i0.Value.absent(),
              }) => i1.MorphologicalDetailsCompanion(
                form: form,
                item: item,
                dictionaryRef: dictionaryRef,
                sublemma: sublemma,
                isNumberWord: isNumberWord,
              ),
          createCompanionCallback:
              ({
                required String form,
                required int item,
                required String dictionaryRef,
                required String sublemma,
                required bool isNumberWord,
              }) => i1.MorphologicalDetailsCompanion.insert(
                form: form,
                item: item,
                dictionaryRef: dictionaryRef,
                sublemma: sublemma,
                isNumberWord: isNumberWord,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.MorphologicalDetails, i1.MorphologicalDetail>(
                    table,
                  ),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.MorphologicalDetails,
                    i1.MorphologicalDetail
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MorphologicalDetailsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.MorphologicalDetails,
      i1.MorphologicalDetail,
      i1.$MorphologicalDetailsFilterComposer,
      i1.$MorphologicalDetailsOrderingComposer,
      i1.$MorphologicalDetailsAnnotationComposer,
      $MorphologicalDetailsCreateCompanionBuilder,
      $MorphologicalDetailsUpdateCompanionBuilder,
      (
        i1.MorphologicalDetail,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.MorphologicalDetails,
          i1.MorphologicalDetail
        >,
      ),
      i1.MorphologicalDetail,
      i0.PrefetchHooks Function()
    >;
typedef $MorphologicalDetailInflectionsCreateCompanionBuilder =
    i1.MorphologicalDetailInflectionsCompanion Function({
      required String form,
      required int item,
      required int cnt,
      required String partOfSpeech,
      required String stem,
      i0.Value<String?> suffix,
      i0.Value<String?> segmentsInfo,
      i0.Value<String?> gender,
      i0.Value<String?> number,
      i0.Value<String?> declension,
      i0.Value<String?> gramCase,
      i0.Value<String?> verbForm,
      i0.Value<String?> tense,
      i0.Value<String?> voice,
      i0.Value<String?> person,
    });
typedef $MorphologicalDetailInflectionsUpdateCompanionBuilder =
    i1.MorphologicalDetailInflectionsCompanion Function({
      i0.Value<String> form,
      i0.Value<int> item,
      i0.Value<int> cnt,
      i0.Value<String> partOfSpeech,
      i0.Value<String> stem,
      i0.Value<String?> suffix,
      i0.Value<String?> segmentsInfo,
      i0.Value<String?> gender,
      i0.Value<String?> number,
      i0.Value<String?> declension,
      i0.Value<String?> gramCase,
      i0.Value<String?> verbForm,
      i0.Value<String?> tense,
      i0.Value<String?> voice,
      i0.Value<String?> person,
    });

class $MorphologicalDetailInflectionsFilterComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.MorphologicalDetailInflections> {
  $MorphologicalDetailInflectionsFilterComposer({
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

  i0.ColumnFilters<String> get macronizedForm => $composableBuilder(
    column: $table.macronizedForm,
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

  i0.ColumnFilters<String> get stem => $composableBuilder(
    column: $table.stem,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get suffix => $composableBuilder(
    column: $table.suffix,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get segmentsInfo => $composableBuilder(
    column: $table.segmentsInfo,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get declension => $composableBuilder(
    column: $table.declension,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get gramCase => $composableBuilder(
    column: $table.gramCase,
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

  i0.ColumnFilters<String> get person => $composableBuilder(
    column: $table.person,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $MorphologicalDetailInflectionsOrderingComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.MorphologicalDetailInflections> {
  $MorphologicalDetailInflectionsOrderingComposer({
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

  i0.ColumnOrderings<String> get macronizedForm => $composableBuilder(
    column: $table.macronizedForm,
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

  i0.ColumnOrderings<String> get stem => $composableBuilder(
    column: $table.stem,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get suffix => $composableBuilder(
    column: $table.suffix,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get segmentsInfo => $composableBuilder(
    column: $table.segmentsInfo,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get declension => $composableBuilder(
    column: $table.declension,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get gramCase => $composableBuilder(
    column: $table.gramCase,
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

  i0.ColumnOrderings<String> get person => $composableBuilder(
    column: $table.person,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $MorphologicalDetailInflectionsAnnotationComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.MorphologicalDetailInflections> {
  $MorphologicalDetailInflectionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  i0.GeneratedColumn<String> get macronizedForm => $composableBuilder(
    column: $table.macronizedForm,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get item =>
      $composableBuilder(column: $table.item, builder: (column) => column);

  i0.GeneratedColumn<int> get cnt =>
      $composableBuilder(column: $table.cnt, builder: (column) => column);

  i0.GeneratedColumn<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get stem =>
      $composableBuilder(column: $table.stem, builder: (column) => column);

  i0.GeneratedColumn<String> get suffix =>
      $composableBuilder(column: $table.suffix, builder: (column) => column);

  i0.GeneratedColumn<String> get segmentsInfo => $composableBuilder(
    column: $table.segmentsInfo,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  i0.GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  i0.GeneratedColumn<String> get declension => $composableBuilder(
    column: $table.declension,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get gramCase =>
      $composableBuilder(column: $table.gramCase, builder: (column) => column);

  i0.GeneratedColumn<String> get verbForm =>
      $composableBuilder(column: $table.verbForm, builder: (column) => column);

  i0.GeneratedColumn<String> get tense =>
      $composableBuilder(column: $table.tense, builder: (column) => column);

  i0.GeneratedColumn<String> get voice =>
      $composableBuilder(column: $table.voice, builder: (column) => column);

  i0.GeneratedColumn<String> get person =>
      $composableBuilder(column: $table.person, builder: (column) => column);
}

class $MorphologicalDetailInflectionsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.MorphologicalDetailInflections,
          i1.MorphologicalDetailInflection,
          i1.$MorphologicalDetailInflectionsFilterComposer,
          i1.$MorphologicalDetailInflectionsOrderingComposer,
          i1.$MorphologicalDetailInflectionsAnnotationComposer,
          $MorphologicalDetailInflectionsCreateCompanionBuilder,
          $MorphologicalDetailInflectionsUpdateCompanionBuilder,
          (
            i1.MorphologicalDetailInflection,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.MorphologicalDetailInflections,
              i1.MorphologicalDetailInflection
            >,
          ),
          i1.MorphologicalDetailInflection,
          i0.PrefetchHooks Function()
        > {
  $MorphologicalDetailInflectionsTableManager(
    i0.GeneratedDatabase db,
    i1.MorphologicalDetailInflections table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$MorphologicalDetailInflectionsFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              i1.$MorphologicalDetailInflectionsOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$MorphologicalDetailInflectionsAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> form = const i0.Value.absent(),
                i0.Value<int> item = const i0.Value.absent(),
                i0.Value<int> cnt = const i0.Value.absent(),
                i0.Value<String> partOfSpeech = const i0.Value.absent(),
                i0.Value<String> stem = const i0.Value.absent(),
                i0.Value<String?> suffix = const i0.Value.absent(),
                i0.Value<String?> segmentsInfo = const i0.Value.absent(),
                i0.Value<String?> gender = const i0.Value.absent(),
                i0.Value<String?> number = const i0.Value.absent(),
                i0.Value<String?> declension = const i0.Value.absent(),
                i0.Value<String?> gramCase = const i0.Value.absent(),
                i0.Value<String?> verbForm = const i0.Value.absent(),
                i0.Value<String?> tense = const i0.Value.absent(),
                i0.Value<String?> voice = const i0.Value.absent(),
                i0.Value<String?> person = const i0.Value.absent(),
              }) => i1.MorphologicalDetailInflectionsCompanion(
                form: form,
                item: item,
                cnt: cnt,
                partOfSpeech: partOfSpeech,
                stem: stem,
                suffix: suffix,
                segmentsInfo: segmentsInfo,
                gender: gender,
                number: number,
                declension: declension,
                gramCase: gramCase,
                verbForm: verbForm,
                tense: tense,
                voice: voice,
                person: person,
              ),
          createCompanionCallback:
              ({
                required String form,
                required int item,
                required int cnt,
                required String partOfSpeech,
                required String stem,
                i0.Value<String?> suffix = const i0.Value.absent(),
                i0.Value<String?> segmentsInfo = const i0.Value.absent(),
                i0.Value<String?> gender = const i0.Value.absent(),
                i0.Value<String?> number = const i0.Value.absent(),
                i0.Value<String?> declension = const i0.Value.absent(),
                i0.Value<String?> gramCase = const i0.Value.absent(),
                i0.Value<String?> verbForm = const i0.Value.absent(),
                i0.Value<String?> tense = const i0.Value.absent(),
                i0.Value<String?> voice = const i0.Value.absent(),
                i0.Value<String?> person = const i0.Value.absent(),
              }) => i1.MorphologicalDetailInflectionsCompanion.insert(
                form: form,
                item: item,
                cnt: cnt,
                partOfSpeech: partOfSpeech,
                stem: stem,
                suffix: suffix,
                segmentsInfo: segmentsInfo,
                gender: gender,
                number: number,
                declension: declension,
                gramCase: gramCase,
                verbForm: verbForm,
                tense: tense,
                voice: voice,
                person: person,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.MorphologicalDetailInflections,
                    i1.MorphologicalDetailInflection
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.MorphologicalDetailInflections,
                    i1.MorphologicalDetailInflection
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MorphologicalDetailInflectionsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.MorphologicalDetailInflections,
      i1.MorphologicalDetailInflection,
      i1.$MorphologicalDetailInflectionsFilterComposer,
      i1.$MorphologicalDetailInflectionsOrderingComposer,
      i1.$MorphologicalDetailInflectionsAnnotationComposer,
      $MorphologicalDetailInflectionsCreateCompanionBuilder,
      $MorphologicalDetailInflectionsUpdateCompanionBuilder,
      (
        i1.MorphologicalDetailInflection,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.MorphologicalDetailInflections,
          i1.MorphologicalDetailInflection
        >,
      ),
      i1.MorphologicalDetailInflection,
      i0.PrefetchHooks Function()
    >;
typedef $CountableWordCandidateAnalysesCreateCompanionBuilder =
    i1.CountableWordCandidateAnalysesCompanion Function({
      required String workId,
      required int idx,
      required int componentOrdinal,
      required String form,
      required int item,
    });
typedef $CountableWordCandidateAnalysesUpdateCompanionBuilder =
    i1.CountableWordCandidateAnalysesCompanion Function({
      i0.Value<String> workId,
      i0.Value<int> idx,
      i0.Value<int> componentOrdinal,
      i0.Value<String> form,
      i0.Value<int> item,
    });

class $CountableWordCandidateAnalysesFilterComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.CountableWordCandidateAnalyses> {
  $CountableWordCandidateAnalysesFilterComposer({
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

class $CountableWordCandidateAnalysesOrderingComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.CountableWordCandidateAnalyses> {
  $CountableWordCandidateAnalysesOrderingComposer({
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

class $CountableWordCandidateAnalysesAnnotationComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.CountableWordCandidateAnalyses> {
  $CountableWordCandidateAnalysesAnnotationComposer({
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

class $CountableWordCandidateAnalysesTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.CountableWordCandidateAnalyses,
          i1.CountableWordCandidateAnalyse,
          i1.$CountableWordCandidateAnalysesFilterComposer,
          i1.$CountableWordCandidateAnalysesOrderingComposer,
          i1.$CountableWordCandidateAnalysesAnnotationComposer,
          $CountableWordCandidateAnalysesCreateCompanionBuilder,
          $CountableWordCandidateAnalysesUpdateCompanionBuilder,
          (
            i1.CountableWordCandidateAnalyse,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.CountableWordCandidateAnalyses,
              i1.CountableWordCandidateAnalyse
            >,
          ),
          i1.CountableWordCandidateAnalyse,
          i0.PrefetchHooks Function()
        > {
  $CountableWordCandidateAnalysesTableManager(
    i0.GeneratedDatabase db,
    i1.CountableWordCandidateAnalyses table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$CountableWordCandidateAnalysesFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              i1.$CountableWordCandidateAnalysesOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$CountableWordCandidateAnalysesAnnotationComposer(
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
              }) => i1.CountableWordCandidateAnalysesCompanion(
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
              }) => i1.CountableWordCandidateAnalysesCompanion.insert(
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
                    i1.CountableWordCandidateAnalyses,
                    i1.CountableWordCandidateAnalyse
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.CountableWordCandidateAnalyses,
                    i1.CountableWordCandidateAnalyse
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $CountableWordCandidateAnalysesProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.CountableWordCandidateAnalyses,
      i1.CountableWordCandidateAnalyse,
      i1.$CountableWordCandidateAnalysesFilterComposer,
      i1.$CountableWordCandidateAnalysesOrderingComposer,
      i1.$CountableWordCandidateAnalysesAnnotationComposer,
      $CountableWordCandidateAnalysesCreateCompanionBuilder,
      $CountableWordCandidateAnalysesUpdateCompanionBuilder,
      (
        i1.CountableWordCandidateAnalyse,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.CountableWordCandidateAnalyses,
          i1.CountableWordCandidateAnalyse
        >,
      ),
      i1.CountableWordCandidateAnalyse,
      i0.PrefetchHooks Function()
    >;
typedef $SearchableMorphDetInflectionsCreateCompanionBuilder =
    i1.SearchableMorphDetInflectionsCompanion Function({
      i0.Value<String?> form,
      i0.Value<String?> macronizedForm,
      i0.Value<String?> formInVowelLetters,
      i0.Value<String?> macronizedFormInVowelLetters,
      i0.Value<String?> item,
      i0.Value<String?> cnt,
      i0.Value<int> rowid,
    });
typedef $SearchableMorphDetInflectionsUpdateCompanionBuilder =
    i1.SearchableMorphDetInflectionsCompanion Function({
      i0.Value<String?> form,
      i0.Value<String?> macronizedForm,
      i0.Value<String?> formInVowelLetters,
      i0.Value<String?> macronizedFormInVowelLetters,
      i0.Value<String?> item,
      i0.Value<String?> cnt,
      i0.Value<int> rowid,
    });

class $SearchableMorphDetInflectionsFilterComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.SearchableMorphDetInflections> {
  $SearchableMorphDetInflectionsFilterComposer({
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

  i0.ColumnFilters<String> get macronizedForm => $composableBuilder(
    column: $table.macronizedForm,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get formInVowelLetters => $composableBuilder(
    column: $table.formInVowelLetters,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get macronizedFormInVowelLetters =>
      $composableBuilder(
        column: $table.macronizedFormInVowelLetters,
        builder: (column) => i0.ColumnFilters(column),
      );

  i0.ColumnFilters<String> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get cnt => $composableBuilder(
    column: $table.cnt,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $SearchableMorphDetInflectionsOrderingComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.SearchableMorphDetInflections> {
  $SearchableMorphDetInflectionsOrderingComposer({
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

  i0.ColumnOrderings<String> get macronizedForm => $composableBuilder(
    column: $table.macronizedForm,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get formInVowelLetters => $composableBuilder(
    column: $table.formInVowelLetters,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get macronizedFormInVowelLetters =>
      $composableBuilder(
        column: $table.macronizedFormInVowelLetters,
        builder: (column) => i0.ColumnOrderings(column),
      );

  i0.ColumnOrderings<String> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get cnt => $composableBuilder(
    column: $table.cnt,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $SearchableMorphDetInflectionsAnnotationComposer
    extends
        i0.Composer<i0.GeneratedDatabase, i1.SearchableMorphDetInflections> {
  $SearchableMorphDetInflectionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  i0.GeneratedColumn<String> get macronizedForm => $composableBuilder(
    column: $table.macronizedForm,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get formInVowelLetters => $composableBuilder(
    column: $table.formInVowelLetters,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get macronizedFormInVowelLetters =>
      $composableBuilder(
        column: $table.macronizedFormInVowelLetters,
        builder: (column) => column,
      );

  i0.GeneratedColumn<String> get item =>
      $composableBuilder(column: $table.item, builder: (column) => column);

  i0.GeneratedColumn<String> get cnt =>
      $composableBuilder(column: $table.cnt, builder: (column) => column);
}

class $SearchableMorphDetInflectionsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.SearchableMorphDetInflections,
          i1.SearchableMorphDetInflection,
          i1.$SearchableMorphDetInflectionsFilterComposer,
          i1.$SearchableMorphDetInflectionsOrderingComposer,
          i1.$SearchableMorphDetInflectionsAnnotationComposer,
          $SearchableMorphDetInflectionsCreateCompanionBuilder,
          $SearchableMorphDetInflectionsUpdateCompanionBuilder,
          (
            i1.SearchableMorphDetInflection,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.SearchableMorphDetInflections,
              i1.SearchableMorphDetInflection
            >,
          ),
          i1.SearchableMorphDetInflection,
          i0.PrefetchHooks Function()
        > {
  $SearchableMorphDetInflectionsTableManager(
    i0.GeneratedDatabase db,
    i1.SearchableMorphDetInflections table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$SearchableMorphDetInflectionsFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              i1.$SearchableMorphDetInflectionsOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$SearchableMorphDetInflectionsAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String?> form = const i0.Value.absent(),
                i0.Value<String?> macronizedForm = const i0.Value.absent(),
                i0.Value<String?> formInVowelLetters = const i0.Value.absent(),
                i0.Value<String?> macronizedFormInVowelLetters =
                    const i0.Value.absent(),
                i0.Value<String?> item = const i0.Value.absent(),
                i0.Value<String?> cnt = const i0.Value.absent(),
                i0.Value<int> rowid = const i0.Value.absent(),
              }) => i1.SearchableMorphDetInflectionsCompanion(
                form: form,
                macronizedForm: macronizedForm,
                formInVowelLetters: formInVowelLetters,
                macronizedFormInVowelLetters: macronizedFormInVowelLetters,
                item: item,
                cnt: cnt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                i0.Value<String?> form = const i0.Value.absent(),
                i0.Value<String?> macronizedForm = const i0.Value.absent(),
                i0.Value<String?> formInVowelLetters = const i0.Value.absent(),
                i0.Value<String?> macronizedFormInVowelLetters =
                    const i0.Value.absent(),
                i0.Value<String?> item = const i0.Value.absent(),
                i0.Value<String?> cnt = const i0.Value.absent(),
                i0.Value<int> rowid = const i0.Value.absent(),
              }) => i1.SearchableMorphDetInflectionsCompanion.insert(
                form: form,
                macronizedForm: macronizedForm,
                formInVowelLetters: formInVowelLetters,
                macronizedFormInVowelLetters: macronizedFormInVowelLetters,
                item: item,
                cnt: cnt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.SearchableMorphDetInflections,
                    i1.SearchableMorphDetInflection
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.SearchableMorphDetInflections,
                    i1.SearchableMorphDetInflection
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $SearchableMorphDetInflectionsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.SearchableMorphDetInflections,
      i1.SearchableMorphDetInflection,
      i1.$SearchableMorphDetInflectionsFilterComposer,
      i1.$SearchableMorphDetInflectionsOrderingComposer,
      i1.$SearchableMorphDetInflectionsAnnotationComposer,
      $SearchableMorphDetInflectionsCreateCompanionBuilder,
      $SearchableMorphDetInflectionsUpdateCompanionBuilder,
      (
        i1.SearchableMorphDetInflection,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.SearchableMorphDetInflections,
          i1.SearchableMorphDetInflection
        >,
      ),
      i1.SearchableMorphDetInflection,
      i0.PrefetchHooks Function()
    >;

class MorphologicalDetails extends i0.Table
    with i0.TableInfo<MorphologicalDetails, i1.MorphologicalDetail> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  MorphologicalDetails(this.attachedDatabase, [this._alias]);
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
    $customConstraints: 'NOT NULL CHECK (item >= 0)',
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
  static const i0.VerificationMeta _isNumberWordMeta =
      const i0.VerificationMeta('isNumberWord');
  late final i0.GeneratedColumn<bool> isNumberWord = i0.GeneratedColumn<bool>(
    'isNumberWord',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    form,
    item,
    dictionaryRef,
    sublemma,
    isNumberWord,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'MorphologicalDetails';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.MorphologicalDetail> instance, {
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
    if (data.containsKey('isNumberWord')) {
      context.handle(
        _isNumberWordMeta,
        isNumberWord.isAcceptableOrUnknown(
          data['isNumberWord']!,
          _isNumberWordMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isNumberWordMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {form, item};
  @override
  i1.MorphologicalDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.MorphologicalDetail(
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
      isNumberWord: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isNumberWord'],
      )!,
    );
  }

  @override
  MorphologicalDetails createAlias(String alias) {
    return MorphologicalDetails(attachedDatabase, alias);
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

class MorphologicalDetail extends i0.DataClass
    implements i0.Insertable<i1.MorphologicalDetail> {
  final String form;
  final int item;
  final String dictionaryRef;
  final String sublemma;

  /// '': the entry's own lemma
  final bool isNumberWord;
  const MorphologicalDetail({
    required this.form,
    required this.item,
    required this.dictionaryRef,
    required this.sublemma,
    required this.isNumberWord,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['form'] = i0.Variable<String>(form);
    map['item'] = i0.Variable<int>(item);
    map['dictionaryRef'] = i0.Variable<String>(dictionaryRef);
    map['sublemma'] = i0.Variable<String>(sublemma);
    map['isNumberWord'] = i0.Variable<bool>(isNumberWord);
    return map;
  }

  i1.MorphologicalDetailsCompanion toCompanion(bool nullToAbsent) {
    return i1.MorphologicalDetailsCompanion(
      form: i0.Value(form),
      item: i0.Value(item),
      dictionaryRef: i0.Value(dictionaryRef),
      sublemma: i0.Value(sublemma),
      isNumberWord: i0.Value(isNumberWord),
    );
  }

  factory MorphologicalDetail.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return MorphologicalDetail(
      form: serializer.fromJson<String>(json['form']),
      item: serializer.fromJson<int>(json['item']),
      dictionaryRef: serializer.fromJson<String>(json['dictionaryRef']),
      sublemma: serializer.fromJson<String>(json['sublemma']),
      isNumberWord: serializer.fromJson<bool>(json['isNumberWord']),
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
      'isNumberWord': serializer.toJson<bool>(isNumberWord),
    };
  }

  i1.MorphologicalDetail copyWith({
    String? form,
    int? item,
    String? dictionaryRef,
    String? sublemma,
    bool? isNumberWord,
  }) => i1.MorphologicalDetail(
    form: form ?? this.form,
    item: item ?? this.item,
    dictionaryRef: dictionaryRef ?? this.dictionaryRef,
    sublemma: sublemma ?? this.sublemma,
    isNumberWord: isNumberWord ?? this.isNumberWord,
  );
  MorphologicalDetail copyWithCompanion(i1.MorphologicalDetailsCompanion data) {
    return MorphologicalDetail(
      form: data.form.present ? data.form.value : this.form,
      item: data.item.present ? data.item.value : this.item,
      dictionaryRef: data.dictionaryRef.present
          ? data.dictionaryRef.value
          : this.dictionaryRef,
      sublemma: data.sublemma.present ? data.sublemma.value : this.sublemma,
      isNumberWord: data.isNumberWord.present
          ? data.isNumberWord.value
          : this.isNumberWord,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MorphologicalDetail(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('sublemma: $sublemma, ')
          ..write('isNumberWord: $isNumberWord')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(form, item, dictionaryRef, sublemma, isNumberWord);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.MorphologicalDetail &&
          other.form == this.form &&
          other.item == this.item &&
          other.dictionaryRef == this.dictionaryRef &&
          other.sublemma == this.sublemma &&
          other.isNumberWord == this.isNumberWord);
}

class MorphologicalDetailsCompanion
    extends i0.UpdateCompanion<i1.MorphologicalDetail> {
  final i0.Value<String> form;
  final i0.Value<int> item;
  final i0.Value<String> dictionaryRef;
  final i0.Value<String> sublemma;
  final i0.Value<bool> isNumberWord;
  const MorphologicalDetailsCompanion({
    this.form = const i0.Value.absent(),
    this.item = const i0.Value.absent(),
    this.dictionaryRef = const i0.Value.absent(),
    this.sublemma = const i0.Value.absent(),
    this.isNumberWord = const i0.Value.absent(),
  });
  MorphologicalDetailsCompanion.insert({
    required String form,
    required int item,
    required String dictionaryRef,
    required String sublemma,
    required bool isNumberWord,
  }) : form = i0.Value(form),
       item = i0.Value(item),
       dictionaryRef = i0.Value(dictionaryRef),
       sublemma = i0.Value(sublemma),
       isNumberWord = i0.Value(isNumberWord);
  static i0.Insertable<i1.MorphologicalDetail> custom({
    i0.Expression<String>? form,
    i0.Expression<int>? item,
    i0.Expression<String>? dictionaryRef,
    i0.Expression<String>? sublemma,
    i0.Expression<bool>? isNumberWord,
  }) {
    return i0.RawValuesInsertable({
      if (form != null) 'form': form,
      if (item != null) 'item': item,
      if (dictionaryRef != null) 'dictionaryRef': dictionaryRef,
      if (sublemma != null) 'sublemma': sublemma,
      if (isNumberWord != null) 'isNumberWord': isNumberWord,
    });
  }

  i1.MorphologicalDetailsCompanion copyWith({
    i0.Value<String>? form,
    i0.Value<int>? item,
    i0.Value<String>? dictionaryRef,
    i0.Value<String>? sublemma,
    i0.Value<bool>? isNumberWord,
  }) {
    return i1.MorphologicalDetailsCompanion(
      form: form ?? this.form,
      item: item ?? this.item,
      dictionaryRef: dictionaryRef ?? this.dictionaryRef,
      sublemma: sublemma ?? this.sublemma,
      isNumberWord: isNumberWord ?? this.isNumberWord,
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
    if (isNumberWord.present) {
      map['isNumberWord'] = i0.Variable<bool>(isNumberWord.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MorphologicalDetailsCompanion(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('sublemma: $sublemma, ')
          ..write('isNumberWord: $isNumberWord')
          ..write(')'))
        .toString();
  }
}

class MorphologicalDetailInflections extends i0.Table
    with
        i0.TableInfo<
          MorphologicalDetailInflections,
          i1.MorphologicalDetailInflection
        > {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  MorphologicalDetailInflections(this.attachedDatabase, [this._alias]);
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
  static const i0.VerificationMeta _macronizedFormMeta =
      const i0.VerificationMeta('macronizedForm');
  late final i0.GeneratedColumn<String> macronizedForm =
      i0.GeneratedColumn<String>(
        'macronizedForm',
        aliasedName,
        false,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            'CONCAT("REPLACE"(stem, \'-\', \'\'), suffix)',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'NOT NULL GENERATED ALWAYS AS (CONCAT("REPLACE"(stem, \'-\', \'\'), suffix)) VIRTUAL',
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
    $customConstraints: 'NOT NULL CHECK (cnt >= 0)',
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
        $customConstraints: 'NOT NULL CHECK (partOfSpeech IN (\'adjective\', \'adverb\', \'conjunction\', \'interjection\', \'irregular\', \'noun\', \'numeral\', \'preposition\', \'pronoun\', \'verb\'))',
      );
  static const i0.VerificationMeta _stemMeta = const i0.VerificationMeta(
    'stem',
  );
  late final i0.GeneratedColumn<String> stem = i0.GeneratedColumn<String>(
    'stem',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _suffixMeta = const i0.VerificationMeta(
    'suffix',
  );
  late final i0.GeneratedColumn<String> suffix = i0.GeneratedColumn<String>(
    'suffix',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _segmentsInfoMeta =
      const i0.VerificationMeta('segmentsInfo');
  late final i0.GeneratedColumn<String> segmentsInfo =
      i0.GeneratedColumn<String>(
        'segmentsInfo',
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
  @override
  List<i0.GeneratedColumn> get $columns => [
    form,
    macronizedForm,
    item,
    cnt,
    partOfSpeech,
    stem,
    suffix,
    segmentsInfo,
    gender,
    number,
    declension,
    gramCase,
    verbForm,
    tense,
    voice,
    person,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'MorphologicalDetailInflections';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.MorphologicalDetailInflection> instance, {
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
    if (data.containsKey('macronizedForm')) {
      context.handle(
        _macronizedFormMeta,
        macronizedForm.isAcceptableOrUnknown(
          data['macronizedForm']!,
          _macronizedFormMeta,
        ),
      );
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
    if (data.containsKey('stem')) {
      context.handle(
        _stemMeta,
        stem.isAcceptableOrUnknown(data['stem']!, _stemMeta),
      );
    } else if (isInserting) {
      context.missing(_stemMeta);
    }
    if (data.containsKey('suffix')) {
      context.handle(
        _suffixMeta,
        suffix.isAcceptableOrUnknown(data['suffix']!, _suffixMeta),
      );
    }
    if (data.containsKey('segmentsInfo')) {
      context.handle(
        _segmentsInfoMeta,
        segmentsInfo.isAcceptableOrUnknown(
          data['segmentsInfo']!,
          _segmentsInfoMeta,
        ),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    }
    if (data.containsKey('declension')) {
      context.handle(
        _declensionMeta,
        declension.isAcceptableOrUnknown(data['declension']!, _declensionMeta),
      );
    }
    if (data.containsKey('gramCase')) {
      context.handle(
        _gramCaseMeta,
        gramCase.isAcceptableOrUnknown(data['gramCase']!, _gramCaseMeta),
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
    if (data.containsKey('person')) {
      context.handle(
        _personMeta,
        person.isAcceptableOrUnknown(data['person']!, _personMeta),
      );
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {form, item, cnt};
  @override
  i1.MorphologicalDetailInflection map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.MorphologicalDetailInflection(
      form: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      macronizedForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedForm'],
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
      stem: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}stem'],
      )!,
      suffix: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}suffix'],
      ),
      segmentsInfo: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}segmentsInfo'],
      ),
      gender: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      number: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}number'],
      ),
      declension: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}declension'],
      ),
      gramCase: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}gramCase'],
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
      person: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}person'],
      ),
    );
  }

  @override
  MorphologicalDetailInflections createAlias(String alias) {
    return MorphologicalDetailInflections(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (form, item, cnt)',
    'FOREIGN KEY (form, item) REFERENCES MorphologicalDetails(form, item)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class MorphologicalDetailInflection extends i0.DataClass
    implements i0.Insertable<i1.MorphologicalDetailInflection> {
  final String form;
  final String macronizedForm;
  final int item;
  final int cnt;
  final String partOfSpeech;
  final String stem;
  final String? suffix;
  final String? segmentsInfo;
  final String? gender;
  final String? number;
  final String? declension;
  final String? gramCase;
  final String? verbForm;
  final String? tense;
  final String? voice;
  final String? person;
  const MorphologicalDetailInflection({
    required this.form,
    required this.macronizedForm,
    required this.item,
    required this.cnt,
    required this.partOfSpeech,
    required this.stem,
    this.suffix,
    this.segmentsInfo,
    this.gender,
    this.number,
    this.declension,
    this.gramCase,
    this.verbForm,
    this.tense,
    this.voice,
    this.person,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['form'] = i0.Variable<String>(form);
    map['item'] = i0.Variable<int>(item);
    map['cnt'] = i0.Variable<int>(cnt);
    map['partOfSpeech'] = i0.Variable<String>(partOfSpeech);
    map['stem'] = i0.Variable<String>(stem);
    if (!nullToAbsent || suffix != null) {
      map['suffix'] = i0.Variable<String>(suffix);
    }
    if (!nullToAbsent || segmentsInfo != null) {
      map['segmentsInfo'] = i0.Variable<String>(segmentsInfo);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = i0.Variable<String>(gender);
    }
    if (!nullToAbsent || number != null) {
      map['number'] = i0.Variable<String>(number);
    }
    if (!nullToAbsent || declension != null) {
      map['declension'] = i0.Variable<String>(declension);
    }
    if (!nullToAbsent || gramCase != null) {
      map['gramCase'] = i0.Variable<String>(gramCase);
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
    if (!nullToAbsent || person != null) {
      map['person'] = i0.Variable<String>(person);
    }
    return map;
  }

  i1.MorphologicalDetailInflectionsCompanion toCompanion(bool nullToAbsent) {
    return i1.MorphologicalDetailInflectionsCompanion(
      form: i0.Value(form),
      item: i0.Value(item),
      cnt: i0.Value(cnt),
      partOfSpeech: i0.Value(partOfSpeech),
      stem: i0.Value(stem),
      suffix: suffix == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(suffix),
      segmentsInfo: segmentsInfo == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(segmentsInfo),
      gender: gender == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(gender),
      number: number == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(number),
      declension: declension == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(declension),
      gramCase: gramCase == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(gramCase),
      verbForm: verbForm == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(verbForm),
      tense: tense == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(tense),
      voice: voice == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(voice),
      person: person == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(person),
    );
  }

  factory MorphologicalDetailInflection.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return MorphologicalDetailInflection(
      form: serializer.fromJson<String>(json['form']),
      macronizedForm: serializer.fromJson<String>(json['macronizedForm']),
      item: serializer.fromJson<int>(json['item']),
      cnt: serializer.fromJson<int>(json['cnt']),
      partOfSpeech: serializer.fromJson<String>(json['partOfSpeech']),
      stem: serializer.fromJson<String>(json['stem']),
      suffix: serializer.fromJson<String?>(json['suffix']),
      segmentsInfo: serializer.fromJson<String?>(json['segmentsInfo']),
      gender: serializer.fromJson<String?>(json['gender']),
      number: serializer.fromJson<String?>(json['number']),
      declension: serializer.fromJson<String?>(json['declension']),
      gramCase: serializer.fromJson<String?>(json['gramCase']),
      verbForm: serializer.fromJson<String?>(json['verbForm']),
      tense: serializer.fromJson<String?>(json['tense']),
      voice: serializer.fromJson<String?>(json['voice']),
      person: serializer.fromJson<String?>(json['person']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'form': serializer.toJson<String>(form),
      'macronizedForm': serializer.toJson<String>(macronizedForm),
      'item': serializer.toJson<int>(item),
      'cnt': serializer.toJson<int>(cnt),
      'partOfSpeech': serializer.toJson<String>(partOfSpeech),
      'stem': serializer.toJson<String>(stem),
      'suffix': serializer.toJson<String?>(suffix),
      'segmentsInfo': serializer.toJson<String?>(segmentsInfo),
      'gender': serializer.toJson<String?>(gender),
      'number': serializer.toJson<String?>(number),
      'declension': serializer.toJson<String?>(declension),
      'gramCase': serializer.toJson<String?>(gramCase),
      'verbForm': serializer.toJson<String?>(verbForm),
      'tense': serializer.toJson<String?>(tense),
      'voice': serializer.toJson<String?>(voice),
      'person': serializer.toJson<String?>(person),
    };
  }

  i1.MorphologicalDetailInflection copyWith({
    String? form,
    String? macronizedForm,
    int? item,
    int? cnt,
    String? partOfSpeech,
    String? stem,
    i0.Value<String?> suffix = const i0.Value.absent(),
    i0.Value<String?> segmentsInfo = const i0.Value.absent(),
    i0.Value<String?> gender = const i0.Value.absent(),
    i0.Value<String?> number = const i0.Value.absent(),
    i0.Value<String?> declension = const i0.Value.absent(),
    i0.Value<String?> gramCase = const i0.Value.absent(),
    i0.Value<String?> verbForm = const i0.Value.absent(),
    i0.Value<String?> tense = const i0.Value.absent(),
    i0.Value<String?> voice = const i0.Value.absent(),
    i0.Value<String?> person = const i0.Value.absent(),
  }) => i1.MorphologicalDetailInflection(
    form: form ?? this.form,
    macronizedForm: macronizedForm ?? this.macronizedForm,
    item: item ?? this.item,
    cnt: cnt ?? this.cnt,
    partOfSpeech: partOfSpeech ?? this.partOfSpeech,
    stem: stem ?? this.stem,
    suffix: suffix.present ? suffix.value : this.suffix,
    segmentsInfo: segmentsInfo.present ? segmentsInfo.value : this.segmentsInfo,
    gender: gender.present ? gender.value : this.gender,
    number: number.present ? number.value : this.number,
    declension: declension.present ? declension.value : this.declension,
    gramCase: gramCase.present ? gramCase.value : this.gramCase,
    verbForm: verbForm.present ? verbForm.value : this.verbForm,
    tense: tense.present ? tense.value : this.tense,
    voice: voice.present ? voice.value : this.voice,
    person: person.present ? person.value : this.person,
  );
  @override
  String toString() {
    return (StringBuffer('MorphologicalDetailInflection(')
          ..write('form: $form, ')
          ..write('macronizedForm: $macronizedForm, ')
          ..write('item: $item, ')
          ..write('cnt: $cnt, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('stem: $stem, ')
          ..write('suffix: $suffix, ')
          ..write('segmentsInfo: $segmentsInfo, ')
          ..write('gender: $gender, ')
          ..write('number: $number, ')
          ..write('declension: $declension, ')
          ..write('gramCase: $gramCase, ')
          ..write('verbForm: $verbForm, ')
          ..write('tense: $tense, ')
          ..write('voice: $voice, ')
          ..write('person: $person')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    form,
    macronizedForm,
    item,
    cnt,
    partOfSpeech,
    stem,
    suffix,
    segmentsInfo,
    gender,
    number,
    declension,
    gramCase,
    verbForm,
    tense,
    voice,
    person,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.MorphologicalDetailInflection &&
          other.form == this.form &&
          other.macronizedForm == this.macronizedForm &&
          other.item == this.item &&
          other.cnt == this.cnt &&
          other.partOfSpeech == this.partOfSpeech &&
          other.stem == this.stem &&
          other.suffix == this.suffix &&
          other.segmentsInfo == this.segmentsInfo &&
          other.gender == this.gender &&
          other.number == this.number &&
          other.declension == this.declension &&
          other.gramCase == this.gramCase &&
          other.verbForm == this.verbForm &&
          other.tense == this.tense &&
          other.voice == this.voice &&
          other.person == this.person);
}

class MorphologicalDetailInflectionsCompanion
    extends i0.UpdateCompanion<i1.MorphologicalDetailInflection> {
  final i0.Value<String> form;
  final i0.Value<int> item;
  final i0.Value<int> cnt;
  final i0.Value<String> partOfSpeech;
  final i0.Value<String> stem;
  final i0.Value<String?> suffix;
  final i0.Value<String?> segmentsInfo;
  final i0.Value<String?> gender;
  final i0.Value<String?> number;
  final i0.Value<String?> declension;
  final i0.Value<String?> gramCase;
  final i0.Value<String?> verbForm;
  final i0.Value<String?> tense;
  final i0.Value<String?> voice;
  final i0.Value<String?> person;
  const MorphologicalDetailInflectionsCompanion({
    this.form = const i0.Value.absent(),
    this.item = const i0.Value.absent(),
    this.cnt = const i0.Value.absent(),
    this.partOfSpeech = const i0.Value.absent(),
    this.stem = const i0.Value.absent(),
    this.suffix = const i0.Value.absent(),
    this.segmentsInfo = const i0.Value.absent(),
    this.gender = const i0.Value.absent(),
    this.number = const i0.Value.absent(),
    this.declension = const i0.Value.absent(),
    this.gramCase = const i0.Value.absent(),
    this.verbForm = const i0.Value.absent(),
    this.tense = const i0.Value.absent(),
    this.voice = const i0.Value.absent(),
    this.person = const i0.Value.absent(),
  });
  MorphologicalDetailInflectionsCompanion.insert({
    required String form,
    required int item,
    required int cnt,
    required String partOfSpeech,
    required String stem,
    this.suffix = const i0.Value.absent(),
    this.segmentsInfo = const i0.Value.absent(),
    this.gender = const i0.Value.absent(),
    this.number = const i0.Value.absent(),
    this.declension = const i0.Value.absent(),
    this.gramCase = const i0.Value.absent(),
    this.verbForm = const i0.Value.absent(),
    this.tense = const i0.Value.absent(),
    this.voice = const i0.Value.absent(),
    this.person = const i0.Value.absent(),
  }) : form = i0.Value(form),
       item = i0.Value(item),
       cnt = i0.Value(cnt),
       partOfSpeech = i0.Value(partOfSpeech),
       stem = i0.Value(stem);
  static i0.Insertable<i1.MorphologicalDetailInflection> custom({
    i0.Expression<String>? form,
    i0.Expression<int>? item,
    i0.Expression<int>? cnt,
    i0.Expression<String>? partOfSpeech,
    i0.Expression<String>? stem,
    i0.Expression<String>? suffix,
    i0.Expression<String>? segmentsInfo,
    i0.Expression<String>? gender,
    i0.Expression<String>? number,
    i0.Expression<String>? declension,
    i0.Expression<String>? gramCase,
    i0.Expression<String>? verbForm,
    i0.Expression<String>? tense,
    i0.Expression<String>? voice,
    i0.Expression<String>? person,
  }) {
    return i0.RawValuesInsertable({
      if (form != null) 'form': form,
      if (item != null) 'item': item,
      if (cnt != null) 'cnt': cnt,
      if (partOfSpeech != null) 'partOfSpeech': partOfSpeech,
      if (stem != null) 'stem': stem,
      if (suffix != null) 'suffix': suffix,
      if (segmentsInfo != null) 'segmentsInfo': segmentsInfo,
      if (gender != null) 'gender': gender,
      if (number != null) 'number': number,
      if (declension != null) 'declension': declension,
      if (gramCase != null) 'gramCase': gramCase,
      if (verbForm != null) 'verbForm': verbForm,
      if (tense != null) 'tense': tense,
      if (voice != null) 'voice': voice,
      if (person != null) 'person': person,
    });
  }

  i1.MorphologicalDetailInflectionsCompanion copyWith({
    i0.Value<String>? form,
    i0.Value<int>? item,
    i0.Value<int>? cnt,
    i0.Value<String>? partOfSpeech,
    i0.Value<String>? stem,
    i0.Value<String?>? suffix,
    i0.Value<String?>? segmentsInfo,
    i0.Value<String?>? gender,
    i0.Value<String?>? number,
    i0.Value<String?>? declension,
    i0.Value<String?>? gramCase,
    i0.Value<String?>? verbForm,
    i0.Value<String?>? tense,
    i0.Value<String?>? voice,
    i0.Value<String?>? person,
  }) {
    return i1.MorphologicalDetailInflectionsCompanion(
      form: form ?? this.form,
      item: item ?? this.item,
      cnt: cnt ?? this.cnt,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      stem: stem ?? this.stem,
      suffix: suffix ?? this.suffix,
      segmentsInfo: segmentsInfo ?? this.segmentsInfo,
      gender: gender ?? this.gender,
      number: number ?? this.number,
      declension: declension ?? this.declension,
      gramCase: gramCase ?? this.gramCase,
      verbForm: verbForm ?? this.verbForm,
      tense: tense ?? this.tense,
      voice: voice ?? this.voice,
      person: person ?? this.person,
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
    if (stem.present) {
      map['stem'] = i0.Variable<String>(stem.value);
    }
    if (suffix.present) {
      map['suffix'] = i0.Variable<String>(suffix.value);
    }
    if (segmentsInfo.present) {
      map['segmentsInfo'] = i0.Variable<String>(segmentsInfo.value);
    }
    if (gender.present) {
      map['gender'] = i0.Variable<String>(gender.value);
    }
    if (number.present) {
      map['number'] = i0.Variable<String>(number.value);
    }
    if (declension.present) {
      map['declension'] = i0.Variable<String>(declension.value);
    }
    if (gramCase.present) {
      map['gramCase'] = i0.Variable<String>(gramCase.value);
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
    if (person.present) {
      map['person'] = i0.Variable<String>(person.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MorphologicalDetailInflectionsCompanion(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('cnt: $cnt, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('stem: $stem, ')
          ..write('suffix: $suffix, ')
          ..write('segmentsInfo: $segmentsInfo, ')
          ..write('gender: $gender, ')
          ..write('number: $number, ')
          ..write('declension: $declension, ')
          ..write('gramCase: $gramCase, ')
          ..write('verbForm: $verbForm, ')
          ..write('tense: $tense, ')
          ..write('voice: $voice, ')
          ..write('person: $person')
          ..write(')'))
        .toString();
  }
}

class CountableWordCandidateAnalyses extends i0.Table
    with
        i0.TableInfo<
          CountableWordCandidateAnalyses,
          i1.CountableWordCandidateAnalyse
        > {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  CountableWordCandidateAnalyses(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(
        i1.CountableWordCandidateAnalyses.$converterworkId,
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
  static const String $name = 'CountableWordCandidateAnalyses';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.CountableWordCandidateAnalyse> instance, {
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
  i1.CountableWordCandidateAnalyse map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.CountableWordCandidateAnalyse(
      workId: i1.CountableWordCandidateAnalyses.$converterworkId.fromSql(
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
  CountableWordCandidateAnalyses createAlias(String alias) {
    return CountableWordCandidateAnalyses(attachedDatabase, alias);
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
    'FOREIGN KEY (form, item) REFERENCES MorphologicalDetails(form, item)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class CountableWordCandidateAnalyse extends i0.DataClass
    implements i0.Insertable<i1.CountableWordCandidateAnalyse> {
  final String workId;
  final int idx;
  final int componentOrdinal;

  /// 0: lookup form; 1: enclitic
  final String form;
  final int item;
  const CountableWordCandidateAnalyse({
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
        i1.CountableWordCandidateAnalyses.$converterworkId.toSql(workId),
      );
    }
    map['idx'] = i0.Variable<int>(idx);
    map['componentOrdinal'] = i0.Variable<int>(componentOrdinal);
    map['form'] = i0.Variable<String>(form);
    map['item'] = i0.Variable<int>(item);
    return map;
  }

  i1.CountableWordCandidateAnalysesCompanion toCompanion(bool nullToAbsent) {
    return i1.CountableWordCandidateAnalysesCompanion(
      workId: i0.Value(workId),
      idx: i0.Value(idx),
      componentOrdinal: i0.Value(componentOrdinal),
      form: i0.Value(form),
      item: i0.Value(item),
    );
  }

  factory CountableWordCandidateAnalyse.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return CountableWordCandidateAnalyse(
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

  i1.CountableWordCandidateAnalyse copyWith({
    String? workId,
    int? idx,
    int? componentOrdinal,
    String? form,
    int? item,
  }) => i1.CountableWordCandidateAnalyse(
    workId: workId ?? this.workId,
    idx: idx ?? this.idx,
    componentOrdinal: componentOrdinal ?? this.componentOrdinal,
    form: form ?? this.form,
    item: item ?? this.item,
  );
  CountableWordCandidateAnalyse copyWithCompanion(
    i1.CountableWordCandidateAnalysesCompanion data,
  ) {
    return CountableWordCandidateAnalyse(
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
    return (StringBuffer('CountableWordCandidateAnalyse(')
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
      (other is i1.CountableWordCandidateAnalyse &&
          other.workId == this.workId &&
          other.idx == this.idx &&
          other.componentOrdinal == this.componentOrdinal &&
          other.form == this.form &&
          other.item == this.item);
}

class CountableWordCandidateAnalysesCompanion
    extends i0.UpdateCompanion<i1.CountableWordCandidateAnalyse> {
  final i0.Value<String> workId;
  final i0.Value<int> idx;
  final i0.Value<int> componentOrdinal;
  final i0.Value<String> form;
  final i0.Value<int> item;
  const CountableWordCandidateAnalysesCompanion({
    this.workId = const i0.Value.absent(),
    this.idx = const i0.Value.absent(),
    this.componentOrdinal = const i0.Value.absent(),
    this.form = const i0.Value.absent(),
    this.item = const i0.Value.absent(),
  });
  CountableWordCandidateAnalysesCompanion.insert({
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
  static i0.Insertable<i1.CountableWordCandidateAnalyse> custom({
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

  i1.CountableWordCandidateAnalysesCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<int>? idx,
    i0.Value<int>? componentOrdinal,
    i0.Value<String>? form,
    i0.Value<int>? item,
  }) {
    return i1.CountableWordCandidateAnalysesCompanion(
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
        i1.CountableWordCandidateAnalyses.$converterworkId.toSql(workId.value),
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
    return (StringBuffer('CountableWordCandidateAnalysesCompanion(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('componentOrdinal: $componentOrdinal, ')
          ..write('form: $form, ')
          ..write('item: $item')
          ..write(')'))
        .toString();
  }
}

class SearchableMorphDetInflections extends i0.Table
    with
        i0.TableInfo<
          SearchableMorphDetInflections,
          i1.SearchableMorphDetInflection
        >,
        i0.VirtualTableInfo<
          SearchableMorphDetInflections,
          i1.SearchableMorphDetInflection
        > {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  SearchableMorphDetInflections(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _formMeta = const i0.VerificationMeta(
    'form',
  );
  late final i0.GeneratedColumn<String> form = i0.GeneratedColumn<String>(
    'form',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _macronizedFormMeta =
      const i0.VerificationMeta('macronizedForm');
  late final i0.GeneratedColumn<String> macronizedForm =
      i0.GeneratedColumn<String>(
        'macronizedForm',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const i0.VerificationMeta _formInVowelLettersMeta =
      const i0.VerificationMeta('formInVowelLetters');
  late final i0.GeneratedColumn<String> formInVowelLetters =
      i0.GeneratedColumn<String>(
        'formInVowelLetters',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const i0.VerificationMeta _macronizedFormInVowelLettersMeta =
      const i0.VerificationMeta('macronizedFormInVowelLetters');
  late final i0.GeneratedColumn<String> macronizedFormInVowelLetters =
      i0.GeneratedColumn<String>(
        'macronizedFormInVowelLetters',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const i0.VerificationMeta _itemMeta = const i0.VerificationMeta(
    'item',
  );
  late final i0.GeneratedColumn<String> item = i0.GeneratedColumn<String>(
    'item',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _cntMeta = const i0.VerificationMeta('cnt');
  late final i0.GeneratedColumn<String> cnt = i0.GeneratedColumn<String>(
    'cnt',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    form,
    macronizedForm,
    formInVowelLetters,
    macronizedFormInVowelLetters,
    item,
    cnt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'SearchableMorphDetInflections';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.SearchableMorphDetInflection> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    }
    if (data.containsKey('macronizedForm')) {
      context.handle(
        _macronizedFormMeta,
        macronizedForm.isAcceptableOrUnknown(
          data['macronizedForm']!,
          _macronizedFormMeta,
        ),
      );
    }
    if (data.containsKey('formInVowelLetters')) {
      context.handle(
        _formInVowelLettersMeta,
        formInVowelLetters.isAcceptableOrUnknown(
          data['formInVowelLetters']!,
          _formInVowelLettersMeta,
        ),
      );
    }
    if (data.containsKey('macronizedFormInVowelLetters')) {
      context.handle(
        _macronizedFormInVowelLettersMeta,
        macronizedFormInVowelLetters.isAcceptableOrUnknown(
          data['macronizedFormInVowelLetters']!,
          _macronizedFormInVowelLettersMeta,
        ),
      );
    }
    if (data.containsKey('item')) {
      context.handle(
        _itemMeta,
        item.isAcceptableOrUnknown(data['item']!, _itemMeta),
      );
    }
    if (data.containsKey('cnt')) {
      context.handle(
        _cntMeta,
        cnt.isAcceptableOrUnknown(data['cnt']!, _cntMeta),
      );
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => const {};
  @override
  i1.SearchableMorphDetInflection map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.SearchableMorphDetInflection(
      form: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}form'],
      ),
      macronizedForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedForm'],
      ),
      formInVowelLetters: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}formInVowelLetters'],
      ),
      macronizedFormInVowelLetters: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedFormInVowelLetters'],
      ),
      item: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}item'],
      ),
      cnt: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}cnt'],
      ),
    );
  }

  @override
  SearchableMorphDetInflections createAlias(String alias) {
    return SearchableMorphDetInflections(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
  @override
  String get moduleAndArgs =>
      'fts5(form, macronizedForm, formInVowelLetters, macronizedFormInVowelLetters, item UNINDEXED, cnt UNINDEXED, tokenize = "trigram remove_diacritics 0 case_sensitive 0")';
}

class SearchableMorphDetInflection extends i0.DataClass
    implements i0.Insertable<i1.SearchableMorphDetInflection> {
  final String? form;
  final String? macronizedForm;
  final String? formInVowelLetters;
  final String? macronizedFormInVowelLetters;
  final String? item;
  final String? cnt;
  const SearchableMorphDetInflection({
    this.form,
    this.macronizedForm,
    this.formInVowelLetters,
    this.macronizedFormInVowelLetters,
    this.item,
    this.cnt,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (!nullToAbsent || form != null) {
      map['form'] = i0.Variable<String>(form);
    }
    if (!nullToAbsent || macronizedForm != null) {
      map['macronizedForm'] = i0.Variable<String>(macronizedForm);
    }
    if (!nullToAbsent || formInVowelLetters != null) {
      map['formInVowelLetters'] = i0.Variable<String>(formInVowelLetters);
    }
    if (!nullToAbsent || macronizedFormInVowelLetters != null) {
      map['macronizedFormInVowelLetters'] = i0.Variable<String>(
        macronizedFormInVowelLetters,
      );
    }
    if (!nullToAbsent || item != null) {
      map['item'] = i0.Variable<String>(item);
    }
    if (!nullToAbsent || cnt != null) {
      map['cnt'] = i0.Variable<String>(cnt);
    }
    return map;
  }

  i1.SearchableMorphDetInflectionsCompanion toCompanion(bool nullToAbsent) {
    return i1.SearchableMorphDetInflectionsCompanion(
      form: form == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(form),
      macronizedForm: macronizedForm == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(macronizedForm),
      formInVowelLetters: formInVowelLetters == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(formInVowelLetters),
      macronizedFormInVowelLetters:
          macronizedFormInVowelLetters == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(macronizedFormInVowelLetters),
      item: item == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(item),
      cnt: cnt == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(cnt),
    );
  }

  factory SearchableMorphDetInflection.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return SearchableMorphDetInflection(
      form: serializer.fromJson<String?>(json['form']),
      macronizedForm: serializer.fromJson<String?>(json['macronizedForm']),
      formInVowelLetters: serializer.fromJson<String?>(
        json['formInVowelLetters'],
      ),
      macronizedFormInVowelLetters: serializer.fromJson<String?>(
        json['macronizedFormInVowelLetters'],
      ),
      item: serializer.fromJson<String?>(json['item']),
      cnt: serializer.fromJson<String?>(json['cnt']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'form': serializer.toJson<String?>(form),
      'macronizedForm': serializer.toJson<String?>(macronizedForm),
      'formInVowelLetters': serializer.toJson<String?>(formInVowelLetters),
      'macronizedFormInVowelLetters': serializer.toJson<String?>(
        macronizedFormInVowelLetters,
      ),
      'item': serializer.toJson<String?>(item),
      'cnt': serializer.toJson<String?>(cnt),
    };
  }

  i1.SearchableMorphDetInflection copyWith({
    i0.Value<String?> form = const i0.Value.absent(),
    i0.Value<String?> macronizedForm = const i0.Value.absent(),
    i0.Value<String?> formInVowelLetters = const i0.Value.absent(),
    i0.Value<String?> macronizedFormInVowelLetters = const i0.Value.absent(),
    i0.Value<String?> item = const i0.Value.absent(),
    i0.Value<String?> cnt = const i0.Value.absent(),
  }) => i1.SearchableMorphDetInflection(
    form: form.present ? form.value : this.form,
    macronizedForm: macronizedForm.present
        ? macronizedForm.value
        : this.macronizedForm,
    formInVowelLetters: formInVowelLetters.present
        ? formInVowelLetters.value
        : this.formInVowelLetters,
    macronizedFormInVowelLetters: macronizedFormInVowelLetters.present
        ? macronizedFormInVowelLetters.value
        : this.macronizedFormInVowelLetters,
    item: item.present ? item.value : this.item,
    cnt: cnt.present ? cnt.value : this.cnt,
  );
  SearchableMorphDetInflection copyWithCompanion(
    i1.SearchableMorphDetInflectionsCompanion data,
  ) {
    return SearchableMorphDetInflection(
      form: data.form.present ? data.form.value : this.form,
      macronizedForm: data.macronizedForm.present
          ? data.macronizedForm.value
          : this.macronizedForm,
      formInVowelLetters: data.formInVowelLetters.present
          ? data.formInVowelLetters.value
          : this.formInVowelLetters,
      macronizedFormInVowelLetters: data.macronizedFormInVowelLetters.present
          ? data.macronizedFormInVowelLetters.value
          : this.macronizedFormInVowelLetters,
      item: data.item.present ? data.item.value : this.item,
      cnt: data.cnt.present ? data.cnt.value : this.cnt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SearchableMorphDetInflection(')
          ..write('form: $form, ')
          ..write('macronizedForm: $macronizedForm, ')
          ..write('formInVowelLetters: $formInVowelLetters, ')
          ..write(
            'macronizedFormInVowelLetters: $macronizedFormInVowelLetters, ',
          )
          ..write('item: $item, ')
          ..write('cnt: $cnt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    form,
    macronizedForm,
    formInVowelLetters,
    macronizedFormInVowelLetters,
    item,
    cnt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.SearchableMorphDetInflection &&
          other.form == this.form &&
          other.macronizedForm == this.macronizedForm &&
          other.formInVowelLetters == this.formInVowelLetters &&
          other.macronizedFormInVowelLetters ==
              this.macronizedFormInVowelLetters &&
          other.item == this.item &&
          other.cnt == this.cnt);
}

class SearchableMorphDetInflectionsCompanion
    extends i0.UpdateCompanion<i1.SearchableMorphDetInflection> {
  final i0.Value<String?> form;
  final i0.Value<String?> macronizedForm;
  final i0.Value<String?> formInVowelLetters;
  final i0.Value<String?> macronizedFormInVowelLetters;
  final i0.Value<String?> item;
  final i0.Value<String?> cnt;
  final i0.Value<int> rowid;
  const SearchableMorphDetInflectionsCompanion({
    this.form = const i0.Value.absent(),
    this.macronizedForm = const i0.Value.absent(),
    this.formInVowelLetters = const i0.Value.absent(),
    this.macronizedFormInVowelLetters = const i0.Value.absent(),
    this.item = const i0.Value.absent(),
    this.cnt = const i0.Value.absent(),
    this.rowid = const i0.Value.absent(),
  });
  SearchableMorphDetInflectionsCompanion.insert({
    this.form = const i0.Value.absent(),
    this.macronizedForm = const i0.Value.absent(),
    this.formInVowelLetters = const i0.Value.absent(),
    this.macronizedFormInVowelLetters = const i0.Value.absent(),
    this.item = const i0.Value.absent(),
    this.cnt = const i0.Value.absent(),
    this.rowid = const i0.Value.absent(),
  });
  static i0.Insertable<i1.SearchableMorphDetInflection> custom({
    i0.Expression<String>? form,
    i0.Expression<String>? macronizedForm,
    i0.Expression<String>? formInVowelLetters,
    i0.Expression<String>? macronizedFormInVowelLetters,
    i0.Expression<String>? item,
    i0.Expression<String>? cnt,
    i0.Expression<int>? rowid,
  }) {
    return i0.RawValuesInsertable({
      if (form != null) 'form': form,
      if (macronizedForm != null) 'macronizedForm': macronizedForm,
      if (formInVowelLetters != null) 'formInVowelLetters': formInVowelLetters,
      if (macronizedFormInVowelLetters != null)
        'macronizedFormInVowelLetters': macronizedFormInVowelLetters,
      if (item != null) 'item': item,
      if (cnt != null) 'cnt': cnt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  i1.SearchableMorphDetInflectionsCompanion copyWith({
    i0.Value<String?>? form,
    i0.Value<String?>? macronizedForm,
    i0.Value<String?>? formInVowelLetters,
    i0.Value<String?>? macronizedFormInVowelLetters,
    i0.Value<String?>? item,
    i0.Value<String?>? cnt,
    i0.Value<int>? rowid,
  }) {
    return i1.SearchableMorphDetInflectionsCompanion(
      form: form ?? this.form,
      macronizedForm: macronizedForm ?? this.macronizedForm,
      formInVowelLetters: formInVowelLetters ?? this.formInVowelLetters,
      macronizedFormInVowelLetters:
          macronizedFormInVowelLetters ?? this.macronizedFormInVowelLetters,
      item: item ?? this.item,
      cnt: cnt ?? this.cnt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (form.present) {
      map['form'] = i0.Variable<String>(form.value);
    }
    if (macronizedForm.present) {
      map['macronizedForm'] = i0.Variable<String>(macronizedForm.value);
    }
    if (formInVowelLetters.present) {
      map['formInVowelLetters'] = i0.Variable<String>(formInVowelLetters.value);
    }
    if (macronizedFormInVowelLetters.present) {
      map['macronizedFormInVowelLetters'] = i0.Variable<String>(
        macronizedFormInVowelLetters.value,
      );
    }
    if (item.present) {
      map['item'] = i0.Variable<String>(item.value);
    }
    if (cnt.present) {
      map['cnt'] = i0.Variable<String>(cnt.value);
    }
    if (rowid.present) {
      map['rowid'] = i0.Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SearchableMorphDetInflectionsCompanion(')
          ..write('form: $form, ')
          ..write('macronizedForm: $macronizedForm, ')
          ..write('formInVowelLetters: $formInVowelLetters, ')
          ..write(
            'macronizedFormInVowelLetters: $macronizedFormInVowelLetters, ',
          )
          ..write('item: $item, ')
          ..write('cnt: $cnt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class MorphologyPeekData extends i0.DataClass {
  final String form;
  final String? partOfSpeech;
  final String dictionaryRef;
  final String sublemma;
  final String? additional;
  final int item;
  final int cnt;
  const MorphologyPeekData({
    required this.form,
    this.partOfSpeech,
    required this.dictionaryRef,
    required this.sublemma,
    this.additional,
    required this.item,
    required this.cnt,
  });
  factory MorphologyPeekData.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return MorphologyPeekData(
      form: serializer.fromJson<String>(json['form']),
      partOfSpeech: serializer.fromJson<String?>(json['partOfSpeech']),
      dictionaryRef: serializer.fromJson<String>(json['dictionaryRef']),
      sublemma: serializer.fromJson<String>(json['sublemma']),
      additional: serializer.fromJson<String?>(json['additional']),
      item: serializer.fromJson<int>(json['item']),
      cnt: serializer.fromJson<int>(json['cnt']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'form': serializer.toJson<String>(form),
      'partOfSpeech': serializer.toJson<String?>(partOfSpeech),
      'dictionaryRef': serializer.toJson<String>(dictionaryRef),
      'sublemma': serializer.toJson<String>(sublemma),
      'additional': serializer.toJson<String?>(additional),
      'item': serializer.toJson<int>(item),
      'cnt': serializer.toJson<int>(cnt),
    };
  }

  i1.MorphologyPeekData copyWith({
    String? form,
    i0.Value<String?> partOfSpeech = const i0.Value.absent(),
    String? dictionaryRef,
    String? sublemma,
    i0.Value<String?> additional = const i0.Value.absent(),
    int? item,
    int? cnt,
  }) => i1.MorphologyPeekData(
    form: form ?? this.form,
    partOfSpeech: partOfSpeech.present ? partOfSpeech.value : this.partOfSpeech,
    dictionaryRef: dictionaryRef ?? this.dictionaryRef,
    sublemma: sublemma ?? this.sublemma,
    additional: additional.present ? additional.value : this.additional,
    item: item ?? this.item,
    cnt: cnt ?? this.cnt,
  );
  @override
  String toString() {
    return (StringBuffer('MorphologyPeekData(')
          ..write('form: $form, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('sublemma: $sublemma, ')
          ..write('additional: $additional, ')
          ..write('item: $item, ')
          ..write('cnt: $cnt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    form,
    partOfSpeech,
    dictionaryRef,
    sublemma,
    additional,
    item,
    cnt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.MorphologyPeekData &&
          other.form == this.form &&
          other.partOfSpeech == this.partOfSpeech &&
          other.dictionaryRef == this.dictionaryRef &&
          other.sublemma == this.sublemma &&
          other.additional == this.additional &&
          other.item == this.item &&
          other.cnt == this.cnt);
}

class MorphologyPeek
    extends i0.ViewInfo<i1.MorphologyPeek, i1.MorphologyPeekData>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  MorphologyPeek(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    form,
    partOfSpeech,
    dictionaryRef,
    sublemma,
    additional,
    item,
    cnt,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'morphology.Peek';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "morphology.Peek" AS SELECT Infl.form AS form, CASE WHEN Infl.partOfSpeech IN (\'adjective\', \'noun\') AND Infl.verbForm IS NOT NULL THEN NULL ELSE Infl.partOfSpeech END AS partOfSpeech, MorphologicalDetails.dictionaryRef AS dictionaryRef, MorphologicalDetails.sublemma AS sublemma, CASE Infl.partOfSpeech WHEN \'adjective\' THEN COALESCE(IIF(Infl.verbForm IS NULL AND Infl.segmentsInfo IN (\'irregular\', \'indeclinable\'), Infl.segmentsInfo, NULL), Infl.verbForm) WHEN \'adverb\' THEN IIF(Infl.suffix IS NOT NULL, \'-\' || Infl.suffix || \' suffix\', NULL) WHEN \'conjunction\' THEN NULL WHEN \'interjection\' THEN NULL WHEN \'irregular\' THEN Infl.segmentsInfo WHEN \'noun\' THEN COALESCE(Infl.verbForm, Infl.declension || \' declension\') WHEN \'numeral\' THEN NULL WHEN \'preposition\' THEN NULL WHEN \'pronoun\' THEN NULL WHEN \'verb\' THEN Infl.segmentsInfo END AS additional, Infl.item AS item, Infl.cnt AS cnt FROM MorphologicalDetailInflections AS Infl INNER JOIN MorphologicalDetails ON Infl.form = MorphologicalDetails.form AND Infl.item = MorphologicalDetails.item ORDER BY Infl.form, Infl.item, Infl.cnt',
  };
  @override
  MorphologyPeek get asDslTable => this;
  @override
  i1.MorphologyPeekData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.MorphologyPeekData(
      form: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      partOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}partOfSpeech'],
      ),
      dictionaryRef: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}dictionaryRef'],
      )!,
      sublemma: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}sublemma'],
      )!,
      additional: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}additional'],
      ),
      item: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}item'],
      )!,
      cnt: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}cnt'],
      )!,
    );
  }

  late final i0.GeneratedColumn<String> form = i0.GeneratedColumn<String>(
    'form',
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
  late final i0.GeneratedColumn<String> additional = i0.GeneratedColumn<String>(
    'additional',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<int> item = i0.GeneratedColumn<int>(
    'item',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<int> cnt = i0.GeneratedColumn<int>(
    'cnt',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  @override
  MorphologyPeek createAlias(String alias) {
    return MorphologyPeek(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'MorphologicalDetailInflections',
    'MorphologicalDetails',
  };
}

class MorphologyLookupFormCandidateInflection extends i0.DataClass {
  final String workId;
  final int idx;
  final String form;
  final int item;
  final int cnt;
  const MorphologyLookupFormCandidateInflection({
    required this.workId,
    required this.idx,
    required this.form,
    required this.item,
    required this.cnt,
  });
  factory MorphologyLookupFormCandidateInflection.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return MorphologyLookupFormCandidateInflection(
      workId: serializer.fromJson<String>(json['workId']),
      idx: serializer.fromJson<int>(json['idx']),
      form: serializer.fromJson<String>(json['form']),
      item: serializer.fromJson<int>(json['item']),
      cnt: serializer.fromJson<int>(json['cnt']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'idx': serializer.toJson<int>(idx),
      'form': serializer.toJson<String>(form),
      'item': serializer.toJson<int>(item),
      'cnt': serializer.toJson<int>(cnt),
    };
  }

  i1.MorphologyLookupFormCandidateInflection copyWith({
    String? workId,
    int? idx,
    String? form,
    int? item,
    int? cnt,
  }) => i1.MorphologyLookupFormCandidateInflection(
    workId: workId ?? this.workId,
    idx: idx ?? this.idx,
    form: form ?? this.form,
    item: item ?? this.item,
    cnt: cnt ?? this.cnt,
  );
  @override
  String toString() {
    return (StringBuffer('MorphologyLookupFormCandidateInflection(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('cnt: $cnt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workId, idx, form, item, cnt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.MorphologyLookupFormCandidateInflection &&
          other.workId == this.workId &&
          other.idx == this.idx &&
          other.form == this.form &&
          other.item == this.item &&
          other.cnt == this.cnt);
}

class MorphologyLookupFormCandidateInflections
    extends
        i0.ViewInfo<
          i1.MorphologyLookupFormCandidateInflections,
          i1.MorphologyLookupFormCandidateInflection
        >
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  MorphologyLookupFormCandidateInflections(
    this.attachedDatabase, [
    this._alias,
  ]);
  @override
  List<i0.GeneratedColumn> get $columns => [workId, idx, form, item, cnt];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'morphology.LookupFormCandidateInflections';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "morphology.LookupFormCandidateInflections" AS SELECT Candidate.workId, Candidate.idx, Infl.form, Infl.item, Infl.cnt FROM CountableWordCandidateAnalyses AS Candidate INNER JOIN MorphologicalDetailInflections AS Infl ON Infl.form = Candidate.form AND Infl.item = Candidate.item WHERE Candidate.componentOrdinal = 0',
  };
  @override
  MorphologyLookupFormCandidateInflections get asDslTable => this;
  @override
  i1.MorphologyLookupFormCandidateInflection map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.MorphologyLookupFormCandidateInflection(
      workId: i1.CountableWordCandidateAnalyses.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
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
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(
        i1.CountableWordCandidateAnalyses.$converterworkId,
      );
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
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
  late final i0.GeneratedColumn<int> cnt = i0.GeneratedColumn<int>(
    'cnt',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  @override
  MorphologyLookupFormCandidateInflections createAlias(String alias) {
    return MorphologyLookupFormCandidateInflections(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'CountableWordCandidateAnalyses',
    'MorphologicalDetailInflections',
    'MorphologicalDetails',
  };
}

class MorphologyNumberWordInflection extends i0.DataClass {
  final String form;
  final int item;
  final int cnt;
  const MorphologyNumberWordInflection({
    required this.form,
    required this.item,
    required this.cnt,
  });
  factory MorphologyNumberWordInflection.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return MorphologyNumberWordInflection(
      form: serializer.fromJson<String>(json['form']),
      item: serializer.fromJson<int>(json['item']),
      cnt: serializer.fromJson<int>(json['cnt']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'form': serializer.toJson<String>(form),
      'item': serializer.toJson<int>(item),
      'cnt': serializer.toJson<int>(cnt),
    };
  }

  i1.MorphologyNumberWordInflection copyWith({
    String? form,
    int? item,
    int? cnt,
  }) => i1.MorphologyNumberWordInflection(
    form: form ?? this.form,
    item: item ?? this.item,
    cnt: cnt ?? this.cnt,
  );
  @override
  String toString() {
    return (StringBuffer('MorphologyNumberWordInflection(')
          ..write('form: $form, ')
          ..write('item: $item, ')
          ..write('cnt: $cnt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(form, item, cnt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.MorphologyNumberWordInflection &&
          other.form == this.form &&
          other.item == this.item &&
          other.cnt == this.cnt);
}

class MorphologyNumberWordInflections
    extends
        i0.ViewInfo<
          i1.MorphologyNumberWordInflections,
          i1.MorphologyNumberWordInflection
        >
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  MorphologyNumberWordInflections(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [form, item, cnt];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'morphology.NumberWordInflections';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "morphology.NumberWordInflections" AS SELECT Infl.form, Infl.item, Infl.cnt FROM MorphologicalDetails INNER JOIN MorphologicalDetailInflections AS Infl ON Infl.form = MorphologicalDetails.form AND Infl.item = MorphologicalDetails.item WHERE MorphologicalDetails.isNumberWord',
  };
  @override
  MorphologyNumberWordInflections get asDslTable => this;
  @override
  i1.MorphologyNumberWordInflection map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.MorphologyNumberWordInflection(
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
  late final i0.GeneratedColumn<int> cnt = i0.GeneratedColumn<int>(
    'cnt',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  @override
  MorphologyNumberWordInflections createAlias(String alias) {
    return MorphologyNumberWordInflections(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'MorphologicalDetails',
    'MorphologicalDetailInflections',
  };
}

class MorphologyAnalyses extends i0.ViewInfo<i1.MorphologyAnalyses, i4.Analysis>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  MorphologyAnalyses(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    form,
    item,
    cnt,
    macronizedForm,
    dictionaryRef,
    sublemma,
    partOfSpeech,
    stem,
    suffix,
    segmentsInfo,
    gender,
    number,
    declension,
    gramCase,
    verbForm,
    tense,
    voice,
    person,
    additional,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'morphology.Analyses';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "morphology.Analyses" AS SELECT Infl.form, Infl.item, Infl.cnt, Infl.macronizedForm, MorphologicalDetails.dictionaryRef, MorphologicalDetails.sublemma, Infl.partOfSpeech, Infl.stem, Infl.suffix, Infl.segmentsInfo, Infl.gender, Infl.number, Infl.declension, Infl.gramCase, Infl.verbForm, Infl.tense, Infl.voice, Infl.person, Peek.additional FROM MorphologicalDetailInflections AS Infl INNER JOIN MorphologicalDetails ON Infl.form = MorphologicalDetails.form AND Infl.item = MorphologicalDetails.item INNER JOIN "morphology.Peek" AS Peek ON Infl.form = Peek.form AND Infl.item = Peek.item AND Infl.cnt = Peek.cnt',
  };
  @override
  MorphologyAnalyses get asDslTable => this;
  @override
  i4.Analysis map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i4.Analysis(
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
      macronizedForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedForm'],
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
      )!,
      stem: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}stem'],
      )!,
      suffix: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}suffix'],
      ),
      segmentsInfo: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}segmentsInfo'],
      ),
      gender: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      number: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}number'],
      ),
      declension: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}declension'],
      ),
      gramCase: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}gramCase'],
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
      person: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}person'],
      ),
      additional: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}additional'],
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
  late final i0.GeneratedColumn<int> cnt = i0.GeneratedColumn<int>(
    'cnt',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<String> macronizedForm =
      i0.GeneratedColumn<String>(
        'macronizedForm',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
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
        false,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> stem = i0.GeneratedColumn<String>(
    'stem',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> suffix = i0.GeneratedColumn<String>(
    'suffix',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> segmentsInfo =
      i0.GeneratedColumn<String>(
        'segmentsInfo',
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
  late final i0.GeneratedColumn<String> number = i0.GeneratedColumn<String>(
    'number',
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
  late final i0.GeneratedColumn<String> gramCase = i0.GeneratedColumn<String>(
    'gramCase',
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
  late final i0.GeneratedColumn<String> person = i0.GeneratedColumn<String>(
    'person',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> additional = i0.GeneratedColumn<String>(
    'additional',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  @override
  MorphologyAnalyses createAlias(String alias) {
    return MorphologyAnalyses(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'MorphologicalDetailInflections',
    'MorphologicalDetails',
  };
}

class MorphAnalysisDrift extends i5.ModularAccessor {
  MorphAnalysisDrift(i0.GeneratedDatabase db) : super(db);
  Future<int> fillSearchableMorphDetInflections() {
    return customInsert(
      'INSERT INTO SearchableMorphDetInflections (form, macronizedForm, formInVowelLetters, macronizedFormInVowelLetters, item, cnt) SELECT form, macronizedForm, IIF(form GLOB \'*[jvJV]*\', "REPLACE"("REPLACE"("REPLACE"("REPLACE"(form, \'j\', \'i\'), \'J\', \'I\'), \'v\', \'u\'), \'V\', \'U\'), NULL), IIF(macronizedForm GLOB \'*[jvJV]*\', "REPLACE"("REPLACE"("REPLACE"("REPLACE"(macronizedForm, \'j\', \'i\'), \'J\', \'I\'), \'v\', \'u\'), \'V\', \'U\'), NULL), item, cnt FROM MorphologicalDetailInflections',
      variables: [],
      updates: {this.searchableMorphDetInflections},
    );
  }

  i0.Selectable<i6.Result> searchMorphologicalDataWithFts(String var1) {
    return customSelect(
      'SELECT Peek.*, Search.macronizedForm FROM SearchableMorphDetInflections AS Search INNER JOIN "morphology.Peek" AS Peek ON Search.form = Peek.form AND Search.item = Peek.item AND Search.cnt = Peek.cnt WHERE Search.form MATCH ?1 ORDER BY BM25(SearchableMorphDetInflections), Peek.form, Peek.item, Peek.cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.searchableMorphDetInflections,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i6.Result(
        form: row.read<String>('form'),
        macronizedForm: row.readNullable<String>('macronizedForm'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        dictionaryRef: row.read<String>('dictionaryRef'),
        sublemma: row.read<String>('sublemma'),
        additional: row.readNullable<String>('additional'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i6.Result> searchMorphologicalDataWithLike(String var1) {
    return customSelect(
      'SELECT Peek.*, Search.macronizedForm FROM SearchableMorphDetInflections AS Search INNER JOIN "morphology.Peek" AS Peek ON Search.form = Peek.form AND Search.item = Peek.item AND Search.cnt = Peek.cnt WHERE Search.form LIKE ?1 ORDER BY Peek.form, Peek.item, Peek.cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.searchableMorphDetInflections,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i6.Result(
        form: row.read<String>('form'),
        macronizedForm: row.readNullable<String>('macronizedForm'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        dictionaryRef: row.read<String>('dictionaryRef'),
        sublemma: row.read<String>('sublemma'),
        additional: row.readNullable<String>('additional'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i6.Result> searchMacronizedMorphologicalDataWithFts(
    String var1,
  ) {
    return customSelect(
      'SELECT Peek.*, Search.macronizedForm FROM SearchableMorphDetInflections AS Search INNER JOIN "morphology.Peek" AS Peek ON Search.form = Peek.form AND Search.item = Peek.item AND Search.cnt = Peek.cnt WHERE Search.macronizedForm MATCH ?1 ORDER BY BM25(SearchableMorphDetInflections), Peek.form, Peek.item, Peek.cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.searchableMorphDetInflections,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i6.Result(
        form: row.read<String>('form'),
        macronizedForm: row.readNullable<String>('macronizedForm'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        dictionaryRef: row.read<String>('dictionaryRef'),
        sublemma: row.read<String>('sublemma'),
        additional: row.readNullable<String>('additional'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i6.Result> searchMacronizedMorphologicalDataWithLike(
    String var1,
  ) {
    return customSelect(
      'SELECT Peek.*, Search.macronizedForm FROM SearchableMorphDetInflections AS Search INNER JOIN "morphology.Peek" AS Peek ON Search.form = Peek.form AND Search.item = Peek.item AND Search.cnt = Peek.cnt WHERE Search.macronizedForm LIKE ?1 ORDER BY Peek.form, Peek.item, Peek.cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.searchableMorphDetInflections,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i6.Result(
        form: row.read<String>('form'),
        macronizedForm: row.readNullable<String>('macronizedForm'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        dictionaryRef: row.read<String>('dictionaryRef'),
        sublemma: row.read<String>('sublemma'),
        additional: row.readNullable<String>('additional'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i6.Result> searchMorphologicalDataInVowelLettersWithFts(
    String var1,
  ) {
    return customSelect(
      'SELECT Peek.*, Search.macronizedForm FROM SearchableMorphDetInflections AS Search INNER JOIN "morphology.Peek" AS Peek ON Search.form = Peek.form AND Search.item = Peek.item AND Search.cnt = Peek.cnt WHERE Search.formInVowelLetters MATCH ?1 ORDER BY BM25(SearchableMorphDetInflections), Peek.form, Peek.item, Peek.cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.searchableMorphDetInflections,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i6.Result(
        form: row.read<String>('form'),
        macronizedForm: row.readNullable<String>('macronizedForm'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        dictionaryRef: row.read<String>('dictionaryRef'),
        sublemma: row.read<String>('sublemma'),
        additional: row.readNullable<String>('additional'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i6.Result> searchMorphologicalDataInVowelLettersWithLike(
    String var1,
  ) {
    return customSelect(
      'SELECT Peek.*, Search.macronizedForm FROM SearchableMorphDetInflections AS Search INNER JOIN "morphology.Peek" AS Peek ON Search.form = Peek.form AND Search.item = Peek.item AND Search.cnt = Peek.cnt WHERE Search.formInVowelLetters LIKE ?1 ORDER BY Peek.form, Peek.item, Peek.cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.searchableMorphDetInflections,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i6.Result(
        form: row.read<String>('form'),
        macronizedForm: row.readNullable<String>('macronizedForm'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        dictionaryRef: row.read<String>('dictionaryRef'),
        sublemma: row.read<String>('sublemma'),
        additional: row.readNullable<String>('additional'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i6.Result>
  searchMacronizedMorphologicalDataInVowelLettersWithFts(String var1) {
    return customSelect(
      'SELECT Peek.*, Search.macronizedForm FROM SearchableMorphDetInflections AS Search INNER JOIN "morphology.Peek" AS Peek ON Search.form = Peek.form AND Search.item = Peek.item AND Search.cnt = Peek.cnt WHERE Search.macronizedFormInVowelLetters MATCH ?1 ORDER BY BM25(SearchableMorphDetInflections), Peek.form, Peek.item, Peek.cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.searchableMorphDetInflections,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i6.Result(
        form: row.read<String>('form'),
        macronizedForm: row.readNullable<String>('macronizedForm'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        dictionaryRef: row.read<String>('dictionaryRef'),
        sublemma: row.read<String>('sublemma'),
        additional: row.readNullable<String>('additional'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i6.Result>
  searchMacronizedMorphologicalDataInVowelLettersWithLike(String var1) {
    return customSelect(
      'SELECT Peek.*, Search.macronizedForm FROM SearchableMorphDetInflections AS Search INNER JOIN "morphology.Peek" AS Peek ON Search.form = Peek.form AND Search.item = Peek.item AND Search.cnt = Peek.cnt WHERE Search.macronizedFormInVowelLetters LIKE ?1 ORDER BY Peek.form, Peek.item, Peek.cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.searchableMorphDetInflections,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i6.Result(
        form: row.read<String>('form'),
        macronizedForm: row.readNullable<String>('macronizedForm'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        dictionaryRef: row.read<String>('dictionaryRef'),
        sublemma: row.read<String>('sublemma'),
        additional: row.readNullable<String>('additional'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i4.AnalysisKey> getAnalysisKeysOf(String var1) {
    return customSelect(
      'SELECT form, item, cnt FROM MorphologicalDetailInflections WHERE form = ?1 ORDER BY form, item, cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {this.morphologicalDetailInflections},
    ).map(
      (i0.QueryRow row) => i4.AnalysisKey.fromSql(
        form: row.read<String>('form'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i4.AnalysisKey> getLookupFormCandidateAnalysisKeys(
    String var1,
    int var2,
  ) {
    return customSelect(
      'SELECT form, item, cnt FROM "morphology.LookupFormCandidateInflections" WHERE workId = ?1 AND idx = ?2 ORDER BY form, item, cnt',
      variables: [
        i0.Variable<i2.Uint8List>(
          i1.CountableWordCandidateAnalyses.$converterworkId.toSql(var1),
        ),
        i0.Variable<int>(var2),
      ],
      readsFrom: {
        this.countableWordCandidateAnalyses,
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).map(
      (i0.QueryRow row) => i4.AnalysisKey.fromSql(
        form: row.read<String>('form'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i4.AnalysisKey> getNumberWordAnalysisKeysOf(String var1) {
    return customSelect(
      'SELECT form, item, cnt FROM "morphology.NumberWordInflections" WHERE form = ?1 ORDER BY form, item, cnt',
      variables: [i0.Variable<String>(var1)],
      readsFrom: {
        this.morphologicalDetails,
        this.morphologicalDetailInflections,
      },
    ).map(
      (i0.QueryRow row) => i4.AnalysisKey.fromSql(
        form: row.read<String>('form'),
        item: row.read<int>('item'),
        cnt: row.read<int>('cnt'),
      ),
    );
  }

  i0.Selectable<i4.Analysis> dummy() {
    return customSelect(
      'SELECT * FROM "morphology.Analyses"',
      variables: [],
      readsFrom: {
        this.morphologicalDetailInflections,
        this.morphologicalDetails,
      },
    ).asyncMap(this.morphologyAnalyses.mapFromRow);
  }

  i1.SearchableMorphDetInflections get searchableMorphDetInflections =>
      i5.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.SearchableMorphDetInflections>(
            'SearchableMorphDetInflections',
          );
  i1.MorphologicalDetailInflections get morphologicalDetailInflections =>
      i5.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.MorphologicalDetailInflections>(
            'MorphologicalDetailInflections',
          );
  i1.MorphologyPeek get morphologyPeek =>
      i5.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.MorphologyPeek>('morphology.Peek');
  i1.MorphologicalDetails get morphologicalDetails =>
      i5.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.MorphologicalDetails>('MorphologicalDetails');
  i1.MorphologyLookupFormCandidateInflections
  get morphologyLookupFormCandidateInflections =>
      i5.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.MorphologyLookupFormCandidateInflections>(
            'morphology.LookupFormCandidateInflections',
          );
  i1.CountableWordCandidateAnalyses get countableWordCandidateAnalyses =>
      i5.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.CountableWordCandidateAnalyses>(
            'CountableWordCandidateAnalyses',
          );
  i1.MorphologyNumberWordInflections get morphologyNumberWordInflections =>
      i5.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.MorphologyNumberWordInflections>(
            'morphology.NumberWordInflections',
          );
  i1.MorphologyAnalyses get morphologyAnalyses =>
      i5.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.MorphologyAnalyses>('morphology.Analyses');
}
