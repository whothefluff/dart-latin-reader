// dart format width=80
// ignore_for_file: type=lint
import 'package:drift/drift.dart' as i0;
import 'package:latin_reader/src/component/dictionary/dictionary.drift.dart'
    as i1;

import 'dart:typed_data' as i2;

import 'package:latin_reader/src/external/uuid_converter.dart' as i3;
import 'package:drift/internal/modular.dart' as i4;
import 'package:latin_reader/src/component/dictionary/dictionaries_api.dart'
    as i5;
import 'package:latin_reader/src/component/dictionary/dictionary_entry_senses_api.dart'
    as i6;
import 'package:latin_reader/src/component/dictionary/dictionary_entries_api.dart'
    as i7;

typedef $DictionariesCreateCompanionBuilder =
    i1.DictionariesCompanion Function({
      required String id,
      required String name,
      required String language,
      required String publisher,
      required String publicationDate,
    });
typedef $DictionariesUpdateCompanionBuilder =
    i1.DictionariesCompanion Function({
      i0.Value<String> id,
      i0.Value<String> name,
      i0.Value<String> language,
      i0.Value<String> publisher,
      i0.Value<String> publicationDate,
    });

class $DictionariesFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.Dictionaries> {
  $DictionariesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List> get id =>
      $composableBuilder(
        column: $table.id,
        builder: (column) => i0.ColumnWithTypeConverterFilters(column),
      );

  i0.ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get publisher => $composableBuilder(
    column: $table.publisher,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get publicationDate => $composableBuilder(
    column: $table.publicationDate,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $DictionariesOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.Dictionaries> {
  $DictionariesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get publisher => $composableBuilder(
    column: $table.publisher,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get publicationDate => $composableBuilder(
    column: $table.publicationDate,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $DictionariesAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.Dictionaries> {
  $DictionariesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  i0.GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  i0.GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  i0.GeneratedColumn<String> get publisher =>
      $composableBuilder(column: $table.publisher, builder: (column) => column);

  i0.GeneratedColumn<String> get publicationDate => $composableBuilder(
    column: $table.publicationDate,
    builder: (column) => column,
  );
}

class $DictionariesTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.Dictionaries,
          i1.Dictionary,
          i1.$DictionariesFilterComposer,
          i1.$DictionariesOrderingComposer,
          i1.$DictionariesAnnotationComposer,
          $DictionariesCreateCompanionBuilder,
          $DictionariesUpdateCompanionBuilder,
          (
            i1.Dictionary,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.Dictionaries,
              i1.Dictionary
            >,
          ),
          i1.Dictionary,
          i0.PrefetchHooks Function()
        > {
  $DictionariesTableManager(i0.GeneratedDatabase db, i1.Dictionaries table)
    : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$DictionariesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$DictionariesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$DictionariesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> id = const i0.Value.absent(),
                i0.Value<String> name = const i0.Value.absent(),
                i0.Value<String> language = const i0.Value.absent(),
                i0.Value<String> publisher = const i0.Value.absent(),
                i0.Value<String> publicationDate = const i0.Value.absent(),
              }) => i1.DictionariesCompanion(
                id: id,
                name: name,
                language: language,
                publisher: publisher,
                publicationDate: publicationDate,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String language,
                required String publisher,
                required String publicationDate,
              }) => i1.DictionariesCompanion.insert(
                id: id,
                name: name,
                language: language,
                publisher: publisher,
                publicationDate: publicationDate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.Dictionaries, i1.Dictionary>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.Dictionaries,
                    i1.Dictionary
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DictionariesProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.Dictionaries,
      i1.Dictionary,
      i1.$DictionariesFilterComposer,
      i1.$DictionariesOrderingComposer,
      i1.$DictionariesAnnotationComposer,
      $DictionariesCreateCompanionBuilder,
      $DictionariesUpdateCompanionBuilder,
      (
        i1.Dictionary,
        i0.BaseReferences<i0.GeneratedDatabase, i1.Dictionaries, i1.Dictionary>,
      ),
      i1.Dictionary,
      i0.PrefetchHooks Function()
    >;
typedef $DictionaryEntriesCreateCompanionBuilder =
    i1.DictionaryEntriesCompanion Function({
      required String dictionary,
      required String key,
      i0.Value<String?> partOfSpeech,
      i0.Value<String?> inflection,
      required int idx,
    });
typedef $DictionaryEntriesUpdateCompanionBuilder =
    i1.DictionaryEntriesCompanion Function({
      i0.Value<String> dictionary,
      i0.Value<String> key,
      i0.Value<String?> partOfSpeech,
      i0.Value<String?> inflection,
      i0.Value<int> idx,
    });

class $DictionaryEntriesFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictionaryEntries> {
  $DictionaryEntriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List>
  get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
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

  i0.ColumnFilters<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $DictionaryEntriesOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictionaryEntries> {
  $DictionaryEntriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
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

  i0.ColumnOrderings<int> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $DictionaryEntriesAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictionaryEntries> {
  $DictionaryEntriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get dictionary =>
      $composableBuilder(
        column: $table.dictionary,
        builder: (column) => column,
      );

  i0.GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  i0.GeneratedColumn<String> get partOfSpeech => $composableBuilder(
    column: $table.partOfSpeech,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get inflection => $composableBuilder(
    column: $table.inflection,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get idx =>
      $composableBuilder(column: $table.idx, builder: (column) => column);
}

class $DictionaryEntriesTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.DictionaryEntries,
          i1.DictionaryEntry,
          i1.$DictionaryEntriesFilterComposer,
          i1.$DictionaryEntriesOrderingComposer,
          i1.$DictionaryEntriesAnnotationComposer,
          $DictionaryEntriesCreateCompanionBuilder,
          $DictionaryEntriesUpdateCompanionBuilder,
          (
            i1.DictionaryEntry,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.DictionaryEntries,
              i1.DictionaryEntry
            >,
          ),
          i1.DictionaryEntry,
          i0.PrefetchHooks Function()
        > {
  $DictionaryEntriesTableManager(
    i0.GeneratedDatabase db,
    i1.DictionaryEntries table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$DictionaryEntriesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$DictionaryEntriesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$DictionaryEntriesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> dictionary = const i0.Value.absent(),
                i0.Value<String> key = const i0.Value.absent(),
                i0.Value<String?> partOfSpeech = const i0.Value.absent(),
                i0.Value<String?> inflection = const i0.Value.absent(),
                i0.Value<int> idx = const i0.Value.absent(),
              }) => i1.DictionaryEntriesCompanion(
                dictionary: dictionary,
                key: key,
                partOfSpeech: partOfSpeech,
                inflection: inflection,
                idx: idx,
              ),
          createCompanionCallback:
              ({
                required String dictionary,
                required String key,
                i0.Value<String?> partOfSpeech = const i0.Value.absent(),
                i0.Value<String?> inflection = const i0.Value.absent(),
                required int idx,
              }) => i1.DictionaryEntriesCompanion.insert(
                dictionary: dictionary,
                key: key,
                partOfSpeech: partOfSpeech,
                inflection: inflection,
                idx: idx,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.DictionaryEntries, i1.DictionaryEntry>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.DictionaryEntries,
                    i1.DictionaryEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DictionaryEntriesProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.DictionaryEntries,
      i1.DictionaryEntry,
      i1.$DictionaryEntriesFilterComposer,
      i1.$DictionaryEntriesOrderingComposer,
      i1.$DictionaryEntriesAnnotationComposer,
      $DictionaryEntriesCreateCompanionBuilder,
      $DictionaryEntriesUpdateCompanionBuilder,
      (
        i1.DictionaryEntry,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.DictionaryEntries,
          i1.DictionaryEntry
        >,
      ),
      i1.DictionaryEntry,
      i0.PrefetchHooks Function()
    >;
typedef $DictionaryAlphabetsCreateCompanionBuilder =
    i1.DictionaryAlphabetsCompanion Function({
      required String dictionary,
      required String letter,
      required int firstEntryIndex,
    });
typedef $DictionaryAlphabetsUpdateCompanionBuilder =
    i1.DictionaryAlphabetsCompanion Function({
      i0.Value<String> dictionary,
      i0.Value<String> letter,
      i0.Value<int> firstEntryIndex,
    });

class $DictionaryAlphabetsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictionaryAlphabets> {
  $DictionaryAlphabetsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List>
  get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnFilters<String> get letter => $composableBuilder(
    column: $table.letter,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get firstEntryIndex => $composableBuilder(
    column: $table.firstEntryIndex,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $DictionaryAlphabetsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictionaryAlphabets> {
  $DictionaryAlphabetsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get letter => $composableBuilder(
    column: $table.letter,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get firstEntryIndex => $composableBuilder(
    column: $table.firstEntryIndex,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $DictionaryAlphabetsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictionaryAlphabets> {
  $DictionaryAlphabetsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get dictionary =>
      $composableBuilder(
        column: $table.dictionary,
        builder: (column) => column,
      );

  i0.GeneratedColumn<String> get letter =>
      $composableBuilder(column: $table.letter, builder: (column) => column);

  i0.GeneratedColumn<int> get firstEntryIndex => $composableBuilder(
    column: $table.firstEntryIndex,
    builder: (column) => column,
  );
}

class $DictionaryAlphabetsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.DictionaryAlphabets,
          i1.DictionaryAlphabet,
          i1.$DictionaryAlphabetsFilterComposer,
          i1.$DictionaryAlphabetsOrderingComposer,
          i1.$DictionaryAlphabetsAnnotationComposer,
          $DictionaryAlphabetsCreateCompanionBuilder,
          $DictionaryAlphabetsUpdateCompanionBuilder,
          (
            i1.DictionaryAlphabet,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.DictionaryAlphabets,
              i1.DictionaryAlphabet
            >,
          ),
          i1.DictionaryAlphabet,
          i0.PrefetchHooks Function()
        > {
  $DictionaryAlphabetsTableManager(
    i0.GeneratedDatabase db,
    i1.DictionaryAlphabets table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$DictionaryAlphabetsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$DictionaryAlphabetsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$DictionaryAlphabetsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> dictionary = const i0.Value.absent(),
                i0.Value<String> letter = const i0.Value.absent(),
                i0.Value<int> firstEntryIndex = const i0.Value.absent(),
              }) => i1.DictionaryAlphabetsCompanion(
                dictionary: dictionary,
                letter: letter,
                firstEntryIndex: firstEntryIndex,
              ),
          createCompanionCallback:
              ({
                required String dictionary,
                required String letter,
                required int firstEntryIndex,
              }) => i1.DictionaryAlphabetsCompanion.insert(
                dictionary: dictionary,
                letter: letter,
                firstEntryIndex: firstEntryIndex,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.DictionaryAlphabets, i1.DictionaryAlphabet>(
                    table,
                  ),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.DictionaryAlphabets,
                    i1.DictionaryAlphabet
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DictionaryAlphabetsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.DictionaryAlphabets,
      i1.DictionaryAlphabet,
      i1.$DictionaryAlphabetsFilterComposer,
      i1.$DictionaryAlphabetsOrderingComposer,
      i1.$DictionaryAlphabetsAnnotationComposer,
      $DictionaryAlphabetsCreateCompanionBuilder,
      $DictionaryAlphabetsUpdateCompanionBuilder,
      (
        i1.DictionaryAlphabet,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.DictionaryAlphabets,
          i1.DictionaryAlphabet
        >,
      ),
      i1.DictionaryAlphabet,
      i0.PrefetchHooks Function()
    >;
typedef $DictEntrySensesCreateCompanionBuilder =
    i1.DictEntrySensesCompanion Function({
      required String dictionary,
      required String entryKey,
      required String lvl,
      required String prettyLevel,
      required String content,
    });
typedef $DictEntrySensesUpdateCompanionBuilder =
    i1.DictEntrySensesCompanion Function({
      i0.Value<String> dictionary,
      i0.Value<String> entryKey,
      i0.Value<String> lvl,
      i0.Value<String> prettyLevel,
      i0.Value<String> content,
    });

class $DictEntrySensesFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictEntrySenses> {
  $DictEntrySensesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List>
  get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnFilters<String> get entryKey => $composableBuilder(
    column: $table.entryKey,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get lvl => $composableBuilder(
    column: $table.lvl,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get prettyLevel => $composableBuilder(
    column: $table.prettyLevel,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $DictEntrySensesOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictEntrySenses> {
  $DictEntrySensesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get entryKey => $composableBuilder(
    column: $table.entryKey,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get lvl => $composableBuilder(
    column: $table.lvl,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get prettyLevel => $composableBuilder(
    column: $table.prettyLevel,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $DictEntrySensesAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictEntrySenses> {
  $DictEntrySensesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get dictionary =>
      $composableBuilder(
        column: $table.dictionary,
        builder: (column) => column,
      );

  i0.GeneratedColumn<String> get entryKey =>
      $composableBuilder(column: $table.entryKey, builder: (column) => column);

  i0.GeneratedColumn<String> get lvl =>
      $composableBuilder(column: $table.lvl, builder: (column) => column);

  i0.GeneratedColumn<String> get prettyLevel => $composableBuilder(
    column: $table.prettyLevel,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);
}

class $DictEntrySensesTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.DictEntrySenses,
          i1.DictEntrySense,
          i1.$DictEntrySensesFilterComposer,
          i1.$DictEntrySensesOrderingComposer,
          i1.$DictEntrySensesAnnotationComposer,
          $DictEntrySensesCreateCompanionBuilder,
          $DictEntrySensesUpdateCompanionBuilder,
          (
            i1.DictEntrySense,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.DictEntrySenses,
              i1.DictEntrySense
            >,
          ),
          i1.DictEntrySense,
          i0.PrefetchHooks Function()
        > {
  $DictEntrySensesTableManager(
    i0.GeneratedDatabase db,
    i1.DictEntrySenses table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$DictEntrySensesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$DictEntrySensesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$DictEntrySensesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> dictionary = const i0.Value.absent(),
                i0.Value<String> entryKey = const i0.Value.absent(),
                i0.Value<String> lvl = const i0.Value.absent(),
                i0.Value<String> prettyLevel = const i0.Value.absent(),
                i0.Value<String> content = const i0.Value.absent(),
              }) => i1.DictEntrySensesCompanion(
                dictionary: dictionary,
                entryKey: entryKey,
                lvl: lvl,
                prettyLevel: prettyLevel,
                content: content,
              ),
          createCompanionCallback:
              ({
                required String dictionary,
                required String entryKey,
                required String lvl,
                required String prettyLevel,
                required String content,
              }) => i1.DictEntrySensesCompanion.insert(
                dictionary: dictionary,
                entryKey: entryKey,
                lvl: lvl,
                prettyLevel: prettyLevel,
                content: content,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.DictEntrySenses, i1.DictEntrySense>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.DictEntrySenses,
                    i1.DictEntrySense
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DictEntrySensesProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.DictEntrySenses,
      i1.DictEntrySense,
      i1.$DictEntrySensesFilterComposer,
      i1.$DictEntrySensesOrderingComposer,
      i1.$DictEntrySensesAnnotationComposer,
      $DictEntrySensesCreateCompanionBuilder,
      $DictEntrySensesUpdateCompanionBuilder,
      (
        i1.DictEntrySense,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.DictEntrySenses,
          i1.DictEntrySense
        >,
      ),
      i1.DictEntrySense,
      i0.PrefetchHooks Function()
    >;
typedef $DictEntrySenseQuotesCreateCompanionBuilder =
    i1.DictEntrySenseQuotesCompanion Function({
      required String dictionary,
      required String entryKey,
      required String lvl,
      required int seq,
      required String content,
      i0.Value<String?> translation,
    });
typedef $DictEntrySenseQuotesUpdateCompanionBuilder =
    i1.DictEntrySenseQuotesCompanion Function({
      i0.Value<String> dictionary,
      i0.Value<String> entryKey,
      i0.Value<String> lvl,
      i0.Value<int> seq,
      i0.Value<String> content,
      i0.Value<String?> translation,
    });

class $DictEntrySenseQuotesFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictEntrySenseQuotes> {
  $DictEntrySenseQuotesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List>
  get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnFilters<String> get entryKey => $composableBuilder(
    column: $table.entryKey,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get lvl => $composableBuilder(
    column: $table.lvl,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $DictEntrySenseQuotesOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictEntrySenseQuotes> {
  $DictEntrySenseQuotesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get entryKey => $composableBuilder(
    column: $table.entryKey,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get lvl => $composableBuilder(
    column: $table.lvl,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $DictEntrySenseQuotesAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.DictEntrySenseQuotes> {
  $DictEntrySenseQuotesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get dictionary =>
      $composableBuilder(
        column: $table.dictionary,
        builder: (column) => column,
      );

  i0.GeneratedColumn<String> get entryKey =>
      $composableBuilder(column: $table.entryKey, builder: (column) => column);

  i0.GeneratedColumn<String> get lvl =>
      $composableBuilder(column: $table.lvl, builder: (column) => column);

  i0.GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  i0.GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  i0.GeneratedColumn<String> get translation => $composableBuilder(
    column: $table.translation,
    builder: (column) => column,
  );
}

class $DictEntrySenseQuotesTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.DictEntrySenseQuotes,
          i1.DictEntrySenseQuote,
          i1.$DictEntrySenseQuotesFilterComposer,
          i1.$DictEntrySenseQuotesOrderingComposer,
          i1.$DictEntrySenseQuotesAnnotationComposer,
          $DictEntrySenseQuotesCreateCompanionBuilder,
          $DictEntrySenseQuotesUpdateCompanionBuilder,
          (
            i1.DictEntrySenseQuote,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.DictEntrySenseQuotes,
              i1.DictEntrySenseQuote
            >,
          ),
          i1.DictEntrySenseQuote,
          i0.PrefetchHooks Function()
        > {
  $DictEntrySenseQuotesTableManager(
    i0.GeneratedDatabase db,
    i1.DictEntrySenseQuotes table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$DictEntrySenseQuotesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$DictEntrySenseQuotesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => i1
              .$DictEntrySenseQuotesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> dictionary = const i0.Value.absent(),
                i0.Value<String> entryKey = const i0.Value.absent(),
                i0.Value<String> lvl = const i0.Value.absent(),
                i0.Value<int> seq = const i0.Value.absent(),
                i0.Value<String> content = const i0.Value.absent(),
                i0.Value<String?> translation = const i0.Value.absent(),
              }) => i1.DictEntrySenseQuotesCompanion(
                dictionary: dictionary,
                entryKey: entryKey,
                lvl: lvl,
                seq: seq,
                content: content,
                translation: translation,
              ),
          createCompanionCallback:
              ({
                required String dictionary,
                required String entryKey,
                required String lvl,
                required int seq,
                required String content,
                i0.Value<String?> translation = const i0.Value.absent(),
              }) => i1.DictEntrySenseQuotesCompanion.insert(
                dictionary: dictionary,
                entryKey: entryKey,
                lvl: lvl,
                seq: seq,
                content: content,
                translation: translation,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.DictEntrySenseQuotes, i1.DictEntrySenseQuote>(
                    table,
                  ),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.DictEntrySenseQuotes,
                    i1.DictEntrySenseQuote
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DictEntrySenseQuotesProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.DictEntrySenseQuotes,
      i1.DictEntrySenseQuote,
      i1.$DictEntrySenseQuotesFilterComposer,
      i1.$DictEntrySenseQuotesOrderingComposer,
      i1.$DictEntrySenseQuotesAnnotationComposer,
      $DictEntrySenseQuotesCreateCompanionBuilder,
      $DictEntrySenseQuotesUpdateCompanionBuilder,
      (
        i1.DictEntrySenseQuote,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.DictEntrySenseQuotes,
          i1.DictEntrySenseQuote
        >,
      ),
      i1.DictEntrySenseQuote,
      i0.PrefetchHooks Function()
    >;
typedef $LnsRefResolutionsCreateCompanionBuilder =
    i1.LnsRefResolutionsCompanion Function({
      required String dictionaryRef,
      i0.Value<String?> lnsEntryKey,
    });
typedef $LnsRefResolutionsUpdateCompanionBuilder =
    i1.LnsRefResolutionsCompanion Function({
      i0.Value<String> dictionaryRef,
      i0.Value<String?> lnsEntryKey,
    });

class $LnsRefResolutionsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.LnsRefResolutions> {
  $LnsRefResolutionsFilterComposer({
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
}

class $LnsRefResolutionsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.LnsRefResolutions> {
  $LnsRefResolutionsOrderingComposer({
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
}

class $LnsRefResolutionsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.LnsRefResolutions> {
  $LnsRefResolutionsAnnotationComposer({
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
}

class $LnsRefResolutionsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.LnsRefResolutions,
          i1.LnsRefResolution,
          i1.$LnsRefResolutionsFilterComposer,
          i1.$LnsRefResolutionsOrderingComposer,
          i1.$LnsRefResolutionsAnnotationComposer,
          $LnsRefResolutionsCreateCompanionBuilder,
          $LnsRefResolutionsUpdateCompanionBuilder,
          (
            i1.LnsRefResolution,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.LnsRefResolutions,
              i1.LnsRefResolution
            >,
          ),
          i1.LnsRefResolution,
          i0.PrefetchHooks Function()
        > {
  $LnsRefResolutionsTableManager(
    i0.GeneratedDatabase db,
    i1.LnsRefResolutions table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$LnsRefResolutionsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$LnsRefResolutionsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$LnsRefResolutionsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> dictionaryRef = const i0.Value.absent(),
                i0.Value<String?> lnsEntryKey = const i0.Value.absent(),
              }) => i1.LnsRefResolutionsCompanion(
                dictionaryRef: dictionaryRef,
                lnsEntryKey: lnsEntryKey,
              ),
          createCompanionCallback:
              ({
                required String dictionaryRef,
                i0.Value<String?> lnsEntryKey = const i0.Value.absent(),
              }) => i1.LnsRefResolutionsCompanion.insert(
                dictionaryRef: dictionaryRef,
                lnsEntryKey: lnsEntryKey,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.LnsRefResolutions, i1.LnsRefResolution>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.LnsRefResolutions,
                    i1.LnsRefResolution
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $LnsRefResolutionsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.LnsRefResolutions,
      i1.LnsRefResolution,
      i1.$LnsRefResolutionsFilterComposer,
      i1.$LnsRefResolutionsOrderingComposer,
      i1.$LnsRefResolutionsAnnotationComposer,
      $LnsRefResolutionsCreateCompanionBuilder,
      $LnsRefResolutionsUpdateCompanionBuilder,
      (
        i1.LnsRefResolution,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.LnsRefResolutions,
          i1.LnsRefResolution
        >,
      ),
      i1.LnsRefResolution,
      i0.PrefetchHooks Function()
    >;
typedef $SearchableDictionaryEntriesCreateCompanionBuilder =
    i1.SearchableDictionaryEntriesCompanion Function({
      i0.Value<String?> headword,
      i0.Value<String?> headwordInVowelLetters,
      i0.Value<String?> dictionary,
      i0.Value<String?> idx,
      i0.Value<int> rowid,
    });
typedef $SearchableDictionaryEntriesUpdateCompanionBuilder =
    i1.SearchableDictionaryEntriesCompanion Function({
      i0.Value<String?> headword,
      i0.Value<String?> headwordInVowelLetters,
      i0.Value<String?> dictionary,
      i0.Value<String?> idx,
      i0.Value<int> rowid,
    });

class $SearchableDictionaryEntriesFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.SearchableDictionaryEntries> {
  $SearchableDictionaryEntriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<String> get headword => $composableBuilder(
    column: $table.headword,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get headwordInVowelLetters => $composableBuilder(
    column: $table.headwordInVowelLetters,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $SearchableDictionaryEntriesOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.SearchableDictionaryEntries> {
  $SearchableDictionaryEntriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<String> get headword => $composableBuilder(
    column: $table.headword,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get headwordInVowelLetters => $composableBuilder(
    column: $table.headwordInVowelLetters,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get idx => $composableBuilder(
    column: $table.idx,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $SearchableDictionaryEntriesAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.SearchableDictionaryEntries> {
  $SearchableDictionaryEntriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get headword =>
      $composableBuilder(column: $table.headword, builder: (column) => column);

  i0.GeneratedColumn<String> get headwordInVowelLetters => $composableBuilder(
    column: $table.headwordInVowelLetters,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get dictionary => $composableBuilder(
    column: $table.dictionary,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get idx =>
      $composableBuilder(column: $table.idx, builder: (column) => column);
}

class $SearchableDictionaryEntriesTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.SearchableDictionaryEntries,
          i1.SearchableDictionaryEntry,
          i1.$SearchableDictionaryEntriesFilterComposer,
          i1.$SearchableDictionaryEntriesOrderingComposer,
          i1.$SearchableDictionaryEntriesAnnotationComposer,
          $SearchableDictionaryEntriesCreateCompanionBuilder,
          $SearchableDictionaryEntriesUpdateCompanionBuilder,
          (
            i1.SearchableDictionaryEntry,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.SearchableDictionaryEntries,
              i1.SearchableDictionaryEntry
            >,
          ),
          i1.SearchableDictionaryEntry,
          i0.PrefetchHooks Function()
        > {
  $SearchableDictionaryEntriesTableManager(
    i0.GeneratedDatabase db,
    i1.SearchableDictionaryEntries table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$SearchableDictionaryEntriesFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              i1.$SearchableDictionaryEntriesOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$SearchableDictionaryEntriesAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String?> headword = const i0.Value.absent(),
                i0.Value<String?> headwordInVowelLetters =
                    const i0.Value.absent(),
                i0.Value<String?> dictionary = const i0.Value.absent(),
                i0.Value<String?> idx = const i0.Value.absent(),
                i0.Value<int> rowid = const i0.Value.absent(),
              }) => i1.SearchableDictionaryEntriesCompanion(
                headword: headword,
                headwordInVowelLetters: headwordInVowelLetters,
                dictionary: dictionary,
                idx: idx,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                i0.Value<String?> headword = const i0.Value.absent(),
                i0.Value<String?> headwordInVowelLetters =
                    const i0.Value.absent(),
                i0.Value<String?> dictionary = const i0.Value.absent(),
                i0.Value<String?> idx = const i0.Value.absent(),
                i0.Value<int> rowid = const i0.Value.absent(),
              }) => i1.SearchableDictionaryEntriesCompanion.insert(
                headword: headword,
                headwordInVowelLetters: headwordInVowelLetters,
                dictionary: dictionary,
                idx: idx,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.SearchableDictionaryEntries,
                    i1.SearchableDictionaryEntry
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.SearchableDictionaryEntries,
                    i1.SearchableDictionaryEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $SearchableDictionaryEntriesProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.SearchableDictionaryEntries,
      i1.SearchableDictionaryEntry,
      i1.$SearchableDictionaryEntriesFilterComposer,
      i1.$SearchableDictionaryEntriesOrderingComposer,
      i1.$SearchableDictionaryEntriesAnnotationComposer,
      $SearchableDictionaryEntriesCreateCompanionBuilder,
      $SearchableDictionaryEntriesUpdateCompanionBuilder,
      (
        i1.SearchableDictionaryEntry,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.SearchableDictionaryEntries,
          i1.SearchableDictionaryEntry
        >,
      ),
      i1.SearchableDictionaryEntry,
      i0.PrefetchHooks Function()
    >;

class Dictionaries extends i0.Table
    with i0.TableInfo<Dictionaries, i1.Dictionary> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  Dictionaries(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (LENGTH(id) = 16)',
      ).withConverter<String>(i1.Dictionaries.$converterid);
  static const i0.VerificationMeta _nameMeta = const i0.VerificationMeta(
    'name',
  );
  late final i0.GeneratedColumn<String> name = i0.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _languageMeta = const i0.VerificationMeta(
    'language',
  );
  late final i0.GeneratedColumn<String> language = i0.GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _publisherMeta = const i0.VerificationMeta(
    'publisher',
  );
  late final i0.GeneratedColumn<String> publisher = i0.GeneratedColumn<String>(
    'publisher',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _publicationDateMeta =
      const i0.VerificationMeta('publicationDate');
  late final i0.GeneratedColumn<String> publicationDate =
      i0.GeneratedColumn<String>(
        'publicationDate',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [
    id,
    name,
    language,
    publisher,
    publicationDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'Dictionaries';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.Dictionary> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('publisher')) {
      context.handle(
        _publisherMeta,
        publisher.isAcceptableOrUnknown(data['publisher']!, _publisherMeta),
      );
    } else if (isInserting) {
      context.missing(_publisherMeta);
    }
    if (data.containsKey('publicationDate')) {
      context.handle(
        _publicationDateMeta,
        publicationDate.isAcceptableOrUnknown(
          data['publicationDate']!,
          _publicationDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publicationDateMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {id};
  @override
  i1.Dictionary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.Dictionary(
      id: i1.Dictionaries.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      language: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      publisher: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}publisher'],
      )!,
      publicationDate: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}publicationDate'],
      )!,
    );
  }

  @override
  Dictionaries createAlias(String alias) {
    return Dictionaries(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterid =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class Dictionary extends i0.DataClass implements i0.Insertable<i1.Dictionary> {
  final String id;
  final String name;
  final String language;
  final String publisher;
  final String publicationDate;
  const Dictionary({
    required this.id,
    required this.name,
    required this.language,
    required this.publisher,
    required this.publicationDate,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['id'] = i0.Variable<i2.Uint8List>(
        i1.Dictionaries.$converterid.toSql(id),
      );
    }
    map['name'] = i0.Variable<String>(name);
    map['language'] = i0.Variable<String>(language);
    map['publisher'] = i0.Variable<String>(publisher);
    map['publicationDate'] = i0.Variable<String>(publicationDate);
    return map;
  }

  i1.DictionariesCompanion toCompanion(bool nullToAbsent) {
    return i1.DictionariesCompanion(
      id: i0.Value(id),
      name: i0.Value(name),
      language: i0.Value(language),
      publisher: i0.Value(publisher),
      publicationDate: i0.Value(publicationDate),
    );
  }

  factory Dictionary.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return Dictionary(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      language: serializer.fromJson<String>(json['language']),
      publisher: serializer.fromJson<String>(json['publisher']),
      publicationDate: serializer.fromJson<String>(json['publicationDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'language': serializer.toJson<String>(language),
      'publisher': serializer.toJson<String>(publisher),
      'publicationDate': serializer.toJson<String>(publicationDate),
    };
  }

  i1.Dictionary copyWith({
    String? id,
    String? name,
    String? language,
    String? publisher,
    String? publicationDate,
  }) => i1.Dictionary(
    id: id ?? this.id,
    name: name ?? this.name,
    language: language ?? this.language,
    publisher: publisher ?? this.publisher,
    publicationDate: publicationDate ?? this.publicationDate,
  );
  Dictionary copyWithCompanion(i1.DictionariesCompanion data) {
    return Dictionary(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      language: data.language.present ? data.language.value : this.language,
      publisher: data.publisher.present ? data.publisher.value : this.publisher,
      publicationDate: data.publicationDate.present
          ? data.publicationDate.value
          : this.publicationDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Dictionary(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('language: $language, ')
          ..write('publisher: $publisher, ')
          ..write('publicationDate: $publicationDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, language, publisher, publicationDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.Dictionary &&
          other.id == this.id &&
          other.name == this.name &&
          other.language == this.language &&
          other.publisher == this.publisher &&
          other.publicationDate == this.publicationDate);
}

class DictionariesCompanion extends i0.UpdateCompanion<i1.Dictionary> {
  final i0.Value<String> id;
  final i0.Value<String> name;
  final i0.Value<String> language;
  final i0.Value<String> publisher;
  final i0.Value<String> publicationDate;
  const DictionariesCompanion({
    this.id = const i0.Value.absent(),
    this.name = const i0.Value.absent(),
    this.language = const i0.Value.absent(),
    this.publisher = const i0.Value.absent(),
    this.publicationDate = const i0.Value.absent(),
  });
  DictionariesCompanion.insert({
    required String id,
    required String name,
    required String language,
    required String publisher,
    required String publicationDate,
  }) : id = i0.Value(id),
       name = i0.Value(name),
       language = i0.Value(language),
       publisher = i0.Value(publisher),
       publicationDate = i0.Value(publicationDate);
  static i0.Insertable<i1.Dictionary> custom({
    i0.Expression<i2.Uint8List>? id,
    i0.Expression<String>? name,
    i0.Expression<String>? language,
    i0.Expression<String>? publisher,
    i0.Expression<String>? publicationDate,
  }) {
    return i0.RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (language != null) 'language': language,
      if (publisher != null) 'publisher': publisher,
      if (publicationDate != null) 'publicationDate': publicationDate,
    });
  }

  i1.DictionariesCompanion copyWith({
    i0.Value<String>? id,
    i0.Value<String>? name,
    i0.Value<String>? language,
    i0.Value<String>? publisher,
    i0.Value<String>? publicationDate,
  }) {
    return i1.DictionariesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      language: language ?? this.language,
      publisher: publisher ?? this.publisher,
      publicationDate: publicationDate ?? this.publicationDate,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (id.present) {
      map['id'] = i0.Variable<i2.Uint8List>(
        i1.Dictionaries.$converterid.toSql(id.value),
      );
    }
    if (name.present) {
      map['name'] = i0.Variable<String>(name.value);
    }
    if (language.present) {
      map['language'] = i0.Variable<String>(language.value);
    }
    if (publisher.present) {
      map['publisher'] = i0.Variable<String>(publisher.value);
    }
    if (publicationDate.present) {
      map['publicationDate'] = i0.Variable<String>(publicationDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DictionariesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('language: $language, ')
          ..write('publisher: $publisher, ')
          ..write('publicationDate: $publicationDate')
          ..write(')'))
        .toString();
  }
}

class DictionaryEntries extends i0.Table
    with i0.TableInfo<DictionaryEntries, i1.DictionaryEntry> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  DictionaryEntries(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  dictionary = i0.GeneratedColumn<i2.Uint8List>(
    'dictionary',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  ).withConverter<String>(i1.DictionaryEntries.$converterdictionary);
  static const i0.VerificationMeta _keyMeta = const i0.VerificationMeta('key');
  late final i0.GeneratedColumn<String> key = i0.GeneratedColumn<String>(
    'key',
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
  static const i0.VerificationMeta _idxMeta = const i0.VerificationMeta('idx');
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (idx >= 0)',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    dictionary,
    key,
    partOfSpeech,
    inflection,
    idx,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'DictionaryEntries';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.DictionaryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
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
    if (data.containsKey('idx')) {
      context.handle(
        _idxMeta,
        idx.isAcceptableOrUnknown(data['idx']!, _idxMeta),
      );
    } else if (isInserting) {
      context.missing(_idxMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {dictionary, idx};
  @override
  List<Set<i0.GeneratedColumn>> get uniqueKeys => [
    {key, dictionary},
  ];
  @override
  i1.DictionaryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.DictionaryEntry(
      dictionary: i1.DictionaryEntries.$converterdictionary.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}dictionary'],
        )!,
      ),
      key: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      partOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}partOfSpeech'],
      ),
      inflection: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}inflection'],
      ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
    );
  }

  @override
  DictionaryEntries createAlias(String alias) {
    return DictionaryEntries(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterdictionary =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (dictionary, idx)',
    'FOREIGN KEY (dictionary) REFERENCES Dictionaries(id)',
    'UNIQUE ("key", dictionary)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class DictionaryEntry extends i0.DataClass
    implements i0.Insertable<i1.DictionaryEntry> {
  final String dictionary;
  final String key;

  /// headword + homograph disambiguation number
  final String? partOfSpeech;
  final String? inflection;
  final int idx;
  const DictionaryEntry({
    required this.dictionary,
    required this.key,
    this.partOfSpeech,
    this.inflection,
    required this.idx,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['dictionary'] = i0.Variable<i2.Uint8List>(
        i1.DictionaryEntries.$converterdictionary.toSql(dictionary),
      );
    }
    map['key'] = i0.Variable<String>(key);
    if (!nullToAbsent || partOfSpeech != null) {
      map['partOfSpeech'] = i0.Variable<String>(partOfSpeech);
    }
    if (!nullToAbsent || inflection != null) {
      map['inflection'] = i0.Variable<String>(inflection);
    }
    map['idx'] = i0.Variable<int>(idx);
    return map;
  }

  i1.DictionaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return i1.DictionaryEntriesCompanion(
      dictionary: i0.Value(dictionary),
      key: i0.Value(key),
      partOfSpeech: partOfSpeech == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(partOfSpeech),
      inflection: inflection == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(inflection),
      idx: i0.Value(idx),
    );
  }

  factory DictionaryEntry.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return DictionaryEntry(
      dictionary: serializer.fromJson<String>(json['dictionary']),
      key: serializer.fromJson<String>(json['key']),
      partOfSpeech: serializer.fromJson<String?>(json['partOfSpeech']),
      inflection: serializer.fromJson<String?>(json['inflection']),
      idx: serializer.fromJson<int>(json['idx']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionary': serializer.toJson<String>(dictionary),
      'key': serializer.toJson<String>(key),
      'partOfSpeech': serializer.toJson<String?>(partOfSpeech),
      'inflection': serializer.toJson<String?>(inflection),
      'idx': serializer.toJson<int>(idx),
    };
  }

  i1.DictionaryEntry copyWith({
    String? dictionary,
    String? key,
    i0.Value<String?> partOfSpeech = const i0.Value.absent(),
    i0.Value<String?> inflection = const i0.Value.absent(),
    int? idx,
  }) => i1.DictionaryEntry(
    dictionary: dictionary ?? this.dictionary,
    key: key ?? this.key,
    partOfSpeech: partOfSpeech.present ? partOfSpeech.value : this.partOfSpeech,
    inflection: inflection.present ? inflection.value : this.inflection,
    idx: idx ?? this.idx,
  );
  DictionaryEntry copyWithCompanion(i1.DictionaryEntriesCompanion data) {
    return DictionaryEntry(
      dictionary: data.dictionary.present
          ? data.dictionary.value
          : this.dictionary,
      key: data.key.present ? data.key.value : this.key,
      partOfSpeech: data.partOfSpeech.present
          ? data.partOfSpeech.value
          : this.partOfSpeech,
      inflection: data.inflection.present
          ? data.inflection.value
          : this.inflection,
      idx: data.idx.present ? data.idx.value : this.idx,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DictionaryEntry(')
          ..write('dictionary: $dictionary, ')
          ..write('key: $key, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('inflection: $inflection, ')
          ..write('idx: $idx')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dictionary, key, partOfSpeech, inflection, idx);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.DictionaryEntry &&
          other.dictionary == this.dictionary &&
          other.key == this.key &&
          other.partOfSpeech == this.partOfSpeech &&
          other.inflection == this.inflection &&
          other.idx == this.idx);
}

class DictionaryEntriesCompanion
    extends i0.UpdateCompanion<i1.DictionaryEntry> {
  final i0.Value<String> dictionary;
  final i0.Value<String> key;
  final i0.Value<String?> partOfSpeech;
  final i0.Value<String?> inflection;
  final i0.Value<int> idx;
  const DictionaryEntriesCompanion({
    this.dictionary = const i0.Value.absent(),
    this.key = const i0.Value.absent(),
    this.partOfSpeech = const i0.Value.absent(),
    this.inflection = const i0.Value.absent(),
    this.idx = const i0.Value.absent(),
  });
  DictionaryEntriesCompanion.insert({
    required String dictionary,
    required String key,
    this.partOfSpeech = const i0.Value.absent(),
    this.inflection = const i0.Value.absent(),
    required int idx,
  }) : dictionary = i0.Value(dictionary),
       key = i0.Value(key),
       idx = i0.Value(idx);
  static i0.Insertable<i1.DictionaryEntry> custom({
    i0.Expression<i2.Uint8List>? dictionary,
    i0.Expression<String>? key,
    i0.Expression<String>? partOfSpeech,
    i0.Expression<String>? inflection,
    i0.Expression<int>? idx,
  }) {
    return i0.RawValuesInsertable({
      if (dictionary != null) 'dictionary': dictionary,
      if (key != null) 'key': key,
      if (partOfSpeech != null) 'partOfSpeech': partOfSpeech,
      if (inflection != null) 'inflection': inflection,
      if (idx != null) 'idx': idx,
    });
  }

  i1.DictionaryEntriesCompanion copyWith({
    i0.Value<String>? dictionary,
    i0.Value<String>? key,
    i0.Value<String?>? partOfSpeech,
    i0.Value<String?>? inflection,
    i0.Value<int>? idx,
  }) {
    return i1.DictionaryEntriesCompanion(
      dictionary: dictionary ?? this.dictionary,
      key: key ?? this.key,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      inflection: inflection ?? this.inflection,
      idx: idx ?? this.idx,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (dictionary.present) {
      map['dictionary'] = i0.Variable<i2.Uint8List>(
        i1.DictionaryEntries.$converterdictionary.toSql(dictionary.value),
      );
    }
    if (key.present) {
      map['key'] = i0.Variable<String>(key.value);
    }
    if (partOfSpeech.present) {
      map['partOfSpeech'] = i0.Variable<String>(partOfSpeech.value);
    }
    if (inflection.present) {
      map['inflection'] = i0.Variable<String>(inflection.value);
    }
    if (idx.present) {
      map['idx'] = i0.Variable<int>(idx.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DictionaryEntriesCompanion(')
          ..write('dictionary: $dictionary, ')
          ..write('key: $key, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('inflection: $inflection, ')
          ..write('idx: $idx')
          ..write(')'))
        .toString();
  }
}

class DictionaryAlphabets extends i0.Table
    with i0.TableInfo<DictionaryAlphabets, i1.DictionaryAlphabet> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  DictionaryAlphabets(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  dictionary = i0.GeneratedColumn<i2.Uint8List>(
    'dictionary',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  ).withConverter<String>(i1.DictionaryAlphabets.$converterdictionary);
  static const i0.VerificationMeta _letterMeta = const i0.VerificationMeta(
    'letter',
  );
  late final i0.GeneratedColumn<String> letter = i0.GeneratedColumn<String>(
    'letter',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _firstEntryIndexMeta =
      const i0.VerificationMeta('firstEntryIndex');
  late final i0.GeneratedColumn<int> firstEntryIndex = i0.GeneratedColumn<int>(
    'firstEntryIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    dictionary,
    letter,
    firstEntryIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'DictionaryAlphabets';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.DictionaryAlphabet> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('letter')) {
      context.handle(
        _letterMeta,
        letter.isAcceptableOrUnknown(data['letter']!, _letterMeta),
      );
    } else if (isInserting) {
      context.missing(_letterMeta);
    }
    if (data.containsKey('firstEntryIndex')) {
      context.handle(
        _firstEntryIndexMeta,
        firstEntryIndex.isAcceptableOrUnknown(
          data['firstEntryIndex']!,
          _firstEntryIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstEntryIndexMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {dictionary, letter};
  @override
  List<Set<i0.GeneratedColumn>> get uniqueKeys => [
    {dictionary, firstEntryIndex},
  ];
  @override
  i1.DictionaryAlphabet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.DictionaryAlphabet(
      dictionary: i1.DictionaryAlphabets.$converterdictionary.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}dictionary'],
        )!,
      ),
      letter: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}letter'],
      )!,
      firstEntryIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}firstEntryIndex'],
      )!,
    );
  }

  @override
  DictionaryAlphabets createAlias(String alias) {
    return DictionaryAlphabets(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterdictionary =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (dictionary, letter)',
    'FOREIGN KEY (dictionary, firstEntryIndex) REFERENCES DictionaryEntries(dictionary, idx)',
    'UNIQUE (dictionary, firstEntryIndex)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class DictionaryAlphabet extends i0.DataClass
    implements i0.Insertable<i1.DictionaryAlphabet> {
  final String dictionary;
  final String letter;
  final int firstEntryIndex;
  const DictionaryAlphabet({
    required this.dictionary,
    required this.letter,
    required this.firstEntryIndex,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['dictionary'] = i0.Variable<i2.Uint8List>(
        i1.DictionaryAlphabets.$converterdictionary.toSql(dictionary),
      );
    }
    map['letter'] = i0.Variable<String>(letter);
    map['firstEntryIndex'] = i0.Variable<int>(firstEntryIndex);
    return map;
  }

  i1.DictionaryAlphabetsCompanion toCompanion(bool nullToAbsent) {
    return i1.DictionaryAlphabetsCompanion(
      dictionary: i0.Value(dictionary),
      letter: i0.Value(letter),
      firstEntryIndex: i0.Value(firstEntryIndex),
    );
  }

  factory DictionaryAlphabet.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return DictionaryAlphabet(
      dictionary: serializer.fromJson<String>(json['dictionary']),
      letter: serializer.fromJson<String>(json['letter']),
      firstEntryIndex: serializer.fromJson<int>(json['firstEntryIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionary': serializer.toJson<String>(dictionary),
      'letter': serializer.toJson<String>(letter),
      'firstEntryIndex': serializer.toJson<int>(firstEntryIndex),
    };
  }

  i1.DictionaryAlphabet copyWith({
    String? dictionary,
    String? letter,
    int? firstEntryIndex,
  }) => i1.DictionaryAlphabet(
    dictionary: dictionary ?? this.dictionary,
    letter: letter ?? this.letter,
    firstEntryIndex: firstEntryIndex ?? this.firstEntryIndex,
  );
  DictionaryAlphabet copyWithCompanion(i1.DictionaryAlphabetsCompanion data) {
    return DictionaryAlphabet(
      dictionary: data.dictionary.present
          ? data.dictionary.value
          : this.dictionary,
      letter: data.letter.present ? data.letter.value : this.letter,
      firstEntryIndex: data.firstEntryIndex.present
          ? data.firstEntryIndex.value
          : this.firstEntryIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DictionaryAlphabet(')
          ..write('dictionary: $dictionary, ')
          ..write('letter: $letter, ')
          ..write('firstEntryIndex: $firstEntryIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dictionary, letter, firstEntryIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.DictionaryAlphabet &&
          other.dictionary == this.dictionary &&
          other.letter == this.letter &&
          other.firstEntryIndex == this.firstEntryIndex);
}

class DictionaryAlphabetsCompanion
    extends i0.UpdateCompanion<i1.DictionaryAlphabet> {
  final i0.Value<String> dictionary;
  final i0.Value<String> letter;
  final i0.Value<int> firstEntryIndex;
  const DictionaryAlphabetsCompanion({
    this.dictionary = const i0.Value.absent(),
    this.letter = const i0.Value.absent(),
    this.firstEntryIndex = const i0.Value.absent(),
  });
  DictionaryAlphabetsCompanion.insert({
    required String dictionary,
    required String letter,
    required int firstEntryIndex,
  }) : dictionary = i0.Value(dictionary),
       letter = i0.Value(letter),
       firstEntryIndex = i0.Value(firstEntryIndex);
  static i0.Insertable<i1.DictionaryAlphabet> custom({
    i0.Expression<i2.Uint8List>? dictionary,
    i0.Expression<String>? letter,
    i0.Expression<int>? firstEntryIndex,
  }) {
    return i0.RawValuesInsertable({
      if (dictionary != null) 'dictionary': dictionary,
      if (letter != null) 'letter': letter,
      if (firstEntryIndex != null) 'firstEntryIndex': firstEntryIndex,
    });
  }

  i1.DictionaryAlphabetsCompanion copyWith({
    i0.Value<String>? dictionary,
    i0.Value<String>? letter,
    i0.Value<int>? firstEntryIndex,
  }) {
    return i1.DictionaryAlphabetsCompanion(
      dictionary: dictionary ?? this.dictionary,
      letter: letter ?? this.letter,
      firstEntryIndex: firstEntryIndex ?? this.firstEntryIndex,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (dictionary.present) {
      map['dictionary'] = i0.Variable<i2.Uint8List>(
        i1.DictionaryAlphabets.$converterdictionary.toSql(dictionary.value),
      );
    }
    if (letter.present) {
      map['letter'] = i0.Variable<String>(letter.value);
    }
    if (firstEntryIndex.present) {
      map['firstEntryIndex'] = i0.Variable<int>(firstEntryIndex.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DictionaryAlphabetsCompanion(')
          ..write('dictionary: $dictionary, ')
          ..write('letter: $letter, ')
          ..write('firstEntryIndex: $firstEntryIndex')
          ..write(')'))
        .toString();
  }
}

class DictEntrySenses extends i0.Table
    with i0.TableInfo<DictEntrySenses, i1.DictEntrySense> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  DictEntrySenses(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  dictionary = i0.GeneratedColumn<i2.Uint8List>(
    'dictionary',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  ).withConverter<String>(i1.DictEntrySenses.$converterdictionary);
  static const i0.VerificationMeta _entryKeyMeta = const i0.VerificationMeta(
    'entryKey',
  );
  late final i0.GeneratedColumn<String> entryKey = i0.GeneratedColumn<String>(
    'entryKey',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _lvlMeta = const i0.VerificationMeta('lvl');
  late final i0.GeneratedColumn<String> lvl = i0.GeneratedColumn<String>(
    'lvl',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (lvl REGEXP \'^\\d{3}(\\.\\d{3})*\$\')',
  );
  static const i0.VerificationMeta _prettyLevelMeta = const i0.VerificationMeta(
    'prettyLevel',
  );
  late final i0.GeneratedColumn<String> prettyLevel =
      i0.GeneratedColumn<String>(
        'prettyLevel',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _contentMeta = const i0.VerificationMeta(
    'content',
  );
  late final i0.GeneratedColumn<String> content = i0.GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    dictionary,
    entryKey,
    lvl,
    prettyLevel,
    content,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'DictEntrySenses';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.DictEntrySense> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entryKey')) {
      context.handle(
        _entryKeyMeta,
        entryKey.isAcceptableOrUnknown(data['entryKey']!, _entryKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_entryKeyMeta);
    }
    if (data.containsKey('lvl')) {
      context.handle(
        _lvlMeta,
        lvl.isAcceptableOrUnknown(data['lvl']!, _lvlMeta),
      );
    } else if (isInserting) {
      context.missing(_lvlMeta);
    }
    if (data.containsKey('prettyLevel')) {
      context.handle(
        _prettyLevelMeta,
        prettyLevel.isAcceptableOrUnknown(
          data['prettyLevel']!,
          _prettyLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_prettyLevelMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {dictionary, entryKey, lvl};
  @override
  i1.DictEntrySense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.DictEntrySense(
      dictionary: i1.DictEntrySenses.$converterdictionary.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}dictionary'],
        )!,
      ),
      entryKey: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}entryKey'],
      )!,
      lvl: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lvl'],
      )!,
      prettyLevel: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}prettyLevel'],
      )!,
      content: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
    );
  }

  @override
  DictEntrySenses createAlias(String alias) {
    return DictEntrySenses(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterdictionary =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (dictionary, entryKey, lvl)',
    'FOREIGN KEY (entryKey, dictionary) REFERENCES DictionaryEntries("key", dictionary)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class DictEntrySense extends i0.DataClass
    implements i0.Insertable<i1.DictEntrySense> {
  final String dictionary;
  final String entryKey;
  final String lvl;
  final String prettyLevel;
  final String content;
  const DictEntrySense({
    required this.dictionary,
    required this.entryKey,
    required this.lvl,
    required this.prettyLevel,
    required this.content,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['dictionary'] = i0.Variable<i2.Uint8List>(
        i1.DictEntrySenses.$converterdictionary.toSql(dictionary),
      );
    }
    map['entryKey'] = i0.Variable<String>(entryKey);
    map['lvl'] = i0.Variable<String>(lvl);
    map['prettyLevel'] = i0.Variable<String>(prettyLevel);
    map['content'] = i0.Variable<String>(content);
    return map;
  }

  i1.DictEntrySensesCompanion toCompanion(bool nullToAbsent) {
    return i1.DictEntrySensesCompanion(
      dictionary: i0.Value(dictionary),
      entryKey: i0.Value(entryKey),
      lvl: i0.Value(lvl),
      prettyLevel: i0.Value(prettyLevel),
      content: i0.Value(content),
    );
  }

  factory DictEntrySense.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return DictEntrySense(
      dictionary: serializer.fromJson<String>(json['dictionary']),
      entryKey: serializer.fromJson<String>(json['entryKey']),
      lvl: serializer.fromJson<String>(json['lvl']),
      prettyLevel: serializer.fromJson<String>(json['prettyLevel']),
      content: serializer.fromJson<String>(json['content']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionary': serializer.toJson<String>(dictionary),
      'entryKey': serializer.toJson<String>(entryKey),
      'lvl': serializer.toJson<String>(lvl),
      'prettyLevel': serializer.toJson<String>(prettyLevel),
      'content': serializer.toJson<String>(content),
    };
  }

  i1.DictEntrySense copyWith({
    String? dictionary,
    String? entryKey,
    String? lvl,
    String? prettyLevel,
    String? content,
  }) => i1.DictEntrySense(
    dictionary: dictionary ?? this.dictionary,
    entryKey: entryKey ?? this.entryKey,
    lvl: lvl ?? this.lvl,
    prettyLevel: prettyLevel ?? this.prettyLevel,
    content: content ?? this.content,
  );
  DictEntrySense copyWithCompanion(i1.DictEntrySensesCompanion data) {
    return DictEntrySense(
      dictionary: data.dictionary.present
          ? data.dictionary.value
          : this.dictionary,
      entryKey: data.entryKey.present ? data.entryKey.value : this.entryKey,
      lvl: data.lvl.present ? data.lvl.value : this.lvl,
      prettyLevel: data.prettyLevel.present
          ? data.prettyLevel.value
          : this.prettyLevel,
      content: data.content.present ? data.content.value : this.content,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DictEntrySense(')
          ..write('dictionary: $dictionary, ')
          ..write('entryKey: $entryKey, ')
          ..write('lvl: $lvl, ')
          ..write('prettyLevel: $prettyLevel, ')
          ..write('content: $content')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dictionary, entryKey, lvl, prettyLevel, content);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.DictEntrySense &&
          other.dictionary == this.dictionary &&
          other.entryKey == this.entryKey &&
          other.lvl == this.lvl &&
          other.prettyLevel == this.prettyLevel &&
          other.content == this.content);
}

class DictEntrySensesCompanion extends i0.UpdateCompanion<i1.DictEntrySense> {
  final i0.Value<String> dictionary;
  final i0.Value<String> entryKey;
  final i0.Value<String> lvl;
  final i0.Value<String> prettyLevel;
  final i0.Value<String> content;
  const DictEntrySensesCompanion({
    this.dictionary = const i0.Value.absent(),
    this.entryKey = const i0.Value.absent(),
    this.lvl = const i0.Value.absent(),
    this.prettyLevel = const i0.Value.absent(),
    this.content = const i0.Value.absent(),
  });
  DictEntrySensesCompanion.insert({
    required String dictionary,
    required String entryKey,
    required String lvl,
    required String prettyLevel,
    required String content,
  }) : dictionary = i0.Value(dictionary),
       entryKey = i0.Value(entryKey),
       lvl = i0.Value(lvl),
       prettyLevel = i0.Value(prettyLevel),
       content = i0.Value(content);
  static i0.Insertable<i1.DictEntrySense> custom({
    i0.Expression<i2.Uint8List>? dictionary,
    i0.Expression<String>? entryKey,
    i0.Expression<String>? lvl,
    i0.Expression<String>? prettyLevel,
    i0.Expression<String>? content,
  }) {
    return i0.RawValuesInsertable({
      if (dictionary != null) 'dictionary': dictionary,
      if (entryKey != null) 'entryKey': entryKey,
      if (lvl != null) 'lvl': lvl,
      if (prettyLevel != null) 'prettyLevel': prettyLevel,
      if (content != null) 'content': content,
    });
  }

  i1.DictEntrySensesCompanion copyWith({
    i0.Value<String>? dictionary,
    i0.Value<String>? entryKey,
    i0.Value<String>? lvl,
    i0.Value<String>? prettyLevel,
    i0.Value<String>? content,
  }) {
    return i1.DictEntrySensesCompanion(
      dictionary: dictionary ?? this.dictionary,
      entryKey: entryKey ?? this.entryKey,
      lvl: lvl ?? this.lvl,
      prettyLevel: prettyLevel ?? this.prettyLevel,
      content: content ?? this.content,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (dictionary.present) {
      map['dictionary'] = i0.Variable<i2.Uint8List>(
        i1.DictEntrySenses.$converterdictionary.toSql(dictionary.value),
      );
    }
    if (entryKey.present) {
      map['entryKey'] = i0.Variable<String>(entryKey.value);
    }
    if (lvl.present) {
      map['lvl'] = i0.Variable<String>(lvl.value);
    }
    if (prettyLevel.present) {
      map['prettyLevel'] = i0.Variable<String>(prettyLevel.value);
    }
    if (content.present) {
      map['content'] = i0.Variable<String>(content.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DictEntrySensesCompanion(')
          ..write('dictionary: $dictionary, ')
          ..write('entryKey: $entryKey, ')
          ..write('lvl: $lvl, ')
          ..write('prettyLevel: $prettyLevel, ')
          ..write('content: $content')
          ..write(')'))
        .toString();
  }
}

class DictEntrySenseQuotes extends i0.Table
    with i0.TableInfo<DictEntrySenseQuotes, i1.DictEntrySenseQuote> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  DictEntrySenseQuotes(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  dictionary = i0.GeneratedColumn<i2.Uint8List>(
    'dictionary',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  ).withConverter<String>(i1.DictEntrySenseQuotes.$converterdictionary);
  static const i0.VerificationMeta _entryKeyMeta = const i0.VerificationMeta(
    'entryKey',
  );
  late final i0.GeneratedColumn<String> entryKey = i0.GeneratedColumn<String>(
    'entryKey',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _lvlMeta = const i0.VerificationMeta('lvl');
  late final i0.GeneratedColumn<String> lvl = i0.GeneratedColumn<String>(
    'lvl',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _seqMeta = const i0.VerificationMeta('seq');
  late final i0.GeneratedColumn<int> seq = i0.GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (seq >= 0)',
  );
  static const i0.VerificationMeta _contentMeta = const i0.VerificationMeta(
    'content',
  );
  late final i0.GeneratedColumn<String> content = i0.GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _translationMeta = const i0.VerificationMeta(
    'translation',
  );
  late final i0.GeneratedColumn<String> translation =
      i0.GeneratedColumn<String>(
        'translation',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [
    dictionary,
    entryKey,
    lvl,
    seq,
    content,
    translation,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'DictEntrySenseQuotes';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.DictEntrySenseQuote> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entryKey')) {
      context.handle(
        _entryKeyMeta,
        entryKey.isAcceptableOrUnknown(data['entryKey']!, _entryKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_entryKeyMeta);
    }
    if (data.containsKey('lvl')) {
      context.handle(
        _lvlMeta,
        lvl.isAcceptableOrUnknown(data['lvl']!, _lvlMeta),
      );
    } else if (isInserting) {
      context.missing(_lvlMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('translation')) {
      context.handle(
        _translationMeta,
        translation.isAcceptableOrUnknown(
          data['translation']!,
          _translationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {dictionary, entryKey, lvl, seq};
  @override
  i1.DictEntrySenseQuote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.DictEntrySenseQuote(
      dictionary: i1.DictEntrySenseQuotes.$converterdictionary.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}dictionary'],
        )!,
      ),
      entryKey: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}entryKey'],
      )!,
      lvl: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lvl'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      content: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      translation: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}translation'],
      ),
    );
  }

  @override
  DictEntrySenseQuotes createAlias(String alias) {
    return DictEntrySenseQuotes(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterdictionary =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (dictionary, entryKey, lvl, seq)',
    'FOREIGN KEY (dictionary, entryKey, lvl) REFERENCES DictEntrySenses(dictionary, entryKey, lvl)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class DictEntrySenseQuote extends i0.DataClass
    implements i0.Insertable<i1.DictEntrySenseQuote> {
  final String dictionary;
  final String entryKey;
  final String lvl;
  final int seq;
  final String content;
  final String? translation;
  const DictEntrySenseQuote({
    required this.dictionary,
    required this.entryKey,
    required this.lvl,
    required this.seq,
    required this.content,
    this.translation,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['dictionary'] = i0.Variable<i2.Uint8List>(
        i1.DictEntrySenseQuotes.$converterdictionary.toSql(dictionary),
      );
    }
    map['entryKey'] = i0.Variable<String>(entryKey);
    map['lvl'] = i0.Variable<String>(lvl);
    map['seq'] = i0.Variable<int>(seq);
    map['content'] = i0.Variable<String>(content);
    if (!nullToAbsent || translation != null) {
      map['translation'] = i0.Variable<String>(translation);
    }
    return map;
  }

  i1.DictEntrySenseQuotesCompanion toCompanion(bool nullToAbsent) {
    return i1.DictEntrySenseQuotesCompanion(
      dictionary: i0.Value(dictionary),
      entryKey: i0.Value(entryKey),
      lvl: i0.Value(lvl),
      seq: i0.Value(seq),
      content: i0.Value(content),
      translation: translation == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(translation),
    );
  }

  factory DictEntrySenseQuote.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return DictEntrySenseQuote(
      dictionary: serializer.fromJson<String>(json['dictionary']),
      entryKey: serializer.fromJson<String>(json['entryKey']),
      lvl: serializer.fromJson<String>(json['lvl']),
      seq: serializer.fromJson<int>(json['seq']),
      content: serializer.fromJson<String>(json['content']),
      translation: serializer.fromJson<String?>(json['translation']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionary': serializer.toJson<String>(dictionary),
      'entryKey': serializer.toJson<String>(entryKey),
      'lvl': serializer.toJson<String>(lvl),
      'seq': serializer.toJson<int>(seq),
      'content': serializer.toJson<String>(content),
      'translation': serializer.toJson<String?>(translation),
    };
  }

  i1.DictEntrySenseQuote copyWith({
    String? dictionary,
    String? entryKey,
    String? lvl,
    int? seq,
    String? content,
    i0.Value<String?> translation = const i0.Value.absent(),
  }) => i1.DictEntrySenseQuote(
    dictionary: dictionary ?? this.dictionary,
    entryKey: entryKey ?? this.entryKey,
    lvl: lvl ?? this.lvl,
    seq: seq ?? this.seq,
    content: content ?? this.content,
    translation: translation.present ? translation.value : this.translation,
  );
  DictEntrySenseQuote copyWithCompanion(i1.DictEntrySenseQuotesCompanion data) {
    return DictEntrySenseQuote(
      dictionary: data.dictionary.present
          ? data.dictionary.value
          : this.dictionary,
      entryKey: data.entryKey.present ? data.entryKey.value : this.entryKey,
      lvl: data.lvl.present ? data.lvl.value : this.lvl,
      seq: data.seq.present ? data.seq.value : this.seq,
      content: data.content.present ? data.content.value : this.content,
      translation: data.translation.present
          ? data.translation.value
          : this.translation,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DictEntrySenseQuote(')
          ..write('dictionary: $dictionary, ')
          ..write('entryKey: $entryKey, ')
          ..write('lvl: $lvl, ')
          ..write('seq: $seq, ')
          ..write('content: $content, ')
          ..write('translation: $translation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dictionary, entryKey, lvl, seq, content, translation);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.DictEntrySenseQuote &&
          other.dictionary == this.dictionary &&
          other.entryKey == this.entryKey &&
          other.lvl == this.lvl &&
          other.seq == this.seq &&
          other.content == this.content &&
          other.translation == this.translation);
}

class DictEntrySenseQuotesCompanion
    extends i0.UpdateCompanion<i1.DictEntrySenseQuote> {
  final i0.Value<String> dictionary;
  final i0.Value<String> entryKey;
  final i0.Value<String> lvl;
  final i0.Value<int> seq;
  final i0.Value<String> content;
  final i0.Value<String?> translation;
  const DictEntrySenseQuotesCompanion({
    this.dictionary = const i0.Value.absent(),
    this.entryKey = const i0.Value.absent(),
    this.lvl = const i0.Value.absent(),
    this.seq = const i0.Value.absent(),
    this.content = const i0.Value.absent(),
    this.translation = const i0.Value.absent(),
  });
  DictEntrySenseQuotesCompanion.insert({
    required String dictionary,
    required String entryKey,
    required String lvl,
    required int seq,
    required String content,
    this.translation = const i0.Value.absent(),
  }) : dictionary = i0.Value(dictionary),
       entryKey = i0.Value(entryKey),
       lvl = i0.Value(lvl),
       seq = i0.Value(seq),
       content = i0.Value(content);
  static i0.Insertable<i1.DictEntrySenseQuote> custom({
    i0.Expression<i2.Uint8List>? dictionary,
    i0.Expression<String>? entryKey,
    i0.Expression<String>? lvl,
    i0.Expression<int>? seq,
    i0.Expression<String>? content,
    i0.Expression<String>? translation,
  }) {
    return i0.RawValuesInsertable({
      if (dictionary != null) 'dictionary': dictionary,
      if (entryKey != null) 'entryKey': entryKey,
      if (lvl != null) 'lvl': lvl,
      if (seq != null) 'seq': seq,
      if (content != null) 'content': content,
      if (translation != null) 'translation': translation,
    });
  }

  i1.DictEntrySenseQuotesCompanion copyWith({
    i0.Value<String>? dictionary,
    i0.Value<String>? entryKey,
    i0.Value<String>? lvl,
    i0.Value<int>? seq,
    i0.Value<String>? content,
    i0.Value<String?>? translation,
  }) {
    return i1.DictEntrySenseQuotesCompanion(
      dictionary: dictionary ?? this.dictionary,
      entryKey: entryKey ?? this.entryKey,
      lvl: lvl ?? this.lvl,
      seq: seq ?? this.seq,
      content: content ?? this.content,
      translation: translation ?? this.translation,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (dictionary.present) {
      map['dictionary'] = i0.Variable<i2.Uint8List>(
        i1.DictEntrySenseQuotes.$converterdictionary.toSql(dictionary.value),
      );
    }
    if (entryKey.present) {
      map['entryKey'] = i0.Variable<String>(entryKey.value);
    }
    if (lvl.present) {
      map['lvl'] = i0.Variable<String>(lvl.value);
    }
    if (seq.present) {
      map['seq'] = i0.Variable<int>(seq.value);
    }
    if (content.present) {
      map['content'] = i0.Variable<String>(content.value);
    }
    if (translation.present) {
      map['translation'] = i0.Variable<String>(translation.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DictEntrySenseQuotesCompanion(')
          ..write('dictionary: $dictionary, ')
          ..write('entryKey: $entryKey, ')
          ..write('lvl: $lvl, ')
          ..write('seq: $seq, ')
          ..write('content: $content, ')
          ..write('translation: $translation')
          ..write(')'))
        .toString();
  }
}

class LnsRefResolutions extends i0.Table
    with i0.TableInfo<LnsRefResolutions, i1.LnsRefResolution> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  LnsRefResolutions(this.attachedDatabase, [this._alias]);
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
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [dictionaryRef, lnsEntryKey];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'LnsRefResolutions';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.LnsRefResolution> instance, {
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
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {dictionaryRef};
  @override
  i1.LnsRefResolution map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LnsRefResolution(
      dictionaryRef: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}dictionaryRef'],
      )!,
      lnsEntryKey: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lnsEntryKey'],
      ),
    );
  }

  @override
  LnsRefResolutions createAlias(String alias) {
    return LnsRefResolutions(attachedDatabase, alias);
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

class LnsRefResolution extends i0.DataClass
    implements i0.Insertable<i1.LnsRefResolution> {
  final String dictionaryRef;
  final String? lnsEntryKey;
  const LnsRefResolution({required this.dictionaryRef, this.lnsEntryKey});
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['dictionaryRef'] = i0.Variable<String>(dictionaryRef);
    if (!nullToAbsent || lnsEntryKey != null) {
      map['lnsEntryKey'] = i0.Variable<String>(lnsEntryKey);
    }
    return map;
  }

  i1.LnsRefResolutionsCompanion toCompanion(bool nullToAbsent) {
    return i1.LnsRefResolutionsCompanion(
      dictionaryRef: i0.Value(dictionaryRef),
      lnsEntryKey: lnsEntryKey == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(lnsEntryKey),
    );
  }

  factory LnsRefResolution.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LnsRefResolution(
      dictionaryRef: serializer.fromJson<String>(json['dictionaryRef']),
      lnsEntryKey: serializer.fromJson<String?>(json['lnsEntryKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionaryRef': serializer.toJson<String>(dictionaryRef),
      'lnsEntryKey': serializer.toJson<String?>(lnsEntryKey),
    };
  }

  i1.LnsRefResolution copyWith({
    String? dictionaryRef,
    i0.Value<String?> lnsEntryKey = const i0.Value.absent(),
  }) => i1.LnsRefResolution(
    dictionaryRef: dictionaryRef ?? this.dictionaryRef,
    lnsEntryKey: lnsEntryKey.present ? lnsEntryKey.value : this.lnsEntryKey,
  );
  LnsRefResolution copyWithCompanion(i1.LnsRefResolutionsCompanion data) {
    return LnsRefResolution(
      dictionaryRef: data.dictionaryRef.present
          ? data.dictionaryRef.value
          : this.dictionaryRef,
      lnsEntryKey: data.lnsEntryKey.present
          ? data.lnsEntryKey.value
          : this.lnsEntryKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LnsRefResolution(')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('lnsEntryKey: $lnsEntryKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dictionaryRef, lnsEntryKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LnsRefResolution &&
          other.dictionaryRef == this.dictionaryRef &&
          other.lnsEntryKey == this.lnsEntryKey);
}

class LnsRefResolutionsCompanion
    extends i0.UpdateCompanion<i1.LnsRefResolution> {
  final i0.Value<String> dictionaryRef;
  final i0.Value<String?> lnsEntryKey;
  const LnsRefResolutionsCompanion({
    this.dictionaryRef = const i0.Value.absent(),
    this.lnsEntryKey = const i0.Value.absent(),
  });
  LnsRefResolutionsCompanion.insert({
    required String dictionaryRef,
    this.lnsEntryKey = const i0.Value.absent(),
  }) : dictionaryRef = i0.Value(dictionaryRef);
  static i0.Insertable<i1.LnsRefResolution> custom({
    i0.Expression<String>? dictionaryRef,
    i0.Expression<String>? lnsEntryKey,
  }) {
    return i0.RawValuesInsertable({
      if (dictionaryRef != null) 'dictionaryRef': dictionaryRef,
      if (lnsEntryKey != null) 'lnsEntryKey': lnsEntryKey,
    });
  }

  i1.LnsRefResolutionsCompanion copyWith({
    i0.Value<String>? dictionaryRef,
    i0.Value<String?>? lnsEntryKey,
  }) {
    return i1.LnsRefResolutionsCompanion(
      dictionaryRef: dictionaryRef ?? this.dictionaryRef,
      lnsEntryKey: lnsEntryKey ?? this.lnsEntryKey,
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LnsRefResolutionsCompanion(')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('lnsEntryKey: $lnsEntryKey')
          ..write(')'))
        .toString();
  }
}

class DictionaryDictionary extends i0.DataClass {
  final String id;
  final String name;
  final String language;
  final String publisher;
  final String publicationDate;
  final int numberOfEntries;
  const DictionaryDictionary({
    required this.id,
    required this.name,
    required this.language,
    required this.publisher,
    required this.publicationDate,
    required this.numberOfEntries,
  });
  factory DictionaryDictionary.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return DictionaryDictionary(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      language: serializer.fromJson<String>(json['language']),
      publisher: serializer.fromJson<String>(json['publisher']),
      publicationDate: serializer.fromJson<String>(json['publicationDate']),
      numberOfEntries: serializer.fromJson<int>(json['numberOfEntries']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'language': serializer.toJson<String>(language),
      'publisher': serializer.toJson<String>(publisher),
      'publicationDate': serializer.toJson<String>(publicationDate),
      'numberOfEntries': serializer.toJson<int>(numberOfEntries),
    };
  }

  i1.DictionaryDictionary copyWith({
    String? id,
    String? name,
    String? language,
    String? publisher,
    String? publicationDate,
    int? numberOfEntries,
  }) => i1.DictionaryDictionary(
    id: id ?? this.id,
    name: name ?? this.name,
    language: language ?? this.language,
    publisher: publisher ?? this.publisher,
    publicationDate: publicationDate ?? this.publicationDate,
    numberOfEntries: numberOfEntries ?? this.numberOfEntries,
  );
  @override
  String toString() {
    return (StringBuffer('DictionaryDictionary(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('language: $language, ')
          ..write('publisher: $publisher, ')
          ..write('publicationDate: $publicationDate, ')
          ..write('numberOfEntries: $numberOfEntries')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    language,
    publisher,
    publicationDate,
    numberOfEntries,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.DictionaryDictionary &&
          other.id == this.id &&
          other.name == this.name &&
          other.language == this.language &&
          other.publisher == this.publisher &&
          other.publicationDate == this.publicationDate &&
          other.numberOfEntries == this.numberOfEntries);
}

class DictionaryDictionaries
    extends i0.ViewInfo<i1.DictionaryDictionaries, i1.DictionaryDictionary>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  DictionaryDictionaries(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    id,
    name,
    language,
    publisher,
    publicationDate,
    numberOfEntries,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'dictionary.Dictionaries';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "dictionary.Dictionaries" AS SELECT Dictionaries.*, COALESCE(DictionaryCounts.numberOfEntries, 0) AS numberOfEntries FROM Dictionaries LEFT OUTER JOIN (SELECT dictionary, COUNT(*) AS numberOfEntries FROM DictionaryEntries GROUP BY dictionary) AS DictionaryCounts ON Dictionaries.id = DictionaryCounts.dictionary',
  };
  @override
  DictionaryDictionaries get asDslTable => this;
  @override
  i1.DictionaryDictionary map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.DictionaryDictionary(
      id: i1.Dictionaries.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      language: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      publisher: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}publisher'],
      )!,
      publicationDate: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}publicationDate'],
      )!,
      numberOfEntries: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}numberOfEntries'],
      )!,
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.Dictionaries.$converterid);
  late final i0.GeneratedColumn<String> name = i0.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> language = i0.GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> publisher = i0.GeneratedColumn<String>(
    'publisher',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> publicationDate =
      i0.GeneratedColumn<String>(
        'publicationDate',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<int> numberOfEntries = i0.GeneratedColumn<int>(
    'numberOfEntries',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  @override
  DictionaryDictionaries createAlias(String alias) {
    return DictionaryDictionaries(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {'Dictionaries', 'DictionaryEntries'};
}

class DictionaryLewisAndShortDictionaryData extends i0.DataClass {
  final String id;
  final String name;
  final String language;
  final String publisher;
  final DateTime publicationDate;
  final int numberOfEntries;
  const DictionaryLewisAndShortDictionaryData({
    required this.id,
    required this.name,
    required this.language,
    required this.publisher,
    required this.publicationDate,
    required this.numberOfEntries,
  });
  factory DictionaryLewisAndShortDictionaryData.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return DictionaryLewisAndShortDictionaryData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      language: serializer.fromJson<String>(json['language']),
      publisher: serializer.fromJson<String>(json['publisher']),
      publicationDate: serializer.fromJson<DateTime>(json['publicationDate']),
      numberOfEntries: serializer.fromJson<int>(json['numberOfEntries']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'language': serializer.toJson<String>(language),
      'publisher': serializer.toJson<String>(publisher),
      'publicationDate': serializer.toJson<DateTime>(publicationDate),
      'numberOfEntries': serializer.toJson<int>(numberOfEntries),
    };
  }

  i1.DictionaryLewisAndShortDictionaryData copyWith({
    String? id,
    String? name,
    String? language,
    String? publisher,
    DateTime? publicationDate,
    int? numberOfEntries,
  }) => i1.DictionaryLewisAndShortDictionaryData(
    id: id ?? this.id,
    name: name ?? this.name,
    language: language ?? this.language,
    publisher: publisher ?? this.publisher,
    publicationDate: publicationDate ?? this.publicationDate,
    numberOfEntries: numberOfEntries ?? this.numberOfEntries,
  );
  @override
  String toString() {
    return (StringBuffer('DictionaryLewisAndShortDictionaryData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('language: $language, ')
          ..write('publisher: $publisher, ')
          ..write('publicationDate: $publicationDate, ')
          ..write('numberOfEntries: $numberOfEntries')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    language,
    publisher,
    publicationDate,
    numberOfEntries,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.DictionaryLewisAndShortDictionaryData &&
          other.id == this.id &&
          other.name == this.name &&
          other.language == this.language &&
          other.publisher == this.publisher &&
          other.publicationDate == this.publicationDate &&
          other.numberOfEntries == this.numberOfEntries);
}

class DictionaryLewisAndShortDictionary
    extends
        i0.ViewInfo<
          i1.DictionaryLewisAndShortDictionary,
          i1.DictionaryLewisAndShortDictionaryData
        >
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  DictionaryLewisAndShortDictionary(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    id,
    name,
    language,
    publisher,
    publicationDate,
    numberOfEntries,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'dictionary.LewisAndShortDictionary';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "dictionary.LewisAndShortDictionary" AS SELECT id, name, language, publisher, CAST(publicationDate AS TEXT) AS publicationDate, numberOfEntries FROM "dictionary.Dictionaries" WHERE name = \'Lewis & Short\' LIMIT 1',
  };
  @override
  DictionaryLewisAndShortDictionary get asDslTable => this;
  @override
  i1.DictionaryLewisAndShortDictionaryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.DictionaryLewisAndShortDictionaryData(
      id: i1.Dictionaries.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      language: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      publisher: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}publisher'],
      )!,
      publicationDate: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.dateTime,
        data['${effectivePrefix}publicationDate'],
      )!,
      numberOfEntries: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}numberOfEntries'],
      )!,
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.Dictionaries.$converterid);
  late final i0.GeneratedColumn<String> name = i0.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> language = i0.GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> publisher = i0.GeneratedColumn<String>(
    'publisher',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<DateTime> publicationDate =
      i0.GeneratedColumn<DateTime>(
        'publicationDate',
        aliasedName,
        false,
        type: i0.DriftSqlType.dateTime,
      );
  late final i0.GeneratedColumn<int> numberOfEntries = i0.GeneratedColumn<int>(
    'numberOfEntries',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  @override
  DictionaryLewisAndShortDictionary createAlias(String alias) {
    return DictionaryLewisAndShortDictionary(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {'Dictionaries', 'DictionaryEntries'};
}

class DictionaryDictionaryEntry extends i0.DataClass {
  final String dictionary;
  final String key;
  final String? partOfSpeech;
  final String? inflection;
  final int idx;
  final int numberOfSenses;
  const DictionaryDictionaryEntry({
    required this.dictionary,
    required this.key,
    this.partOfSpeech,
    this.inflection,
    required this.idx,
    required this.numberOfSenses,
  });
  factory DictionaryDictionaryEntry.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return DictionaryDictionaryEntry(
      dictionary: serializer.fromJson<String>(json['dictionary']),
      key: serializer.fromJson<String>(json['key']),
      partOfSpeech: serializer.fromJson<String?>(json['partOfSpeech']),
      inflection: serializer.fromJson<String?>(json['inflection']),
      idx: serializer.fromJson<int>(json['idx']),
      numberOfSenses: serializer.fromJson<int>(json['numberOfSenses']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionary': serializer.toJson<String>(dictionary),
      'key': serializer.toJson<String>(key),
      'partOfSpeech': serializer.toJson<String?>(partOfSpeech),
      'inflection': serializer.toJson<String?>(inflection),
      'idx': serializer.toJson<int>(idx),
      'numberOfSenses': serializer.toJson<int>(numberOfSenses),
    };
  }

  i1.DictionaryDictionaryEntry copyWith({
    String? dictionary,
    String? key,
    i0.Value<String?> partOfSpeech = const i0.Value.absent(),
    i0.Value<String?> inflection = const i0.Value.absent(),
    int? idx,
    int? numberOfSenses,
  }) => i1.DictionaryDictionaryEntry(
    dictionary: dictionary ?? this.dictionary,
    key: key ?? this.key,
    partOfSpeech: partOfSpeech.present ? partOfSpeech.value : this.partOfSpeech,
    inflection: inflection.present ? inflection.value : this.inflection,
    idx: idx ?? this.idx,
    numberOfSenses: numberOfSenses ?? this.numberOfSenses,
  );
  @override
  String toString() {
    return (StringBuffer('DictionaryDictionaryEntry(')
          ..write('dictionary: $dictionary, ')
          ..write('key: $key, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('inflection: $inflection, ')
          ..write('idx: $idx, ')
          ..write('numberOfSenses: $numberOfSenses')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    dictionary,
    key,
    partOfSpeech,
    inflection,
    idx,
    numberOfSenses,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.DictionaryDictionaryEntry &&
          other.dictionary == this.dictionary &&
          other.key == this.key &&
          other.partOfSpeech == this.partOfSpeech &&
          other.inflection == this.inflection &&
          other.idx == this.idx &&
          other.numberOfSenses == this.numberOfSenses);
}

class DictionaryDictionaryEntries
    extends
        i0.ViewInfo<
          i1.DictionaryDictionaryEntries,
          i1.DictionaryDictionaryEntry
        >
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  DictionaryDictionaryEntries(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    dictionary,
    key,
    partOfSpeech,
    inflection,
    idx,
    numberOfSenses,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'dictionary.DictionaryEntries';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "dictionary.DictionaryEntries" AS SELECT DictionaryEntries.*, COALESCE((SELECT COUNT(*) FROM DictEntrySenses WHERE DictEntrySenses.dictionary = DictionaryEntries.dictionary AND DictEntrySenses.entryKey = DictionaryEntries."key" AND DictEntrySenses.lvl BETWEEN \'000\' AND \'999\'), 0) AS numberOfSenses FROM DictionaryEntries ORDER BY DictionaryEntries.dictionary, DictionaryEntries.idx',
  };
  @override
  DictionaryDictionaryEntries get asDslTable => this;
  @override
  i1.DictionaryDictionaryEntry map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.DictionaryDictionaryEntry(
      dictionary: i1.DictionaryEntries.$converterdictionary.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}dictionary'],
        )!,
      ),
      key: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      partOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}partOfSpeech'],
      ),
      inflection: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}inflection'],
      ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      numberOfSenses: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}numberOfSenses'],
      )!,
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  dictionary = i0.GeneratedColumn<i2.Uint8List>(
    'dictionary',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
  ).withConverter<String>(i1.DictionaryEntries.$converterdictionary);
  late final i0.GeneratedColumn<String> key = i0.GeneratedColumn<String>(
    'key',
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
  late final i0.GeneratedColumn<String> inflection = i0.GeneratedColumn<String>(
    'inflection',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<int> numberOfSenses = i0.GeneratedColumn<int>(
    'numberOfSenses',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  @override
  DictionaryDictionaryEntries createAlias(String alias) {
    return DictionaryDictionaryEntries(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'DictionaryEntries',
    'DictEntrySenses',
    'Dictionaries',
  };
}

class SearchableDictionaryEntries extends i0.Table
    with
        i0.TableInfo<SearchableDictionaryEntries, i1.SearchableDictionaryEntry>,
        i0.VirtualTableInfo<
          SearchableDictionaryEntries,
          i1.SearchableDictionaryEntry
        > {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  SearchableDictionaryEntries(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _headwordMeta = const i0.VerificationMeta(
    'headword',
  );
  late final i0.GeneratedColumn<String> headword = i0.GeneratedColumn<String>(
    'headword',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _headwordInVowelLettersMeta =
      const i0.VerificationMeta('headwordInVowelLetters');
  late final i0.GeneratedColumn<String> headwordInVowelLetters =
      i0.GeneratedColumn<String>(
        'headwordInVowelLetters',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  static const i0.VerificationMeta _dictionaryMeta = const i0.VerificationMeta(
    'dictionary',
  );
  late final i0.GeneratedColumn<String> dictionary = i0.GeneratedColumn<String>(
    'dictionary',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _idxMeta = const i0.VerificationMeta('idx');
  late final i0.GeneratedColumn<String> idx = i0.GeneratedColumn<String>(
    'idx',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    headword,
    headwordInVowelLetters,
    dictionary,
    idx,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'SearchableDictionaryEntries';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.SearchableDictionaryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('headword')) {
      context.handle(
        _headwordMeta,
        headword.isAcceptableOrUnknown(data['headword']!, _headwordMeta),
      );
    }
    if (data.containsKey('headwordInVowelLetters')) {
      context.handle(
        _headwordInVowelLettersMeta,
        headwordInVowelLetters.isAcceptableOrUnknown(
          data['headwordInVowelLetters']!,
          _headwordInVowelLettersMeta,
        ),
      );
    }
    if (data.containsKey('dictionary')) {
      context.handle(
        _dictionaryMeta,
        dictionary.isAcceptableOrUnknown(data['dictionary']!, _dictionaryMeta),
      );
    }
    if (data.containsKey('idx')) {
      context.handle(
        _idxMeta,
        idx.isAcceptableOrUnknown(data['idx']!, _idxMeta),
      );
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => const {};
  @override
  i1.SearchableDictionaryEntry map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.SearchableDictionaryEntry(
      headword: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}headword'],
      ),
      headwordInVowelLetters: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}headwordInVowelLetters'],
      ),
      dictionary: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}dictionary'],
      ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}idx'],
      ),
    );
  }

  @override
  SearchableDictionaryEntries createAlias(String alias) {
    return SearchableDictionaryEntries(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
  @override
  String get moduleAndArgs =>
      'fts5(headword, headwordInVowelLetters, dictionary UNINDEXED, idx UNINDEXED, tokenize = "trigram remove_diacritics 0 case_sensitive 0")';
}

class SearchableDictionaryEntry extends i0.DataClass
    implements i0.Insertable<i1.SearchableDictionaryEntry> {
  final String? headword;
  final String? headwordInVowelLetters;
  final String? dictionary;
  final String? idx;
  const SearchableDictionaryEntry({
    this.headword,
    this.headwordInVowelLetters,
    this.dictionary,
    this.idx,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (!nullToAbsent || headword != null) {
      map['headword'] = i0.Variable<String>(headword);
    }
    if (!nullToAbsent || headwordInVowelLetters != null) {
      map['headwordInVowelLetters'] = i0.Variable<String>(
        headwordInVowelLetters,
      );
    }
    if (!nullToAbsent || dictionary != null) {
      map['dictionary'] = i0.Variable<String>(dictionary);
    }
    if (!nullToAbsent || idx != null) {
      map['idx'] = i0.Variable<String>(idx);
    }
    return map;
  }

  i1.SearchableDictionaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return i1.SearchableDictionaryEntriesCompanion(
      headword: headword == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(headword),
      headwordInVowelLetters: headwordInVowelLetters == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(headwordInVowelLetters),
      dictionary: dictionary == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(dictionary),
      idx: idx == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(idx),
    );
  }

  factory SearchableDictionaryEntry.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return SearchableDictionaryEntry(
      headword: serializer.fromJson<String?>(json['headword']),
      headwordInVowelLetters: serializer.fromJson<String?>(
        json['headwordInVowelLetters'],
      ),
      dictionary: serializer.fromJson<String?>(json['dictionary']),
      idx: serializer.fromJson<String?>(json['idx']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'headword': serializer.toJson<String?>(headword),
      'headwordInVowelLetters': serializer.toJson<String?>(
        headwordInVowelLetters,
      ),
      'dictionary': serializer.toJson<String?>(dictionary),
      'idx': serializer.toJson<String?>(idx),
    };
  }

  i1.SearchableDictionaryEntry copyWith({
    i0.Value<String?> headword = const i0.Value.absent(),
    i0.Value<String?> headwordInVowelLetters = const i0.Value.absent(),
    i0.Value<String?> dictionary = const i0.Value.absent(),
    i0.Value<String?> idx = const i0.Value.absent(),
  }) => i1.SearchableDictionaryEntry(
    headword: headword.present ? headword.value : this.headword,
    headwordInVowelLetters: headwordInVowelLetters.present
        ? headwordInVowelLetters.value
        : this.headwordInVowelLetters,
    dictionary: dictionary.present ? dictionary.value : this.dictionary,
    idx: idx.present ? idx.value : this.idx,
  );
  SearchableDictionaryEntry copyWithCompanion(
    i1.SearchableDictionaryEntriesCompanion data,
  ) {
    return SearchableDictionaryEntry(
      headword: data.headword.present ? data.headword.value : this.headword,
      headwordInVowelLetters: data.headwordInVowelLetters.present
          ? data.headwordInVowelLetters.value
          : this.headwordInVowelLetters,
      dictionary: data.dictionary.present
          ? data.dictionary.value
          : this.dictionary,
      idx: data.idx.present ? data.idx.value : this.idx,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SearchableDictionaryEntry(')
          ..write('headword: $headword, ')
          ..write('headwordInVowelLetters: $headwordInVowelLetters, ')
          ..write('dictionary: $dictionary, ')
          ..write('idx: $idx')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(headword, headwordInVowelLetters, dictionary, idx);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.SearchableDictionaryEntry &&
          other.headword == this.headword &&
          other.headwordInVowelLetters == this.headwordInVowelLetters &&
          other.dictionary == this.dictionary &&
          other.idx == this.idx);
}

class SearchableDictionaryEntriesCompanion
    extends i0.UpdateCompanion<i1.SearchableDictionaryEntry> {
  final i0.Value<String?> headword;
  final i0.Value<String?> headwordInVowelLetters;
  final i0.Value<String?> dictionary;
  final i0.Value<String?> idx;
  final i0.Value<int> rowid;
  const SearchableDictionaryEntriesCompanion({
    this.headword = const i0.Value.absent(),
    this.headwordInVowelLetters = const i0.Value.absent(),
    this.dictionary = const i0.Value.absent(),
    this.idx = const i0.Value.absent(),
    this.rowid = const i0.Value.absent(),
  });
  SearchableDictionaryEntriesCompanion.insert({
    this.headword = const i0.Value.absent(),
    this.headwordInVowelLetters = const i0.Value.absent(),
    this.dictionary = const i0.Value.absent(),
    this.idx = const i0.Value.absent(),
    this.rowid = const i0.Value.absent(),
  });
  static i0.Insertable<i1.SearchableDictionaryEntry> custom({
    i0.Expression<String>? headword,
    i0.Expression<String>? headwordInVowelLetters,
    i0.Expression<String>? dictionary,
    i0.Expression<String>? idx,
    i0.Expression<int>? rowid,
  }) {
    return i0.RawValuesInsertable({
      if (headword != null) 'headword': headword,
      if (headwordInVowelLetters != null)
        'headwordInVowelLetters': headwordInVowelLetters,
      if (dictionary != null) 'dictionary': dictionary,
      if (idx != null) 'idx': idx,
      if (rowid != null) 'rowid': rowid,
    });
  }

  i1.SearchableDictionaryEntriesCompanion copyWith({
    i0.Value<String?>? headword,
    i0.Value<String?>? headwordInVowelLetters,
    i0.Value<String?>? dictionary,
    i0.Value<String?>? idx,
    i0.Value<int>? rowid,
  }) {
    return i1.SearchableDictionaryEntriesCompanion(
      headword: headword ?? this.headword,
      headwordInVowelLetters:
          headwordInVowelLetters ?? this.headwordInVowelLetters,
      dictionary: dictionary ?? this.dictionary,
      idx: idx ?? this.idx,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (headword.present) {
      map['headword'] = i0.Variable<String>(headword.value);
    }
    if (headwordInVowelLetters.present) {
      map['headwordInVowelLetters'] = i0.Variable<String>(
        headwordInVowelLetters.value,
      );
    }
    if (dictionary.present) {
      map['dictionary'] = i0.Variable<String>(dictionary.value);
    }
    if (idx.present) {
      map['idx'] = i0.Variable<String>(idx.value);
    }
    if (rowid.present) {
      map['rowid'] = i0.Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SearchableDictionaryEntriesCompanion(')
          ..write('headword: $headword, ')
          ..write('headwordInVowelLetters: $headwordInVowelLetters, ')
          ..write('dictionary: $dictionary, ')
          ..write('idx: $idx, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class DictionaryResolvedLnsRef extends i0.DataClass {
  final String dictionaryRef;
  final String key;
  final String? inflection;
  final String? partOfSpeech;
  const DictionaryResolvedLnsRef({
    required this.dictionaryRef,
    required this.key,
    this.inflection,
    this.partOfSpeech,
  });
  factory DictionaryResolvedLnsRef.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return DictionaryResolvedLnsRef(
      dictionaryRef: serializer.fromJson<String>(json['dictionaryRef']),
      key: serializer.fromJson<String>(json['key']),
      inflection: serializer.fromJson<String?>(json['inflection']),
      partOfSpeech: serializer.fromJson<String?>(json['partOfSpeech']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dictionaryRef': serializer.toJson<String>(dictionaryRef),
      'key': serializer.toJson<String>(key),
      'inflection': serializer.toJson<String?>(inflection),
      'partOfSpeech': serializer.toJson<String?>(partOfSpeech),
    };
  }

  i1.DictionaryResolvedLnsRef copyWith({
    String? dictionaryRef,
    String? key,
    i0.Value<String?> inflection = const i0.Value.absent(),
    i0.Value<String?> partOfSpeech = const i0.Value.absent(),
  }) => i1.DictionaryResolvedLnsRef(
    dictionaryRef: dictionaryRef ?? this.dictionaryRef,
    key: key ?? this.key,
    inflection: inflection.present ? inflection.value : this.inflection,
    partOfSpeech: partOfSpeech.present ? partOfSpeech.value : this.partOfSpeech,
  );
  @override
  String toString() {
    return (StringBuffer('DictionaryResolvedLnsRef(')
          ..write('dictionaryRef: $dictionaryRef, ')
          ..write('key: $key, ')
          ..write('inflection: $inflection, ')
          ..write('partOfSpeech: $partOfSpeech')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dictionaryRef, key, inflection, partOfSpeech);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.DictionaryResolvedLnsRef &&
          other.dictionaryRef == this.dictionaryRef &&
          other.key == this.key &&
          other.inflection == this.inflection &&
          other.partOfSpeech == this.partOfSpeech);
}

class DictionaryResolvedLnsRefs
    extends
        i0.ViewInfo<i1.DictionaryResolvedLnsRefs, i1.DictionaryResolvedLnsRef>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  DictionaryResolvedLnsRefs(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    dictionaryRef,
    key,
    inflection,
    partOfSpeech,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'dictionary.ResolvedLnsRefs';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "dictionary.ResolvedLnsRefs" AS SELECT LnsRefResolutions.dictionaryRef, DictionaryEntries."key", DictionaryEntries.inflection, DictionaryEntries.partOfSpeech FROM LnsRefResolutions INNER JOIN DictionaryEntries ON DictionaryEntries."key" = LnsRefResolutions.lnsEntryKey AND DictionaryEntries.dictionary = (SELECT id FROM Dictionaries WHERE name = \'Lewis & Short\' LIMIT 1)',
  };
  @override
  DictionaryResolvedLnsRefs get asDslTable => this;
  @override
  i1.DictionaryResolvedLnsRef map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.DictionaryResolvedLnsRef(
      dictionaryRef: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}dictionaryRef'],
      )!,
      key: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      inflection: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}inflection'],
      ),
      partOfSpeech: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}partOfSpeech'],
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
  late final i0.GeneratedColumn<String> key = i0.GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> inflection = i0.GeneratedColumn<String>(
    'inflection',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> partOfSpeech =
      i0.GeneratedColumn<String>(
        'partOfSpeech',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  @override
  DictionaryResolvedLnsRefs createAlias(String alias) {
    return DictionaryResolvedLnsRefs(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'LnsRefResolutions',
    'DictionaryEntries',
    'Dictionaries',
  };
}

class DictionaryDrift extends i4.ModularAccessor {
  DictionaryDrift(i0.GeneratedDatabase db) : super(db);
  Future<int> fillDictionaryAlphabets() {
    return customInsert(
      'INSERT INTO DictionaryAlphabets SELECT dictionary, UPPER(SUBSTR("key", 1, 1)), MIN(idx) FROM DictionaryEntries GROUP BY dictionary, UPPER(SUBSTR("key", 1, 1))',
      variables: [],
      updates: {this.dictionaryAlphabets},
    );
  }

  i0.Selectable<i5.Dictionary> getDictionaries() {
    return customSelect(
      'SELECT id, name, language, publisher, CAST(publicationDate AS TEXT) AS publicationDate, numberOfEntries FROM "dictionary.Dictionaries"',
      variables: [],
      readsFrom: {this.dictionaries, this.dictionaryEntries},
    ).map(
      (i0.QueryRow row) => i5.Dictionary(
        id: i1.Dictionaries.$converterid.fromSql(row.read<i2.Uint8List>('id')),
        name: row.read<String>('name'),
        language: row.read<String>('language'),
        publisher: row.read<String>('publisher'),
        publicationDate: row.read<DateTime>('publicationDate'),
        numberOfEntries: row.read<int>('numberOfEntries'),
      ),
    );
  }

  i0.Selectable<i5.Dictionary> getLewisAndShortDictionary() {
    return customSelect(
      'SELECT * FROM "dictionary.LewisAndShortDictionary"',
      variables: [],
      readsFrom: {this.dictionaries, this.dictionaryEntries},
    ).map(
      (i0.QueryRow row) => i5.Dictionary(
        id: i1.Dictionaries.$converterid.fromSql(row.read<i2.Uint8List>('id')),
        name: row.read<String>('name'),
        language: row.read<String>('language'),
        publisher: row.read<String>('publisher'),
        publicationDate: row.read<DateTime>('publicationDate'),
        numberOfEntries: row.read<int>('numberOfEntries'),
      ),
    );
  }

  i0.Selectable<GetDictionaryEntriesResult> getDictionaryEntries(String var1) {
    return customSelect(
      'SELECT "key", inflection, partOfSpeech, numberOfSenses FROM "dictionary.DictionaryEntries" WHERE dictionary = ?1',
      variables: [
        i0.Variable<i2.Uint8List>(
          i1.DictionaryEntries.$converterdictionary.toSql(var1),
        ),
      ],
      readsFrom: {
        this.dictionaryEntries,
        this.dictEntrySenses,
        this.dictionaries,
      },
    ).map(
      (i0.QueryRow row) => GetDictionaryEntriesResult(
        key: row.read<String>('key'),
        inflection: row.readNullable<String>('inflection'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        numberOfSenses: row.read<int>('numberOfSenses'),
      ),
    );
  }

  i0.Selectable<int> getDictionaryAlphabetLetterPosition(
    String var1,
    String var2,
  ) {
    return customSelect(
      'SELECT firstEntryIndex FROM DictionaryAlphabets WHERE dictionary = ?1 AND letter = ?2 LIMIT 1',
      variables: [
        i0.Variable<i2.Uint8List>(
          i1.DictionaryAlphabets.$converterdictionary.toSql(var1),
        ),
        i0.Variable<String>(var2),
      ],
      readsFrom: {this.dictionaryAlphabets},
    ).map((i0.QueryRow row) => row.read<int>('firstEntryIndex'));
  }

  i0.Selectable<i6.EntrySense> getDictionaryEntrySenses(
    String var1,
    String var2,
  ) {
    return customSelect(
      'SELECT prettyLevel, content, Senses.dictionary AS "\$n_0", Senses.entryKey AS "\$n_1", Senses.lvl AS "\$n_2" FROM DictEntrySenses AS Senses WHERE dictionary = ?1 AND entryKey = ?2 ORDER BY dictionary, entryKey, lvl',
      variables: [
        i0.Variable<i2.Uint8List>(
          i1.DictEntrySenses.$converterdictionary.toSql(var1),
        ),
        i0.Variable<String>(var2),
      ],
      readsFrom: {this.dictEntrySenses, this.dictEntrySenseQuotes},
    ).asyncMap(
      (i0.QueryRow row) async => i6.EntrySense(
        prettyLevel: row.read<String>('prettyLevel'),
        content: row.read<String>('content'),
        quotes:
            await customSelect(
                  'SELECT seq, content, translation FROM DictEntrySenseQuotes WHERE dictionary = ?1 AND entryKey = ?2 AND lvl = ?3 ORDER BY dictionary, entryKey, lvl, seq',
                  variables: [
                    i0.Variable<i2.Uint8List>(row.read('\$n_0')),
                    i0.Variable<String>(row.read('\$n_1')),
                    i0.Variable<String>(row.read('\$n_2')),
                  ],
                  readsFrom: {this.dictEntrySenseQuotes, this.dictEntrySenses},
                )
                .map(
                  (i0.QueryRow row) => i6.EntrySenseQuote(
                    seq: row.read<int>('seq'),
                    content: row.read<String>('content'),
                    translation: row.readNullable<String>('translation'),
                  ),
                )
                .get(),
      ),
    );
  }

  Future<int> fillSearchableDictionaryEntries() {
    return customInsert(
      'INSERT INTO SearchableDictionaryEntries (headword, headwordInVowelLetters, dictionary, idx) SELECT headword, IIF(headword GLOB \'*[jvJV]*\', "REPLACE"("REPLACE"("REPLACE"("REPLACE"(headword, \'j\', \'i\'), \'J\', \'I\'), \'v\', \'u\'), \'V\', \'U\'), NULL), dictionary, idx FROM (SELECT RTRIM("key", \'0123456789\') AS headword, dictionary, idx FROM DictionaryEntries)',
      variables: [],
      updates: {this.searchableDictionaryEntries},
    );
  }

  i0.Selectable<i7.Entry> searchDictionaryEntriesWithFts({
    required String term,
    required String dictionary,
  }) {
    return customSelect(
      'SELECT Entries.* FROM SearchableDictionaryEntries AS Search INNER JOIN "dictionary.DictionaryEntries" AS Entries ON Search.dictionary = Entries.dictionary AND Search.idx = Entries.idx WHERE Search.headword MATCH ?1 AND Entries.dictionary = ?2 ORDER BY BM25(SearchableDictionaryEntries), Entries.dictionary, Entries.idx',
      variables: [
        i0.Variable<String>(term),
        i0.Variable<i2.Uint8List>(
          i1.DictionaryEntries.$converterdictionary.toSql(dictionary),
        ),
      ],
      readsFrom: {
        this.searchableDictionaryEntries,
        this.dictionaryEntries,
        this.dictEntrySenses,
        this.dictionaries,
      },
    ).map(
      (i0.QueryRow row) => i7.Entry(
        dictionary: i1.DictionaryEntries.$converterdictionary.fromSql(
          row.read<i2.Uint8List>('dictionary'),
        ),
        key: row.read<String>('key'),
        inflection: row.readNullable<String>('inflection'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        numberOfSenses: row.read<int>('numberOfSenses'),
      ),
    );
  }

  i0.Selectable<i7.Entry> searchDictionaryEntriesWithLike({
    required String term,
    required String dictionary,
  }) {
    return customSelect(
      'SELECT Entries.* FROM SearchableDictionaryEntries AS Search INNER JOIN "dictionary.DictionaryEntries" AS Entries ON Search.dictionary = Entries.dictionary AND Search.idx = Entries.idx WHERE Search.headword LIKE ?1 AND Entries.dictionary = ?2 ORDER BY Entries.dictionary, Entries.idx',
      variables: [
        i0.Variable<String>(term),
        i0.Variable<i2.Uint8List>(
          i1.DictionaryEntries.$converterdictionary.toSql(dictionary),
        ),
      ],
      readsFrom: {
        this.searchableDictionaryEntries,
        this.dictionaryEntries,
        this.dictEntrySenses,
        this.dictionaries,
      },
    ).map(
      (i0.QueryRow row) => i7.Entry(
        dictionary: i1.DictionaryEntries.$converterdictionary.fromSql(
          row.read<i2.Uint8List>('dictionary'),
        ),
        key: row.read<String>('key'),
        inflection: row.readNullable<String>('inflection'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        numberOfSenses: row.read<int>('numberOfSenses'),
      ),
    );
  }

  i0.Selectable<i7.Entry> searchDictionaryEntriesInVowelLettersWithFts({
    required String term,
    required String dictionary,
  }) {
    return customSelect(
      'SELECT Entries.* FROM SearchableDictionaryEntries AS Search INNER JOIN "dictionary.DictionaryEntries" AS Entries ON Search.dictionary = Entries.dictionary AND Search.idx = Entries.idx WHERE Search.headwordInVowelLetters MATCH ?1 AND Entries.dictionary = ?2 ORDER BY BM25(SearchableDictionaryEntries), Entries.dictionary, Entries.idx',
      variables: [
        i0.Variable<String>(term),
        i0.Variable<i2.Uint8List>(
          i1.DictionaryEntries.$converterdictionary.toSql(dictionary),
        ),
      ],
      readsFrom: {
        this.searchableDictionaryEntries,
        this.dictionaryEntries,
        this.dictEntrySenses,
        this.dictionaries,
      },
    ).map(
      (i0.QueryRow row) => i7.Entry(
        dictionary: i1.DictionaryEntries.$converterdictionary.fromSql(
          row.read<i2.Uint8List>('dictionary'),
        ),
        key: row.read<String>('key'),
        inflection: row.readNullable<String>('inflection'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        numberOfSenses: row.read<int>('numberOfSenses'),
      ),
    );
  }

  i0.Selectable<i7.Entry> searchDictionaryEntriesInVowelLettersWithLike({
    required String term,
    required String dictionary,
  }) {
    return customSelect(
      'SELECT Entries.* FROM SearchableDictionaryEntries AS Search INNER JOIN "dictionary.DictionaryEntries" AS Entries ON Search.dictionary = Entries.dictionary AND Search.idx = Entries.idx WHERE Search.headwordInVowelLetters LIKE ?1 AND Entries.dictionary = ?2 ORDER BY Entries.dictionary, Entries.idx',
      variables: [
        i0.Variable<String>(term),
        i0.Variable<i2.Uint8List>(
          i1.DictionaryEntries.$converterdictionary.toSql(dictionary),
        ),
      ],
      readsFrom: {
        this.searchableDictionaryEntries,
        this.dictionaryEntries,
        this.dictEntrySenses,
        this.dictionaries,
      },
    ).map(
      (i0.QueryRow row) => i7.Entry(
        dictionary: i1.DictionaryEntries.$converterdictionary.fromSql(
          row.read<i2.Uint8List>('dictionary'),
        ),
        key: row.read<String>('key'),
        inflection: row.readNullable<String>('inflection'),
        partOfSpeech: row.readNullable<String>('partOfSpeech'),
        numberOfSenses: row.read<int>('numberOfSenses'),
      ),
    );
  }

  i0.Selectable<i1.DictionaryResolvedLnsRef> getBasicLnsInfo(
    List<String> var1,
  ) {
    var $arrayStartIndex = 1;
    final expandedvar1 = $expandVar($arrayStartIndex, var1.length);
    $arrayStartIndex += var1.length;
    return customSelect(
      'SELECT * FROM "dictionary.ResolvedLnsRefs" WHERE dictionaryRef IN ($expandedvar1)',
      variables: [for (var $ in var1) i0.Variable<String>($)],
      readsFrom: {
        this.lnsRefResolutions,
        this.dictionaryEntries,
        this.dictionaries,
      },
    ).asyncMap(this.dictionaryResolvedLnsRefs.mapFromRow);
  }

  i1.DictionaryAlphabets get dictionaryAlphabets =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.DictionaryAlphabets>('DictionaryAlphabets');
  i1.DictionaryEntries get dictionaryEntries =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.DictionaryEntries>('DictionaryEntries');
  i1.DictionaryDictionaries get dictionaryDictionaries =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.DictionaryDictionaries>('dictionary.Dictionaries');
  i1.Dictionaries get dictionaries =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.Dictionaries>('Dictionaries');
  i1.DictionaryLewisAndShortDictionary get dictionaryLewisAndShortDictionary =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.DictionaryLewisAndShortDictionary>(
            'dictionary.LewisAndShortDictionary',
          );
  i1.DictionaryDictionaryEntries get dictionaryDictionaryEntries =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.DictionaryDictionaryEntries>(
            'dictionary.DictionaryEntries',
          );
  i1.DictEntrySenses get dictEntrySenses =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.DictEntrySenses>('DictEntrySenses');
  i1.DictEntrySenseQuotes get dictEntrySenseQuotes =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.DictEntrySenseQuotes>('DictEntrySenseQuotes');
  i1.SearchableDictionaryEntries get searchableDictionaryEntries =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.SearchableDictionaryEntries>(
            'SearchableDictionaryEntries',
          );
  i1.DictionaryResolvedLnsRefs get dictionaryResolvedLnsRefs =>
      i4.ReadDatabaseContainer(
        attachedDatabase,
      ).resultSet<i1.DictionaryResolvedLnsRefs>('dictionary.ResolvedLnsRefs');
  i1.LnsRefResolutions get lnsRefResolutions =>
      i4.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.LnsRefResolutions>('LnsRefResolutions');
}

class GetDictionaryEntriesResult {
  final String key;
  final String? inflection;
  final String? partOfSpeech;
  final int numberOfSenses;
  GetDictionaryEntriesResult({
    required this.key,
    this.inflection,
    this.partOfSpeech,
    required this.numberOfSenses,
  });
}
