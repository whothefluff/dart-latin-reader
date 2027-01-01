// dart format width=80
// ignore_for_file: type=lint
import 'package:drift/drift.dart' as i0;
import 'package:latin_reader/src/component/library/library.drift.dart' as i1;

import 'dart:typed_data' as i2;

import 'package:latin_reader/src/external/uuid_converter.dart' as i3;
import 'package:latin_reader/src/component/library/semivowel_orthography.dart'
    as i4;
import 'package:latin_reader/src/component/library/proper_noun_state.dart'
    as i5;
import 'package:latin_reader/src/component/library/subdivision_type.dart' as i6;
import 'package:drift/internal/modular.dart' as i7;
import 'package:latin_reader/src/component/library/authors_api.dart' as i8;
import 'package:latin_reader/src/component/library/work_details_api.dart' as i9;
import 'package:latin_reader/src/component/library/work_contents_api.dart'
    as i10;
import 'package:latin_reader/src/component/library/work_index_api.dart' as i11;

typedef $AuthorsCreateCompanionBuilder = i1.AuthorsCompanion Function({
  required String id,
  required String name,
  required String about,
  required i2.Uint8List image,
});
typedef $AuthorsUpdateCompanionBuilder = i1.AuthorsCompanion Function({
  i0.Value<String> id,
  i0.Value<String> name,
  i0.Value<String> about,
  i0.Value<i2.Uint8List> image,
});

class $AuthorsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.Authors> {
  $AuthorsFilterComposer({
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

  i0.ColumnFilters<String> get about => $composableBuilder(
    column: $table.about,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<i2.Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $AuthorsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.Authors> {
  $AuthorsOrderingComposer({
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

  i0.ColumnOrderings<String> get about => $composableBuilder(
    column: $table.about,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<i2.Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $AuthorsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.Authors> {
  $AuthorsAnnotationComposer({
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

  i0.GeneratedColumn<String> get about =>
      $composableBuilder(column: $table.about, builder: (column) => column);

  i0.GeneratedColumn<i2.Uint8List> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);
}

class $AuthorsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.Authors,
          i1.Author,
          i1.$AuthorsFilterComposer,
          i1.$AuthorsOrderingComposer,
          i1.$AuthorsAnnotationComposer,
          $AuthorsCreateCompanionBuilder,
          $AuthorsUpdateCompanionBuilder,
          (
            i1.Author,
            i0.BaseReferences<i0.GeneratedDatabase, i1.Authors, i1.Author>,
          ),
          i1.Author,
          i0.PrefetchHooks Function()
        > {
  $AuthorsTableManager(i0.GeneratedDatabase db, i1.Authors table)
    : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$AuthorsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$AuthorsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$AuthorsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> id = const i0.Value.absent(),
                i0.Value<String> name = const i0.Value.absent(),
                i0.Value<String> about = const i0.Value.absent(),
                i0.Value<i2.Uint8List> image = const i0.Value.absent(),
              }) => i1.AuthorsCompanion(
                id: id,
                name: name,
                about: about,
                image: image,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String about,
                required i2.Uint8List image,
              }) => i1.AuthorsCompanion.insert(
                id: id,
                name: name,
                about: about,
                image: image,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.Authors, i1.Author>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.Authors,
                    i1.Author
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $AuthorsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.Authors,
      i1.Author,
      i1.$AuthorsFilterComposer,
      i1.$AuthorsOrderingComposer,
      i1.$AuthorsAnnotationComposer,
      $AuthorsCreateCompanionBuilder,
      $AuthorsUpdateCompanionBuilder,
      (
        i1.Author,
        i0.BaseReferences<i0.GeneratedDatabase, i1.Authors, i1.Author>,
      ),
      i1.Author,
      i0.PrefetchHooks Function()
    >;
typedef $AuthorAbbreviationsCreateCompanionBuilder =
    i1.AuthorAbbreviationsCompanion Function({
      required String authorId,
      required int id,
      required String val,
    });
typedef $AuthorAbbreviationsUpdateCompanionBuilder =
    i1.AuthorAbbreviationsCompanion Function({
      i0.Value<String> authorId,
      i0.Value<int> id,
      i0.Value<String> val,
    });

class $AuthorAbbreviationsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.AuthorAbbreviations> {
  $AuthorAbbreviationsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List>
  get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get val => $composableBuilder(
    column: $table.val,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $AuthorAbbreviationsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.AuthorAbbreviations> {
  $AuthorAbbreviationsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get val => $composableBuilder(
    column: $table.val,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $AuthorAbbreviationsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.AuthorAbbreviations> {
  $AuthorAbbreviationsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  i0.GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  i0.GeneratedColumn<String> get val =>
      $composableBuilder(column: $table.val, builder: (column) => column);
}

class $AuthorAbbreviationsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.AuthorAbbreviations,
          i1.AuthorAbbreviation,
          i1.$AuthorAbbreviationsFilterComposer,
          i1.$AuthorAbbreviationsOrderingComposer,
          i1.$AuthorAbbreviationsAnnotationComposer,
          $AuthorAbbreviationsCreateCompanionBuilder,
          $AuthorAbbreviationsUpdateCompanionBuilder,
          (
            i1.AuthorAbbreviation,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.AuthorAbbreviations,
              i1.AuthorAbbreviation
            >,
          ),
          i1.AuthorAbbreviation,
          i0.PrefetchHooks Function()
        > {
  $AuthorAbbreviationsTableManager(
    i0.GeneratedDatabase db,
    i1.AuthorAbbreviations table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$AuthorAbbreviationsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$AuthorAbbreviationsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$AuthorAbbreviationsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> authorId = const i0.Value.absent(),
                i0.Value<int> id = const i0.Value.absent(),
                i0.Value<String> val = const i0.Value.absent(),
              }) => i1.AuthorAbbreviationsCompanion(
                authorId: authorId,
                id: id,
                val: val,
              ),
          createCompanionCallback:
              ({
                required String authorId,
                required int id,
                required String val,
              }) => i1.AuthorAbbreviationsCompanion.insert(
                authorId: authorId,
                id: id,
                val: val,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.AuthorAbbreviations, i1.AuthorAbbreviation>(
                    table,
                  ),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.AuthorAbbreviations,
                    i1.AuthorAbbreviation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $AuthorAbbreviationsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.AuthorAbbreviations,
      i1.AuthorAbbreviation,
      i1.$AuthorAbbreviationsFilterComposer,
      i1.$AuthorAbbreviationsOrderingComposer,
      i1.$AuthorAbbreviationsAnnotationComposer,
      $AuthorAbbreviationsCreateCompanionBuilder,
      $AuthorAbbreviationsUpdateCompanionBuilder,
      (
        i1.AuthorAbbreviation,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.AuthorAbbreviations,
          i1.AuthorAbbreviation
        >,
      ),
      i1.AuthorAbbreviation,
      i0.PrefetchHooks Function()
    >;
typedef $WorksCreateCompanionBuilder = i1.WorksCompanion Function({
  required String id,
  required String name,
  required String about,
  required i4.SemivowelForm uvLowercase,
  required i4.SemivowelForm uvCapitals,
  required i4.SemivowelForm ijLowercase,
  required i4.SemivowelForm ijCapitals,
});
typedef $WorksUpdateCompanionBuilder = i1.WorksCompanion Function({
  i0.Value<String> id,
  i0.Value<String> name,
  i0.Value<String> about,
  i0.Value<i4.SemivowelForm> uvLowercase,
  i0.Value<i4.SemivowelForm> uvCapitals,
  i0.Value<i4.SemivowelForm> ijLowercase,
  i0.Value<i4.SemivowelForm> ijCapitals,
});

class $WorksFilterComposer extends i0.Composer<i0.GeneratedDatabase, i1.Works> {
  $WorksFilterComposer({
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

  i0.ColumnFilters<String> get about => $composableBuilder(
    column: $table.about,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnWithTypeConverterFilters<i4.SemivowelForm, i4.SemivowelForm, String>
  get uvLowercase => $composableBuilder(
    column: $table.uvLowercase,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnWithTypeConverterFilters<i4.SemivowelForm, i4.SemivowelForm, String>
  get uvCapitals => $composableBuilder(
    column: $table.uvCapitals,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnWithTypeConverterFilters<i4.SemivowelForm, i4.SemivowelForm, String>
  get ijLowercase => $composableBuilder(
    column: $table.ijLowercase,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnWithTypeConverterFilters<i4.SemivowelForm, i4.SemivowelForm, String>
  get ijCapitals => $composableBuilder(
    column: $table.ijCapitals,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );
}

class $WorksOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.Works> {
  $WorksOrderingComposer({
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

  i0.ColumnOrderings<String> get about => $composableBuilder(
    column: $table.about,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get uvLowercase => $composableBuilder(
    column: $table.uvLowercase,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get uvCapitals => $composableBuilder(
    column: $table.uvCapitals,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get ijLowercase => $composableBuilder(
    column: $table.ijLowercase,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get ijCapitals => $composableBuilder(
    column: $table.ijCapitals,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $WorksAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.Works> {
  $WorksAnnotationComposer({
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

  i0.GeneratedColumn<String> get about =>
      $composableBuilder(column: $table.about, builder: (column) => column);

  i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  get uvLowercase => $composableBuilder(
    column: $table.uvLowercase,
    builder: (column) => column,
  );

  i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  get uvCapitals => $composableBuilder(
    column: $table.uvCapitals,
    builder: (column) => column,
  );

  i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  get ijLowercase => $composableBuilder(
    column: $table.ijLowercase,
    builder: (column) => column,
  );

  i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  get ijCapitals => $composableBuilder(
    column: $table.ijCapitals,
    builder: (column) => column,
  );
}

class $WorksTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.Works,
          i1.Work,
          i1.$WorksFilterComposer,
          i1.$WorksOrderingComposer,
          i1.$WorksAnnotationComposer,
          $WorksCreateCompanionBuilder,
          $WorksUpdateCompanionBuilder,
          (i1.Work, i0.BaseReferences<i0.GeneratedDatabase, i1.Works, i1.Work>),
          i1.Work,
          i0.PrefetchHooks Function()
        > {
  $WorksTableManager(i0.GeneratedDatabase db, i1.Works table)
    : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$WorksFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$WorksOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$WorksAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> id = const i0.Value.absent(),
                i0.Value<String> name = const i0.Value.absent(),
                i0.Value<String> about = const i0.Value.absent(),
                i0.Value<i4.SemivowelForm> uvLowercase =
                    const i0.Value.absent(),
                i0.Value<i4.SemivowelForm> uvCapitals = const i0.Value.absent(),
                i0.Value<i4.SemivowelForm> ijLowercase =
                    const i0.Value.absent(),
                i0.Value<i4.SemivowelForm> ijCapitals = const i0.Value.absent(),
              }) => i1.WorksCompanion(
                id: id,
                name: name,
                about: about,
                uvLowercase: uvLowercase,
                uvCapitals: uvCapitals,
                ijLowercase: ijLowercase,
                ijCapitals: ijCapitals,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String about,
                required i4.SemivowelForm uvLowercase,
                required i4.SemivowelForm uvCapitals,
                required i4.SemivowelForm ijLowercase,
                required i4.SemivowelForm ijCapitals,
              }) => i1.WorksCompanion.insert(
                id: id,
                name: name,
                about: about,
                uvLowercase: uvLowercase,
                uvCapitals: uvCapitals,
                ijLowercase: ijLowercase,
                ijCapitals: ijCapitals,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.Works, i1.Work>(table),
                  i0.BaseReferences<i0.GeneratedDatabase, i1.Works, i1.Work>(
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

typedef $WorksProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.Works,
      i1.Work,
      i1.$WorksFilterComposer,
      i1.$WorksOrderingComposer,
      i1.$WorksAnnotationComposer,
      $WorksCreateCompanionBuilder,
      $WorksUpdateCompanionBuilder,
      (i1.Work, i0.BaseReferences<i0.GeneratedDatabase, i1.Works, i1.Work>),
      i1.Work,
      i0.PrefetchHooks Function()
    >;
typedef $WorkAbbreviationsCreateCompanionBuilder =
    i1.WorkAbbreviationsCompanion Function({
      required String workId,
      required int id,
      required String val,
    });
typedef $WorkAbbreviationsUpdateCompanionBuilder =
    i1.WorkAbbreviationsCompanion Function({
      i0.Value<String> workId,
      i0.Value<int> id,
      i0.Value<String> val,
    });

class $WorkAbbreviationsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkAbbreviations> {
  $WorkAbbreviationsFilterComposer({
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

  i0.ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get val => $composableBuilder(
    column: $table.val,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $WorkAbbreviationsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkAbbreviations> {
  $WorkAbbreviationsOrderingComposer({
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

  i0.ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get val => $composableBuilder(
    column: $table.val,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $WorkAbbreviationsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkAbbreviations> {
  $WorkAbbreviationsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get workId =>
      $composableBuilder(column: $table.workId, builder: (column) => column);

  i0.GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  i0.GeneratedColumn<String> get val =>
      $composableBuilder(column: $table.val, builder: (column) => column);
}

class $WorkAbbreviationsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.WorkAbbreviations,
          i1.WorkAbbreviation,
          i1.$WorkAbbreviationsFilterComposer,
          i1.$WorkAbbreviationsOrderingComposer,
          i1.$WorkAbbreviationsAnnotationComposer,
          $WorkAbbreviationsCreateCompanionBuilder,
          $WorkAbbreviationsUpdateCompanionBuilder,
          (
            i1.WorkAbbreviation,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.WorkAbbreviations,
              i1.WorkAbbreviation
            >,
          ),
          i1.WorkAbbreviation,
          i0.PrefetchHooks Function()
        > {
  $WorkAbbreviationsTableManager(
    i0.GeneratedDatabase db,
    i1.WorkAbbreviations table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$WorkAbbreviationsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$WorkAbbreviationsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$WorkAbbreviationsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            i0.Value<String> workId = const i0.Value.absent(),
            i0.Value<int> id = const i0.Value.absent(),
            i0.Value<String> val = const i0.Value.absent(),
          }) => i1.WorkAbbreviationsCompanion(workId: workId, id: id, val: val),
          createCompanionCallback:
              ({
                required String workId,
                required int id,
                required String val,
              }) => i1.WorkAbbreviationsCompanion.insert(
                workId: workId,
                id: id,
                val: val,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.WorkAbbreviations, i1.WorkAbbreviation>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.WorkAbbreviations,
                    i1.WorkAbbreviation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $WorkAbbreviationsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.WorkAbbreviations,
      i1.WorkAbbreviation,
      i1.$WorkAbbreviationsFilterComposer,
      i1.$WorkAbbreviationsOrderingComposer,
      i1.$WorkAbbreviationsAnnotationComposer,
      $WorkAbbreviationsCreateCompanionBuilder,
      $WorkAbbreviationsUpdateCompanionBuilder,
      (
        i1.WorkAbbreviation,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.WorkAbbreviations,
          i1.WorkAbbreviation
        >,
      ),
      i1.WorkAbbreviation,
      i0.PrefetchHooks Function()
    >;
typedef $WorkContentsCreateCompanionBuilder =
    i1.WorkContentsCompanion Function({
      required String workId,
      required int idx,
      required String word,
      required String sourceReference,
      i0.Value<i5.ProperNounState?> properNounState,
      required int tokenType,
      required int sentenceIdx,
      i0.Value<int?> wordIdx,
      i0.Value<String?> enclitic,
      i0.Value<String?> expansion,
      required String macronizedWord,
      required int uncertaintyBitMask,
      i0.Value<int> ictusBitMask,
      i0.Value<int> italicBitMask,
      i0.Value<int> boldBitMask,
      i0.Value<int> overlineBitMask,
      i0.Value<int> boxBitMask,
      i0.Value<int?> numeralValue,
      i0.Value<bool> isTitle,
    });
typedef $WorkContentsUpdateCompanionBuilder =
    i1.WorkContentsCompanion Function({
      i0.Value<String> workId,
      i0.Value<int> idx,
      i0.Value<String> word,
      i0.Value<String> sourceReference,
      i0.Value<i5.ProperNounState?> properNounState,
      i0.Value<int> tokenType,
      i0.Value<int> sentenceIdx,
      i0.Value<int?> wordIdx,
      i0.Value<String?> enclitic,
      i0.Value<String?> expansion,
      i0.Value<String> macronizedWord,
      i0.Value<int> uncertaintyBitMask,
      i0.Value<int> ictusBitMask,
      i0.Value<int> italicBitMask,
      i0.Value<int> boldBitMask,
      i0.Value<int> overlineBitMask,
      i0.Value<int> boxBitMask,
      i0.Value<int?> numeralValue,
      i0.Value<bool> isTitle,
    });

class $WorkContentsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContents> {
  $WorkContentsFilterComposer({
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

  i0.ColumnWithTypeConverterFilters<
    i5.ProperNounState?,
    i5.ProperNounState,
    int
  >
  get properNounState => $composableBuilder(
    column: $table.properNounState,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnFilters<int> get tokenType => $composableBuilder(
    column: $table.tokenType,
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

  i0.ColumnFilters<String> get expansion => $composableBuilder(
    column: $table.expansion,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get uncertaintyBitMask => $composableBuilder(
    column: $table.uncertaintyBitMask,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get ictusBitMask => $composableBuilder(
    column: $table.ictusBitMask,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get italicBitMask => $composableBuilder(
    column: $table.italicBitMask,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get boldBitMask => $composableBuilder(
    column: $table.boldBitMask,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get overlineBitMask => $composableBuilder(
    column: $table.overlineBitMask,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get boxBitMask => $composableBuilder(
    column: $table.boxBitMask,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get numeralValue => $composableBuilder(
    column: $table.numeralValue,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<bool> get isTitle => $composableBuilder(
    column: $table.isTitle,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get auxExpansionNoMacrons => $composableBuilder(
    column: $table.auxExpansionNoMacrons,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get auxPlainBase => $composableBuilder(
    column: $table.auxPlainBase,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get auxMacronBase => $composableBuilder(
    column: $table.auxMacronBase,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get auxMacronWordLower => $composableBuilder(
    column: $table.auxMacronWordLower,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get auxMacronBaseLower => $composableBuilder(
    column: $table.auxMacronBaseLower,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get normForm => $composableBuilder(
    column: $table.normForm,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get macronNormForm => $composableBuilder(
    column: $table.macronNormForm,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get baseNormForm => $composableBuilder(
    column: $table.baseNormForm,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get macronBaseNormForm => $composableBuilder(
    column: $table.macronBaseNormForm,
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

class $WorkContentsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContents> {
  $WorkContentsOrderingComposer({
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

  i0.ColumnOrderings<int> get properNounState => $composableBuilder(
    column: $table.properNounState,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get tokenType => $composableBuilder(
    column: $table.tokenType,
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

  i0.ColumnOrderings<String> get expansion => $composableBuilder(
    column: $table.expansion,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get uncertaintyBitMask => $composableBuilder(
    column: $table.uncertaintyBitMask,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get ictusBitMask => $composableBuilder(
    column: $table.ictusBitMask,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get italicBitMask => $composableBuilder(
    column: $table.italicBitMask,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get boldBitMask => $composableBuilder(
    column: $table.boldBitMask,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get overlineBitMask => $composableBuilder(
    column: $table.overlineBitMask,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get boxBitMask => $composableBuilder(
    column: $table.boxBitMask,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get numeralValue => $composableBuilder(
    column: $table.numeralValue,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<bool> get isTitle => $composableBuilder(
    column: $table.isTitle,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get auxExpansionNoMacrons => $composableBuilder(
    column: $table.auxExpansionNoMacrons,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get auxPlainBase => $composableBuilder(
    column: $table.auxPlainBase,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get auxMacronBase => $composableBuilder(
    column: $table.auxMacronBase,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get auxMacronWordLower => $composableBuilder(
    column: $table.auxMacronWordLower,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get auxMacronBaseLower => $composableBuilder(
    column: $table.auxMacronBaseLower,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get normForm => $composableBuilder(
    column: $table.normForm,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get macronNormForm => $composableBuilder(
    column: $table.macronNormForm,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get baseNormForm => $composableBuilder(
    column: $table.baseNormForm,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get macronBaseNormForm => $composableBuilder(
    column: $table.macronBaseNormForm,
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

class $WorkContentsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContents> {
  $WorkContentsAnnotationComposer({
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

  i0.GeneratedColumnWithTypeConverter<i5.ProperNounState?, int>
  get properNounState => $composableBuilder(
    column: $table.properNounState,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get tokenType =>
      $composableBuilder(column: $table.tokenType, builder: (column) => column);

  i0.GeneratedColumn<int> get sentenceIdx => $composableBuilder(
    column: $table.sentenceIdx,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get wordIdx =>
      $composableBuilder(column: $table.wordIdx, builder: (column) => column);

  i0.GeneratedColumn<String> get enclitic =>
      $composableBuilder(column: $table.enclitic, builder: (column) => column);

  i0.GeneratedColumn<String> get expansion =>
      $composableBuilder(column: $table.expansion, builder: (column) => column);

  i0.GeneratedColumn<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get uncertaintyBitMask => $composableBuilder(
    column: $table.uncertaintyBitMask,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get ictusBitMask => $composableBuilder(
    column: $table.ictusBitMask,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get italicBitMask => $composableBuilder(
    column: $table.italicBitMask,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get boldBitMask => $composableBuilder(
    column: $table.boldBitMask,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get overlineBitMask => $composableBuilder(
    column: $table.overlineBitMask,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get boxBitMask => $composableBuilder(
    column: $table.boxBitMask,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get numeralValue => $composableBuilder(
    column: $table.numeralValue,
    builder: (column) => column,
  );

  i0.GeneratedColumn<bool> get isTitle =>
      $composableBuilder(column: $table.isTitle, builder: (column) => column);

  i0.GeneratedColumn<String> get auxExpansionNoMacrons => $composableBuilder(
    column: $table.auxExpansionNoMacrons,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get auxPlainBase => $composableBuilder(
    column: $table.auxPlainBase,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get auxMacronBase => $composableBuilder(
    column: $table.auxMacronBase,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get auxMacronWordLower => $composableBuilder(
    column: $table.auxMacronWordLower,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get auxMacronBaseLower => $composableBuilder(
    column: $table.auxMacronBaseLower,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get normForm =>
      $composableBuilder(column: $table.normForm, builder: (column) => column);

  i0.GeneratedColumn<String> get macronNormForm => $composableBuilder(
    column: $table.macronNormForm,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get baseNormForm => $composableBuilder(
    column: $table.baseNormForm,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get macronBaseNormForm => $composableBuilder(
    column: $table.macronBaseNormForm,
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

class $WorkContentsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.WorkContents,
          i1.WorkContent,
          i1.$WorkContentsFilterComposer,
          i1.$WorkContentsOrderingComposer,
          i1.$WorkContentsAnnotationComposer,
          $WorkContentsCreateCompanionBuilder,
          $WorkContentsUpdateCompanionBuilder,
          (
            i1.WorkContent,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.WorkContents,
              i1.WorkContent
            >,
          ),
          i1.WorkContent,
          i0.PrefetchHooks Function()
        > {
  $WorkContentsTableManager(i0.GeneratedDatabase db, i1.WorkContents table)
    : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$WorkContentsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$WorkContentsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$WorkContentsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> workId = const i0.Value.absent(),
                i0.Value<int> idx = const i0.Value.absent(),
                i0.Value<String> word = const i0.Value.absent(),
                i0.Value<String> sourceReference = const i0.Value.absent(),
                i0.Value<i5.ProperNounState?> properNounState =
                    const i0.Value.absent(),
                i0.Value<int> tokenType = const i0.Value.absent(),
                i0.Value<int> sentenceIdx = const i0.Value.absent(),
                i0.Value<int?> wordIdx = const i0.Value.absent(),
                i0.Value<String?> enclitic = const i0.Value.absent(),
                i0.Value<String?> expansion = const i0.Value.absent(),
                i0.Value<String> macronizedWord = const i0.Value.absent(),
                i0.Value<int> uncertaintyBitMask = const i0.Value.absent(),
                i0.Value<int> ictusBitMask = const i0.Value.absent(),
                i0.Value<int> italicBitMask = const i0.Value.absent(),
                i0.Value<int> boldBitMask = const i0.Value.absent(),
                i0.Value<int> overlineBitMask = const i0.Value.absent(),
                i0.Value<int> boxBitMask = const i0.Value.absent(),
                i0.Value<int?> numeralValue = const i0.Value.absent(),
                i0.Value<bool> isTitle = const i0.Value.absent(),
              }) => i1.WorkContentsCompanion(
                workId: workId,
                idx: idx,
                word: word,
                sourceReference: sourceReference,
                properNounState: properNounState,
                tokenType: tokenType,
                sentenceIdx: sentenceIdx,
                wordIdx: wordIdx,
                enclitic: enclitic,
                expansion: expansion,
                macronizedWord: macronizedWord,
                uncertaintyBitMask: uncertaintyBitMask,
                ictusBitMask: ictusBitMask,
                italicBitMask: italicBitMask,
                boldBitMask: boldBitMask,
                overlineBitMask: overlineBitMask,
                boxBitMask: boxBitMask,
                numeralValue: numeralValue,
                isTitle: isTitle,
              ),
          createCompanionCallback:
              ({
                required String workId,
                required int idx,
                required String word,
                required String sourceReference,
                i0.Value<i5.ProperNounState?> properNounState =
                    const i0.Value.absent(),
                required int tokenType,
                required int sentenceIdx,
                i0.Value<int?> wordIdx = const i0.Value.absent(),
                i0.Value<String?> enclitic = const i0.Value.absent(),
                i0.Value<String?> expansion = const i0.Value.absent(),
                required String macronizedWord,
                required int uncertaintyBitMask,
                i0.Value<int> ictusBitMask = const i0.Value.absent(),
                i0.Value<int> italicBitMask = const i0.Value.absent(),
                i0.Value<int> boldBitMask = const i0.Value.absent(),
                i0.Value<int> overlineBitMask = const i0.Value.absent(),
                i0.Value<int> boxBitMask = const i0.Value.absent(),
                i0.Value<int?> numeralValue = const i0.Value.absent(),
                i0.Value<bool> isTitle = const i0.Value.absent(),
              }) => i1.WorkContentsCompanion.insert(
                workId: workId,
                idx: idx,
                word: word,
                sourceReference: sourceReference,
                properNounState: properNounState,
                tokenType: tokenType,
                sentenceIdx: sentenceIdx,
                wordIdx: wordIdx,
                enclitic: enclitic,
                expansion: expansion,
                macronizedWord: macronizedWord,
                uncertaintyBitMask: uncertaintyBitMask,
                ictusBitMask: ictusBitMask,
                italicBitMask: italicBitMask,
                boldBitMask: boldBitMask,
                overlineBitMask: overlineBitMask,
                boxBitMask: boxBitMask,
                numeralValue: numeralValue,
                isTitle: isTitle,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.WorkContents, i1.WorkContent>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.WorkContents,
                    i1.WorkContent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $WorkContentsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.WorkContents,
      i1.WorkContent,
      i1.$WorkContentsFilterComposer,
      i1.$WorkContentsOrderingComposer,
      i1.$WorkContentsAnnotationComposer,
      $WorkContentsCreateCompanionBuilder,
      $WorkContentsUpdateCompanionBuilder,
      (
        i1.WorkContent,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.WorkContents,
          i1.WorkContent
        >,
      ),
      i1.WorkContent,
      i0.PrefetchHooks Function()
    >;
typedef $WorkContentSubdivisionsCreateCompanionBuilder =
    i1.WorkContentSubdivisionsCompanion Function({
      required String workId,
      required String node,
      required i6.SubdivisionType typ,
      required int cnt,
      required String name,
      i0.Value<String?> parent,
      required int fromIndex,
      required int toIndex,
      i0.Value<String?> editionLabel,
    });
typedef $WorkContentSubdivisionsUpdateCompanionBuilder =
    i1.WorkContentSubdivisionsCompanion Function({
      i0.Value<String> workId,
      i0.Value<String> node,
      i0.Value<i6.SubdivisionType> typ,
      i0.Value<int> cnt,
      i0.Value<String> name,
      i0.Value<String?> parent,
      i0.Value<int> fromIndex,
      i0.Value<int> toIndex,
      i0.Value<String?> editionLabel,
    });

class $WorkContentSubdivisionsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentSubdivisions> {
  $WorkContentSubdivisionsFilterComposer({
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

  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List> get node =>
      $composableBuilder(
        column: $table.node,
        builder: (column) => i0.ColumnWithTypeConverterFilters(column),
      );

  i0.ColumnWithTypeConverterFilters<
    i6.SubdivisionType,
    i6.SubdivisionType,
    String
  >
  get typ => $composableBuilder(
    column: $table.typ,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnFilters<int> get cnt => $composableBuilder(
    column: $table.cnt,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnWithTypeConverterFilters<String?, String, i2.Uint8List> get parent =>
      $composableBuilder(
        column: $table.parent,
        builder: (column) => i0.ColumnWithTypeConverterFilters(column),
      );

  i0.ColumnFilters<int> get fromIndex => $composableBuilder(
    column: $table.fromIndex,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get toIndex => $composableBuilder(
    column: $table.toIndex,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get editionLabel => $composableBuilder(
    column: $table.editionLabel,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $WorkContentSubdivisionsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentSubdivisions> {
  $WorkContentSubdivisionsOrderingComposer({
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

  i0.ColumnOrderings<i2.Uint8List> get node => $composableBuilder(
    column: $table.node,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get typ => $composableBuilder(
    column: $table.typ,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get cnt => $composableBuilder(
    column: $table.cnt,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<i2.Uint8List> get parent => $composableBuilder(
    column: $table.parent,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get fromIndex => $composableBuilder(
    column: $table.fromIndex,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get toIndex => $composableBuilder(
    column: $table.toIndex,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get editionLabel => $composableBuilder(
    column: $table.editionLabel,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $WorkContentSubdivisionsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentSubdivisions> {
  $WorkContentSubdivisionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get workId =>
      $composableBuilder(column: $table.workId, builder: (column) => column);

  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get node =>
      $composableBuilder(column: $table.node, builder: (column) => column);

  i0.GeneratedColumnWithTypeConverter<i6.SubdivisionType, String> get typ =>
      $composableBuilder(column: $table.typ, builder: (column) => column);

  i0.GeneratedColumn<int> get cnt =>
      $composableBuilder(column: $table.cnt, builder: (column) => column);

  i0.GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List> get parent =>
      $composableBuilder(column: $table.parent, builder: (column) => column);

  i0.GeneratedColumn<int> get fromIndex =>
      $composableBuilder(column: $table.fromIndex, builder: (column) => column);

  i0.GeneratedColumn<int> get toIndex =>
      $composableBuilder(column: $table.toIndex, builder: (column) => column);

  i0.GeneratedColumn<String> get editionLabel => $composableBuilder(
    column: $table.editionLabel,
    builder: (column) => column,
  );
}

class $WorkContentSubdivisionsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.WorkContentSubdivisions,
          i1.WorkContentSubdivision,
          i1.$WorkContentSubdivisionsFilterComposer,
          i1.$WorkContentSubdivisionsOrderingComposer,
          i1.$WorkContentSubdivisionsAnnotationComposer,
          $WorkContentSubdivisionsCreateCompanionBuilder,
          $WorkContentSubdivisionsUpdateCompanionBuilder,
          (
            i1.WorkContentSubdivision,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.WorkContentSubdivisions,
              i1.WorkContentSubdivision
            >,
          ),
          i1.WorkContentSubdivision,
          i0.PrefetchHooks Function()
        > {
  $WorkContentSubdivisionsTableManager(
    i0.GeneratedDatabase db,
    i1.WorkContentSubdivisions table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$WorkContentSubdivisionsFilterComposer($db: db, $table: table),
          createOrderingComposer: () => i1
              .$WorkContentSubdivisionsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$WorkContentSubdivisionsAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> workId = const i0.Value.absent(),
                i0.Value<String> node = const i0.Value.absent(),
                i0.Value<i6.SubdivisionType> typ = const i0.Value.absent(),
                i0.Value<int> cnt = const i0.Value.absent(),
                i0.Value<String> name = const i0.Value.absent(),
                i0.Value<String?> parent = const i0.Value.absent(),
                i0.Value<int> fromIndex = const i0.Value.absent(),
                i0.Value<int> toIndex = const i0.Value.absent(),
                i0.Value<String?> editionLabel = const i0.Value.absent(),
              }) => i1.WorkContentSubdivisionsCompanion(
                workId: workId,
                node: node,
                typ: typ,
                cnt: cnt,
                name: name,
                parent: parent,
                fromIndex: fromIndex,
                toIndex: toIndex,
                editionLabel: editionLabel,
              ),
          createCompanionCallback:
              ({
                required String workId,
                required String node,
                required i6.SubdivisionType typ,
                required int cnt,
                required String name,
                i0.Value<String?> parent = const i0.Value.absent(),
                required int fromIndex,
                required int toIndex,
                i0.Value<String?> editionLabel = const i0.Value.absent(),
              }) => i1.WorkContentSubdivisionsCompanion.insert(
                workId: workId,
                node: node,
                typ: typ,
                cnt: cnt,
                name: name,
                parent: parent,
                fromIndex: fromIndex,
                toIndex: toIndex,
                editionLabel: editionLabel,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.WorkContentSubdivisions,
                    i1.WorkContentSubdivision
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.WorkContentSubdivisions,
                    i1.WorkContentSubdivision
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $WorkContentSubdivisionsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.WorkContentSubdivisions,
      i1.WorkContentSubdivision,
      i1.$WorkContentSubdivisionsFilterComposer,
      i1.$WorkContentSubdivisionsOrderingComposer,
      i1.$WorkContentSubdivisionsAnnotationComposer,
      $WorkContentSubdivisionsCreateCompanionBuilder,
      $WorkContentSubdivisionsUpdateCompanionBuilder,
      (
        i1.WorkContentSubdivision,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.WorkContentSubdivisions,
          i1.WorkContentSubdivision
        >,
      ),
      i1.WorkContentSubdivision,
      i0.PrefetchHooks Function()
    >;
typedef $WorkContentSupplementaryCreateCompanionBuilder =
    i1.WorkContentSupplementaryCompanion Function({
      required String workId,
      required String typ,
      required int cnt,
      required int fromIndex,
      required int toIndex,
      required String val,
    });
typedef $WorkContentSupplementaryUpdateCompanionBuilder =
    i1.WorkContentSupplementaryCompanion Function({
      i0.Value<String> workId,
      i0.Value<String> typ,
      i0.Value<int> cnt,
      i0.Value<int> fromIndex,
      i0.Value<int> toIndex,
      i0.Value<String> val,
    });

class $WorkContentSupplementaryFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentSupplementary> {
  $WorkContentSupplementaryFilterComposer({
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

  i0.ColumnFilters<String> get typ => $composableBuilder(
    column: $table.typ,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get cnt => $composableBuilder(
    column: $table.cnt,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get fromIndex => $composableBuilder(
    column: $table.fromIndex,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get toIndex => $composableBuilder(
    column: $table.toIndex,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get val => $composableBuilder(
    column: $table.val,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $WorkContentSupplementaryOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentSupplementary> {
  $WorkContentSupplementaryOrderingComposer({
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

  i0.ColumnOrderings<String> get typ => $composableBuilder(
    column: $table.typ,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get cnt => $composableBuilder(
    column: $table.cnt,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get fromIndex => $composableBuilder(
    column: $table.fromIndex,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get toIndex => $composableBuilder(
    column: $table.toIndex,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get val => $composableBuilder(
    column: $table.val,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $WorkContentSupplementaryAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentSupplementary> {
  $WorkContentSupplementaryAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get workId =>
      $composableBuilder(column: $table.workId, builder: (column) => column);

  i0.GeneratedColumn<String> get typ =>
      $composableBuilder(column: $table.typ, builder: (column) => column);

  i0.GeneratedColumn<int> get cnt =>
      $composableBuilder(column: $table.cnt, builder: (column) => column);

  i0.GeneratedColumn<int> get fromIndex =>
      $composableBuilder(column: $table.fromIndex, builder: (column) => column);

  i0.GeneratedColumn<int> get toIndex =>
      $composableBuilder(column: $table.toIndex, builder: (column) => column);

  i0.GeneratedColumn<String> get val =>
      $composableBuilder(column: $table.val, builder: (column) => column);
}

class $WorkContentSupplementaryTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.WorkContentSupplementary,
          i1.WorkContentSupplementaryData,
          i1.$WorkContentSupplementaryFilterComposer,
          i1.$WorkContentSupplementaryOrderingComposer,
          i1.$WorkContentSupplementaryAnnotationComposer,
          $WorkContentSupplementaryCreateCompanionBuilder,
          $WorkContentSupplementaryUpdateCompanionBuilder,
          (
            i1.WorkContentSupplementaryData,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.WorkContentSupplementary,
              i1.WorkContentSupplementaryData
            >,
          ),
          i1.WorkContentSupplementaryData,
          i0.PrefetchHooks Function()
        > {
  $WorkContentSupplementaryTableManager(
    i0.GeneratedDatabase db,
    i1.WorkContentSupplementary table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => i1
              .$WorkContentSupplementaryFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$WorkContentSupplementaryOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$WorkContentSupplementaryAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> workId = const i0.Value.absent(),
                i0.Value<String> typ = const i0.Value.absent(),
                i0.Value<int> cnt = const i0.Value.absent(),
                i0.Value<int> fromIndex = const i0.Value.absent(),
                i0.Value<int> toIndex = const i0.Value.absent(),
                i0.Value<String> val = const i0.Value.absent(),
              }) => i1.WorkContentSupplementaryCompanion(
                workId: workId,
                typ: typ,
                cnt: cnt,
                fromIndex: fromIndex,
                toIndex: toIndex,
                val: val,
              ),
          createCompanionCallback:
              ({
                required String workId,
                required String typ,
                required int cnt,
                required int fromIndex,
                required int toIndex,
                required String val,
              }) => i1.WorkContentSupplementaryCompanion.insert(
                workId: workId,
                typ: typ,
                cnt: cnt,
                fromIndex: fromIndex,
                toIndex: toIndex,
                val: val,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.WorkContentSupplementary,
                    i1.WorkContentSupplementaryData
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.WorkContentSupplementary,
                    i1.WorkContentSupplementaryData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $WorkContentSupplementaryProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.WorkContentSupplementary,
      i1.WorkContentSupplementaryData,
      i1.$WorkContentSupplementaryFilterComposer,
      i1.$WorkContentSupplementaryOrderingComposer,
      i1.$WorkContentSupplementaryAnnotationComposer,
      $WorkContentSupplementaryCreateCompanionBuilder,
      $WorkContentSupplementaryUpdateCompanionBuilder,
      (
        i1.WorkContentSupplementaryData,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.WorkContentSupplementary,
          i1.WorkContentSupplementaryData
        >,
      ),
      i1.WorkContentSupplementaryData,
      i0.PrefetchHooks Function()
    >;
typedef $WorkContentRomanDaysCreateCompanionBuilder =
    i1.WorkContentRomanDaysCompanion Function({
      required String workId,
      required int fromIndex,
      required int toIndex,
      required int position,
      required String reference,
      i0.Value<int?> referenceMonth,
      required int offsetDays,
      i0.Value<int?> month,
      i0.Value<int?> dayOfMonth,
      required bool isApproximate,
      required bool isAnAlternative,
    });
typedef $WorkContentRomanDaysUpdateCompanionBuilder =
    i1.WorkContentRomanDaysCompanion Function({
      i0.Value<String> workId,
      i0.Value<int> fromIndex,
      i0.Value<int> toIndex,
      i0.Value<int> position,
      i0.Value<String> reference,
      i0.Value<int?> referenceMonth,
      i0.Value<int> offsetDays,
      i0.Value<int?> month,
      i0.Value<int?> dayOfMonth,
      i0.Value<bool> isApproximate,
      i0.Value<bool> isAnAlternative,
    });

class $WorkContentRomanDaysFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentRomanDays> {
  $WorkContentRomanDaysFilterComposer({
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

  i0.ColumnFilters<int> get fromIndex => $composableBuilder(
    column: $table.fromIndex,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get toIndex => $composableBuilder(
    column: $table.toIndex,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get referenceMonth => $composableBuilder(
    column: $table.referenceMonth,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get offsetDays => $composableBuilder(
    column: $table.offsetDays,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<bool> get isApproximate => $composableBuilder(
    column: $table.isApproximate,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<bool> get isAnAlternative => $composableBuilder(
    column: $table.isAnAlternative,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $WorkContentRomanDaysOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentRomanDays> {
  $WorkContentRomanDaysOrderingComposer({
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

  i0.ColumnOrderings<int> get fromIndex => $composableBuilder(
    column: $table.fromIndex,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get toIndex => $composableBuilder(
    column: $table.toIndex,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get referenceMonth => $composableBuilder(
    column: $table.referenceMonth,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get offsetDays => $composableBuilder(
    column: $table.offsetDays,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<bool> get isApproximate => $composableBuilder(
    column: $table.isApproximate,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<bool> get isAnAlternative => $composableBuilder(
    column: $table.isAnAlternative,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $WorkContentRomanDaysAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkContentRomanDays> {
  $WorkContentRomanDaysAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get workId =>
      $composableBuilder(column: $table.workId, builder: (column) => column);

  i0.GeneratedColumn<int> get fromIndex =>
      $composableBuilder(column: $table.fromIndex, builder: (column) => column);

  i0.GeneratedColumn<int> get toIndex =>
      $composableBuilder(column: $table.toIndex, builder: (column) => column);

  i0.GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  i0.GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  i0.GeneratedColumn<int> get referenceMonth => $composableBuilder(
    column: $table.referenceMonth,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get offsetDays => $composableBuilder(
    column: $table.offsetDays,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  i0.GeneratedColumn<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => column,
  );

  i0.GeneratedColumn<bool> get isApproximate => $composableBuilder(
    column: $table.isApproximate,
    builder: (column) => column,
  );

  i0.GeneratedColumn<bool> get isAnAlternative => $composableBuilder(
    column: $table.isAnAlternative,
    builder: (column) => column,
  );
}

class $WorkContentRomanDaysTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.WorkContentRomanDays,
          i1.WorkContentRomanDay,
          i1.$WorkContentRomanDaysFilterComposer,
          i1.$WorkContentRomanDaysOrderingComposer,
          i1.$WorkContentRomanDaysAnnotationComposer,
          $WorkContentRomanDaysCreateCompanionBuilder,
          $WorkContentRomanDaysUpdateCompanionBuilder,
          (
            i1.WorkContentRomanDay,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.WorkContentRomanDays,
              i1.WorkContentRomanDay
            >,
          ),
          i1.WorkContentRomanDay,
          i0.PrefetchHooks Function()
        > {
  $WorkContentRomanDaysTableManager(
    i0.GeneratedDatabase db,
    i1.WorkContentRomanDays table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$WorkContentRomanDaysFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$WorkContentRomanDaysOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => i1
              .$WorkContentRomanDaysAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> workId = const i0.Value.absent(),
                i0.Value<int> fromIndex = const i0.Value.absent(),
                i0.Value<int> toIndex = const i0.Value.absent(),
                i0.Value<int> position = const i0.Value.absent(),
                i0.Value<String> reference = const i0.Value.absent(),
                i0.Value<int?> referenceMonth = const i0.Value.absent(),
                i0.Value<int> offsetDays = const i0.Value.absent(),
                i0.Value<int?> month = const i0.Value.absent(),
                i0.Value<int?> dayOfMonth = const i0.Value.absent(),
                i0.Value<bool> isApproximate = const i0.Value.absent(),
                i0.Value<bool> isAnAlternative = const i0.Value.absent(),
              }) => i1.WorkContentRomanDaysCompanion(
                workId: workId,
                fromIndex: fromIndex,
                toIndex: toIndex,
                position: position,
                reference: reference,
                referenceMonth: referenceMonth,
                offsetDays: offsetDays,
                month: month,
                dayOfMonth: dayOfMonth,
                isApproximate: isApproximate,
                isAnAlternative: isAnAlternative,
              ),
          createCompanionCallback:
              ({
                required String workId,
                required int fromIndex,
                required int toIndex,
                required int position,
                required String reference,
                i0.Value<int?> referenceMonth = const i0.Value.absent(),
                required int offsetDays,
                i0.Value<int?> month = const i0.Value.absent(),
                i0.Value<int?> dayOfMonth = const i0.Value.absent(),
                required bool isApproximate,
                required bool isAnAlternative,
              }) => i1.WorkContentRomanDaysCompanion.insert(
                workId: workId,
                fromIndex: fromIndex,
                toIndex: toIndex,
                position: position,
                reference: reference,
                referenceMonth: referenceMonth,
                offsetDays: offsetDays,
                month: month,
                dayOfMonth: dayOfMonth,
                isApproximate: isApproximate,
                isAnAlternative: isAnAlternative,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.WorkContentRomanDays, i1.WorkContentRomanDay>(
                    table,
                  ),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.WorkContentRomanDays,
                    i1.WorkContentRomanDay
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $WorkContentRomanDaysProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.WorkContentRomanDays,
      i1.WorkContentRomanDay,
      i1.$WorkContentRomanDaysFilterComposer,
      i1.$WorkContentRomanDaysOrderingComposer,
      i1.$WorkContentRomanDaysAnnotationComposer,
      $WorkContentRomanDaysCreateCompanionBuilder,
      $WorkContentRomanDaysUpdateCompanionBuilder,
      (
        i1.WorkContentRomanDay,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.WorkContentRomanDays,
          i1.WorkContentRomanDay
        >,
      ),
      i1.WorkContentRomanDay,
      i0.PrefetchHooks Function()
    >;
typedef $UnambiguousMacronizationsCreateCompanionBuilder =
    i1.UnambiguousMacronizationsCompanion Function({
      required String word,
      required String macronizedWord,
    });
typedef $UnambiguousMacronizationsUpdateCompanionBuilder =
    i1.UnambiguousMacronizationsCompanion Function({
      i0.Value<String> word,
      i0.Value<String> macronizedWord,
    });

class $UnambiguousMacronizationsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.UnambiguousMacronizations> {
  $UnambiguousMacronizationsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $UnambiguousMacronizationsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.UnambiguousMacronizations> {
  $UnambiguousMacronizationsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<String> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $UnambiguousMacronizationsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.UnambiguousMacronizations> {
  $UnambiguousMacronizationsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  i0.GeneratedColumn<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => column,
  );
}

class $UnambiguousMacronizationsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.UnambiguousMacronizations,
          i1.UnambiguousMacronization,
          i1.$UnambiguousMacronizationsFilterComposer,
          i1.$UnambiguousMacronizationsOrderingComposer,
          i1.$UnambiguousMacronizationsAnnotationComposer,
          $UnambiguousMacronizationsCreateCompanionBuilder,
          $UnambiguousMacronizationsUpdateCompanionBuilder,
          (
            i1.UnambiguousMacronization,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.UnambiguousMacronizations,
              i1.UnambiguousMacronization
            >,
          ),
          i1.UnambiguousMacronization,
          i0.PrefetchHooks Function()
        > {
  $UnambiguousMacronizationsTableManager(
    i0.GeneratedDatabase db,
    i1.UnambiguousMacronizations table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => i1
              .$UnambiguousMacronizationsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$UnambiguousMacronizationsOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              i1.$UnambiguousMacronizationsAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                i0.Value<String> word = const i0.Value.absent(),
                i0.Value<String> macronizedWord = const i0.Value.absent(),
              }) => i1.UnambiguousMacronizationsCompanion(
                word: word,
                macronizedWord: macronizedWord,
              ),
          createCompanionCallback:
              ({required String word, required String macronizedWord}) =>
                  i1.UnambiguousMacronizationsCompanion.insert(
                    word: word,
                    macronizedWord: macronizedWord,
                  ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    i1.UnambiguousMacronizations,
                    i1.UnambiguousMacronization
                  >(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.UnambiguousMacronizations,
                    i1.UnambiguousMacronization
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $UnambiguousMacronizationsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.UnambiguousMacronizations,
      i1.UnambiguousMacronization,
      i1.$UnambiguousMacronizationsFilterComposer,
      i1.$UnambiguousMacronizationsOrderingComposer,
      i1.$UnambiguousMacronizationsAnnotationComposer,
      $UnambiguousMacronizationsCreateCompanionBuilder,
      $UnambiguousMacronizationsUpdateCompanionBuilder,
      (
        i1.UnambiguousMacronization,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.UnambiguousMacronizations,
          i1.UnambiguousMacronization
        >,
      ),
      i1.UnambiguousMacronization,
      i0.PrefetchHooks Function()
    >;
typedef $WorkMacronizationsCreateCompanionBuilder =
    i1.WorkMacronizationsCompanion Function({
      required String workId,
      required int idx,
      required String macronizedWord,
      required int uncertaintyBitMask,
    });
typedef $WorkMacronizationsUpdateCompanionBuilder =
    i1.WorkMacronizationsCompanion Function({
      i0.Value<String> workId,
      i0.Value<int> idx,
      i0.Value<String> macronizedWord,
      i0.Value<int> uncertaintyBitMask,
    });

class $WorkMacronizationsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkMacronizations> {
  $WorkMacronizationsFilterComposer({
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

  i0.ColumnFilters<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get uncertaintyBitMask => $composableBuilder(
    column: $table.uncertaintyBitMask,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $WorkMacronizationsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkMacronizations> {
  $WorkMacronizationsOrderingComposer({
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

  i0.ColumnOrderings<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get uncertaintyBitMask => $composableBuilder(
    column: $table.uncertaintyBitMask,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $WorkMacronizationsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.WorkMacronizations> {
  $WorkMacronizationsAnnotationComposer({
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

  i0.GeneratedColumn<String> get macronizedWord => $composableBuilder(
    column: $table.macronizedWord,
    builder: (column) => column,
  );

  i0.GeneratedColumn<int> get uncertaintyBitMask => $composableBuilder(
    column: $table.uncertaintyBitMask,
    builder: (column) => column,
  );
}

class $WorkMacronizationsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.WorkMacronizations,
          i1.WorkMacronization,
          i1.$WorkMacronizationsFilterComposer,
          i1.$WorkMacronizationsOrderingComposer,
          i1.$WorkMacronizationsAnnotationComposer,
          $WorkMacronizationsCreateCompanionBuilder,
          $WorkMacronizationsUpdateCompanionBuilder,
          (
            i1.WorkMacronization,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.WorkMacronizations,
              i1.WorkMacronization
            >,
          ),
          i1.WorkMacronization,
          i0.PrefetchHooks Function()
        > {
  $WorkMacronizationsTableManager(
    i0.GeneratedDatabase db,
    i1.WorkMacronizations table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$WorkMacronizationsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$WorkMacronizationsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$WorkMacronizationsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> workId = const i0.Value.absent(),
                i0.Value<int> idx = const i0.Value.absent(),
                i0.Value<String> macronizedWord = const i0.Value.absent(),
                i0.Value<int> uncertaintyBitMask = const i0.Value.absent(),
              }) => i1.WorkMacronizationsCompanion(
                workId: workId,
                idx: idx,
                macronizedWord: macronizedWord,
                uncertaintyBitMask: uncertaintyBitMask,
              ),
          createCompanionCallback:
              ({
                required String workId,
                required int idx,
                required String macronizedWord,
                required int uncertaintyBitMask,
              }) => i1.WorkMacronizationsCompanion.insert(
                workId: workId,
                idx: idx,
                macronizedWord: macronizedWord,
                uncertaintyBitMask: uncertaintyBitMask,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.WorkMacronizations, i1.WorkMacronization>(
                    table,
                  ),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.WorkMacronizations,
                    i1.WorkMacronization
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $WorkMacronizationsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.WorkMacronizations,
      i1.WorkMacronization,
      i1.$WorkMacronizationsFilterComposer,
      i1.$WorkMacronizationsOrderingComposer,
      i1.$WorkMacronizationsAnnotationComposer,
      $WorkMacronizationsCreateCompanionBuilder,
      $WorkMacronizationsUpdateCompanionBuilder,
      (
        i1.WorkMacronization,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.WorkMacronizations,
          i1.WorkMacronization
        >,
      ),
      i1.WorkMacronization,
      i0.PrefetchHooks Function()
    >;
typedef $AuthorsAndWorksCreateCompanionBuilder =
    i1.AuthorsAndWorksCompanion Function({
      required String authorId,
      required String workId,
    });
typedef $AuthorsAndWorksUpdateCompanionBuilder =
    i1.AuthorsAndWorksCompanion Function({
      i0.Value<String> authorId,
      i0.Value<String> workId,
    });

class $AuthorsAndWorksFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.AuthorsAndWorks> {
  $AuthorsAndWorksFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List>
  get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => i0.ColumnWithTypeConverterFilters(column),
  );

  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List> get workId =>
      $composableBuilder(
        column: $table.workId,
        builder: (column) => i0.ColumnWithTypeConverterFilters(column),
      );
}

class $AuthorsAndWorksOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.AuthorsAndWorks> {
  $AuthorsAndWorksOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<i2.Uint8List> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<i2.Uint8List> get workId => $composableBuilder(
    column: $table.workId,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $AuthorsAndWorksAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.AuthorsAndWorks> {
  $AuthorsAndWorksAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get workId =>
      $composableBuilder(column: $table.workId, builder: (column) => column);
}

class $AuthorsAndWorksTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.AuthorsAndWorks,
          i1.AuthorsAndWork,
          i1.$AuthorsAndWorksFilterComposer,
          i1.$AuthorsAndWorksOrderingComposer,
          i1.$AuthorsAndWorksAnnotationComposer,
          $AuthorsAndWorksCreateCompanionBuilder,
          $AuthorsAndWorksUpdateCompanionBuilder,
          (
            i1.AuthorsAndWork,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.AuthorsAndWorks,
              i1.AuthorsAndWork
            >,
          ),
          i1.AuthorsAndWork,
          i0.PrefetchHooks Function()
        > {
  $AuthorsAndWorksTableManager(
    i0.GeneratedDatabase db,
    i1.AuthorsAndWorks table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$AuthorsAndWorksFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$AuthorsAndWorksOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$AuthorsAndWorksAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            i0.Value<String> authorId = const i0.Value.absent(),
            i0.Value<String> workId = const i0.Value.absent(),
          }) => i1.AuthorsAndWorksCompanion(authorId: authorId, workId: workId),
          createCompanionCallback:
              ({required String authorId, required String workId}) =>
                  i1.AuthorsAndWorksCompanion.insert(
                    authorId: authorId,
                    workId: workId,
                  ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.AuthorsAndWorks, i1.AuthorsAndWork>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.AuthorsAndWorks,
                    i1.AuthorsAndWork
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $AuthorsAndWorksProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.AuthorsAndWorks,
      i1.AuthorsAndWork,
      i1.$AuthorsAndWorksFilterComposer,
      i1.$AuthorsAndWorksOrderingComposer,
      i1.$AuthorsAndWorksAnnotationComposer,
      $AuthorsAndWorksCreateCompanionBuilder,
      $AuthorsAndWorksUpdateCompanionBuilder,
      (
        i1.AuthorsAndWork,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.AuthorsAndWorks,
          i1.AuthorsAndWork
        >,
      ),
      i1.AuthorsAndWork,
      i0.PrefetchHooks Function()
    >;
typedef $InstalledEditionsCreateCompanionBuilder =
    i1.InstalledEditionsCompanion Function({
      required String workId,
      required String workUrn,
      required String editionUrn,
      i0.Value<String?> zipSha256,
      required int revision,
    });
typedef $InstalledEditionsUpdateCompanionBuilder =
    i1.InstalledEditionsCompanion Function({
      i0.Value<String> workId,
      i0.Value<String> workUrn,
      i0.Value<String> editionUrn,
      i0.Value<String?> zipSha256,
      i0.Value<int> revision,
    });

class $InstalledEditionsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.InstalledEditions> {
  $InstalledEditionsFilterComposer({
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

  i0.ColumnFilters<String> get workUrn => $composableBuilder(
    column: $table.workUrn,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get editionUrn => $composableBuilder(
    column: $table.editionUrn,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<String> get zipSha256 => $composableBuilder(
    column: $table.zipSha256,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnFilters<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $InstalledEditionsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.InstalledEditions> {
  $InstalledEditionsOrderingComposer({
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

  i0.ColumnOrderings<String> get workUrn => $composableBuilder(
    column: $table.workUrn,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get editionUrn => $composableBuilder(
    column: $table.editionUrn,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get zipSha256 => $composableBuilder(
    column: $table.zipSha256,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $InstalledEditionsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.InstalledEditions> {
  $InstalledEditionsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get workId =>
      $composableBuilder(column: $table.workId, builder: (column) => column);

  i0.GeneratedColumn<String> get workUrn =>
      $composableBuilder(column: $table.workUrn, builder: (column) => column);

  i0.GeneratedColumn<String> get editionUrn => $composableBuilder(
    column: $table.editionUrn,
    builder: (column) => column,
  );

  i0.GeneratedColumn<String> get zipSha256 =>
      $composableBuilder(column: $table.zipSha256, builder: (column) => column);

  i0.GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);
}

class $InstalledEditionsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.InstalledEditions,
          i1.InstalledEdition,
          i1.$InstalledEditionsFilterComposer,
          i1.$InstalledEditionsOrderingComposer,
          i1.$InstalledEditionsAnnotationComposer,
          $InstalledEditionsCreateCompanionBuilder,
          $InstalledEditionsUpdateCompanionBuilder,
          (
            i1.InstalledEdition,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.InstalledEditions,
              i1.InstalledEdition
            >,
          ),
          i1.InstalledEdition,
          i0.PrefetchHooks Function()
        > {
  $InstalledEditionsTableManager(
    i0.GeneratedDatabase db,
    i1.InstalledEditions table,
  ) : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$InstalledEditionsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$InstalledEditionsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$InstalledEditionsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<String> workId = const i0.Value.absent(),
                i0.Value<String> workUrn = const i0.Value.absent(),
                i0.Value<String> editionUrn = const i0.Value.absent(),
                i0.Value<String?> zipSha256 = const i0.Value.absent(),
                i0.Value<int> revision = const i0.Value.absent(),
              }) => i1.InstalledEditionsCompanion(
                workId: workId,
                workUrn: workUrn,
                editionUrn: editionUrn,
                zipSha256: zipSha256,
                revision: revision,
              ),
          createCompanionCallback:
              ({
                required String workId,
                required String workUrn,
                required String editionUrn,
                i0.Value<String?> zipSha256 = const i0.Value.absent(),
                required int revision,
              }) => i1.InstalledEditionsCompanion.insert(
                workId: workId,
                workUrn: workUrn,
                editionUrn: editionUrn,
                zipSha256: zipSha256,
                revision: revision,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.InstalledEditions, i1.InstalledEdition>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.InstalledEditions,
                    i1.InstalledEdition
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $InstalledEditionsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.InstalledEditions,
      i1.InstalledEdition,
      i1.$InstalledEditionsFilterComposer,
      i1.$InstalledEditionsOrderingComposer,
      i1.$InstalledEditionsAnnotationComposer,
      $InstalledEditionsCreateCompanionBuilder,
      $InstalledEditionsUpdateCompanionBuilder,
      (
        i1.InstalledEdition,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.InstalledEditions,
          i1.InstalledEdition
        >,
      ),
      i1.InstalledEdition,
      i0.PrefetchHooks Function()
    >;
typedef $RemovedWorksCreateCompanionBuilder =
    i1.RemovedWorksCompanion Function({required String workUrn});
typedef $RemovedWorksUpdateCompanionBuilder =
    i1.RemovedWorksCompanion Function({i0.Value<String> workUrn});

class $RemovedWorksFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.RemovedWorks> {
  $RemovedWorksFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<String> get workUrn => $composableBuilder(
    column: $table.workUrn,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $RemovedWorksOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.RemovedWorks> {
  $RemovedWorksOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<String> get workUrn => $composableBuilder(
    column: $table.workUrn,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $RemovedWorksAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.RemovedWorks> {
  $RemovedWorksAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<String> get workUrn =>
      $composableBuilder(column: $table.workUrn, builder: (column) => column);
}

class $RemovedWorksTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.RemovedWorks,
          i1.RemovedWork,
          i1.$RemovedWorksFilterComposer,
          i1.$RemovedWorksOrderingComposer,
          i1.$RemovedWorksAnnotationComposer,
          $RemovedWorksCreateCompanionBuilder,
          $RemovedWorksUpdateCompanionBuilder,
          (
            i1.RemovedWork,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.RemovedWorks,
              i1.RemovedWork
            >,
          ),
          i1.RemovedWork,
          i0.PrefetchHooks Function()
        > {
  $RemovedWorksTableManager(i0.GeneratedDatabase db, i1.RemovedWorks table)
    : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$RemovedWorksFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$RemovedWorksOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$RemovedWorksAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            i0.Value<String> workUrn = const i0.Value.absent(),
          }) => i1.RemovedWorksCompanion(workUrn: workUrn),
          createCompanionCallback: ({required String workUrn}) =>
              i1.RemovedWorksCompanion.insert(workUrn: workUrn),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.RemovedWorks, i1.RemovedWork>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.RemovedWorks,
                    i1.RemovedWork
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $RemovedWorksProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.RemovedWorks,
      i1.RemovedWork,
      i1.$RemovedWorksFilterComposer,
      i1.$RemovedWorksOrderingComposer,
      i1.$RemovedWorksAnnotationComposer,
      $RemovedWorksCreateCompanionBuilder,
      $RemovedWorksUpdateCompanionBuilder,
      (
        i1.RemovedWork,
        i0.BaseReferences<
          i0.GeneratedDatabase,
          i1.RemovedWorks,
          i1.RemovedWork
        >,
      ),
      i1.RemovedWork,
      i0.PrefetchHooks Function()
    >;
typedef $EditionIdsCreateCompanionBuilder = i1.EditionIdsCompanion Function({
  i0.Value<int> ordinal,
  required String id,
  required String workUrn,
});
typedef $EditionIdsUpdateCompanionBuilder = i1.EditionIdsCompanion Function({
  i0.Value<int> ordinal,
  i0.Value<String> id,
  i0.Value<String> workUrn,
});

class $EditionIdsFilterComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.EditionIds> {
  $EditionIdsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnFilters<int> get ordinal => $composableBuilder(
    column: $table.ordinal,
    builder: (column) => i0.ColumnFilters(column),
  );

  i0.ColumnWithTypeConverterFilters<String, String, i2.Uint8List> get id =>
      $composableBuilder(
        column: $table.id,
        builder: (column) => i0.ColumnWithTypeConverterFilters(column),
      );

  i0.ColumnFilters<String> get workUrn => $composableBuilder(
    column: $table.workUrn,
    builder: (column) => i0.ColumnFilters(column),
  );
}

class $EditionIdsOrderingComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.EditionIds> {
  $EditionIdsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.ColumnOrderings<int> get ordinal => $composableBuilder(
    column: $table.ordinal,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<i2.Uint8List> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => i0.ColumnOrderings(column),
  );

  i0.ColumnOrderings<String> get workUrn => $composableBuilder(
    column: $table.workUrn,
    builder: (column) => i0.ColumnOrderings(column),
  );
}

class $EditionIdsAnnotationComposer
    extends i0.Composer<i0.GeneratedDatabase, i1.EditionIds> {
  $EditionIdsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  i0.GeneratedColumn<int> get ordinal =>
      $composableBuilder(column: $table.ordinal, builder: (column) => column);

  i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  i0.GeneratedColumn<String> get workUrn =>
      $composableBuilder(column: $table.workUrn, builder: (column) => column);
}

class $EditionIdsTableManager
    extends
        i0.RootTableManager<
          i0.GeneratedDatabase,
          i1.EditionIds,
          i1.EditionId,
          i1.$EditionIdsFilterComposer,
          i1.$EditionIdsOrderingComposer,
          i1.$EditionIdsAnnotationComposer,
          $EditionIdsCreateCompanionBuilder,
          $EditionIdsUpdateCompanionBuilder,
          (
            i1.EditionId,
            i0.BaseReferences<
              i0.GeneratedDatabase,
              i1.EditionIds,
              i1.EditionId
            >,
          ),
          i1.EditionId,
          i0.PrefetchHooks Function()
        > {
  $EditionIdsTableManager(i0.GeneratedDatabase db, i1.EditionIds table)
    : super(
        i0.TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              i1.$EditionIdsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              i1.$EditionIdsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              i1.$EditionIdsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                i0.Value<int> ordinal = const i0.Value.absent(),
                i0.Value<String> id = const i0.Value.absent(),
                i0.Value<String> workUrn = const i0.Value.absent(),
              }) => i1.EditionIdsCompanion(
                ordinal: ordinal,
                id: id,
                workUrn: workUrn,
              ),
          createCompanionCallback:
              ({
                i0.Value<int> ordinal = const i0.Value.absent(),
                required String id,
                required String workUrn,
              }) => i1.EditionIdsCompanion.insert(
                ordinal: ordinal,
                id: id,
                workUrn: workUrn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<i1.EditionIds, i1.EditionId>(table),
                  i0.BaseReferences<
                    i0.GeneratedDatabase,
                    i1.EditionIds,
                    i1.EditionId
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $EditionIdsProcessedTableManager =
    i0.ProcessedTableManager<
      i0.GeneratedDatabase,
      i1.EditionIds,
      i1.EditionId,
      i1.$EditionIdsFilterComposer,
      i1.$EditionIdsOrderingComposer,
      i1.$EditionIdsAnnotationComposer,
      $EditionIdsCreateCompanionBuilder,
      $EditionIdsUpdateCompanionBuilder,
      (
        i1.EditionId,
        i0.BaseReferences<i0.GeneratedDatabase, i1.EditionIds, i1.EditionId>,
      ),
      i1.EditionId,
      i0.PrefetchHooks Function()
    >;

class Authors extends i0.Table with i0.TableInfo<Authors, i1.Author> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  Authors(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (LENGTH(id) = 16)',
      ).withConverter<String>(i1.Authors.$converterid);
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
  static const i0.VerificationMeta _aboutMeta = const i0.VerificationMeta(
    'about',
  );
  late final i0.GeneratedColumn<String> about = i0.GeneratedColumn<String>(
    'about',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _imageMeta = const i0.VerificationMeta(
    'image',
  );
  late final i0.GeneratedColumn<i2.Uint8List> image =
      i0.GeneratedColumn<i2.Uint8List>(
        'image',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [id, name, about, image];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'Authors';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.Author> instance, {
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
    if (data.containsKey('about')) {
      context.handle(
        _aboutMeta,
        about.isAcceptableOrUnknown(data['about']!, _aboutMeta),
      );
    } else if (isInserting) {
      context.missing(_aboutMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    } else if (isInserting) {
      context.missing(_imageMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {id};
  @override
  i1.Author map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.Author(
      id: i1.Authors.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      about: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}about'],
      )!,
      image: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.blob,
        data['${effectivePrefix}image'],
      )!,
    );
  }

  @override
  Authors createAlias(String alias) {
    return Authors(attachedDatabase, alias);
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

class Author extends i0.DataClass implements i0.Insertable<i1.Author> {
  final String id;
  final String name;
  final String about;

  ///TODO: add check with length range so that it always looks ok from the page
  final i2.Uint8List image;
  const Author({
    required this.id,
    required this.name,
    required this.about,
    required this.image,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['id'] = i0.Variable<i2.Uint8List>(i1.Authors.$converterid.toSql(id));
    }
    map['name'] = i0.Variable<String>(name);
    map['about'] = i0.Variable<String>(about);
    map['image'] = i0.Variable<i2.Uint8List>(image);
    return map;
  }

  i1.AuthorsCompanion toCompanion(bool nullToAbsent) {
    return i1.AuthorsCompanion(
      id: i0.Value(id),
      name: i0.Value(name),
      about: i0.Value(about),
      image: i0.Value(image),
    );
  }

  factory Author.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return Author(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      about: serializer.fromJson<String>(json['about']),
      image: serializer.fromJson<i2.Uint8List>(json['image']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'about': serializer.toJson<String>(about),
      'image': serializer.toJson<i2.Uint8List>(image),
    };
  }

  i1.Author copyWith({
    String? id,
    String? name,
    String? about,
    i2.Uint8List? image,
  }) => i1.Author(
    id: id ?? this.id,
    name: name ?? this.name,
    about: about ?? this.about,
    image: image ?? this.image,
  );
  Author copyWithCompanion(i1.AuthorsCompanion data) {
    return Author(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      about: data.about.present ? data.about.value : this.about,
      image: data.image.present ? data.image.value : this.image,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Author(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('image: $image')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, about, i0.$driftBlobEquality.hash(image));
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.Author &&
          other.id == this.id &&
          other.name == this.name &&
          other.about == this.about &&
          i0.$driftBlobEquality.equals(other.image, this.image));
}

class AuthorsCompanion extends i0.UpdateCompanion<i1.Author> {
  final i0.Value<String> id;
  final i0.Value<String> name;
  final i0.Value<String> about;
  final i0.Value<i2.Uint8List> image;
  const AuthorsCompanion({
    this.id = const i0.Value.absent(),
    this.name = const i0.Value.absent(),
    this.about = const i0.Value.absent(),
    this.image = const i0.Value.absent(),
  });
  AuthorsCompanion.insert({
    required String id,
    required String name,
    required String about,
    required i2.Uint8List image,
  }) : id = i0.Value(id),
       name = i0.Value(name),
       about = i0.Value(about),
       image = i0.Value(image);
  static i0.Insertable<i1.Author> custom({
    i0.Expression<i2.Uint8List>? id,
    i0.Expression<String>? name,
    i0.Expression<String>? about,
    i0.Expression<i2.Uint8List>? image,
  }) {
    return i0.RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (about != null) 'about': about,
      if (image != null) 'image': image,
    });
  }

  i1.AuthorsCompanion copyWith({
    i0.Value<String>? id,
    i0.Value<String>? name,
    i0.Value<String>? about,
    i0.Value<i2.Uint8List>? image,
  }) {
    return i1.AuthorsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      about: about ?? this.about,
      image: image ?? this.image,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (id.present) {
      map['id'] = i0.Variable<i2.Uint8List>(
        i1.Authors.$converterid.toSql(id.value),
      );
    }
    if (name.present) {
      map['name'] = i0.Variable<String>(name.value);
    }
    if (about.present) {
      map['about'] = i0.Variable<String>(about.value);
    }
    if (image.present) {
      map['image'] = i0.Variable<i2.Uint8List>(image.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuthorsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('image: $image')
          ..write(')'))
        .toString();
  }
}

class AuthorAbbreviations extends i0.Table
    with i0.TableInfo<AuthorAbbreviations, i1.AuthorAbbreviation> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  AuthorAbbreviations(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  authorId = i0.GeneratedColumn<i2.Uint8List>(
    'authorId',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  ).withConverter<String>(i1.AuthorAbbreviations.$converterauthorId);
  static const i0.VerificationMeta _idMeta = const i0.VerificationMeta('id');
  late final i0.GeneratedColumn<int> id = i0.GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (id >= 0)',
  );
  static const i0.VerificationMeta _valMeta = const i0.VerificationMeta('val');
  late final i0.GeneratedColumn<String> val = i0.GeneratedColumn<String>(
    'val',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (val LIKE \'%.\')',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [authorId, id, val];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'AuthorAbbreviations';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.AuthorAbbreviation> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('val')) {
      context.handle(
        _valMeta,
        val.isAcceptableOrUnknown(data['val']!, _valMeta),
      );
    } else if (isInserting) {
      context.missing(_valMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {authorId, id};
  @override
  i1.AuthorAbbreviation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.AuthorAbbreviation(
      authorId: i1.AuthorAbbreviations.$converterauthorId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}authorId'],
        )!,
      ),
      id: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      val: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}val'],
      )!,
    );
  }

  @override
  AuthorAbbreviations createAlias(String alias) {
    return AuthorAbbreviations(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterauthorId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (authorId, id)',
    'FOREIGN KEY (authorId) REFERENCES Authors(id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class AuthorAbbreviation extends i0.DataClass
    implements i0.Insertable<i1.AuthorAbbreviation> {
  final String authorId;
  final int id;
  final String val;
  const AuthorAbbreviation({
    required this.authorId,
    required this.id,
    required this.val,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['authorId'] = i0.Variable<i2.Uint8List>(
        i1.AuthorAbbreviations.$converterauthorId.toSql(authorId),
      );
    }
    map['id'] = i0.Variable<int>(id);
    map['val'] = i0.Variable<String>(val);
    return map;
  }

  i1.AuthorAbbreviationsCompanion toCompanion(bool nullToAbsent) {
    return i1.AuthorAbbreviationsCompanion(
      authorId: i0.Value(authorId),
      id: i0.Value(id),
      val: i0.Value(val),
    );
  }

  factory AuthorAbbreviation.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return AuthorAbbreviation(
      authorId: serializer.fromJson<String>(json['authorId']),
      id: serializer.fromJson<int>(json['id']),
      val: serializer.fromJson<String>(json['val']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'authorId': serializer.toJson<String>(authorId),
      'id': serializer.toJson<int>(id),
      'val': serializer.toJson<String>(val),
    };
  }

  i1.AuthorAbbreviation copyWith({String? authorId, int? id, String? val}) =>
      i1.AuthorAbbreviation(
        authorId: authorId ?? this.authorId,
        id: id ?? this.id,
        val: val ?? this.val,
      );
  AuthorAbbreviation copyWithCompanion(i1.AuthorAbbreviationsCompanion data) {
    return AuthorAbbreviation(
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      id: data.id.present ? data.id.value : this.id,
      val: data.val.present ? data.val.value : this.val,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuthorAbbreviation(')
          ..write('authorId: $authorId, ')
          ..write('id: $id, ')
          ..write('val: $val')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(authorId, id, val);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.AuthorAbbreviation &&
          other.authorId == this.authorId &&
          other.id == this.id &&
          other.val == this.val);
}

class AuthorAbbreviationsCompanion
    extends i0.UpdateCompanion<i1.AuthorAbbreviation> {
  final i0.Value<String> authorId;
  final i0.Value<int> id;
  final i0.Value<String> val;
  const AuthorAbbreviationsCompanion({
    this.authorId = const i0.Value.absent(),
    this.id = const i0.Value.absent(),
    this.val = const i0.Value.absent(),
  });
  AuthorAbbreviationsCompanion.insert({
    required String authorId,
    required int id,
    required String val,
  }) : authorId = i0.Value(authorId),
       id = i0.Value(id),
       val = i0.Value(val);
  static i0.Insertable<i1.AuthorAbbreviation> custom({
    i0.Expression<i2.Uint8List>? authorId,
    i0.Expression<int>? id,
    i0.Expression<String>? val,
  }) {
    return i0.RawValuesInsertable({
      if (authorId != null) 'authorId': authorId,
      if (id != null) 'id': id,
      if (val != null) 'val': val,
    });
  }

  i1.AuthorAbbreviationsCompanion copyWith({
    i0.Value<String>? authorId,
    i0.Value<int>? id,
    i0.Value<String>? val,
  }) {
    return i1.AuthorAbbreviationsCompanion(
      authorId: authorId ?? this.authorId,
      id: id ?? this.id,
      val: val ?? this.val,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (authorId.present) {
      map['authorId'] = i0.Variable<i2.Uint8List>(
        i1.AuthorAbbreviations.$converterauthorId.toSql(authorId.value),
      );
    }
    if (id.present) {
      map['id'] = i0.Variable<int>(id.value);
    }
    if (val.present) {
      map['val'] = i0.Variable<String>(val.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuthorAbbreviationsCompanion(')
          ..write('authorId: $authorId, ')
          ..write('id: $id, ')
          ..write('val: $val')
          ..write(')'))
        .toString();
  }
}

class Works extends i0.Table with i0.TableInfo<Works, i1.Work> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  Works(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (LENGTH(id) = 16)',
      ).withConverter<String>(i1.Works.$converterid);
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
  static const i0.VerificationMeta _aboutMeta = const i0.VerificationMeta(
    'about',
  );
  late final i0.GeneratedColumn<String> about = i0.GeneratedColumn<String>(
    'about',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  late final i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  uvLowercase = i0.GeneratedColumn<String>(
    'uvLowercase',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (uvLowercase IN (\'uv\', \'u\', \'v\'))',
  ).withConverter<i4.SemivowelForm>(i1.Works.$converteruvLowercase);
  late final i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  uvCapitals = i0.GeneratedColumn<String>(
    'uvCapitals',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (uvCapitals IN (\'UV\', \'U\', \'V\'))',
  ).withConverter<i4.SemivowelForm>(i1.Works.$converteruvCapitals);
  late final i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  ijLowercase = i0.GeneratedColumn<String>(
    'ijLowercase',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (ijLowercase IN (\'ij\', \'i\', \'j\'))',
  ).withConverter<i4.SemivowelForm>(i1.Works.$converterijLowercase);
  late final i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  ijCapitals = i0.GeneratedColumn<String>(
    'ijCapitals',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (ijCapitals IN (\'IJ\', \'I\', \'J\'))',
  ).withConverter<i4.SemivowelForm>(i1.Works.$converterijCapitals);
  @override
  List<i0.GeneratedColumn> get $columns => [
    id,
    name,
    about,
    uvLowercase,
    uvCapitals,
    ijLowercase,
    ijCapitals,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'Works';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.Work> instance, {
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
    if (data.containsKey('about')) {
      context.handle(
        _aboutMeta,
        about.isAcceptableOrUnknown(data['about']!, _aboutMeta),
      );
    } else if (isInserting) {
      context.missing(_aboutMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {id};
  @override
  i1.Work map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.Work(
      id: i1.Works.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      about: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}about'],
      )!,
      uvLowercase: i1.Works.$converteruvLowercase.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}uvLowercase'],
        )!,
      ),
      uvCapitals: i1.Works.$converteruvCapitals.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}uvCapitals'],
        )!,
      ),
      ijLowercase: i1.Works.$converterijLowercase.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}ijLowercase'],
        )!,
      ),
      ijCapitals: i1.Works.$converterijCapitals.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}ijCapitals'],
        )!,
      ),
    );
  }

  @override
  Works createAlias(String alias) {
    return Works(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterid =
      const i3.UuidConverter();
  static i0.TypeConverter<i4.SemivowelForm, String> $converteruvLowercase =
      const i4.SemivowelsConverter('u', 'v');
  static i0.TypeConverter<i4.SemivowelForm, String> $converteruvCapitals =
      const i4.SemivowelsConverter('U', 'V');
  static i0.TypeConverter<i4.SemivowelForm, String> $converterijLowercase =
      const i4.SemivowelsConverter('i', 'j');
  static i0.TypeConverter<i4.SemivowelForm, String> $converterijCapitals =
      const i4.SemivowelsConverter('I', 'J');
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['PRIMARY KEY (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class Work extends i0.DataClass implements i0.Insertable<i1.Work> {
  final String id;
  final String name;
  final String about;
  final i4.SemivowelForm uvLowercase;
  final i4.SemivowelForm uvCapitals;
  final i4.SemivowelForm ijLowercase;
  final i4.SemivowelForm ijCapitals;
  const Work({
    required this.id,
    required this.name,
    required this.about,
    required this.uvLowercase,
    required this.uvCapitals,
    required this.ijLowercase,
    required this.ijCapitals,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['id'] = i0.Variable<i2.Uint8List>(i1.Works.$converterid.toSql(id));
    }
    map['name'] = i0.Variable<String>(name);
    map['about'] = i0.Variable<String>(about);
    {
      map['uvLowercase'] = i0.Variable<String>(
        i1.Works.$converteruvLowercase.toSql(uvLowercase),
      );
    }
    {
      map['uvCapitals'] = i0.Variable<String>(
        i1.Works.$converteruvCapitals.toSql(uvCapitals),
      );
    }
    {
      map['ijLowercase'] = i0.Variable<String>(
        i1.Works.$converterijLowercase.toSql(ijLowercase),
      );
    }
    {
      map['ijCapitals'] = i0.Variable<String>(
        i1.Works.$converterijCapitals.toSql(ijCapitals),
      );
    }
    return map;
  }

  i1.WorksCompanion toCompanion(bool nullToAbsent) {
    return i1.WorksCompanion(
      id: i0.Value(id),
      name: i0.Value(name),
      about: i0.Value(about),
      uvLowercase: i0.Value(uvLowercase),
      uvCapitals: i0.Value(uvCapitals),
      ijLowercase: i0.Value(ijLowercase),
      ijCapitals: i0.Value(ijCapitals),
    );
  }

  factory Work.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return Work(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      about: serializer.fromJson<String>(json['about']),
      uvLowercase: serializer.fromJson<i4.SemivowelForm>(json['uvLowercase']),
      uvCapitals: serializer.fromJson<i4.SemivowelForm>(json['uvCapitals']),
      ijLowercase: serializer.fromJson<i4.SemivowelForm>(json['ijLowercase']),
      ijCapitals: serializer.fromJson<i4.SemivowelForm>(json['ijCapitals']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'about': serializer.toJson<String>(about),
      'uvLowercase': serializer.toJson<i4.SemivowelForm>(uvLowercase),
      'uvCapitals': serializer.toJson<i4.SemivowelForm>(uvCapitals),
      'ijLowercase': serializer.toJson<i4.SemivowelForm>(ijLowercase),
      'ijCapitals': serializer.toJson<i4.SemivowelForm>(ijCapitals),
    };
  }

  i1.Work copyWith({
    String? id,
    String? name,
    String? about,
    i4.SemivowelForm? uvLowercase,
    i4.SemivowelForm? uvCapitals,
    i4.SemivowelForm? ijLowercase,
    i4.SemivowelForm? ijCapitals,
  }) => i1.Work(
    id: id ?? this.id,
    name: name ?? this.name,
    about: about ?? this.about,
    uvLowercase: uvLowercase ?? this.uvLowercase,
    uvCapitals: uvCapitals ?? this.uvCapitals,
    ijLowercase: ijLowercase ?? this.ijLowercase,
    ijCapitals: ijCapitals ?? this.ijCapitals,
  );
  Work copyWithCompanion(i1.WorksCompanion data) {
    return Work(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      about: data.about.present ? data.about.value : this.about,
      uvLowercase: data.uvLowercase.present
          ? data.uvLowercase.value
          : this.uvLowercase,
      uvCapitals: data.uvCapitals.present
          ? data.uvCapitals.value
          : this.uvCapitals,
      ijLowercase: data.ijLowercase.present
          ? data.ijLowercase.value
          : this.ijLowercase,
      ijCapitals: data.ijCapitals.present
          ? data.ijCapitals.value
          : this.ijCapitals,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Work(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('uvLowercase: $uvLowercase, ')
          ..write('uvCapitals: $uvCapitals, ')
          ..write('ijLowercase: $ijLowercase, ')
          ..write('ijCapitals: $ijCapitals')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    about,
    uvLowercase,
    uvCapitals,
    ijLowercase,
    ijCapitals,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.Work &&
          other.id == this.id &&
          other.name == this.name &&
          other.about == this.about &&
          other.uvLowercase == this.uvLowercase &&
          other.uvCapitals == this.uvCapitals &&
          other.ijLowercase == this.ijLowercase &&
          other.ijCapitals == this.ijCapitals);
}

class WorksCompanion extends i0.UpdateCompanion<i1.Work> {
  final i0.Value<String> id;
  final i0.Value<String> name;
  final i0.Value<String> about;
  final i0.Value<i4.SemivowelForm> uvLowercase;
  final i0.Value<i4.SemivowelForm> uvCapitals;
  final i0.Value<i4.SemivowelForm> ijLowercase;
  final i0.Value<i4.SemivowelForm> ijCapitals;
  const WorksCompanion({
    this.id = const i0.Value.absent(),
    this.name = const i0.Value.absent(),
    this.about = const i0.Value.absent(),
    this.uvLowercase = const i0.Value.absent(),
    this.uvCapitals = const i0.Value.absent(),
    this.ijLowercase = const i0.Value.absent(),
    this.ijCapitals = const i0.Value.absent(),
  });
  WorksCompanion.insert({
    required String id,
    required String name,
    required String about,
    required i4.SemivowelForm uvLowercase,
    required i4.SemivowelForm uvCapitals,
    required i4.SemivowelForm ijLowercase,
    required i4.SemivowelForm ijCapitals,
  }) : id = i0.Value(id),
       name = i0.Value(name),
       about = i0.Value(about),
       uvLowercase = i0.Value(uvLowercase),
       uvCapitals = i0.Value(uvCapitals),
       ijLowercase = i0.Value(ijLowercase),
       ijCapitals = i0.Value(ijCapitals);
  static i0.Insertable<i1.Work> custom({
    i0.Expression<i2.Uint8List>? id,
    i0.Expression<String>? name,
    i0.Expression<String>? about,
    i0.Expression<String>? uvLowercase,
    i0.Expression<String>? uvCapitals,
    i0.Expression<String>? ijLowercase,
    i0.Expression<String>? ijCapitals,
  }) {
    return i0.RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (about != null) 'about': about,
      if (uvLowercase != null) 'uvLowercase': uvLowercase,
      if (uvCapitals != null) 'uvCapitals': uvCapitals,
      if (ijLowercase != null) 'ijLowercase': ijLowercase,
      if (ijCapitals != null) 'ijCapitals': ijCapitals,
    });
  }

  i1.WorksCompanion copyWith({
    i0.Value<String>? id,
    i0.Value<String>? name,
    i0.Value<String>? about,
    i0.Value<i4.SemivowelForm>? uvLowercase,
    i0.Value<i4.SemivowelForm>? uvCapitals,
    i0.Value<i4.SemivowelForm>? ijLowercase,
    i0.Value<i4.SemivowelForm>? ijCapitals,
  }) {
    return i1.WorksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      about: about ?? this.about,
      uvLowercase: uvLowercase ?? this.uvLowercase,
      uvCapitals: uvCapitals ?? this.uvCapitals,
      ijLowercase: ijLowercase ?? this.ijLowercase,
      ijCapitals: ijCapitals ?? this.ijCapitals,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (id.present) {
      map['id'] = i0.Variable<i2.Uint8List>(
        i1.Works.$converterid.toSql(id.value),
      );
    }
    if (name.present) {
      map['name'] = i0.Variable<String>(name.value);
    }
    if (about.present) {
      map['about'] = i0.Variable<String>(about.value);
    }
    if (uvLowercase.present) {
      map['uvLowercase'] = i0.Variable<String>(
        i1.Works.$converteruvLowercase.toSql(uvLowercase.value),
      );
    }
    if (uvCapitals.present) {
      map['uvCapitals'] = i0.Variable<String>(
        i1.Works.$converteruvCapitals.toSql(uvCapitals.value),
      );
    }
    if (ijLowercase.present) {
      map['ijLowercase'] = i0.Variable<String>(
        i1.Works.$converterijLowercase.toSql(ijLowercase.value),
      );
    }
    if (ijCapitals.present) {
      map['ijCapitals'] = i0.Variable<String>(
        i1.Works.$converterijCapitals.toSql(ijCapitals.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('uvLowercase: $uvLowercase, ')
          ..write('uvCapitals: $uvCapitals, ')
          ..write('ijLowercase: $ijLowercase, ')
          ..write('ijCapitals: $ijCapitals')
          ..write(')'))
        .toString();
  }
}

class WorkAbbreviations extends i0.Table
    with i0.TableInfo<WorkAbbreviations, i1.WorkAbbreviation> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkAbbreviations(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.WorkAbbreviations.$converterworkId);
  static const i0.VerificationMeta _idMeta = const i0.VerificationMeta('id');
  late final i0.GeneratedColumn<int> id = i0.GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (id >= 0)',
  );
  static const i0.VerificationMeta _valMeta = const i0.VerificationMeta('val');
  late final i0.GeneratedColumn<String> val = i0.GeneratedColumn<String>(
    'val',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (val LIKE \'%.\')',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [workId, id, val];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'WorkAbbreviations';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.WorkAbbreviation> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('val')) {
      context.handle(
        _valMeta,
        val.isAcceptableOrUnknown(data['val']!, _valMeta),
      );
    } else if (isInserting) {
      context.missing(_valMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {workId, id};
  @override
  i1.WorkAbbreviation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.WorkAbbreviation(
      workId: i1.WorkAbbreviations.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      id: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      val: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}val'],
      )!,
    );
  }

  @override
  WorkAbbreviations createAlias(String alias) {
    return WorkAbbreviations(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (workId, id)',
    'FOREIGN KEY (workId) REFERENCES Works(id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WorkAbbreviation extends i0.DataClass
    implements i0.Insertable<i1.WorkAbbreviation> {
  final String workId;
  final int id;
  final String val;
  const WorkAbbreviation({
    required this.workId,
    required this.id,
    required this.val,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkAbbreviations.$converterworkId.toSql(workId),
      );
    }
    map['id'] = i0.Variable<int>(id);
    map['val'] = i0.Variable<String>(val);
    return map;
  }

  i1.WorkAbbreviationsCompanion toCompanion(bool nullToAbsent) {
    return i1.WorkAbbreviationsCompanion(
      workId: i0.Value(workId),
      id: i0.Value(id),
      val: i0.Value(val),
    );
  }

  factory WorkAbbreviation.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return WorkAbbreviation(
      workId: serializer.fromJson<String>(json['workId']),
      id: serializer.fromJson<int>(json['id']),
      val: serializer.fromJson<String>(json['val']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'id': serializer.toJson<int>(id),
      'val': serializer.toJson<String>(val),
    };
  }

  i1.WorkAbbreviation copyWith({String? workId, int? id, String? val}) =>
      i1.WorkAbbreviation(
        workId: workId ?? this.workId,
        id: id ?? this.id,
        val: val ?? this.val,
      );
  WorkAbbreviation copyWithCompanion(i1.WorkAbbreviationsCompanion data) {
    return WorkAbbreviation(
      workId: data.workId.present ? data.workId.value : this.workId,
      id: data.id.present ? data.id.value : this.id,
      val: data.val.present ? data.val.value : this.val,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkAbbreviation(')
          ..write('workId: $workId, ')
          ..write('id: $id, ')
          ..write('val: $val')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workId, id, val);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.WorkAbbreviation &&
          other.workId == this.workId &&
          other.id == this.id &&
          other.val == this.val);
}

class WorkAbbreviationsCompanion
    extends i0.UpdateCompanion<i1.WorkAbbreviation> {
  final i0.Value<String> workId;
  final i0.Value<int> id;
  final i0.Value<String> val;
  const WorkAbbreviationsCompanion({
    this.workId = const i0.Value.absent(),
    this.id = const i0.Value.absent(),
    this.val = const i0.Value.absent(),
  });
  WorkAbbreviationsCompanion.insert({
    required String workId,
    required int id,
    required String val,
  }) : workId = i0.Value(workId),
       id = i0.Value(id),
       val = i0.Value(val);
  static i0.Insertable<i1.WorkAbbreviation> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<int>? id,
    i0.Expression<String>? val,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (id != null) 'id': id,
      if (val != null) 'val': val,
    });
  }

  i1.WorkAbbreviationsCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<int>? id,
    i0.Value<String>? val,
  }) {
    return i1.WorkAbbreviationsCompanion(
      workId: workId ?? this.workId,
      id: id ?? this.id,
      val: val ?? this.val,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkAbbreviations.$converterworkId.toSql(workId.value),
      );
    }
    if (id.present) {
      map['id'] = i0.Variable<int>(id.value);
    }
    if (val.present) {
      map['val'] = i0.Variable<String>(val.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkAbbreviationsCompanion(')
          ..write('workId: $workId, ')
          ..write('id: $id, ')
          ..write('val: $val')
          ..write(')'))
        .toString();
  }
}

class WorkContents extends i0.Table
    with i0.TableInfo<WorkContents, i1.WorkContent> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkContents(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.WorkContents.$converterworkId);
  static const i0.VerificationMeta _idxMeta = const i0.VerificationMeta('idx');
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (idx >= 0)',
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
        $customConstraints:
            'NOT NULL CHECK (LENGTH(TRIM(sourceReference)) > 0)',
      );
  late final i0.GeneratedColumnWithTypeConverter<i5.ProperNounState?, int>
  properNounState =
      i0.GeneratedColumn<int>(
        'properNounState',
        aliasedName,
        true,
        type: i0.DriftSqlType.int,
        requiredDuringInsert: false,
        $customConstraints: 'CHECK (properNounState IN (0, 1, 2))',
      ).withConverter<i5.ProperNounState?>(
        i1.WorkContents.$converterproperNounStaten,
      );
  static const i0.VerificationMeta _tokenTypeMeta = const i0.VerificationMeta(
    'tokenType',
  );
  late final i0.GeneratedColumn<int> tokenType = i0.GeneratedColumn<int>(
    'tokenType',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (tokenType BETWEEN 1 AND 6)',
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
    $customConstraints: 'NOT NULL CHECK (sentenceIdx >= 0)',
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
    $customConstraints: 'CHECK (wordIdx >= 0)',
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
  static const i0.VerificationMeta _expansionMeta = const i0.VerificationMeta(
    'expansion',
  );
  late final i0.GeneratedColumn<String> expansion = i0.GeneratedColumn<String>(
    'expansion',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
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
  static const i0.VerificationMeta _uncertaintyBitMaskMeta =
      const i0.VerificationMeta('uncertaintyBitMask');
  late final i0.GeneratedColumn<int> uncertaintyBitMask =
      i0.GeneratedColumn<int>(
        'uncertaintyBitMask',
        aliasedName,
        false,
        type: i0.DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const i0.VerificationMeta _ictusBitMaskMeta =
      const i0.VerificationMeta('ictusBitMask');
  late final i0.GeneratedColumn<int> ictusBitMask = i0.GeneratedColumn<int>(
    'ictusBitMask',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const i0.CustomExpression('0'),
  );
  static const i0.VerificationMeta _italicBitMaskMeta =
      const i0.VerificationMeta('italicBitMask');
  late final i0.GeneratedColumn<int> italicBitMask = i0.GeneratedColumn<int>(
    'italicBitMask',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const i0.CustomExpression('0'),
  );
  static const i0.VerificationMeta _boldBitMaskMeta = const i0.VerificationMeta(
    'boldBitMask',
  );
  late final i0.GeneratedColumn<int> boldBitMask = i0.GeneratedColumn<int>(
    'boldBitMask',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const i0.CustomExpression('0'),
  );
  static const i0.VerificationMeta _overlineBitMaskMeta =
      const i0.VerificationMeta('overlineBitMask');
  late final i0.GeneratedColumn<int> overlineBitMask = i0.GeneratedColumn<int>(
    'overlineBitMask',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const i0.CustomExpression('0'),
  );
  static const i0.VerificationMeta _boxBitMaskMeta = const i0.VerificationMeta(
    'boxBitMask',
  );
  late final i0.GeneratedColumn<int> boxBitMask = i0.GeneratedColumn<int>(
    'boxBitMask',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0',
    defaultValue: const i0.CustomExpression('0'),
  );
  static const i0.VerificationMeta _numeralValueMeta =
      const i0.VerificationMeta('numeralValue');
  late final i0.GeneratedColumn<int> numeralValue = i0.GeneratedColumn<int>(
    'numeralValue',
    aliasedName,
    true,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const i0.VerificationMeta _isTitleMeta = const i0.VerificationMeta(
    'isTitle',
  );
  late final i0.GeneratedColumn<bool> isTitle = i0.GeneratedColumn<bool>(
    'isTitle',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT FALSE',
    defaultValue: const i0.CustomExpression('FALSE'),
  );
  static const i0.VerificationMeta _auxExpansionNoMacronsMeta =
      const i0.VerificationMeta('auxExpansionNoMacrons');
  late final i0.GeneratedColumn<String> auxExpansionNoMacrons =
      i0.GeneratedColumn<String>(
        'aux_expansionNoMacrons',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            '"REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(expansion, \'ā\', \'a\'), \'ē\', \'e\'), \'ī\', \'i\'), \'ō\', \'o\'), \'ū\', \'u\'), \'ȳ\', \'y\'), \'Ā\', \'A\'), \'Ē\', \'E\'), \'Ī\', \'I\'), \'Ō\', \'O\'), \'Ū\', \'U\'), \'Ȳ\', \'Y\')',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS ("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(expansion, \'ā\', \'a\'), \'ē\', \'e\'), \'ī\', \'i\'), \'ō\', \'o\'), \'ū\', \'u\'), \'ȳ\', \'y\'), \'Ā\', \'A\'), \'Ē\', \'E\'), \'Ī\', \'I\'), \'Ō\', \'O\'), \'Ū\', \'U\'), \'Ȳ\', \'Y\')) VIRTUAL',
      );
  static const i0.VerificationMeta _auxPlainBaseMeta =
      const i0.VerificationMeta('auxPlainBase');
  late final i0.GeneratedColumn<String> auxPlainBase =
      i0.GeneratedColumn<String>(
        'aux_plainBase',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            'COALESCE(aux_expansionNoMacrons, CASE WHEN enclitic IS NOT NULL THEN SUBSTR(word, 1, LENGTH(word) - LENGTH(enclitic)) ELSE word END)',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS (COALESCE(aux_expansionNoMacrons, CASE WHEN enclitic IS NOT NULL THEN SUBSTR(word, 1, LENGTH(word) - LENGTH(enclitic)) ELSE word END)) VIRTUAL',
      );
  static const i0.VerificationMeta _auxMacronBaseMeta =
      const i0.VerificationMeta('auxMacronBase');
  late final i0.GeneratedColumn<String> auxMacronBase =
      i0.GeneratedColumn<String>(
        'aux_macronBase',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            'COALESCE(expansion, CASE WHEN enclitic IS NOT NULL THEN SUBSTR(macronizedWord, 1, LENGTH(macronizedWord) - LENGTH(enclitic)) ELSE macronizedWord END)',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS (COALESCE(expansion, CASE WHEN enclitic IS NOT NULL THEN SUBSTR(macronizedWord, 1, LENGTH(macronizedWord) - LENGTH(enclitic)) ELSE macronizedWord END)) VIRTUAL',
      );
  static const i0.VerificationMeta _auxMacronWordLowerMeta =
      const i0.VerificationMeta('auxMacronWordLower');
  late final i0.GeneratedColumn<String> auxMacronWordLower =
      i0.GeneratedColumn<String>(
        'aux_macronWordLower',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            '"REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(LOWER(macronizedWord), \'Ā\', \'ā\'), \'Ē\', \'ē\'), \'Ī\', \'ī\'), \'Ō\', \'ō\'), \'Ū\', \'ū\'), \'Ȳ\', \'ȳ\')',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS ("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(LOWER(macronizedWord), \'Ā\', \'ā\'), \'Ē\', \'ē\'), \'Ī\', \'ī\'), \'Ō\', \'ō\'), \'Ū\', \'ū\'), \'Ȳ\', \'ȳ\')) VIRTUAL',
      );
  static const i0.VerificationMeta _auxMacronBaseLowerMeta =
      const i0.VerificationMeta('auxMacronBaseLower');
  late final i0.GeneratedColumn<String> auxMacronBaseLower =
      i0.GeneratedColumn<String>(
        'aux_macronBaseLower',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            '"REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(LOWER(aux_macronBase), \'Ā\', \'ā\'), \'Ē\', \'ē\'), \'Ī\', \'ī\'), \'Ō\', \'ō\'), \'Ū\', \'ū\'), \'Ȳ\', \'ȳ\')',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS ("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(LOWER(aux_macronBase), \'Ā\', \'ā\'), \'Ē\', \'ē\'), \'Ī\', \'ī\'), \'Ō\', \'ō\'), \'Ū\', \'ū\'), \'Ȳ\', \'ȳ\')) VIRTUAL',
      );
  static const i0.VerificationMeta _normFormMeta = const i0.VerificationMeta(
    'normForm',
  );
  late final i0.GeneratedColumn<String> normForm = i0.GeneratedColumn<String>(
    'normForm',
    aliasedName,
    true,
    generatedAs: i0.GeneratedAs(
      const i0.CustomExpression(
        'CASE WHEN properNounState IN (1, 2) THEN UPPER(SUBSTR(word, 1, 1)) || LOWER(SUBSTR(word, 2)) ELSE LOWER(word) END',
      ),
      false,
    ),
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'GENERATED ALWAYS AS (CASE WHEN properNounState IN (1, 2) THEN UPPER(SUBSTR(word, 1, 1)) || LOWER(SUBSTR(word, 2)) ELSE LOWER(word) END) VIRTUAL',
  );
  static const i0.VerificationMeta _macronNormFormMeta =
      const i0.VerificationMeta('macronNormForm');
  late final i0.GeneratedColumn<String> macronNormForm =
      i0.GeneratedColumn<String>(
        'macronNormForm',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            'CASE WHEN properNounState IN (1, 2) THEN CASE SUBSTR(macronizedWord, 1, 1) WHEN \'ā\' THEN \'Ā\' WHEN \'ē\' THEN \'Ē\' WHEN \'ī\' THEN \'Ī\' WHEN \'ō\' THEN \'Ō\' WHEN \'ū\' THEN \'Ū\' WHEN \'ȳ\' THEN \'Ȳ\' ELSE UPPER(SUBSTR(macronizedWord, 1, 1)) END || SUBSTR(aux_macronWordLower, 2) ELSE aux_macronWordLower END',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS (CASE WHEN properNounState IN (1, 2) THEN CASE SUBSTR(macronizedWord, 1, 1) WHEN \'ā\' THEN \'Ā\' WHEN \'ē\' THEN \'Ē\' WHEN \'ī\' THEN \'Ī\' WHEN \'ō\' THEN \'Ō\' WHEN \'ū\' THEN \'Ū\' WHEN \'ȳ\' THEN \'Ȳ\' ELSE UPPER(SUBSTR(macronizedWord, 1, 1)) END || SUBSTR(aux_macronWordLower, 2) ELSE aux_macronWordLower END) VIRTUAL',
      );
  static const i0.VerificationMeta _baseNormFormMeta =
      const i0.VerificationMeta('baseNormForm');
  late final i0.GeneratedColumn<String> baseNormForm =
      i0.GeneratedColumn<String>(
        'baseNormForm',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            'CASE WHEN properNounState IN (1, 2) THEN UPPER(SUBSTR(aux_plainBase, 1, 1)) || LOWER(SUBSTR(aux_plainBase, 2)) ELSE LOWER(aux_plainBase) END',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS (CASE WHEN properNounState IN (1, 2) THEN UPPER(SUBSTR(aux_plainBase, 1, 1)) || LOWER(SUBSTR(aux_plainBase, 2)) ELSE LOWER(aux_plainBase) END) VIRTUAL',
      );
  static const i0.VerificationMeta _macronBaseNormFormMeta =
      const i0.VerificationMeta('macronBaseNormForm');
  late final i0.GeneratedColumn<String> macronBaseNormForm =
      i0.GeneratedColumn<String>(
        'macronBaseNormForm',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            'CASE WHEN properNounState IN (1, 2) THEN CASE SUBSTR(aux_macronBase, 1, 1) WHEN \'ā\' THEN \'Ā\' WHEN \'ē\' THEN \'Ē\' WHEN \'ī\' THEN \'Ī\' WHEN \'ō\' THEN \'Ō\' WHEN \'ū\' THEN \'Ū\' WHEN \'ȳ\' THEN \'Ȳ\' ELSE UPPER(SUBSTR(aux_macronBase, 1, 1)) END || SUBSTR(aux_macronBaseLower, 2) ELSE aux_macronBaseLower END',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS (CASE WHEN properNounState IN (1, 2) THEN CASE SUBSTR(aux_macronBase, 1, 1) WHEN \'ā\' THEN \'Ā\' WHEN \'ē\' THEN \'Ē\' WHEN \'ī\' THEN \'Ī\' WHEN \'ō\' THEN \'Ō\' WHEN \'ū\' THEN \'Ū\' WHEN \'ȳ\' THEN \'Ȳ\' ELSE UPPER(SUBSTR(aux_macronBase, 1, 1)) END || SUBSTR(aux_macronBaseLower, 2) ELSE aux_macronBaseLower END) VIRTUAL',
      );
  static const i0.VerificationMeta _lookupFormMeta = const i0.VerificationMeta(
    'lookupForm',
  );
  late final i0.GeneratedColumn<String> lookupForm = i0.GeneratedColumn<String>(
    'lookupForm',
    aliasedName,
    true,
    generatedAs: i0.GeneratedAs(
      const i0.CustomExpression(
        'CASE WHEN expansion IS NOT NULL THEN baseNormForm WHEN tokenType = 1 THEN normForm END',
      ),
      false,
    ),
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'GENERATED ALWAYS AS (CASE WHEN expansion IS NOT NULL THEN baseNormForm WHEN tokenType = 1 THEN normForm END) VIRTUAL',
  );
  static const i0.VerificationMeta _macronLookupFormMeta =
      const i0.VerificationMeta('macronLookupForm');
  late final i0.GeneratedColumn<String> macronLookupForm =
      i0.GeneratedColumn<String>(
        'macronLookupForm',
        aliasedName,
        true,
        generatedAs: i0.GeneratedAs(
          const i0.CustomExpression(
            'CASE WHEN expansion IS NOT NULL THEN macronBaseNormForm WHEN tokenType = 1 THEN macronNormForm END',
          ),
          false,
        ),
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'GENERATED ALWAYS AS (CASE WHEN expansion IS NOT NULL THEN macronBaseNormForm WHEN tokenType = 1 THEN macronNormForm END) VIRTUAL',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    idx,
    word,
    sourceReference,
    properNounState,
    tokenType,
    sentenceIdx,
    wordIdx,
    enclitic,
    expansion,
    macronizedWord,
    uncertaintyBitMask,
    ictusBitMask,
    italicBitMask,
    boldBitMask,
    overlineBitMask,
    boxBitMask,
    numeralValue,
    isTitle,
    auxExpansionNoMacrons,
    auxPlainBase,
    auxMacronBase,
    auxMacronWordLower,
    auxMacronBaseLower,
    normForm,
    macronNormForm,
    baseNormForm,
    macronBaseNormForm,
    lookupForm,
    macronLookupForm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'WorkContents';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.WorkContent> instance, {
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
    if (data.containsKey('tokenType')) {
      context.handle(
        _tokenTypeMeta,
        tokenType.isAcceptableOrUnknown(data['tokenType']!, _tokenTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenTypeMeta);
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
    if (data.containsKey('expansion')) {
      context.handle(
        _expansionMeta,
        expansion.isAcceptableOrUnknown(data['expansion']!, _expansionMeta),
      );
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
    if (data.containsKey('uncertaintyBitMask')) {
      context.handle(
        _uncertaintyBitMaskMeta,
        uncertaintyBitMask.isAcceptableOrUnknown(
          data['uncertaintyBitMask']!,
          _uncertaintyBitMaskMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_uncertaintyBitMaskMeta);
    }
    if (data.containsKey('ictusBitMask')) {
      context.handle(
        _ictusBitMaskMeta,
        ictusBitMask.isAcceptableOrUnknown(
          data['ictusBitMask']!,
          _ictusBitMaskMeta,
        ),
      );
    }
    if (data.containsKey('italicBitMask')) {
      context.handle(
        _italicBitMaskMeta,
        italicBitMask.isAcceptableOrUnknown(
          data['italicBitMask']!,
          _italicBitMaskMeta,
        ),
      );
    }
    if (data.containsKey('boldBitMask')) {
      context.handle(
        _boldBitMaskMeta,
        boldBitMask.isAcceptableOrUnknown(
          data['boldBitMask']!,
          _boldBitMaskMeta,
        ),
      );
    }
    if (data.containsKey('overlineBitMask')) {
      context.handle(
        _overlineBitMaskMeta,
        overlineBitMask.isAcceptableOrUnknown(
          data['overlineBitMask']!,
          _overlineBitMaskMeta,
        ),
      );
    }
    if (data.containsKey('boxBitMask')) {
      context.handle(
        _boxBitMaskMeta,
        boxBitMask.isAcceptableOrUnknown(data['boxBitMask']!, _boxBitMaskMeta),
      );
    }
    if (data.containsKey('numeralValue')) {
      context.handle(
        _numeralValueMeta,
        numeralValue.isAcceptableOrUnknown(
          data['numeralValue']!,
          _numeralValueMeta,
        ),
      );
    }
    if (data.containsKey('isTitle')) {
      context.handle(
        _isTitleMeta,
        isTitle.isAcceptableOrUnknown(data['isTitle']!, _isTitleMeta),
      );
    }
    if (data.containsKey('aux_expansionNoMacrons')) {
      context.handle(
        _auxExpansionNoMacronsMeta,
        auxExpansionNoMacrons.isAcceptableOrUnknown(
          data['aux_expansionNoMacrons']!,
          _auxExpansionNoMacronsMeta,
        ),
      );
    }
    if (data.containsKey('aux_plainBase')) {
      context.handle(
        _auxPlainBaseMeta,
        auxPlainBase.isAcceptableOrUnknown(
          data['aux_plainBase']!,
          _auxPlainBaseMeta,
        ),
      );
    }
    if (data.containsKey('aux_macronBase')) {
      context.handle(
        _auxMacronBaseMeta,
        auxMacronBase.isAcceptableOrUnknown(
          data['aux_macronBase']!,
          _auxMacronBaseMeta,
        ),
      );
    }
    if (data.containsKey('aux_macronWordLower')) {
      context.handle(
        _auxMacronWordLowerMeta,
        auxMacronWordLower.isAcceptableOrUnknown(
          data['aux_macronWordLower']!,
          _auxMacronWordLowerMeta,
        ),
      );
    }
    if (data.containsKey('aux_macronBaseLower')) {
      context.handle(
        _auxMacronBaseLowerMeta,
        auxMacronBaseLower.isAcceptableOrUnknown(
          data['aux_macronBaseLower']!,
          _auxMacronBaseLowerMeta,
        ),
      );
    }
    if (data.containsKey('normForm')) {
      context.handle(
        _normFormMeta,
        normForm.isAcceptableOrUnknown(data['normForm']!, _normFormMeta),
      );
    }
    if (data.containsKey('macronNormForm')) {
      context.handle(
        _macronNormFormMeta,
        macronNormForm.isAcceptableOrUnknown(
          data['macronNormForm']!,
          _macronNormFormMeta,
        ),
      );
    }
    if (data.containsKey('baseNormForm')) {
      context.handle(
        _baseNormFormMeta,
        baseNormForm.isAcceptableOrUnknown(
          data['baseNormForm']!,
          _baseNormFormMeta,
        ),
      );
    }
    if (data.containsKey('macronBaseNormForm')) {
      context.handle(
        _macronBaseNormFormMeta,
        macronBaseNormForm.isAcceptableOrUnknown(
          data['macronBaseNormForm']!,
          _macronBaseNormFormMeta,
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
  i1.WorkContent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.WorkContent(
      workId: i1.WorkContents.$converterworkId.fromSql(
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
      properNounState: i1.WorkContents.$converterproperNounStaten.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.int,
          data['${effectivePrefix}properNounState'],
        ),
      ),
      tokenType: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}tokenType'],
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
      expansion: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}expansion'],
      ),
      macronizedWord: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedWord'],
      )!,
      uncertaintyBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}uncertaintyBitMask'],
      )!,
      ictusBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}ictusBitMask'],
      )!,
      italicBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}italicBitMask'],
      )!,
      boldBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}boldBitMask'],
      )!,
      overlineBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}overlineBitMask'],
      )!,
      boxBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}boxBitMask'],
      )!,
      numeralValue: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}numeralValue'],
      ),
      isTitle: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isTitle'],
      )!,
      auxExpansionNoMacrons: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}aux_expansionNoMacrons'],
      ),
      auxPlainBase: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}aux_plainBase'],
      ),
      auxMacronBase: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}aux_macronBase'],
      ),
      auxMacronWordLower: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}aux_macronWordLower'],
      ),
      auxMacronBaseLower: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}aux_macronBaseLower'],
      ),
      normForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}normForm'],
      ),
      macronNormForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronNormForm'],
      ),
      baseNormForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}baseNormForm'],
      ),
      macronBaseNormForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronBaseNormForm'],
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
  WorkContents createAlias(String alias) {
    return WorkContents(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  static i0.TypeConverter<i5.ProperNounState, int> $converterproperNounState =
      const i5.ProperNounStateConverter();
  static i0.TypeConverter<i5.ProperNounState?, int?>
  $converterproperNounStaten = i0.NullAwareTypeConverter.wrap(
    $converterproperNounState,
  );
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (workId, idx)',
    'FOREIGN KEY (workId) REFERENCES Works(id)',
    'CHECK ((wordIdx IS NULL) = (tokenType >= 4))',
    'CHECK (expansion IS NULL OR enclitic IS NULL)',
    'CHECK (properNounState IS NULL OR tokenType <= 3)',
    'CHECK (expansion IS NULL OR tokenType <= 3)',
    'CHECK ((numeralValue IS NOT NULL) = (tokenType = 3))',
    'CHECK (enclitic IS NULL OR (LENGTH(enclitic) > 0 AND LENGTH(enclitic) < LENGTH(word) AND LOWER(SUBSTR(word, LENGTH(word) - LENGTH(enclitic) + 1)) = LOWER(enclitic)))',
    'CHECK (enclitic IS NULL OR tokenType = 1)',
    'CHECK (expansion IS NULL OR macronizedWord = \'\' OR uncertaintyBitMask = 0)',
    'CHECK (macronizedWord = \'\' OR "REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(macronizedWord, \'ā\', \'a\'), \'ē\', \'e\'), \'ī\', \'i\'), \'ō\', \'o\'), \'ū\', \'u\'), \'ȳ\', \'y\'), \'Ā\', \'A\'), \'Ē\', \'E\'), \'Ī\', \'I\'), \'Ō\', \'O\'), \'Ū\', \'U\'), \'Ȳ\', \'Y\') = word)',
    'CHECK (enclitic IS NULL OR macronizedWord = \'\' OR ((uncertaintyBitMask >> (LENGTH(word) - LENGTH(enclitic))) = 0 AND LOWER(SUBSTR(macronizedWord, LENGTH(macronizedWord) - LENGTH(enclitic) + 1)) = LOWER(enclitic)))',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WorkContent extends i0.DataClass
    implements i0.Insertable<i1.WorkContent> {
  final String workId;
  final int idx;
  final String word;
  final String sourceReference;
  final i5.ProperNounState? properNounState;

  ///NULL = unknown, 0 = no, 1 = yes, 2 = either/both
  final int tokenType;

  /// 1 word, 2 abbrev, 3 roman numeral, 4 punct, 5 editorial, 6 other
  final int sentenceIdx;
  final int? wordIdx;

  /// Increments only for tokenType <= 3
  final String? enclitic;
  final String? expansion;
  final String macronizedWord;
  final int uncertaintyBitMask;
  final int ictusBitMask;

  ///bit N: the edition's acute of the ictus on the Nth letter of word
  final int italicBitMask;

  ///bit N: the Nth character of word in italics
  final int boldBitMask;

  ///bit N: the Nth character of word in bold
  final int overlineBitMask;

  ///bit N: the Nth character of word under an overline
  final int boxBitMask;

  ///bit N: the Nth character of word in a box
  final int? numeralValue;
  final bool isTitle;

  ///TRUE when part of a TITL sequence
  /// aux (internal use only)
  final String? auxExpansionNoMacrons;
  final String? auxPlainBase;
  final String? auxMacronBase;
  final String? auxMacronWordLower;
  final String? auxMacronBaseLower;

  /// 2×2 grid
  final String? normForm;
  final String? macronNormForm;
  final String? baseNormForm;
  final String? macronBaseNormForm;

  /// Its form in MorphologicalDetails; NULL when it isn't a counted word
  final String? lookupForm;
  final String? macronLookupForm;
  const WorkContent({
    required this.workId,
    required this.idx,
    required this.word,
    required this.sourceReference,
    this.properNounState,
    required this.tokenType,
    required this.sentenceIdx,
    this.wordIdx,
    this.enclitic,
    this.expansion,
    required this.macronizedWord,
    required this.uncertaintyBitMask,
    required this.ictusBitMask,
    required this.italicBitMask,
    required this.boldBitMask,
    required this.overlineBitMask,
    required this.boxBitMask,
    this.numeralValue,
    required this.isTitle,
    this.auxExpansionNoMacrons,
    this.auxPlainBase,
    this.auxMacronBase,
    this.auxMacronWordLower,
    this.auxMacronBaseLower,
    this.normForm,
    this.macronNormForm,
    this.baseNormForm,
    this.macronBaseNormForm,
    this.lookupForm,
    this.macronLookupForm,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkContents.$converterworkId.toSql(workId),
      );
    }
    map['idx'] = i0.Variable<int>(idx);
    map['word'] = i0.Variable<String>(word);
    map['sourceReference'] = i0.Variable<String>(sourceReference);
    if (!nullToAbsent || properNounState != null) {
      map['properNounState'] = i0.Variable<int>(
        i1.WorkContents.$converterproperNounStaten.toSql(properNounState),
      );
    }
    map['tokenType'] = i0.Variable<int>(tokenType);
    map['sentenceIdx'] = i0.Variable<int>(sentenceIdx);
    if (!nullToAbsent || wordIdx != null) {
      map['wordIdx'] = i0.Variable<int>(wordIdx);
    }
    if (!nullToAbsent || enclitic != null) {
      map['enclitic'] = i0.Variable<String>(enclitic);
    }
    if (!nullToAbsent || expansion != null) {
      map['expansion'] = i0.Variable<String>(expansion);
    }
    map['macronizedWord'] = i0.Variable<String>(macronizedWord);
    map['uncertaintyBitMask'] = i0.Variable<int>(uncertaintyBitMask);
    map['ictusBitMask'] = i0.Variable<int>(ictusBitMask);
    map['italicBitMask'] = i0.Variable<int>(italicBitMask);
    map['boldBitMask'] = i0.Variable<int>(boldBitMask);
    map['overlineBitMask'] = i0.Variable<int>(overlineBitMask);
    map['boxBitMask'] = i0.Variable<int>(boxBitMask);
    if (!nullToAbsent || numeralValue != null) {
      map['numeralValue'] = i0.Variable<int>(numeralValue);
    }
    map['isTitle'] = i0.Variable<bool>(isTitle);
    return map;
  }

  i1.WorkContentsCompanion toCompanion(bool nullToAbsent) {
    return i1.WorkContentsCompanion(
      workId: i0.Value(workId),
      idx: i0.Value(idx),
      word: i0.Value(word),
      sourceReference: i0.Value(sourceReference),
      properNounState: properNounState == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(properNounState),
      tokenType: i0.Value(tokenType),
      sentenceIdx: i0.Value(sentenceIdx),
      wordIdx: wordIdx == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(wordIdx),
      enclitic: enclitic == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(enclitic),
      expansion: expansion == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(expansion),
      macronizedWord: i0.Value(macronizedWord),
      uncertaintyBitMask: i0.Value(uncertaintyBitMask),
      ictusBitMask: i0.Value(ictusBitMask),
      italicBitMask: i0.Value(italicBitMask),
      boldBitMask: i0.Value(boldBitMask),
      overlineBitMask: i0.Value(overlineBitMask),
      boxBitMask: i0.Value(boxBitMask),
      numeralValue: numeralValue == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(numeralValue),
      isTitle: i0.Value(isTitle),
    );
  }

  factory WorkContent.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return WorkContent(
      workId: serializer.fromJson<String>(json['workId']),
      idx: serializer.fromJson<int>(json['idx']),
      word: serializer.fromJson<String>(json['word']),
      sourceReference: serializer.fromJson<String>(json['sourceReference']),
      properNounState: serializer.fromJson<i5.ProperNounState?>(
        json['properNounState'],
      ),
      tokenType: serializer.fromJson<int>(json['tokenType']),
      sentenceIdx: serializer.fromJson<int>(json['sentenceIdx']),
      wordIdx: serializer.fromJson<int?>(json['wordIdx']),
      enclitic: serializer.fromJson<String?>(json['enclitic']),
      expansion: serializer.fromJson<String?>(json['expansion']),
      macronizedWord: serializer.fromJson<String>(json['macronizedWord']),
      uncertaintyBitMask: serializer.fromJson<int>(json['uncertaintyBitMask']),
      ictusBitMask: serializer.fromJson<int>(json['ictusBitMask']),
      italicBitMask: serializer.fromJson<int>(json['italicBitMask']),
      boldBitMask: serializer.fromJson<int>(json['boldBitMask']),
      overlineBitMask: serializer.fromJson<int>(json['overlineBitMask']),
      boxBitMask: serializer.fromJson<int>(json['boxBitMask']),
      numeralValue: serializer.fromJson<int?>(json['numeralValue']),
      isTitle: serializer.fromJson<bool>(json['isTitle']),
      auxExpansionNoMacrons: serializer.fromJson<String?>(
        json['aux_expansionNoMacrons'],
      ),
      auxPlainBase: serializer.fromJson<String?>(json['aux_plainBase']),
      auxMacronBase: serializer.fromJson<String?>(json['aux_macronBase']),
      auxMacronWordLower: serializer.fromJson<String?>(
        json['aux_macronWordLower'],
      ),
      auxMacronBaseLower: serializer.fromJson<String?>(
        json['aux_macronBaseLower'],
      ),
      normForm: serializer.fromJson<String?>(json['normForm']),
      macronNormForm: serializer.fromJson<String?>(json['macronNormForm']),
      baseNormForm: serializer.fromJson<String?>(json['baseNormForm']),
      macronBaseNormForm: serializer.fromJson<String?>(
        json['macronBaseNormForm'],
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
      'properNounState': serializer.toJson<i5.ProperNounState?>(
        properNounState,
      ),
      'tokenType': serializer.toJson<int>(tokenType),
      'sentenceIdx': serializer.toJson<int>(sentenceIdx),
      'wordIdx': serializer.toJson<int?>(wordIdx),
      'enclitic': serializer.toJson<String?>(enclitic),
      'expansion': serializer.toJson<String?>(expansion),
      'macronizedWord': serializer.toJson<String>(macronizedWord),
      'uncertaintyBitMask': serializer.toJson<int>(uncertaintyBitMask),
      'ictusBitMask': serializer.toJson<int>(ictusBitMask),
      'italicBitMask': serializer.toJson<int>(italicBitMask),
      'boldBitMask': serializer.toJson<int>(boldBitMask),
      'overlineBitMask': serializer.toJson<int>(overlineBitMask),
      'boxBitMask': serializer.toJson<int>(boxBitMask),
      'numeralValue': serializer.toJson<int?>(numeralValue),
      'isTitle': serializer.toJson<bool>(isTitle),
      'aux_expansionNoMacrons': serializer.toJson<String?>(
        auxExpansionNoMacrons,
      ),
      'aux_plainBase': serializer.toJson<String?>(auxPlainBase),
      'aux_macronBase': serializer.toJson<String?>(auxMacronBase),
      'aux_macronWordLower': serializer.toJson<String?>(auxMacronWordLower),
      'aux_macronBaseLower': serializer.toJson<String?>(auxMacronBaseLower),
      'normForm': serializer.toJson<String?>(normForm),
      'macronNormForm': serializer.toJson<String?>(macronNormForm),
      'baseNormForm': serializer.toJson<String?>(baseNormForm),
      'macronBaseNormForm': serializer.toJson<String?>(macronBaseNormForm),
      'lookupForm': serializer.toJson<String?>(lookupForm),
      'macronLookupForm': serializer.toJson<String?>(macronLookupForm),
    };
  }

  i1.WorkContent copyWith({
    String? workId,
    int? idx,
    String? word,
    String? sourceReference,
    i0.Value<i5.ProperNounState?> properNounState = const i0.Value.absent(),
    int? tokenType,
    int? sentenceIdx,
    i0.Value<int?> wordIdx = const i0.Value.absent(),
    i0.Value<String?> enclitic = const i0.Value.absent(),
    i0.Value<String?> expansion = const i0.Value.absent(),
    String? macronizedWord,
    int? uncertaintyBitMask,
    int? ictusBitMask,
    int? italicBitMask,
    int? boldBitMask,
    int? overlineBitMask,
    int? boxBitMask,
    i0.Value<int?> numeralValue = const i0.Value.absent(),
    bool? isTitle,
    i0.Value<String?> auxExpansionNoMacrons = const i0.Value.absent(),
    i0.Value<String?> auxPlainBase = const i0.Value.absent(),
    i0.Value<String?> auxMacronBase = const i0.Value.absent(),
    i0.Value<String?> auxMacronWordLower = const i0.Value.absent(),
    i0.Value<String?> auxMacronBaseLower = const i0.Value.absent(),
    i0.Value<String?> normForm = const i0.Value.absent(),
    i0.Value<String?> macronNormForm = const i0.Value.absent(),
    i0.Value<String?> baseNormForm = const i0.Value.absent(),
    i0.Value<String?> macronBaseNormForm = const i0.Value.absent(),
    i0.Value<String?> lookupForm = const i0.Value.absent(),
    i0.Value<String?> macronLookupForm = const i0.Value.absent(),
  }) => i1.WorkContent(
    workId: workId ?? this.workId,
    idx: idx ?? this.idx,
    word: word ?? this.word,
    sourceReference: sourceReference ?? this.sourceReference,
    properNounState: properNounState.present
        ? properNounState.value
        : this.properNounState,
    tokenType: tokenType ?? this.tokenType,
    sentenceIdx: sentenceIdx ?? this.sentenceIdx,
    wordIdx: wordIdx.present ? wordIdx.value : this.wordIdx,
    enclitic: enclitic.present ? enclitic.value : this.enclitic,
    expansion: expansion.present ? expansion.value : this.expansion,
    macronizedWord: macronizedWord ?? this.macronizedWord,
    uncertaintyBitMask: uncertaintyBitMask ?? this.uncertaintyBitMask,
    ictusBitMask: ictusBitMask ?? this.ictusBitMask,
    italicBitMask: italicBitMask ?? this.italicBitMask,
    boldBitMask: boldBitMask ?? this.boldBitMask,
    overlineBitMask: overlineBitMask ?? this.overlineBitMask,
    boxBitMask: boxBitMask ?? this.boxBitMask,
    numeralValue: numeralValue.present ? numeralValue.value : this.numeralValue,
    isTitle: isTitle ?? this.isTitle,
    auxExpansionNoMacrons: auxExpansionNoMacrons.present
        ? auxExpansionNoMacrons.value
        : this.auxExpansionNoMacrons,
    auxPlainBase: auxPlainBase.present ? auxPlainBase.value : this.auxPlainBase,
    auxMacronBase: auxMacronBase.present
        ? auxMacronBase.value
        : this.auxMacronBase,
    auxMacronWordLower: auxMacronWordLower.present
        ? auxMacronWordLower.value
        : this.auxMacronWordLower,
    auxMacronBaseLower: auxMacronBaseLower.present
        ? auxMacronBaseLower.value
        : this.auxMacronBaseLower,
    normForm: normForm.present ? normForm.value : this.normForm,
    macronNormForm: macronNormForm.present
        ? macronNormForm.value
        : this.macronNormForm,
    baseNormForm: baseNormForm.present ? baseNormForm.value : this.baseNormForm,
    macronBaseNormForm: macronBaseNormForm.present
        ? macronBaseNormForm.value
        : this.macronBaseNormForm,
    lookupForm: lookupForm.present ? lookupForm.value : this.lookupForm,
    macronLookupForm: macronLookupForm.present
        ? macronLookupForm.value
        : this.macronLookupForm,
  );
  @override
  String toString() {
    return (StringBuffer('WorkContent(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('word: $word, ')
          ..write('sourceReference: $sourceReference, ')
          ..write('properNounState: $properNounState, ')
          ..write('tokenType: $tokenType, ')
          ..write('sentenceIdx: $sentenceIdx, ')
          ..write('wordIdx: $wordIdx, ')
          ..write('enclitic: $enclitic, ')
          ..write('expansion: $expansion, ')
          ..write('macronizedWord: $macronizedWord, ')
          ..write('uncertaintyBitMask: $uncertaintyBitMask, ')
          ..write('ictusBitMask: $ictusBitMask, ')
          ..write('italicBitMask: $italicBitMask, ')
          ..write('boldBitMask: $boldBitMask, ')
          ..write('overlineBitMask: $overlineBitMask, ')
          ..write('boxBitMask: $boxBitMask, ')
          ..write('numeralValue: $numeralValue, ')
          ..write('isTitle: $isTitle, ')
          ..write('auxExpansionNoMacrons: $auxExpansionNoMacrons, ')
          ..write('auxPlainBase: $auxPlainBase, ')
          ..write('auxMacronBase: $auxMacronBase, ')
          ..write('auxMacronWordLower: $auxMacronWordLower, ')
          ..write('auxMacronBaseLower: $auxMacronBaseLower, ')
          ..write('normForm: $normForm, ')
          ..write('macronNormForm: $macronNormForm, ')
          ..write('baseNormForm: $baseNormForm, ')
          ..write('macronBaseNormForm: $macronBaseNormForm, ')
          ..write('lookupForm: $lookupForm, ')
          ..write('macronLookupForm: $macronLookupForm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    workId,
    idx,
    word,
    sourceReference,
    properNounState,
    tokenType,
    sentenceIdx,
    wordIdx,
    enclitic,
    expansion,
    macronizedWord,
    uncertaintyBitMask,
    ictusBitMask,
    italicBitMask,
    boldBitMask,
    overlineBitMask,
    boxBitMask,
    numeralValue,
    isTitle,
    auxExpansionNoMacrons,
    auxPlainBase,
    auxMacronBase,
    auxMacronWordLower,
    auxMacronBaseLower,
    normForm,
    macronNormForm,
    baseNormForm,
    macronBaseNormForm,
    lookupForm,
    macronLookupForm,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.WorkContent &&
          other.workId == this.workId &&
          other.idx == this.idx &&
          other.word == this.word &&
          other.sourceReference == this.sourceReference &&
          other.properNounState == this.properNounState &&
          other.tokenType == this.tokenType &&
          other.sentenceIdx == this.sentenceIdx &&
          other.wordIdx == this.wordIdx &&
          other.enclitic == this.enclitic &&
          other.expansion == this.expansion &&
          other.macronizedWord == this.macronizedWord &&
          other.uncertaintyBitMask == this.uncertaintyBitMask &&
          other.ictusBitMask == this.ictusBitMask &&
          other.italicBitMask == this.italicBitMask &&
          other.boldBitMask == this.boldBitMask &&
          other.overlineBitMask == this.overlineBitMask &&
          other.boxBitMask == this.boxBitMask &&
          other.numeralValue == this.numeralValue &&
          other.isTitle == this.isTitle &&
          other.auxExpansionNoMacrons == this.auxExpansionNoMacrons &&
          other.auxPlainBase == this.auxPlainBase &&
          other.auxMacronBase == this.auxMacronBase &&
          other.auxMacronWordLower == this.auxMacronWordLower &&
          other.auxMacronBaseLower == this.auxMacronBaseLower &&
          other.normForm == this.normForm &&
          other.macronNormForm == this.macronNormForm &&
          other.baseNormForm == this.baseNormForm &&
          other.macronBaseNormForm == this.macronBaseNormForm &&
          other.lookupForm == this.lookupForm &&
          other.macronLookupForm == this.macronLookupForm);
}

class WorkContentsCompanion extends i0.UpdateCompanion<i1.WorkContent> {
  final i0.Value<String> workId;
  final i0.Value<int> idx;
  final i0.Value<String> word;
  final i0.Value<String> sourceReference;
  final i0.Value<i5.ProperNounState?> properNounState;
  final i0.Value<int> tokenType;
  final i0.Value<int> sentenceIdx;
  final i0.Value<int?> wordIdx;
  final i0.Value<String?> enclitic;
  final i0.Value<String?> expansion;
  final i0.Value<String> macronizedWord;
  final i0.Value<int> uncertaintyBitMask;
  final i0.Value<int> ictusBitMask;
  final i0.Value<int> italicBitMask;
  final i0.Value<int> boldBitMask;
  final i0.Value<int> overlineBitMask;
  final i0.Value<int> boxBitMask;
  final i0.Value<int?> numeralValue;
  final i0.Value<bool> isTitle;
  const WorkContentsCompanion({
    this.workId = const i0.Value.absent(),
    this.idx = const i0.Value.absent(),
    this.word = const i0.Value.absent(),
    this.sourceReference = const i0.Value.absent(),
    this.properNounState = const i0.Value.absent(),
    this.tokenType = const i0.Value.absent(),
    this.sentenceIdx = const i0.Value.absent(),
    this.wordIdx = const i0.Value.absent(),
    this.enclitic = const i0.Value.absent(),
    this.expansion = const i0.Value.absent(),
    this.macronizedWord = const i0.Value.absent(),
    this.uncertaintyBitMask = const i0.Value.absent(),
    this.ictusBitMask = const i0.Value.absent(),
    this.italicBitMask = const i0.Value.absent(),
    this.boldBitMask = const i0.Value.absent(),
    this.overlineBitMask = const i0.Value.absent(),
    this.boxBitMask = const i0.Value.absent(),
    this.numeralValue = const i0.Value.absent(),
    this.isTitle = const i0.Value.absent(),
  });
  WorkContentsCompanion.insert({
    required String workId,
    required int idx,
    required String word,
    required String sourceReference,
    this.properNounState = const i0.Value.absent(),
    required int tokenType,
    required int sentenceIdx,
    this.wordIdx = const i0.Value.absent(),
    this.enclitic = const i0.Value.absent(),
    this.expansion = const i0.Value.absent(),
    required String macronizedWord,
    required int uncertaintyBitMask,
    this.ictusBitMask = const i0.Value.absent(),
    this.italicBitMask = const i0.Value.absent(),
    this.boldBitMask = const i0.Value.absent(),
    this.overlineBitMask = const i0.Value.absent(),
    this.boxBitMask = const i0.Value.absent(),
    this.numeralValue = const i0.Value.absent(),
    this.isTitle = const i0.Value.absent(),
  }) : workId = i0.Value(workId),
       idx = i0.Value(idx),
       word = i0.Value(word),
       sourceReference = i0.Value(sourceReference),
       tokenType = i0.Value(tokenType),
       sentenceIdx = i0.Value(sentenceIdx),
       macronizedWord = i0.Value(macronizedWord),
       uncertaintyBitMask = i0.Value(uncertaintyBitMask);
  static i0.Insertable<i1.WorkContent> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<int>? idx,
    i0.Expression<String>? word,
    i0.Expression<String>? sourceReference,
    i0.Expression<int>? properNounState,
    i0.Expression<int>? tokenType,
    i0.Expression<int>? sentenceIdx,
    i0.Expression<int>? wordIdx,
    i0.Expression<String>? enclitic,
    i0.Expression<String>? expansion,
    i0.Expression<String>? macronizedWord,
    i0.Expression<int>? uncertaintyBitMask,
    i0.Expression<int>? ictusBitMask,
    i0.Expression<int>? italicBitMask,
    i0.Expression<int>? boldBitMask,
    i0.Expression<int>? overlineBitMask,
    i0.Expression<int>? boxBitMask,
    i0.Expression<int>? numeralValue,
    i0.Expression<bool>? isTitle,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (idx != null) 'idx': idx,
      if (word != null) 'word': word,
      if (sourceReference != null) 'sourceReference': sourceReference,
      if (properNounState != null) 'properNounState': properNounState,
      if (tokenType != null) 'tokenType': tokenType,
      if (sentenceIdx != null) 'sentenceIdx': sentenceIdx,
      if (wordIdx != null) 'wordIdx': wordIdx,
      if (enclitic != null) 'enclitic': enclitic,
      if (expansion != null) 'expansion': expansion,
      if (macronizedWord != null) 'macronizedWord': macronizedWord,
      if (uncertaintyBitMask != null) 'uncertaintyBitMask': uncertaintyBitMask,
      if (ictusBitMask != null) 'ictusBitMask': ictusBitMask,
      if (italicBitMask != null) 'italicBitMask': italicBitMask,
      if (boldBitMask != null) 'boldBitMask': boldBitMask,
      if (overlineBitMask != null) 'overlineBitMask': overlineBitMask,
      if (boxBitMask != null) 'boxBitMask': boxBitMask,
      if (numeralValue != null) 'numeralValue': numeralValue,
      if (isTitle != null) 'isTitle': isTitle,
    });
  }

  i1.WorkContentsCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<int>? idx,
    i0.Value<String>? word,
    i0.Value<String>? sourceReference,
    i0.Value<i5.ProperNounState?>? properNounState,
    i0.Value<int>? tokenType,
    i0.Value<int>? sentenceIdx,
    i0.Value<int?>? wordIdx,
    i0.Value<String?>? enclitic,
    i0.Value<String?>? expansion,
    i0.Value<String>? macronizedWord,
    i0.Value<int>? uncertaintyBitMask,
    i0.Value<int>? ictusBitMask,
    i0.Value<int>? italicBitMask,
    i0.Value<int>? boldBitMask,
    i0.Value<int>? overlineBitMask,
    i0.Value<int>? boxBitMask,
    i0.Value<int?>? numeralValue,
    i0.Value<bool>? isTitle,
  }) {
    return i1.WorkContentsCompanion(
      workId: workId ?? this.workId,
      idx: idx ?? this.idx,
      word: word ?? this.word,
      sourceReference: sourceReference ?? this.sourceReference,
      properNounState: properNounState ?? this.properNounState,
      tokenType: tokenType ?? this.tokenType,
      sentenceIdx: sentenceIdx ?? this.sentenceIdx,
      wordIdx: wordIdx ?? this.wordIdx,
      enclitic: enclitic ?? this.enclitic,
      expansion: expansion ?? this.expansion,
      macronizedWord: macronizedWord ?? this.macronizedWord,
      uncertaintyBitMask: uncertaintyBitMask ?? this.uncertaintyBitMask,
      ictusBitMask: ictusBitMask ?? this.ictusBitMask,
      italicBitMask: italicBitMask ?? this.italicBitMask,
      boldBitMask: boldBitMask ?? this.boldBitMask,
      overlineBitMask: overlineBitMask ?? this.overlineBitMask,
      boxBitMask: boxBitMask ?? this.boxBitMask,
      numeralValue: numeralValue ?? this.numeralValue,
      isTitle: isTitle ?? this.isTitle,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkContents.$converterworkId.toSql(workId.value),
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
    if (properNounState.present) {
      map['properNounState'] = i0.Variable<int>(
        i1.WorkContents.$converterproperNounStaten.toSql(properNounState.value),
      );
    }
    if (tokenType.present) {
      map['tokenType'] = i0.Variable<int>(tokenType.value);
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
    if (expansion.present) {
      map['expansion'] = i0.Variable<String>(expansion.value);
    }
    if (macronizedWord.present) {
      map['macronizedWord'] = i0.Variable<String>(macronizedWord.value);
    }
    if (uncertaintyBitMask.present) {
      map['uncertaintyBitMask'] = i0.Variable<int>(uncertaintyBitMask.value);
    }
    if (ictusBitMask.present) {
      map['ictusBitMask'] = i0.Variable<int>(ictusBitMask.value);
    }
    if (italicBitMask.present) {
      map['italicBitMask'] = i0.Variable<int>(italicBitMask.value);
    }
    if (boldBitMask.present) {
      map['boldBitMask'] = i0.Variable<int>(boldBitMask.value);
    }
    if (overlineBitMask.present) {
      map['overlineBitMask'] = i0.Variable<int>(overlineBitMask.value);
    }
    if (boxBitMask.present) {
      map['boxBitMask'] = i0.Variable<int>(boxBitMask.value);
    }
    if (numeralValue.present) {
      map['numeralValue'] = i0.Variable<int>(numeralValue.value);
    }
    if (isTitle.present) {
      map['isTitle'] = i0.Variable<bool>(isTitle.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkContentsCompanion(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('word: $word, ')
          ..write('sourceReference: $sourceReference, ')
          ..write('properNounState: $properNounState, ')
          ..write('tokenType: $tokenType, ')
          ..write('sentenceIdx: $sentenceIdx, ')
          ..write('wordIdx: $wordIdx, ')
          ..write('enclitic: $enclitic, ')
          ..write('expansion: $expansion, ')
          ..write('macronizedWord: $macronizedWord, ')
          ..write('uncertaintyBitMask: $uncertaintyBitMask, ')
          ..write('ictusBitMask: $ictusBitMask, ')
          ..write('italicBitMask: $italicBitMask, ')
          ..write('boldBitMask: $boldBitMask, ')
          ..write('overlineBitMask: $overlineBitMask, ')
          ..write('boxBitMask: $boxBitMask, ')
          ..write('numeralValue: $numeralValue, ')
          ..write('isTitle: $isTitle')
          ..write(')'))
        .toString();
  }
}

class WorkContentSubdivisions extends i0.Table
    with i0.TableInfo<WorkContentSubdivisions, i1.WorkContentSubdivision> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkContentSubdivisions(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.WorkContentSubdivisions.$converterworkId);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> node =
      i0.GeneratedColumn<i2.Uint8List>(
        'node',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (LENGTH(node) = 16)',
      ).withConverter<String>(i1.WorkContentSubdivisions.$converternode);
  late final i0.GeneratedColumnWithTypeConverter<i6.SubdivisionType, String>
  typ = i0.GeneratedColumn<String>(
    'typ',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typ IN (\'VERS\', \'BOOK\', \'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'SECT\', \'ACT\', \'SCEN\', \'LETT\', \'ORAT\', \'LGRP\', \'SPCH\', \'TITL\', \'PARA\'))',
  ).withConverter<i6.SubdivisionType>(i1.WorkContentSubdivisions.$convertertyp);
  static const i0.VerificationMeta _cntMeta = const i0.VerificationMeta('cnt');
  late final i0.GeneratedColumn<int> cnt = i0.GeneratedColumn<int>(
    'cnt',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (cnt >= 0)',
  );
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
  late final i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List> parent =
      i0.GeneratedColumn<i2.Uint8List>(
        'parent',
        aliasedName,
        true,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: false,
        $customConstraints: 'CHECK (parent IS NULL OR LENGTH(parent) = 16)',
      ).withConverter<String?>(i1.WorkContentSubdivisions.$converterparentn);
  static const i0.VerificationMeta _fromIndexMeta = const i0.VerificationMeta(
    'fromIndex',
  );
  late final i0.GeneratedColumn<int> fromIndex = i0.GeneratedColumn<int>(
    'fromIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (fromIndex >= 0)',
  );
  static const i0.VerificationMeta _toIndexMeta = const i0.VerificationMeta(
    'toIndex',
  );
  late final i0.GeneratedColumn<int> toIndex = i0.GeneratedColumn<int>(
    'toIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _editionLabelMeta =
      const i0.VerificationMeta('editionLabel');
  late final i0.GeneratedColumn<String> editionLabel =
      i0.GeneratedColumn<String>(
        'editionLabel',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    node,
    typ,
    cnt,
    name,
    parent,
    fromIndex,
    toIndex,
    editionLabel,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'WorkContentSubdivisions';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.WorkContentSubdivision> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cnt')) {
      context.handle(
        _cntMeta,
        cnt.isAcceptableOrUnknown(data['cnt']!, _cntMeta),
      );
    } else if (isInserting) {
      context.missing(_cntMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('fromIndex')) {
      context.handle(
        _fromIndexMeta,
        fromIndex.isAcceptableOrUnknown(data['fromIndex']!, _fromIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_fromIndexMeta);
    }
    if (data.containsKey('toIndex')) {
      context.handle(
        _toIndexMeta,
        toIndex.isAcceptableOrUnknown(data['toIndex']!, _toIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_toIndexMeta);
    }
    if (data.containsKey('editionLabel')) {
      context.handle(
        _editionLabelMeta,
        editionLabel.isAcceptableOrUnknown(
          data['editionLabel']!,
          _editionLabelMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {workId, node};
  @override
  i1.WorkContentSubdivision map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.WorkContentSubdivision(
      workId: i1.WorkContentSubdivisions.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      node: i1.WorkContentSubdivisions.$converternode.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}node'],
        )!,
      ),
      typ: i1.WorkContentSubdivisions.$convertertyp.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}typ'],
        )!,
      ),
      cnt: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}cnt'],
      )!,
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      parent: i1.WorkContentSubdivisions.$converterparentn.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}parent'],
        ),
      ),
      fromIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}fromIndex'],
      )!,
      toIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}toIndex'],
      )!,
      editionLabel: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}editionLabel'],
      ),
    );
  }

  @override
  WorkContentSubdivisions createAlias(String alias) {
    return WorkContentSubdivisions(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  static i0.TypeConverter<String, i2.Uint8List> $converternode =
      const i3.UuidConverter();
  static i0.TypeConverter<i6.SubdivisionType, String> $convertertyp =
      const i6.SubdivisionTypeConverter();
  static i0.TypeConverter<String, i2.Uint8List> $converterparent =
      const i3.UuidConverter();
  static i0.TypeConverter<String?, i2.Uint8List?> $converterparentn =
      i0.NullAwareTypeConverter.wrap($converterparent);
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (workId, node)',
    'FOREIGN KEY (workId, fromIndex) REFERENCES WorkContents(workId, idx)',
    'FOREIGN KEY (workId, toIndex) REFERENCES WorkContents(workId, idx)',
    'FOREIGN KEY (workId, parent) REFERENCES WorkContentSubdivisions(workId, node) DEFERRABLE INITIALLY DEFERRED',
    'CHECK (fromIndex <= toIndex)',
    'CHECK (typ NOT IN (\'BOOK\', \'ACT\', \'ORAT\') OR parent IS NULL)',
    'CHECK (parent IS NOT NULL OR typ IN (\'BOOK\', \'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'SECT\', \'ACT\', \'LETT\', \'ORAT\', \'VERS\', \'SPCH\'))',
    'CHECK (typ IN (\'VERS\', \'BOOK\', \'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'SECT\', \'ACT\', \'SCEN\', \'LETT\', \'ORAT\', \'LGRP\', \'SPCH\', \'PARA\') OR LENGTH(TRIM(name)) > 0)',
    'CHECK (typ = \'VERS\' OR (editionLabel IS NOT NULL) = (typ IN (\'BOOK\', \'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'SECT\', \'ACT\', \'SCEN\', \'LETT\', \'ORAT\')))',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WorkContentSubdivision extends i0.DataClass
    implements i0.Insertable<i1.WorkContentSubdivision> {
  final String workId;
  final String node;
  final i6.SubdivisionType typ;
  final int cnt;
  final String name;
  final String? parent;
  final int fromIndex;
  final int toIndex;
  final String? editionLabel;
  const WorkContentSubdivision({
    required this.workId,
    required this.node,
    required this.typ,
    required this.cnt,
    required this.name,
    this.parent,
    required this.fromIndex,
    required this.toIndex,
    this.editionLabel,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentSubdivisions.$converterworkId.toSql(workId),
      );
    }
    {
      map['node'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentSubdivisions.$converternode.toSql(node),
      );
    }
    {
      map['typ'] = i0.Variable<String>(
        i1.WorkContentSubdivisions.$convertertyp.toSql(typ),
      );
    }
    map['cnt'] = i0.Variable<int>(cnt);
    map['name'] = i0.Variable<String>(name);
    if (!nullToAbsent || parent != null) {
      map['parent'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentSubdivisions.$converterparentn.toSql(parent),
      );
    }
    map['fromIndex'] = i0.Variable<int>(fromIndex);
    map['toIndex'] = i0.Variable<int>(toIndex);
    if (!nullToAbsent || editionLabel != null) {
      map['editionLabel'] = i0.Variable<String>(editionLabel);
    }
    return map;
  }

  i1.WorkContentSubdivisionsCompanion toCompanion(bool nullToAbsent) {
    return i1.WorkContentSubdivisionsCompanion(
      workId: i0.Value(workId),
      node: i0.Value(node),
      typ: i0.Value(typ),
      cnt: i0.Value(cnt),
      name: i0.Value(name),
      parent: parent == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(parent),
      fromIndex: i0.Value(fromIndex),
      toIndex: i0.Value(toIndex),
      editionLabel: editionLabel == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(editionLabel),
    );
  }

  factory WorkContentSubdivision.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return WorkContentSubdivision(
      workId: serializer.fromJson<String>(json['workId']),
      node: serializer.fromJson<String>(json['node']),
      typ: serializer.fromJson<i6.SubdivisionType>(json['typ']),
      cnt: serializer.fromJson<int>(json['cnt']),
      name: serializer.fromJson<String>(json['name']),
      parent: serializer.fromJson<String?>(json['parent']),
      fromIndex: serializer.fromJson<int>(json['fromIndex']),
      toIndex: serializer.fromJson<int>(json['toIndex']),
      editionLabel: serializer.fromJson<String?>(json['editionLabel']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'node': serializer.toJson<String>(node),
      'typ': serializer.toJson<i6.SubdivisionType>(typ),
      'cnt': serializer.toJson<int>(cnt),
      'name': serializer.toJson<String>(name),
      'parent': serializer.toJson<String?>(parent),
      'fromIndex': serializer.toJson<int>(fromIndex),
      'toIndex': serializer.toJson<int>(toIndex),
      'editionLabel': serializer.toJson<String?>(editionLabel),
    };
  }

  i1.WorkContentSubdivision copyWith({
    String? workId,
    String? node,
    i6.SubdivisionType? typ,
    int? cnt,
    String? name,
    i0.Value<String?> parent = const i0.Value.absent(),
    int? fromIndex,
    int? toIndex,
    i0.Value<String?> editionLabel = const i0.Value.absent(),
  }) => i1.WorkContentSubdivision(
    workId: workId ?? this.workId,
    node: node ?? this.node,
    typ: typ ?? this.typ,
    cnt: cnt ?? this.cnt,
    name: name ?? this.name,
    parent: parent.present ? parent.value : this.parent,
    fromIndex: fromIndex ?? this.fromIndex,
    toIndex: toIndex ?? this.toIndex,
    editionLabel: editionLabel.present ? editionLabel.value : this.editionLabel,
  );
  WorkContentSubdivision copyWithCompanion(
    i1.WorkContentSubdivisionsCompanion data,
  ) {
    return WorkContentSubdivision(
      workId: data.workId.present ? data.workId.value : this.workId,
      node: data.node.present ? data.node.value : this.node,
      typ: data.typ.present ? data.typ.value : this.typ,
      cnt: data.cnt.present ? data.cnt.value : this.cnt,
      name: data.name.present ? data.name.value : this.name,
      parent: data.parent.present ? data.parent.value : this.parent,
      fromIndex: data.fromIndex.present ? data.fromIndex.value : this.fromIndex,
      toIndex: data.toIndex.present ? data.toIndex.value : this.toIndex,
      editionLabel: data.editionLabel.present
          ? data.editionLabel.value
          : this.editionLabel,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkContentSubdivision(')
          ..write('workId: $workId, ')
          ..write('node: $node, ')
          ..write('typ: $typ, ')
          ..write('cnt: $cnt, ')
          ..write('name: $name, ')
          ..write('parent: $parent, ')
          ..write('fromIndex: $fromIndex, ')
          ..write('toIndex: $toIndex, ')
          ..write('editionLabel: $editionLabel')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    workId,
    node,
    typ,
    cnt,
    name,
    parent,
    fromIndex,
    toIndex,
    editionLabel,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.WorkContentSubdivision &&
          other.workId == this.workId &&
          other.node == this.node &&
          other.typ == this.typ &&
          other.cnt == this.cnt &&
          other.name == this.name &&
          other.parent == this.parent &&
          other.fromIndex == this.fromIndex &&
          other.toIndex == this.toIndex &&
          other.editionLabel == this.editionLabel);
}

class WorkContentSubdivisionsCompanion
    extends i0.UpdateCompanion<i1.WorkContentSubdivision> {
  final i0.Value<String> workId;
  final i0.Value<String> node;
  final i0.Value<i6.SubdivisionType> typ;
  final i0.Value<int> cnt;
  final i0.Value<String> name;
  final i0.Value<String?> parent;
  final i0.Value<int> fromIndex;
  final i0.Value<int> toIndex;
  final i0.Value<String?> editionLabel;
  const WorkContentSubdivisionsCompanion({
    this.workId = const i0.Value.absent(),
    this.node = const i0.Value.absent(),
    this.typ = const i0.Value.absent(),
    this.cnt = const i0.Value.absent(),
    this.name = const i0.Value.absent(),
    this.parent = const i0.Value.absent(),
    this.fromIndex = const i0.Value.absent(),
    this.toIndex = const i0.Value.absent(),
    this.editionLabel = const i0.Value.absent(),
  });
  WorkContentSubdivisionsCompanion.insert({
    required String workId,
    required String node,
    required i6.SubdivisionType typ,
    required int cnt,
    required String name,
    this.parent = const i0.Value.absent(),
    required int fromIndex,
    required int toIndex,
    this.editionLabel = const i0.Value.absent(),
  }) : workId = i0.Value(workId),
       node = i0.Value(node),
       typ = i0.Value(typ),
       cnt = i0.Value(cnt),
       name = i0.Value(name),
       fromIndex = i0.Value(fromIndex),
       toIndex = i0.Value(toIndex);
  static i0.Insertable<i1.WorkContentSubdivision> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<i2.Uint8List>? node,
    i0.Expression<String>? typ,
    i0.Expression<int>? cnt,
    i0.Expression<String>? name,
    i0.Expression<i2.Uint8List>? parent,
    i0.Expression<int>? fromIndex,
    i0.Expression<int>? toIndex,
    i0.Expression<String>? editionLabel,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (node != null) 'node': node,
      if (typ != null) 'typ': typ,
      if (cnt != null) 'cnt': cnt,
      if (name != null) 'name': name,
      if (parent != null) 'parent': parent,
      if (fromIndex != null) 'fromIndex': fromIndex,
      if (toIndex != null) 'toIndex': toIndex,
      if (editionLabel != null) 'editionLabel': editionLabel,
    });
  }

  i1.WorkContentSubdivisionsCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<String>? node,
    i0.Value<i6.SubdivisionType>? typ,
    i0.Value<int>? cnt,
    i0.Value<String>? name,
    i0.Value<String?>? parent,
    i0.Value<int>? fromIndex,
    i0.Value<int>? toIndex,
    i0.Value<String?>? editionLabel,
  }) {
    return i1.WorkContentSubdivisionsCompanion(
      workId: workId ?? this.workId,
      node: node ?? this.node,
      typ: typ ?? this.typ,
      cnt: cnt ?? this.cnt,
      name: name ?? this.name,
      parent: parent ?? this.parent,
      fromIndex: fromIndex ?? this.fromIndex,
      toIndex: toIndex ?? this.toIndex,
      editionLabel: editionLabel ?? this.editionLabel,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentSubdivisions.$converterworkId.toSql(workId.value),
      );
    }
    if (node.present) {
      map['node'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentSubdivisions.$converternode.toSql(node.value),
      );
    }
    if (typ.present) {
      map['typ'] = i0.Variable<String>(
        i1.WorkContentSubdivisions.$convertertyp.toSql(typ.value),
      );
    }
    if (cnt.present) {
      map['cnt'] = i0.Variable<int>(cnt.value);
    }
    if (name.present) {
      map['name'] = i0.Variable<String>(name.value);
    }
    if (parent.present) {
      map['parent'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentSubdivisions.$converterparentn.toSql(parent.value),
      );
    }
    if (fromIndex.present) {
      map['fromIndex'] = i0.Variable<int>(fromIndex.value);
    }
    if (toIndex.present) {
      map['toIndex'] = i0.Variable<int>(toIndex.value);
    }
    if (editionLabel.present) {
      map['editionLabel'] = i0.Variable<String>(editionLabel.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkContentSubdivisionsCompanion(')
          ..write('workId: $workId, ')
          ..write('node: $node, ')
          ..write('typ: $typ, ')
          ..write('cnt: $cnt, ')
          ..write('name: $name, ')
          ..write('parent: $parent, ')
          ..write('fromIndex: $fromIndex, ')
          ..write('toIndex: $toIndex, ')
          ..write('editionLabel: $editionLabel')
          ..write(')'))
        .toString();
  }
}

i0.Index get workContentSubdivisionsParent => i0.Index(
  'WorkContentSubdivisions_Parent',
  'CREATE INDEX WorkContentSubdivisions_Parent ON WorkContentSubdivisions (parent)',
);
i0.Index get workContentSubdivisionsTitle => i0.Index(
  'WorkContentSubdivisions_Title',
  'CREATE UNIQUE INDEX WorkContentSubdivisions_Title ON WorkContentSubdivisions (workId, parent) WHERE typ = \'TITL\'',
);

class WorkContentSupplementary extends i0.Table
    with
        i0.TableInfo<
          WorkContentSupplementary,
          i1.WorkContentSupplementaryData
        > {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkContentSupplementary(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.WorkContentSupplementary.$converterworkId);
  static const i0.VerificationMeta _typMeta = const i0.VerificationMeta('typ');
  late final i0.GeneratedColumn<String> typ = i0.GeneratedColumn<String>(
    'typ',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typ IN (\'NOTE\', \'GAP\', \'ABBR\', \'LANG\', \'REND\', \'WORK\', \'DATE\', \'BIBL\', \'EDIT\', \'MLST\'))',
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
  static const i0.VerificationMeta _fromIndexMeta = const i0.VerificationMeta(
    'fromIndex',
  );
  late final i0.GeneratedColumn<int> fromIndex = i0.GeneratedColumn<int>(
    'fromIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (fromIndex >= 0)',
  );
  static const i0.VerificationMeta _toIndexMeta = const i0.VerificationMeta(
    'toIndex',
  );
  late final i0.GeneratedColumn<int> toIndex = i0.GeneratedColumn<int>(
    'toIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _valMeta = const i0.VerificationMeta('val');
  late final i0.GeneratedColumn<String> val = i0.GeneratedColumn<String>(
    'val',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    typ,
    cnt,
    fromIndex,
    toIndex,
    val,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'WorkContentSupplementary';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.WorkContentSupplementaryData> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('typ')) {
      context.handle(
        _typMeta,
        typ.isAcceptableOrUnknown(data['typ']!, _typMeta),
      );
    } else if (isInserting) {
      context.missing(_typMeta);
    }
    if (data.containsKey('cnt')) {
      context.handle(
        _cntMeta,
        cnt.isAcceptableOrUnknown(data['cnt']!, _cntMeta),
      );
    } else if (isInserting) {
      context.missing(_cntMeta);
    }
    if (data.containsKey('fromIndex')) {
      context.handle(
        _fromIndexMeta,
        fromIndex.isAcceptableOrUnknown(data['fromIndex']!, _fromIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_fromIndexMeta);
    }
    if (data.containsKey('toIndex')) {
      context.handle(
        _toIndexMeta,
        toIndex.isAcceptableOrUnknown(data['toIndex']!, _toIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_toIndexMeta);
    }
    if (data.containsKey('val')) {
      context.handle(
        _valMeta,
        val.isAcceptableOrUnknown(data['val']!, _valMeta),
      );
    } else if (isInserting) {
      context.missing(_valMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {workId, typ, cnt};
  @override
  i1.WorkContentSupplementaryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.WorkContentSupplementaryData(
      workId: i1.WorkContentSupplementary.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      typ: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}typ'],
      )!,
      cnt: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}cnt'],
      )!,
      fromIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}fromIndex'],
      )!,
      toIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}toIndex'],
      )!,
      val: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}val'],
      )!,
    );
  }

  @override
  WorkContentSupplementary createAlias(String alias) {
    return WorkContentSupplementary(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (workId, typ, cnt)',
    'FOREIGN KEY (workId) REFERENCES Works(id)',
    'CHECK (fromIndex <= toIndex)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WorkContentSupplementaryData extends i0.DataClass
    implements i0.Insertable<i1.WorkContentSupplementaryData> {
  final String workId;
  final String typ;
  final int cnt;
  final int fromIndex;
  final int toIndex;
  final String val;
  const WorkContentSupplementaryData({
    required this.workId,
    required this.typ,
    required this.cnt,
    required this.fromIndex,
    required this.toIndex,
    required this.val,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentSupplementary.$converterworkId.toSql(workId),
      );
    }
    map['typ'] = i0.Variable<String>(typ);
    map['cnt'] = i0.Variable<int>(cnt);
    map['fromIndex'] = i0.Variable<int>(fromIndex);
    map['toIndex'] = i0.Variable<int>(toIndex);
    map['val'] = i0.Variable<String>(val);
    return map;
  }

  i1.WorkContentSupplementaryCompanion toCompanion(bool nullToAbsent) {
    return i1.WorkContentSupplementaryCompanion(
      workId: i0.Value(workId),
      typ: i0.Value(typ),
      cnt: i0.Value(cnt),
      fromIndex: i0.Value(fromIndex),
      toIndex: i0.Value(toIndex),
      val: i0.Value(val),
    );
  }

  factory WorkContentSupplementaryData.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return WorkContentSupplementaryData(
      workId: serializer.fromJson<String>(json['workId']),
      typ: serializer.fromJson<String>(json['typ']),
      cnt: serializer.fromJson<int>(json['cnt']),
      fromIndex: serializer.fromJson<int>(json['fromIndex']),
      toIndex: serializer.fromJson<int>(json['toIndex']),
      val: serializer.fromJson<String>(json['val']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'typ': serializer.toJson<String>(typ),
      'cnt': serializer.toJson<int>(cnt),
      'fromIndex': serializer.toJson<int>(fromIndex),
      'toIndex': serializer.toJson<int>(toIndex),
      'val': serializer.toJson<String>(val),
    };
  }

  i1.WorkContentSupplementaryData copyWith({
    String? workId,
    String? typ,
    int? cnt,
    int? fromIndex,
    int? toIndex,
    String? val,
  }) => i1.WorkContentSupplementaryData(
    workId: workId ?? this.workId,
    typ: typ ?? this.typ,
    cnt: cnt ?? this.cnt,
    fromIndex: fromIndex ?? this.fromIndex,
    toIndex: toIndex ?? this.toIndex,
    val: val ?? this.val,
  );
  WorkContentSupplementaryData copyWithCompanion(
    i1.WorkContentSupplementaryCompanion data,
  ) {
    return WorkContentSupplementaryData(
      workId: data.workId.present ? data.workId.value : this.workId,
      typ: data.typ.present ? data.typ.value : this.typ,
      cnt: data.cnt.present ? data.cnt.value : this.cnt,
      fromIndex: data.fromIndex.present ? data.fromIndex.value : this.fromIndex,
      toIndex: data.toIndex.present ? data.toIndex.value : this.toIndex,
      val: data.val.present ? data.val.value : this.val,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkContentSupplementaryData(')
          ..write('workId: $workId, ')
          ..write('typ: $typ, ')
          ..write('cnt: $cnt, ')
          ..write('fromIndex: $fromIndex, ')
          ..write('toIndex: $toIndex, ')
          ..write('val: $val')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workId, typ, cnt, fromIndex, toIndex, val);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.WorkContentSupplementaryData &&
          other.workId == this.workId &&
          other.typ == this.typ &&
          other.cnt == this.cnt &&
          other.fromIndex == this.fromIndex &&
          other.toIndex == this.toIndex &&
          other.val == this.val);
}

class WorkContentSupplementaryCompanion
    extends i0.UpdateCompanion<i1.WorkContentSupplementaryData> {
  final i0.Value<String> workId;
  final i0.Value<String> typ;
  final i0.Value<int> cnt;
  final i0.Value<int> fromIndex;
  final i0.Value<int> toIndex;
  final i0.Value<String> val;
  const WorkContentSupplementaryCompanion({
    this.workId = const i0.Value.absent(),
    this.typ = const i0.Value.absent(),
    this.cnt = const i0.Value.absent(),
    this.fromIndex = const i0.Value.absent(),
    this.toIndex = const i0.Value.absent(),
    this.val = const i0.Value.absent(),
  });
  WorkContentSupplementaryCompanion.insert({
    required String workId,
    required String typ,
    required int cnt,
    required int fromIndex,
    required int toIndex,
    required String val,
  }) : workId = i0.Value(workId),
       typ = i0.Value(typ),
       cnt = i0.Value(cnt),
       fromIndex = i0.Value(fromIndex),
       toIndex = i0.Value(toIndex),
       val = i0.Value(val);
  static i0.Insertable<i1.WorkContentSupplementaryData> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<String>? typ,
    i0.Expression<int>? cnt,
    i0.Expression<int>? fromIndex,
    i0.Expression<int>? toIndex,
    i0.Expression<String>? val,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (typ != null) 'typ': typ,
      if (cnt != null) 'cnt': cnt,
      if (fromIndex != null) 'fromIndex': fromIndex,
      if (toIndex != null) 'toIndex': toIndex,
      if (val != null) 'val': val,
    });
  }

  i1.WorkContentSupplementaryCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<String>? typ,
    i0.Value<int>? cnt,
    i0.Value<int>? fromIndex,
    i0.Value<int>? toIndex,
    i0.Value<String>? val,
  }) {
    return i1.WorkContentSupplementaryCompanion(
      workId: workId ?? this.workId,
      typ: typ ?? this.typ,
      cnt: cnt ?? this.cnt,
      fromIndex: fromIndex ?? this.fromIndex,
      toIndex: toIndex ?? this.toIndex,
      val: val ?? this.val,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentSupplementary.$converterworkId.toSql(workId.value),
      );
    }
    if (typ.present) {
      map['typ'] = i0.Variable<String>(typ.value);
    }
    if (cnt.present) {
      map['cnt'] = i0.Variable<int>(cnt.value);
    }
    if (fromIndex.present) {
      map['fromIndex'] = i0.Variable<int>(fromIndex.value);
    }
    if (toIndex.present) {
      map['toIndex'] = i0.Variable<int>(toIndex.value);
    }
    if (val.present) {
      map['val'] = i0.Variable<String>(val.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkContentSupplementaryCompanion(')
          ..write('workId: $workId, ')
          ..write('typ: $typ, ')
          ..write('cnt: $cnt, ')
          ..write('fromIndex: $fromIndex, ')
          ..write('toIndex: $toIndex, ')
          ..write('val: $val')
          ..write(')'))
        .toString();
  }
}

class WorkContentRomanDays extends i0.Table
    with i0.TableInfo<WorkContentRomanDays, i1.WorkContentRomanDay> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkContentRomanDays(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.WorkContentRomanDays.$converterworkId);
  static const i0.VerificationMeta _fromIndexMeta = const i0.VerificationMeta(
    'fromIndex',
  );
  late final i0.GeneratedColumn<int> fromIndex = i0.GeneratedColumn<int>(
    'fromIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (fromIndex >= 0)',
  );
  static const i0.VerificationMeta _toIndexMeta = const i0.VerificationMeta(
    'toIndex',
  );
  late final i0.GeneratedColumn<int> toIndex = i0.GeneratedColumn<int>(
    'toIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _positionMeta = const i0.VerificationMeta(
    'position',
  );
  late final i0.GeneratedColumn<int> position = i0.GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (position >= 0)',
  );
  static const i0.VerificationMeta _referenceMeta = const i0.VerificationMeta(
    'reference',
  );
  late final i0.GeneratedColumn<String> reference = i0.GeneratedColumn<String>(
    'reference',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (reference IN (\'kalends\', \'nones\', \'ides\', \'terminalia\', \'quinquatrus\', \'parilia\', \'compitalia\', \'ludi apollinares\'))',
  );
  static const i0.VerificationMeta _referenceMonthMeta =
      const i0.VerificationMeta('referenceMonth');
  late final i0.GeneratedColumn<int> referenceMonth = i0.GeneratedColumn<int>(
    'referenceMonth',
    aliasedName,
    true,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (referenceMonth BETWEEN 1 AND 13)',
  );
  static const i0.VerificationMeta _offsetDaysMeta = const i0.VerificationMeta(
    'offsetDays',
  );
  late final i0.GeneratedColumn<int> offsetDays = i0.GeneratedColumn<int>(
    'offsetDays',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _monthMeta = const i0.VerificationMeta(
    'month',
  );
  late final i0.GeneratedColumn<int> month = i0.GeneratedColumn<int>(
    'month',
    aliasedName,
    true,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (month BETWEEN 1 AND 13)',
  );
  static const i0.VerificationMeta _dayOfMonthMeta = const i0.VerificationMeta(
    'dayOfMonth',
  );
  late final i0.GeneratedColumn<int> dayOfMonth = i0.GeneratedColumn<int>(
    'dayOfMonth',
    aliasedName,
    true,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (dayOfMonth BETWEEN 1 AND 31)',
  );
  static const i0.VerificationMeta _isApproximateMeta =
      const i0.VerificationMeta('isApproximate');
  late final i0.GeneratedColumn<bool> isApproximate = i0.GeneratedColumn<bool>(
    'isApproximate',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _isAnAlternativeMeta =
      const i0.VerificationMeta('isAnAlternative');
  late final i0.GeneratedColumn<bool> isAnAlternative =
      i0.GeneratedColumn<bool>(
        'isAnAlternative',
        aliasedName,
        false,
        type: i0.DriftSqlType.bool,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    fromIndex,
    toIndex,
    position,
    reference,
    referenceMonth,
    offsetDays,
    month,
    dayOfMonth,
    isApproximate,
    isAnAlternative,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'WorkContentRomanDays';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.WorkContentRomanDay> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('fromIndex')) {
      context.handle(
        _fromIndexMeta,
        fromIndex.isAcceptableOrUnknown(data['fromIndex']!, _fromIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_fromIndexMeta);
    }
    if (data.containsKey('toIndex')) {
      context.handle(
        _toIndexMeta,
        toIndex.isAcceptableOrUnknown(data['toIndex']!, _toIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_toIndexMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
    }
    if (data.containsKey('referenceMonth')) {
      context.handle(
        _referenceMonthMeta,
        referenceMonth.isAcceptableOrUnknown(
          data['referenceMonth']!,
          _referenceMonthMeta,
        ),
      );
    }
    if (data.containsKey('offsetDays')) {
      context.handle(
        _offsetDaysMeta,
        offsetDays.isAcceptableOrUnknown(data['offsetDays']!, _offsetDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_offsetDaysMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    }
    if (data.containsKey('dayOfMonth')) {
      context.handle(
        _dayOfMonthMeta,
        dayOfMonth.isAcceptableOrUnknown(data['dayOfMonth']!, _dayOfMonthMeta),
      );
    }
    if (data.containsKey('isApproximate')) {
      context.handle(
        _isApproximateMeta,
        isApproximate.isAcceptableOrUnknown(
          data['isApproximate']!,
          _isApproximateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isApproximateMeta);
    }
    if (data.containsKey('isAnAlternative')) {
      context.handle(
        _isAnAlternativeMeta,
        isAnAlternative.isAcceptableOrUnknown(
          data['isAnAlternative']!,
          _isAnAlternativeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isAnAlternativeMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {workId, fromIndex, position};
  @override
  i1.WorkContentRomanDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.WorkContentRomanDay(
      workId: i1.WorkContentRomanDays.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      fromIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}fromIndex'],
      )!,
      toIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}toIndex'],
      )!,
      position: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      referenceMonth: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}referenceMonth'],
      ),
      offsetDays: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}offsetDays'],
      )!,
      month: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}month'],
      ),
      dayOfMonth: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}dayOfMonth'],
      ),
      isApproximate: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isApproximate'],
      )!,
      isAnAlternative: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isAnAlternative'],
      )!,
    );
  }

  @override
  WorkContentRomanDays createAlias(String alias) {
    return WorkContentRomanDays(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (workId, fromIndex, position)',
    'FOREIGN KEY (workId) REFERENCES Works(id)',
    'CHECK (fromIndex <= toIndex)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WorkContentRomanDay extends i0.DataClass
    implements i0.Insertable<i1.WorkContentRomanDay> {
  final String workId;
  final int fromIndex;
  final int toIndex;
  final int position;
  final String reference;
  final int? referenceMonth;

  ///13 = intercalary
  final int offsetDays;
  final int? month;

  ///13 = intercalary
  final int? dayOfMonth;
  final bool isApproximate;
  final bool isAnAlternative;
  const WorkContentRomanDay({
    required this.workId,
    required this.fromIndex,
    required this.toIndex,
    required this.position,
    required this.reference,
    this.referenceMonth,
    required this.offsetDays,
    this.month,
    this.dayOfMonth,
    required this.isApproximate,
    required this.isAnAlternative,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentRomanDays.$converterworkId.toSql(workId),
      );
    }
    map['fromIndex'] = i0.Variable<int>(fromIndex);
    map['toIndex'] = i0.Variable<int>(toIndex);
    map['position'] = i0.Variable<int>(position);
    map['reference'] = i0.Variable<String>(reference);
    if (!nullToAbsent || referenceMonth != null) {
      map['referenceMonth'] = i0.Variable<int>(referenceMonth);
    }
    map['offsetDays'] = i0.Variable<int>(offsetDays);
    if (!nullToAbsent || month != null) {
      map['month'] = i0.Variable<int>(month);
    }
    if (!nullToAbsent || dayOfMonth != null) {
      map['dayOfMonth'] = i0.Variable<int>(dayOfMonth);
    }
    map['isApproximate'] = i0.Variable<bool>(isApproximate);
    map['isAnAlternative'] = i0.Variable<bool>(isAnAlternative);
    return map;
  }

  i1.WorkContentRomanDaysCompanion toCompanion(bool nullToAbsent) {
    return i1.WorkContentRomanDaysCompanion(
      workId: i0.Value(workId),
      fromIndex: i0.Value(fromIndex),
      toIndex: i0.Value(toIndex),
      position: i0.Value(position),
      reference: i0.Value(reference),
      referenceMonth: referenceMonth == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(referenceMonth),
      offsetDays: i0.Value(offsetDays),
      month: month == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(month),
      dayOfMonth: dayOfMonth == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(dayOfMonth),
      isApproximate: i0.Value(isApproximate),
      isAnAlternative: i0.Value(isAnAlternative),
    );
  }

  factory WorkContentRomanDay.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return WorkContentRomanDay(
      workId: serializer.fromJson<String>(json['workId']),
      fromIndex: serializer.fromJson<int>(json['fromIndex']),
      toIndex: serializer.fromJson<int>(json['toIndex']),
      position: serializer.fromJson<int>(json['position']),
      reference: serializer.fromJson<String>(json['reference']),
      referenceMonth: serializer.fromJson<int?>(json['referenceMonth']),
      offsetDays: serializer.fromJson<int>(json['offsetDays']),
      month: serializer.fromJson<int?>(json['month']),
      dayOfMonth: serializer.fromJson<int?>(json['dayOfMonth']),
      isApproximate: serializer.fromJson<bool>(json['isApproximate']),
      isAnAlternative: serializer.fromJson<bool>(json['isAnAlternative']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'fromIndex': serializer.toJson<int>(fromIndex),
      'toIndex': serializer.toJson<int>(toIndex),
      'position': serializer.toJson<int>(position),
      'reference': serializer.toJson<String>(reference),
      'referenceMonth': serializer.toJson<int?>(referenceMonth),
      'offsetDays': serializer.toJson<int>(offsetDays),
      'month': serializer.toJson<int?>(month),
      'dayOfMonth': serializer.toJson<int?>(dayOfMonth),
      'isApproximate': serializer.toJson<bool>(isApproximate),
      'isAnAlternative': serializer.toJson<bool>(isAnAlternative),
    };
  }

  i1.WorkContentRomanDay copyWith({
    String? workId,
    int? fromIndex,
    int? toIndex,
    int? position,
    String? reference,
    i0.Value<int?> referenceMonth = const i0.Value.absent(),
    int? offsetDays,
    i0.Value<int?> month = const i0.Value.absent(),
    i0.Value<int?> dayOfMonth = const i0.Value.absent(),
    bool? isApproximate,
    bool? isAnAlternative,
  }) => i1.WorkContentRomanDay(
    workId: workId ?? this.workId,
    fromIndex: fromIndex ?? this.fromIndex,
    toIndex: toIndex ?? this.toIndex,
    position: position ?? this.position,
    reference: reference ?? this.reference,
    referenceMonth: referenceMonth.present
        ? referenceMonth.value
        : this.referenceMonth,
    offsetDays: offsetDays ?? this.offsetDays,
    month: month.present ? month.value : this.month,
    dayOfMonth: dayOfMonth.present ? dayOfMonth.value : this.dayOfMonth,
    isApproximate: isApproximate ?? this.isApproximate,
    isAnAlternative: isAnAlternative ?? this.isAnAlternative,
  );
  WorkContentRomanDay copyWithCompanion(i1.WorkContentRomanDaysCompanion data) {
    return WorkContentRomanDay(
      workId: data.workId.present ? data.workId.value : this.workId,
      fromIndex: data.fromIndex.present ? data.fromIndex.value : this.fromIndex,
      toIndex: data.toIndex.present ? data.toIndex.value : this.toIndex,
      position: data.position.present ? data.position.value : this.position,
      reference: data.reference.present ? data.reference.value : this.reference,
      referenceMonth: data.referenceMonth.present
          ? data.referenceMonth.value
          : this.referenceMonth,
      offsetDays: data.offsetDays.present
          ? data.offsetDays.value
          : this.offsetDays,
      month: data.month.present ? data.month.value : this.month,
      dayOfMonth: data.dayOfMonth.present
          ? data.dayOfMonth.value
          : this.dayOfMonth,
      isApproximate: data.isApproximate.present
          ? data.isApproximate.value
          : this.isApproximate,
      isAnAlternative: data.isAnAlternative.present
          ? data.isAnAlternative.value
          : this.isAnAlternative,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkContentRomanDay(')
          ..write('workId: $workId, ')
          ..write('fromIndex: $fromIndex, ')
          ..write('toIndex: $toIndex, ')
          ..write('position: $position, ')
          ..write('reference: $reference, ')
          ..write('referenceMonth: $referenceMonth, ')
          ..write('offsetDays: $offsetDays, ')
          ..write('month: $month, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('isApproximate: $isApproximate, ')
          ..write('isAnAlternative: $isAnAlternative')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    workId,
    fromIndex,
    toIndex,
    position,
    reference,
    referenceMonth,
    offsetDays,
    month,
    dayOfMonth,
    isApproximate,
    isAnAlternative,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.WorkContentRomanDay &&
          other.workId == this.workId &&
          other.fromIndex == this.fromIndex &&
          other.toIndex == this.toIndex &&
          other.position == this.position &&
          other.reference == this.reference &&
          other.referenceMonth == this.referenceMonth &&
          other.offsetDays == this.offsetDays &&
          other.month == this.month &&
          other.dayOfMonth == this.dayOfMonth &&
          other.isApproximate == this.isApproximate &&
          other.isAnAlternative == this.isAnAlternative);
}

class WorkContentRomanDaysCompanion
    extends i0.UpdateCompanion<i1.WorkContentRomanDay> {
  final i0.Value<String> workId;
  final i0.Value<int> fromIndex;
  final i0.Value<int> toIndex;
  final i0.Value<int> position;
  final i0.Value<String> reference;
  final i0.Value<int?> referenceMonth;
  final i0.Value<int> offsetDays;
  final i0.Value<int?> month;
  final i0.Value<int?> dayOfMonth;
  final i0.Value<bool> isApproximate;
  final i0.Value<bool> isAnAlternative;
  const WorkContentRomanDaysCompanion({
    this.workId = const i0.Value.absent(),
    this.fromIndex = const i0.Value.absent(),
    this.toIndex = const i0.Value.absent(),
    this.position = const i0.Value.absent(),
    this.reference = const i0.Value.absent(),
    this.referenceMonth = const i0.Value.absent(),
    this.offsetDays = const i0.Value.absent(),
    this.month = const i0.Value.absent(),
    this.dayOfMonth = const i0.Value.absent(),
    this.isApproximate = const i0.Value.absent(),
    this.isAnAlternative = const i0.Value.absent(),
  });
  WorkContentRomanDaysCompanion.insert({
    required String workId,
    required int fromIndex,
    required int toIndex,
    required int position,
    required String reference,
    this.referenceMonth = const i0.Value.absent(),
    required int offsetDays,
    this.month = const i0.Value.absent(),
    this.dayOfMonth = const i0.Value.absent(),
    required bool isApproximate,
    required bool isAnAlternative,
  }) : workId = i0.Value(workId),
       fromIndex = i0.Value(fromIndex),
       toIndex = i0.Value(toIndex),
       position = i0.Value(position),
       reference = i0.Value(reference),
       offsetDays = i0.Value(offsetDays),
       isApproximate = i0.Value(isApproximate),
       isAnAlternative = i0.Value(isAnAlternative);
  static i0.Insertable<i1.WorkContentRomanDay> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<int>? fromIndex,
    i0.Expression<int>? toIndex,
    i0.Expression<int>? position,
    i0.Expression<String>? reference,
    i0.Expression<int>? referenceMonth,
    i0.Expression<int>? offsetDays,
    i0.Expression<int>? month,
    i0.Expression<int>? dayOfMonth,
    i0.Expression<bool>? isApproximate,
    i0.Expression<bool>? isAnAlternative,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (fromIndex != null) 'fromIndex': fromIndex,
      if (toIndex != null) 'toIndex': toIndex,
      if (position != null) 'position': position,
      if (reference != null) 'reference': reference,
      if (referenceMonth != null) 'referenceMonth': referenceMonth,
      if (offsetDays != null) 'offsetDays': offsetDays,
      if (month != null) 'month': month,
      if (dayOfMonth != null) 'dayOfMonth': dayOfMonth,
      if (isApproximate != null) 'isApproximate': isApproximate,
      if (isAnAlternative != null) 'isAnAlternative': isAnAlternative,
    });
  }

  i1.WorkContentRomanDaysCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<int>? fromIndex,
    i0.Value<int>? toIndex,
    i0.Value<int>? position,
    i0.Value<String>? reference,
    i0.Value<int?>? referenceMonth,
    i0.Value<int>? offsetDays,
    i0.Value<int?>? month,
    i0.Value<int?>? dayOfMonth,
    i0.Value<bool>? isApproximate,
    i0.Value<bool>? isAnAlternative,
  }) {
    return i1.WorkContentRomanDaysCompanion(
      workId: workId ?? this.workId,
      fromIndex: fromIndex ?? this.fromIndex,
      toIndex: toIndex ?? this.toIndex,
      position: position ?? this.position,
      reference: reference ?? this.reference,
      referenceMonth: referenceMonth ?? this.referenceMonth,
      offsetDays: offsetDays ?? this.offsetDays,
      month: month ?? this.month,
      dayOfMonth: dayOfMonth ?? this.dayOfMonth,
      isApproximate: isApproximate ?? this.isApproximate,
      isAnAlternative: isAnAlternative ?? this.isAnAlternative,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkContentRomanDays.$converterworkId.toSql(workId.value),
      );
    }
    if (fromIndex.present) {
      map['fromIndex'] = i0.Variable<int>(fromIndex.value);
    }
    if (toIndex.present) {
      map['toIndex'] = i0.Variable<int>(toIndex.value);
    }
    if (position.present) {
      map['position'] = i0.Variable<int>(position.value);
    }
    if (reference.present) {
      map['reference'] = i0.Variable<String>(reference.value);
    }
    if (referenceMonth.present) {
      map['referenceMonth'] = i0.Variable<int>(referenceMonth.value);
    }
    if (offsetDays.present) {
      map['offsetDays'] = i0.Variable<int>(offsetDays.value);
    }
    if (month.present) {
      map['month'] = i0.Variable<int>(month.value);
    }
    if (dayOfMonth.present) {
      map['dayOfMonth'] = i0.Variable<int>(dayOfMonth.value);
    }
    if (isApproximate.present) {
      map['isApproximate'] = i0.Variable<bool>(isApproximate.value);
    }
    if (isAnAlternative.present) {
      map['isAnAlternative'] = i0.Variable<bool>(isAnAlternative.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkContentRomanDaysCompanion(')
          ..write('workId: $workId, ')
          ..write('fromIndex: $fromIndex, ')
          ..write('toIndex: $toIndex, ')
          ..write('position: $position, ')
          ..write('reference: $reference, ')
          ..write('referenceMonth: $referenceMonth, ')
          ..write('offsetDays: $offsetDays, ')
          ..write('month: $month, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('isApproximate: $isApproximate, ')
          ..write('isAnAlternative: $isAnAlternative')
          ..write(')'))
        .toString();
  }
}

class UnambiguousMacronizations extends i0.Table
    with i0.TableInfo<UnambiguousMacronizations, i1.UnambiguousMacronization> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  UnambiguousMacronizations(this.attachedDatabase, [this._alias]);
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
  @override
  List<i0.GeneratedColumn> get $columns => [word, macronizedWord];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'UnambiguousMacronizations';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.UnambiguousMacronization> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    } else if (isInserting) {
      context.missing(_wordMeta);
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
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {word};
  @override
  i1.UnambiguousMacronization map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.UnambiguousMacronization(
      word: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}word'],
      )!,
      macronizedWord: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedWord'],
      )!,
    );
  }

  @override
  UnambiguousMacronizations createAlias(String alias) {
    return UnambiguousMacronizations(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['PRIMARY KEY (word)'];
  @override
  bool get dontWriteConstraints => true;
}

class UnambiguousMacronization extends i0.DataClass
    implements i0.Insertable<i1.UnambiguousMacronization> {
  final String word;
  final String macronizedWord;
  const UnambiguousMacronization({
    required this.word,
    required this.macronizedWord,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['word'] = i0.Variable<String>(word);
    map['macronizedWord'] = i0.Variable<String>(macronizedWord);
    return map;
  }

  i1.UnambiguousMacronizationsCompanion toCompanion(bool nullToAbsent) {
    return i1.UnambiguousMacronizationsCompanion(
      word: i0.Value(word),
      macronizedWord: i0.Value(macronizedWord),
    );
  }

  factory UnambiguousMacronization.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return UnambiguousMacronization(
      word: serializer.fromJson<String>(json['word']),
      macronizedWord: serializer.fromJson<String>(json['macronizedWord']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'word': serializer.toJson<String>(word),
      'macronizedWord': serializer.toJson<String>(macronizedWord),
    };
  }

  i1.UnambiguousMacronization copyWith({
    String? word,
    String? macronizedWord,
  }) => i1.UnambiguousMacronization(
    word: word ?? this.word,
    macronizedWord: macronizedWord ?? this.macronizedWord,
  );
  UnambiguousMacronization copyWithCompanion(
    i1.UnambiguousMacronizationsCompanion data,
  ) {
    return UnambiguousMacronization(
      word: data.word.present ? data.word.value : this.word,
      macronizedWord: data.macronizedWord.present
          ? data.macronizedWord.value
          : this.macronizedWord,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UnambiguousMacronization(')
          ..write('word: $word, ')
          ..write('macronizedWord: $macronizedWord')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(word, macronizedWord);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.UnambiguousMacronization &&
          other.word == this.word &&
          other.macronizedWord == this.macronizedWord);
}

class UnambiguousMacronizationsCompanion
    extends i0.UpdateCompanion<i1.UnambiguousMacronization> {
  final i0.Value<String> word;
  final i0.Value<String> macronizedWord;
  const UnambiguousMacronizationsCompanion({
    this.word = const i0.Value.absent(),
    this.macronizedWord = const i0.Value.absent(),
  });
  UnambiguousMacronizationsCompanion.insert({
    required String word,
    required String macronizedWord,
  }) : word = i0.Value(word),
       macronizedWord = i0.Value(macronizedWord);
  static i0.Insertable<i1.UnambiguousMacronization> custom({
    i0.Expression<String>? word,
    i0.Expression<String>? macronizedWord,
  }) {
    return i0.RawValuesInsertable({
      if (word != null) 'word': word,
      if (macronizedWord != null) 'macronizedWord': macronizedWord,
    });
  }

  i1.UnambiguousMacronizationsCompanion copyWith({
    i0.Value<String>? word,
    i0.Value<String>? macronizedWord,
  }) {
    return i1.UnambiguousMacronizationsCompanion(
      word: word ?? this.word,
      macronizedWord: macronizedWord ?? this.macronizedWord,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (word.present) {
      map['word'] = i0.Variable<String>(word.value);
    }
    if (macronizedWord.present) {
      map['macronizedWord'] = i0.Variable<String>(macronizedWord.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnambiguousMacronizationsCompanion(')
          ..write('word: $word, ')
          ..write('macronizedWord: $macronizedWord')
          ..write(')'))
        .toString();
  }
}

class WorkMacronizations extends i0.Table
    with i0.TableInfo<WorkMacronizations, i1.WorkMacronization> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  WorkMacronizations(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.WorkMacronizations.$converterworkId);
  static const i0.VerificationMeta _idxMeta = const i0.VerificationMeta('idx');
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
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
  static const i0.VerificationMeta _uncertaintyBitMaskMeta =
      const i0.VerificationMeta('uncertaintyBitMask');
  late final i0.GeneratedColumn<int> uncertaintyBitMask =
      i0.GeneratedColumn<int>(
        'uncertaintyBitMask',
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
    macronizedWord,
    uncertaintyBitMask,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'WorkMacronizations';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.WorkMacronization> instance, {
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
    if (data.containsKey('uncertaintyBitMask')) {
      context.handle(
        _uncertaintyBitMaskMeta,
        uncertaintyBitMask.isAcceptableOrUnknown(
          data['uncertaintyBitMask']!,
          _uncertaintyBitMaskMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_uncertaintyBitMaskMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {workId, idx};
  @override
  i1.WorkMacronization map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.WorkMacronization(
      workId: i1.WorkMacronizations.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      macronizedWord: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedWord'],
      )!,
      uncertaintyBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}uncertaintyBitMask'],
      )!,
    );
  }

  @override
  WorkMacronizations createAlias(String alias) {
    return WorkMacronizations(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (workId, idx)',
    'FOREIGN KEY (workId, idx) REFERENCES WorkContents(workId, idx)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WorkMacronization extends i0.DataClass
    implements i0.Insertable<i1.WorkMacronization> {
  final String workId;
  final int idx;
  final String macronizedWord;
  final int uncertaintyBitMask;
  const WorkMacronization({
    required this.workId,
    required this.idx,
    required this.macronizedWord,
    required this.uncertaintyBitMask,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkMacronizations.$converterworkId.toSql(workId),
      );
    }
    map['idx'] = i0.Variable<int>(idx);
    map['macronizedWord'] = i0.Variable<String>(macronizedWord);
    map['uncertaintyBitMask'] = i0.Variable<int>(uncertaintyBitMask);
    return map;
  }

  i1.WorkMacronizationsCompanion toCompanion(bool nullToAbsent) {
    return i1.WorkMacronizationsCompanion(
      workId: i0.Value(workId),
      idx: i0.Value(idx),
      macronizedWord: i0.Value(macronizedWord),
      uncertaintyBitMask: i0.Value(uncertaintyBitMask),
    );
  }

  factory WorkMacronization.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return WorkMacronization(
      workId: serializer.fromJson<String>(json['workId']),
      idx: serializer.fromJson<int>(json['idx']),
      macronizedWord: serializer.fromJson<String>(json['macronizedWord']),
      uncertaintyBitMask: serializer.fromJson<int>(json['uncertaintyBitMask']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'idx': serializer.toJson<int>(idx),
      'macronizedWord': serializer.toJson<String>(macronizedWord),
      'uncertaintyBitMask': serializer.toJson<int>(uncertaintyBitMask),
    };
  }

  i1.WorkMacronization copyWith({
    String? workId,
    int? idx,
    String? macronizedWord,
    int? uncertaintyBitMask,
  }) => i1.WorkMacronization(
    workId: workId ?? this.workId,
    idx: idx ?? this.idx,
    macronizedWord: macronizedWord ?? this.macronizedWord,
    uncertaintyBitMask: uncertaintyBitMask ?? this.uncertaintyBitMask,
  );
  WorkMacronization copyWithCompanion(i1.WorkMacronizationsCompanion data) {
    return WorkMacronization(
      workId: data.workId.present ? data.workId.value : this.workId,
      idx: data.idx.present ? data.idx.value : this.idx,
      macronizedWord: data.macronizedWord.present
          ? data.macronizedWord.value
          : this.macronizedWord,
      uncertaintyBitMask: data.uncertaintyBitMask.present
          ? data.uncertaintyBitMask.value
          : this.uncertaintyBitMask,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkMacronization(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('macronizedWord: $macronizedWord, ')
          ..write('uncertaintyBitMask: $uncertaintyBitMask')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(workId, idx, macronizedWord, uncertaintyBitMask);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.WorkMacronization &&
          other.workId == this.workId &&
          other.idx == this.idx &&
          other.macronizedWord == this.macronizedWord &&
          other.uncertaintyBitMask == this.uncertaintyBitMask);
}

class WorkMacronizationsCompanion
    extends i0.UpdateCompanion<i1.WorkMacronization> {
  final i0.Value<String> workId;
  final i0.Value<int> idx;
  final i0.Value<String> macronizedWord;
  final i0.Value<int> uncertaintyBitMask;
  const WorkMacronizationsCompanion({
    this.workId = const i0.Value.absent(),
    this.idx = const i0.Value.absent(),
    this.macronizedWord = const i0.Value.absent(),
    this.uncertaintyBitMask = const i0.Value.absent(),
  });
  WorkMacronizationsCompanion.insert({
    required String workId,
    required int idx,
    required String macronizedWord,
    required int uncertaintyBitMask,
  }) : workId = i0.Value(workId),
       idx = i0.Value(idx),
       macronizedWord = i0.Value(macronizedWord),
       uncertaintyBitMask = i0.Value(uncertaintyBitMask);
  static i0.Insertable<i1.WorkMacronization> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<int>? idx,
    i0.Expression<String>? macronizedWord,
    i0.Expression<int>? uncertaintyBitMask,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (idx != null) 'idx': idx,
      if (macronizedWord != null) 'macronizedWord': macronizedWord,
      if (uncertaintyBitMask != null) 'uncertaintyBitMask': uncertaintyBitMask,
    });
  }

  i1.WorkMacronizationsCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<int>? idx,
    i0.Value<String>? macronizedWord,
    i0.Value<int>? uncertaintyBitMask,
  }) {
    return i1.WorkMacronizationsCompanion(
      workId: workId ?? this.workId,
      idx: idx ?? this.idx,
      macronizedWord: macronizedWord ?? this.macronizedWord,
      uncertaintyBitMask: uncertaintyBitMask ?? this.uncertaintyBitMask,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.WorkMacronizations.$converterworkId.toSql(workId.value),
      );
    }
    if (idx.present) {
      map['idx'] = i0.Variable<int>(idx.value);
    }
    if (macronizedWord.present) {
      map['macronizedWord'] = i0.Variable<String>(macronizedWord.value);
    }
    if (uncertaintyBitMask.present) {
      map['uncertaintyBitMask'] = i0.Variable<int>(uncertaintyBitMask.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkMacronizationsCompanion(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('macronizedWord: $macronizedWord, ')
          ..write('uncertaintyBitMask: $uncertaintyBitMask')
          ..write(')'))
        .toString();
  }
}

class AuthorsAndWorks extends i0.Table
    with i0.TableInfo<AuthorsAndWorks, i1.AuthorsAndWork> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  AuthorsAndWorks(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  authorId = i0.GeneratedColumn<i2.Uint8List>(
    'authorId',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  ).withConverter<String>(i1.AuthorsAndWorks.$converterauthorId);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.AuthorsAndWorks.$converterworkId);
  @override
  List<i0.GeneratedColumn> get $columns => [authorId, workId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'AuthorsAndWorks';
  @override
  Set<i0.GeneratedColumn> get $primaryKey => {authorId, workId};
  @override
  i1.AuthorsAndWork map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.AuthorsAndWork(
      authorId: i1.AuthorsAndWorks.$converterauthorId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}authorId'],
        )!,
      ),
      workId: i1.AuthorsAndWorks.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
    );
  }

  @override
  AuthorsAndWorks createAlias(String alias) {
    return AuthorsAndWorks(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterauthorId =
      const i3.UuidConverter();
  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (authorId, workId)',
    'FOREIGN KEY (authorId) REFERENCES Authors(id)',
    'FOREIGN KEY (workId) REFERENCES Works(id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class AuthorsAndWork extends i0.DataClass
    implements i0.Insertable<i1.AuthorsAndWork> {
  final String authorId;
  final String workId;
  const AuthorsAndWork({required this.authorId, required this.workId});
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['authorId'] = i0.Variable<i2.Uint8List>(
        i1.AuthorsAndWorks.$converterauthorId.toSql(authorId),
      );
    }
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.AuthorsAndWorks.$converterworkId.toSql(workId),
      );
    }
    return map;
  }

  i1.AuthorsAndWorksCompanion toCompanion(bool nullToAbsent) {
    return i1.AuthorsAndWorksCompanion(
      authorId: i0.Value(authorId),
      workId: i0.Value(workId),
    );
  }

  factory AuthorsAndWork.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return AuthorsAndWork(
      authorId: serializer.fromJson<String>(json['authorId']),
      workId: serializer.fromJson<String>(json['workId']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'authorId': serializer.toJson<String>(authorId),
      'workId': serializer.toJson<String>(workId),
    };
  }

  i1.AuthorsAndWork copyWith({String? authorId, String? workId}) =>
      i1.AuthorsAndWork(
        authorId: authorId ?? this.authorId,
        workId: workId ?? this.workId,
      );
  AuthorsAndWork copyWithCompanion(i1.AuthorsAndWorksCompanion data) {
    return AuthorsAndWork(
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      workId: data.workId.present ? data.workId.value : this.workId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuthorsAndWork(')
          ..write('authorId: $authorId, ')
          ..write('workId: $workId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(authorId, workId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.AuthorsAndWork &&
          other.authorId == this.authorId &&
          other.workId == this.workId);
}

class AuthorsAndWorksCompanion extends i0.UpdateCompanion<i1.AuthorsAndWork> {
  final i0.Value<String> authorId;
  final i0.Value<String> workId;
  const AuthorsAndWorksCompanion({
    this.authorId = const i0.Value.absent(),
    this.workId = const i0.Value.absent(),
  });
  AuthorsAndWorksCompanion.insert({
    required String authorId,
    required String workId,
  }) : authorId = i0.Value(authorId),
       workId = i0.Value(workId);
  static i0.Insertable<i1.AuthorsAndWork> custom({
    i0.Expression<i2.Uint8List>? authorId,
    i0.Expression<i2.Uint8List>? workId,
  }) {
    return i0.RawValuesInsertable({
      if (authorId != null) 'authorId': authorId,
      if (workId != null) 'workId': workId,
    });
  }

  i1.AuthorsAndWorksCompanion copyWith({
    i0.Value<String>? authorId,
    i0.Value<String>? workId,
  }) {
    return i1.AuthorsAndWorksCompanion(
      authorId: authorId ?? this.authorId,
      workId: workId ?? this.workId,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (authorId.present) {
      map['authorId'] = i0.Variable<i2.Uint8List>(
        i1.AuthorsAndWorks.$converterauthorId.toSql(authorId.value),
      );
    }
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.AuthorsAndWorks.$converterworkId.toSql(workId.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuthorsAndWorksCompanion(')
          ..write('authorId: $authorId, ')
          ..write('workId: $workId')
          ..write(')'))
        .toString();
  }
}

class InstalledEditions extends i0.Table
    with i0.TableInfo<InstalledEditions, i1.InstalledEdition> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  InstalledEditions(this.attachedDatabase, [this._alias]);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.InstalledEditions.$converterworkId);
  static const i0.VerificationMeta _workUrnMeta = const i0.VerificationMeta(
    'workUrn',
  );
  late final i0.GeneratedColumn<String> workUrn = i0.GeneratedColumn<String>(
    'workUrn',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const i0.VerificationMeta _editionUrnMeta = const i0.VerificationMeta(
    'editionUrn',
  );
  late final i0.GeneratedColumn<String> editionUrn = i0.GeneratedColumn<String>(
    'editionUrn',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (editionUrn LIKE workUrn || \'.%\')',
  );
  static const i0.VerificationMeta _zipSha256Meta = const i0.VerificationMeta(
    'zipSha256',
  );
  late final i0.GeneratedColumn<String> zipSha256 = i0.GeneratedColumn<String>(
    'zipSha256',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (LENGTH(zipSha256) = 64)',
  );
  static const i0.VerificationMeta _revisionMeta = const i0.VerificationMeta(
    'revision',
  );
  late final i0.GeneratedColumn<int> revision = i0.GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (revision > 0)',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    workUrn,
    editionUrn,
    zipSha256,
    revision,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'InstalledEditions';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.InstalledEdition> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('workUrn')) {
      context.handle(
        _workUrnMeta,
        workUrn.isAcceptableOrUnknown(data['workUrn']!, _workUrnMeta),
      );
    } else if (isInserting) {
      context.missing(_workUrnMeta);
    }
    if (data.containsKey('editionUrn')) {
      context.handle(
        _editionUrnMeta,
        editionUrn.isAcceptableOrUnknown(data['editionUrn']!, _editionUrnMeta),
      );
    } else if (isInserting) {
      context.missing(_editionUrnMeta);
    }
    if (data.containsKey('zipSha256')) {
      context.handle(
        _zipSha256Meta,
        zipSha256.isAcceptableOrUnknown(data['zipSha256']!, _zipSha256Meta),
      );
    }
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {workId};
  @override
  List<Set<i0.GeneratedColumn>> get uniqueKeys => [
    {workUrn},
  ];
  @override
  i1.InstalledEdition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.InstalledEdition(
      workId: i1.InstalledEditions.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      workUrn: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}workUrn'],
      )!,
      editionUrn: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}editionUrn'],
      )!,
      zipSha256: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}zipSha256'],
      ),
      revision: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
    );
  }

  @override
  InstalledEditions createAlias(String alias) {
    return InstalledEditions(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterworkId =
      const i3.UuidConverter();
  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (workId)',
    'FOREIGN KEY (workId) REFERENCES Works(id)',
    'UNIQUE (workUrn)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class InstalledEdition extends i0.DataClass
    implements i0.Insertable<i1.InstalledEdition> {
  final String workId;
  final String workUrn;
  final String editionUrn;
  final String? zipSha256;

  ///NULL = unknown
  final int revision;
  const InstalledEdition({
    required this.workId,
    required this.workUrn,
    required this.editionUrn,
    this.zipSha256,
    required this.revision,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.InstalledEditions.$converterworkId.toSql(workId),
      );
    }
    map['workUrn'] = i0.Variable<String>(workUrn);
    map['editionUrn'] = i0.Variable<String>(editionUrn);
    if (!nullToAbsent || zipSha256 != null) {
      map['zipSha256'] = i0.Variable<String>(zipSha256);
    }
    map['revision'] = i0.Variable<int>(revision);
    return map;
  }

  i1.InstalledEditionsCompanion toCompanion(bool nullToAbsent) {
    return i1.InstalledEditionsCompanion(
      workId: i0.Value(workId),
      workUrn: i0.Value(workUrn),
      editionUrn: i0.Value(editionUrn),
      zipSha256: zipSha256 == null && nullToAbsent
          ? const i0.Value.absent()
          : i0.Value(zipSha256),
      revision: i0.Value(revision),
    );
  }

  factory InstalledEdition.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return InstalledEdition(
      workId: serializer.fromJson<String>(json['workId']),
      workUrn: serializer.fromJson<String>(json['workUrn']),
      editionUrn: serializer.fromJson<String>(json['editionUrn']),
      zipSha256: serializer.fromJson<String?>(json['zipSha256']),
      revision: serializer.fromJson<int>(json['revision']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'workUrn': serializer.toJson<String>(workUrn),
      'editionUrn': serializer.toJson<String>(editionUrn),
      'zipSha256': serializer.toJson<String?>(zipSha256),
      'revision': serializer.toJson<int>(revision),
    };
  }

  i1.InstalledEdition copyWith({
    String? workId,
    String? workUrn,
    String? editionUrn,
    i0.Value<String?> zipSha256 = const i0.Value.absent(),
    int? revision,
  }) => i1.InstalledEdition(
    workId: workId ?? this.workId,
    workUrn: workUrn ?? this.workUrn,
    editionUrn: editionUrn ?? this.editionUrn,
    zipSha256: zipSha256.present ? zipSha256.value : this.zipSha256,
    revision: revision ?? this.revision,
  );
  InstalledEdition copyWithCompanion(i1.InstalledEditionsCompanion data) {
    return InstalledEdition(
      workId: data.workId.present ? data.workId.value : this.workId,
      workUrn: data.workUrn.present ? data.workUrn.value : this.workUrn,
      editionUrn: data.editionUrn.present
          ? data.editionUrn.value
          : this.editionUrn,
      zipSha256: data.zipSha256.present ? data.zipSha256.value : this.zipSha256,
      revision: data.revision.present ? data.revision.value : this.revision,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstalledEdition(')
          ..write('workId: $workId, ')
          ..write('workUrn: $workUrn, ')
          ..write('editionUrn: $editionUrn, ')
          ..write('zipSha256: $zipSha256, ')
          ..write('revision: $revision')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(workId, workUrn, editionUrn, zipSha256, revision);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.InstalledEdition &&
          other.workId == this.workId &&
          other.workUrn == this.workUrn &&
          other.editionUrn == this.editionUrn &&
          other.zipSha256 == this.zipSha256 &&
          other.revision == this.revision);
}

class InstalledEditionsCompanion
    extends i0.UpdateCompanion<i1.InstalledEdition> {
  final i0.Value<String> workId;
  final i0.Value<String> workUrn;
  final i0.Value<String> editionUrn;
  final i0.Value<String?> zipSha256;
  final i0.Value<int> revision;
  const InstalledEditionsCompanion({
    this.workId = const i0.Value.absent(),
    this.workUrn = const i0.Value.absent(),
    this.editionUrn = const i0.Value.absent(),
    this.zipSha256 = const i0.Value.absent(),
    this.revision = const i0.Value.absent(),
  });
  InstalledEditionsCompanion.insert({
    required String workId,
    required String workUrn,
    required String editionUrn,
    this.zipSha256 = const i0.Value.absent(),
    required int revision,
  }) : workId = i0.Value(workId),
       workUrn = i0.Value(workUrn),
       editionUrn = i0.Value(editionUrn),
       revision = i0.Value(revision);
  static i0.Insertable<i1.InstalledEdition> custom({
    i0.Expression<i2.Uint8List>? workId,
    i0.Expression<String>? workUrn,
    i0.Expression<String>? editionUrn,
    i0.Expression<String>? zipSha256,
    i0.Expression<int>? revision,
  }) {
    return i0.RawValuesInsertable({
      if (workId != null) 'workId': workId,
      if (workUrn != null) 'workUrn': workUrn,
      if (editionUrn != null) 'editionUrn': editionUrn,
      if (zipSha256 != null) 'zipSha256': zipSha256,
      if (revision != null) 'revision': revision,
    });
  }

  i1.InstalledEditionsCompanion copyWith({
    i0.Value<String>? workId,
    i0.Value<String>? workUrn,
    i0.Value<String>? editionUrn,
    i0.Value<String?>? zipSha256,
    i0.Value<int>? revision,
  }) {
    return i1.InstalledEditionsCompanion(
      workId: workId ?? this.workId,
      workUrn: workUrn ?? this.workUrn,
      editionUrn: editionUrn ?? this.editionUrn,
      zipSha256: zipSha256 ?? this.zipSha256,
      revision: revision ?? this.revision,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workId.present) {
      map['workId'] = i0.Variable<i2.Uint8List>(
        i1.InstalledEditions.$converterworkId.toSql(workId.value),
      );
    }
    if (workUrn.present) {
      map['workUrn'] = i0.Variable<String>(workUrn.value);
    }
    if (editionUrn.present) {
      map['editionUrn'] = i0.Variable<String>(editionUrn.value);
    }
    if (zipSha256.present) {
      map['zipSha256'] = i0.Variable<String>(zipSha256.value);
    }
    if (revision.present) {
      map['revision'] = i0.Variable<int>(revision.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstalledEditionsCompanion(')
          ..write('workId: $workId, ')
          ..write('workUrn: $workUrn, ')
          ..write('editionUrn: $editionUrn, ')
          ..write('zipSha256: $zipSha256, ')
          ..write('revision: $revision')
          ..write(')'))
        .toString();
  }
}

class RemovedWorks extends i0.Table
    with i0.TableInfo<RemovedWorks, i1.RemovedWork> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  RemovedWorks(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _workUrnMeta = const i0.VerificationMeta(
    'workUrn',
  );
  late final i0.GeneratedColumn<String> workUrn = i0.GeneratedColumn<String>(
    'workUrn',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [workUrn];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'RemovedWorks';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.RemovedWork> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('workUrn')) {
      context.handle(
        _workUrnMeta,
        workUrn.isAcceptableOrUnknown(data['workUrn']!, _workUrnMeta),
      );
    } else if (isInserting) {
      context.missing(_workUrnMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {workUrn};
  @override
  i1.RemovedWork map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.RemovedWork(
      workUrn: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}workUrn'],
      )!,
    );
  }

  @override
  RemovedWorks createAlias(String alias) {
    return RemovedWorks(attachedDatabase, alias);
  }

  @override
  bool get withoutRowId => true;
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['PRIMARY KEY (workUrn)'];
  @override
  bool get dontWriteConstraints => true;
}

class RemovedWork extends i0.DataClass
    implements i0.Insertable<i1.RemovedWork> {
  final String workUrn;
  const RemovedWork({required this.workUrn});
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['workUrn'] = i0.Variable<String>(workUrn);
    return map;
  }

  i1.RemovedWorksCompanion toCompanion(bool nullToAbsent) {
    return i1.RemovedWorksCompanion(workUrn: i0.Value(workUrn));
  }

  factory RemovedWork.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return RemovedWork(workUrn: serializer.fromJson<String>(json['workUrn']));
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'workUrn': serializer.toJson<String>(workUrn)};
  }

  i1.RemovedWork copyWith({String? workUrn}) =>
      i1.RemovedWork(workUrn: workUrn ?? this.workUrn);
  RemovedWork copyWithCompanion(i1.RemovedWorksCompanion data) {
    return RemovedWork(
      workUrn: data.workUrn.present ? data.workUrn.value : this.workUrn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RemovedWork(')
          ..write('workUrn: $workUrn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => workUrn.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.RemovedWork && other.workUrn == this.workUrn);
}

class RemovedWorksCompanion extends i0.UpdateCompanion<i1.RemovedWork> {
  final i0.Value<String> workUrn;
  const RemovedWorksCompanion({this.workUrn = const i0.Value.absent()});
  RemovedWorksCompanion.insert({required String workUrn})
    : workUrn = i0.Value(workUrn);
  static i0.Insertable<i1.RemovedWork> custom({
    i0.Expression<String>? workUrn,
  }) {
    return i0.RawValuesInsertable({if (workUrn != null) 'workUrn': workUrn});
  }

  i1.RemovedWorksCompanion copyWith({i0.Value<String>? workUrn}) {
    return i1.RemovedWorksCompanion(workUrn: workUrn ?? this.workUrn);
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (workUrn.present) {
      map['workUrn'] = i0.Variable<String>(workUrn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemovedWorksCompanion(')
          ..write('workUrn: $workUrn')
          ..write(')'))
        .toString();
  }
}

class EditionIds extends i0.Table with i0.TableInfo<EditionIds, i1.EditionId> {
  @override
  final i0.GeneratedDatabase attachedDatabase;
  final String? _alias;
  EditionIds(this.attachedDatabase, [this._alias]);
  static const i0.VerificationMeta _ordinalMeta = const i0.VerificationMeta(
    'ordinal',
  );
  late final i0.GeneratedColumn<int> ordinal = i0.GeneratedColumn<int>(
    'ordinal',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      ).withConverter<String>(i1.EditionIds.$converterid);
  static const i0.VerificationMeta _workUrnMeta = const i0.VerificationMeta(
    'workUrn',
  );
  late final i0.GeneratedColumn<String> workUrn = i0.GeneratedColumn<String>(
    'workUrn',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<i0.GeneratedColumn> get $columns => [ordinal, id, workUrn];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'EditionIds';
  @override
  i0.VerificationContext validateIntegrity(
    i0.Insertable<i1.EditionId> instance, {
    bool isInserting = false,
  }) {
    final context = i0.VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ordinal')) {
      context.handle(
        _ordinalMeta,
        ordinal.isAcceptableOrUnknown(data['ordinal']!, _ordinalMeta),
      );
    }
    if (data.containsKey('workUrn')) {
      context.handle(
        _workUrnMeta,
        workUrn.isAcceptableOrUnknown(data['workUrn']!, _workUrnMeta),
      );
    } else if (isInserting) {
      context.missing(_workUrnMeta);
    }
    return context;
  }

  @override
  Set<i0.GeneratedColumn> get $primaryKey => {ordinal};
  @override
  List<Set<i0.GeneratedColumn>> get uniqueKeys => [
    {id},
  ];
  @override
  i1.EditionId map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.EditionId(
      ordinal: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}ordinal'],
      )!,
      id: i1.EditionIds.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      workUrn: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}workUrn'],
      )!,
    );
  }

  @override
  EditionIds createAlias(String alias) {
    return EditionIds(attachedDatabase, alias);
  }

  static i0.TypeConverter<String, i2.Uint8List> $converterid =
      const i3.UuidConverter();
  @override
  bool get isStrict => true;
  @override
  List<String> get customConstraints => const ['UNIQUE (id)'];
  @override
  bool get dontWriteConstraints => true;
}

class EditionId extends i0.DataClass implements i0.Insertable<i1.EditionId> {
  final int ordinal;

  ///in the order of the installs
  final String id;
  final String workUrn;
  const EditionId({
    required this.ordinal,
    required this.id,
    required this.workUrn,
  });
  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    map['ordinal'] = i0.Variable<int>(ordinal);
    {
      map['id'] = i0.Variable<i2.Uint8List>(
        i1.EditionIds.$converterid.toSql(id),
      );
    }
    map['workUrn'] = i0.Variable<String>(workUrn);
    return map;
  }

  i1.EditionIdsCompanion toCompanion(bool nullToAbsent) {
    return i1.EditionIdsCompanion(
      ordinal: i0.Value(ordinal),
      id: i0.Value(id),
      workUrn: i0.Value(workUrn),
    );
  }

  factory EditionId.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return EditionId(
      ordinal: serializer.fromJson<int>(json['ordinal']),
      id: serializer.fromJson<String>(json['id']),
      workUrn: serializer.fromJson<String>(json['workUrn']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ordinal': serializer.toJson<int>(ordinal),
      'id': serializer.toJson<String>(id),
      'workUrn': serializer.toJson<String>(workUrn),
    };
  }

  i1.EditionId copyWith({int? ordinal, String? id, String? workUrn}) =>
      i1.EditionId(
        ordinal: ordinal ?? this.ordinal,
        id: id ?? this.id,
        workUrn: workUrn ?? this.workUrn,
      );
  EditionId copyWithCompanion(i1.EditionIdsCompanion data) {
    return EditionId(
      ordinal: data.ordinal.present ? data.ordinal.value : this.ordinal,
      id: data.id.present ? data.id.value : this.id,
      workUrn: data.workUrn.present ? data.workUrn.value : this.workUrn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EditionId(')
          ..write('ordinal: $ordinal, ')
          ..write('id: $id, ')
          ..write('workUrn: $workUrn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ordinal, id, workUrn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.EditionId &&
          other.ordinal == this.ordinal &&
          other.id == this.id &&
          other.workUrn == this.workUrn);
}

class EditionIdsCompanion extends i0.UpdateCompanion<i1.EditionId> {
  final i0.Value<int> ordinal;
  final i0.Value<String> id;
  final i0.Value<String> workUrn;
  const EditionIdsCompanion({
    this.ordinal = const i0.Value.absent(),
    this.id = const i0.Value.absent(),
    this.workUrn = const i0.Value.absent(),
  });
  EditionIdsCompanion.insert({
    this.ordinal = const i0.Value.absent(),
    required String id,
    required String workUrn,
  }) : id = i0.Value(id),
       workUrn = i0.Value(workUrn);
  static i0.Insertable<i1.EditionId> custom({
    i0.Expression<int>? ordinal,
    i0.Expression<i2.Uint8List>? id,
    i0.Expression<String>? workUrn,
  }) {
    return i0.RawValuesInsertable({
      if (ordinal != null) 'ordinal': ordinal,
      if (id != null) 'id': id,
      if (workUrn != null) 'workUrn': workUrn,
    });
  }

  i1.EditionIdsCompanion copyWith({
    i0.Value<int>? ordinal,
    i0.Value<String>? id,
    i0.Value<String>? workUrn,
  }) {
    return i1.EditionIdsCompanion(
      ordinal: ordinal ?? this.ordinal,
      id: id ?? this.id,
      workUrn: workUrn ?? this.workUrn,
    );
  }

  @override
  Map<String, i0.Expression> toColumns(bool nullToAbsent) {
    final map = <String, i0.Expression>{};
    if (ordinal.present) {
      map['ordinal'] = i0.Variable<int>(ordinal.value);
    }
    if (id.present) {
      map['id'] = i0.Variable<i2.Uint8List>(
        i1.EditionIds.$converterid.toSql(id.value),
      );
    }
    if (workUrn.present) {
      map['workUrn'] = i0.Variable<String>(workUrn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EditionIdsCompanion(')
          ..write('ordinal: $ordinal, ')
          ..write('id: $id, ')
          ..write('workUrn: $workUrn')
          ..write(')'))
        .toString();
  }
}

class LibraryStagingResolvedMacronization extends i0.DataClass {
  final String workId;
  final int idx;
  final int? uncertaintyBitMask;
  final String finalMacronizedWord;
  const LibraryStagingResolvedMacronization({
    required this.workId,
    required this.idx,
    this.uncertaintyBitMask,
    required this.finalMacronizedWord,
  });
  factory LibraryStagingResolvedMacronization.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryStagingResolvedMacronization(
      workId: serializer.fromJson<String>(json['workId']),
      idx: serializer.fromJson<int>(json['idx']),
      uncertaintyBitMask: serializer.fromJson<int?>(json['uncertaintyBitMask']),
      finalMacronizedWord: serializer.fromJson<String>(
        json['finalMacronizedWord'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'idx': serializer.toJson<int>(idx),
      'uncertaintyBitMask': serializer.toJson<int?>(uncertaintyBitMask),
      'finalMacronizedWord': serializer.toJson<String>(finalMacronizedWord),
    };
  }

  i1.LibraryStagingResolvedMacronization copyWith({
    String? workId,
    int? idx,
    i0.Value<int?> uncertaintyBitMask = const i0.Value.absent(),
    String? finalMacronizedWord,
  }) => i1.LibraryStagingResolvedMacronization(
    workId: workId ?? this.workId,
    idx: idx ?? this.idx,
    uncertaintyBitMask: uncertaintyBitMask.present
        ? uncertaintyBitMask.value
        : this.uncertaintyBitMask,
    finalMacronizedWord: finalMacronizedWord ?? this.finalMacronizedWord,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryStagingResolvedMacronization(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('uncertaintyBitMask: $uncertaintyBitMask, ')
          ..write('finalMacronizedWord: $finalMacronizedWord')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(workId, idx, uncertaintyBitMask, finalMacronizedWord);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryStagingResolvedMacronization &&
          other.workId == this.workId &&
          other.idx == this.idx &&
          other.uncertaintyBitMask == this.uncertaintyBitMask &&
          other.finalMacronizedWord == this.finalMacronizedWord);
}

class LibraryStagingResolvedMacronizations
    extends
        i0.ViewInfo<
          i1.LibraryStagingResolvedMacronizations,
          i1.LibraryStagingResolvedMacronization
        >
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryStagingResolvedMacronizations(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    idx,
    uncertaintyBitMask,
    finalMacronizedWord,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.staging.ResolvedMacronizations';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.staging.ResolvedMacronizations" AS WITH RawResolution AS (SELECT WorkContents.workId, WorkContents.idx, WorkContents.word, WorkContents.tokenType, COALESCE(WorkMacronizations.macronizedWord, RawMatches.macronizedWord, ProperNounMatches.macronizedWord, CommonWordMatches.macronizedWord, WorkContents.word) AS rawMacron, CASE WHEN WorkContents.tokenType > 1 THEN 0 WHEN WorkMacronizations.macronizedWord IS NOT NULL THEN WorkMacronizations.uncertaintyBitMask WHEN ProperNounMatches.macronizedWord IS NOT NULL OR CommonWordMatches.macronizedWord IS NOT NULL THEN 0 ELSE -1 END AS finalMask FROM WorkContents LEFT JOIN WorkMacronizations ON WorkContents.workId = WorkMacronizations.workId AND WorkContents.idx = WorkMacronizations.idx LEFT JOIN UnambiguousMacronizations AS RawMatches ON WorkContents.tokenType BETWEEN 2 AND 5 AND WorkContents.word = RawMatches.word LEFT JOIN UnambiguousMacronizations AS ProperNounMatches ON WorkContents.tokenType = 1 AND (WorkContents.properNounState IN (1, 2) OR WorkContents.properNounState IS NULL) AND UPPER(SUBSTR(WorkContents.word, 1, 1)) || LOWER(SUBSTR(WorkContents.word, 2)) = ProperNounMatches.word LEFT JOIN UnambiguousMacronizations AS CommonWordMatches ON WorkContents.tokenType = 1 AND (WorkContents.properNounState IN (0, 2) OR WorkContents.properNounState IS NULL) AND LOWER(WorkContents.word) = CommonWordMatches.word), Lowered AS (SELECT *, "REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(LOWER(rawMacron), \'Ā\', \'ā\'), \'Ē\', \'ē\'), \'Ī\', \'ī\'), \'Ō\', \'ō\'), \'Ū\', \'ū\'), \'Ȳ\', \'ȳ\') AS lowerCaseMacron FROM RawResolution) SELECT workId, idx, finalMask AS uncertaintyBitMask, CASE WHEN word = UPPER(word) AND LENGTH(word) > 1 THEN "REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"("REPLACE"(UPPER(lowerCaseMacron), \'ā\', \'Ā\'), \'ē\', \'Ē\'), \'ī\', \'Ī\'), \'ō\', \'Ō\'), \'ū\', \'Ū\'), \'ȳ\', \'Ȳ\') WHEN SUBSTR(word, 1, 1) = UPPER(SUBSTR(word, 1, 1)) AND SUBSTR(word, 1, 1) <> LOWER(SUBSTR(word, 1, 1)) AND SUBSTR(word, 2) = LOWER(SUBSTR(word, 2)) THEN (CASE SUBSTR(lowerCaseMacron, 1, 1) WHEN \'ā\' THEN \'Ā\' WHEN \'ē\' THEN \'Ē\' WHEN \'ī\' THEN \'Ī\' WHEN \'ō\' THEN \'Ō\' WHEN \'ū\' THEN \'Ū\' WHEN \'ȳ\' THEN \'Ȳ\' ELSE UPPER(SUBSTR(lowerCaseMacron, 1, 1)) END) || SUBSTR(lowerCaseMacron, 2) WHEN word = LOWER(word) THEN lowerCaseMacron ELSE rawMacron END AS finalMacronizedWord FROM Lowered',
  };
  @override
  LibraryStagingResolvedMacronizations get asDslTable => this;
  @override
  i1.LibraryStagingResolvedMacronization map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryStagingResolvedMacronization(
      workId: i1.WorkContents.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      uncertaintyBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}uncertaintyBitMask'],
      ),
      finalMacronizedWord: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}finalMacronizedWord'],
      )!,
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.WorkContents.$converterworkId);
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<int> uncertaintyBitMask =
      i0.GeneratedColumn<int>(
        'uncertaintyBitMask',
        aliasedName,
        true,
        type: i0.DriftSqlType.int,
      );
  late final i0.GeneratedColumn<String> finalMacronizedWord =
      i0.GeneratedColumn<String>(
        'finalMacronizedWord',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  @override
  LibraryStagingResolvedMacronizations createAlias(String alias) {
    return LibraryStagingResolvedMacronizations(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'WorkContents',
    'WorkMacronizations',
    'UnambiguousMacronizations',
    'Works',
  };
}

class LibraryWorkContentSubdivisionsHierarchyData extends i0.DataClass {
  final String workId;
  final String node;
  final i6.SubdivisionType typ;
  final int cnt;
  final String name;
  final String? parent;
  final int fromIndex;
  final int toIndex;
  final String? editionLabel;
  final int depth;
  final String? piece;
  const LibraryWorkContentSubdivisionsHierarchyData({
    required this.workId,
    required this.node,
    required this.typ,
    required this.cnt,
    required this.name,
    this.parent,
    required this.fromIndex,
    required this.toIndex,
    this.editionLabel,
    required this.depth,
    this.piece,
  });
  factory LibraryWorkContentSubdivisionsHierarchyData.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryWorkContentSubdivisionsHierarchyData(
      workId: serializer.fromJson<String>(json['workId']),
      node: serializer.fromJson<String>(json['node']),
      typ: serializer.fromJson<i6.SubdivisionType>(json['typ']),
      cnt: serializer.fromJson<int>(json['cnt']),
      name: serializer.fromJson<String>(json['name']),
      parent: serializer.fromJson<String?>(json['parent']),
      fromIndex: serializer.fromJson<int>(json['fromIndex']),
      toIndex: serializer.fromJson<int>(json['toIndex']),
      editionLabel: serializer.fromJson<String?>(json['editionLabel']),
      depth: serializer.fromJson<int>(json['depth']),
      piece: serializer.fromJson<String?>(json['piece']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'node': serializer.toJson<String>(node),
      'typ': serializer.toJson<i6.SubdivisionType>(typ),
      'cnt': serializer.toJson<int>(cnt),
      'name': serializer.toJson<String>(name),
      'parent': serializer.toJson<String?>(parent),
      'fromIndex': serializer.toJson<int>(fromIndex),
      'toIndex': serializer.toJson<int>(toIndex),
      'editionLabel': serializer.toJson<String?>(editionLabel),
      'depth': serializer.toJson<int>(depth),
      'piece': serializer.toJson<String?>(piece),
    };
  }

  i1.LibraryWorkContentSubdivisionsHierarchyData copyWith({
    String? workId,
    String? node,
    i6.SubdivisionType? typ,
    int? cnt,
    String? name,
    i0.Value<String?> parent = const i0.Value.absent(),
    int? fromIndex,
    int? toIndex,
    i0.Value<String?> editionLabel = const i0.Value.absent(),
    int? depth,
    i0.Value<String?> piece = const i0.Value.absent(),
  }) => i1.LibraryWorkContentSubdivisionsHierarchyData(
    workId: workId ?? this.workId,
    node: node ?? this.node,
    typ: typ ?? this.typ,
    cnt: cnt ?? this.cnt,
    name: name ?? this.name,
    parent: parent.present ? parent.value : this.parent,
    fromIndex: fromIndex ?? this.fromIndex,
    toIndex: toIndex ?? this.toIndex,
    editionLabel: editionLabel.present ? editionLabel.value : this.editionLabel,
    depth: depth ?? this.depth,
    piece: piece.present ? piece.value : this.piece,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryWorkContentSubdivisionsHierarchyData(')
          ..write('workId: $workId, ')
          ..write('node: $node, ')
          ..write('typ: $typ, ')
          ..write('cnt: $cnt, ')
          ..write('name: $name, ')
          ..write('parent: $parent, ')
          ..write('fromIndex: $fromIndex, ')
          ..write('toIndex: $toIndex, ')
          ..write('editionLabel: $editionLabel, ')
          ..write('depth: $depth, ')
          ..write('piece: $piece')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    workId,
    node,
    typ,
    cnt,
    name,
    parent,
    fromIndex,
    toIndex,
    editionLabel,
    depth,
    piece,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryWorkContentSubdivisionsHierarchyData &&
          other.workId == this.workId &&
          other.node == this.node &&
          other.typ == this.typ &&
          other.cnt == this.cnt &&
          other.name == this.name &&
          other.parent == this.parent &&
          other.fromIndex == this.fromIndex &&
          other.toIndex == this.toIndex &&
          other.editionLabel == this.editionLabel &&
          other.depth == this.depth &&
          other.piece == this.piece);
}

class LibraryWorkContentSubdivisionsHierarchy
    extends
        i0.ViewInfo<
          i1.LibraryWorkContentSubdivisionsHierarchy,
          i1.LibraryWorkContentSubdivisionsHierarchyData
        >
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryWorkContentSubdivisionsHierarchy(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    node,
    typ,
    cnt,
    name,
    parent,
    fromIndex,
    toIndex,
    editionLabel,
    depth,
    piece,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.WorkContentSubdivisionsHierarchy';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.WorkContentSubdivisionsHierarchy" AS WITH RECURSIVE Subsets AS (SELECT *, 0 AS depth, CASE WHEN typ IN (\'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'SCEN\', \'LETT\') THEN node ELSE NULL END AS piece FROM WorkContentSubdivisions WHERE parent IS NULL UNION ALL SELECT s.*, Subsets.depth + 1, CASE WHEN s.typ IN (\'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'SCEN\', \'LETT\') THEN s.node WHEN Subsets.typ IN (\'BOOK\', \'ORAT\') THEN Subsets.node ELSE Subsets.piece END FROM WorkContentSubdivisions AS s INNER JOIN Subsets ON s.workId = Subsets.workId AND s.parent = Subsets.node) SELECT * FROM Subsets ORDER BY fromindex, depth, toindex',
  };
  @override
  LibraryWorkContentSubdivisionsHierarchy get asDslTable => this;
  @override
  i1.LibraryWorkContentSubdivisionsHierarchyData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryWorkContentSubdivisionsHierarchyData(
      workId: i1.WorkContentSubdivisions.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      node: i1.WorkContentSubdivisions.$converternode.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}node'],
        )!,
      ),
      typ: i1.WorkContentSubdivisions.$convertertyp.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}typ'],
        )!,
      ),
      cnt: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}cnt'],
      )!,
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      parent: i1.WorkContentSubdivisions.$converterparentn.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}parent'],
        ),
      ),
      fromIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}fromIndex'],
      )!,
      toIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}toIndex'],
      )!,
      editionLabel: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}editionLabel'],
      ),
      depth: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}depth'],
      )!,
      piece: i0.NullAwareTypeConverter.wrap(const i3.UuidConverter()).fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}piece'],
        ),
      ),
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.WorkContentSubdivisions.$converterworkId);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> node =
      i0.GeneratedColumn<i2.Uint8List>(
        'node',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.WorkContentSubdivisions.$converternode);
  late final i0.GeneratedColumnWithTypeConverter<i6.SubdivisionType, String>
  typ = i0.GeneratedColumn<String>(
    'typ',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  ).withConverter<i6.SubdivisionType>(i1.WorkContentSubdivisions.$convertertyp);
  late final i0.GeneratedColumn<int> cnt = i0.GeneratedColumn<int>(
    'cnt',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<String> name = i0.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List> parent =
      i0.GeneratedColumn<i2.Uint8List>(
        'parent',
        aliasedName,
        true,
        type: i0.DriftSqlType.blob,
      ).withConverter<String?>(i1.WorkContentSubdivisions.$converterparentn);
  late final i0.GeneratedColumn<int> fromIndex = i0.GeneratedColumn<int>(
    'fromIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<int> toIndex = i0.GeneratedColumn<int>(
    'toIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<String> editionLabel =
      i0.GeneratedColumn<String>(
        'editionLabel',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<int> depth = i0.GeneratedColumn<int>(
    'depth',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List> piece =
      i0.GeneratedColumn<i2.Uint8List>(
        'piece',
        aliasedName,
        true,
        type: i0.DriftSqlType.blob,
      ).withConverter<String?>(
        i0.NullAwareTypeConverter.wrap(const i3.UuidConverter()),
      );
  @override
  LibraryWorkContentSubdivisionsHierarchy createAlias(String alias) {
    return LibraryWorkContentSubdivisionsHierarchy(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'WorkContentSubdivisions',
    'WorkContents',
    'Works',
  };
}

class LibraryAuthor extends i0.DataClass {
  final String id;
  final String name;
  final String about;
  final i2.Uint8List image;
  final int numberOfWorks;
  final String? abbreviations;
  const LibraryAuthor({
    required this.id,
    required this.name,
    required this.about,
    required this.image,
    required this.numberOfWorks,
    this.abbreviations,
  });
  factory LibraryAuthor.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryAuthor(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      about: serializer.fromJson<String>(json['about']),
      image: serializer.fromJson<i2.Uint8List>(json['image']),
      numberOfWorks: serializer.fromJson<int>(json['numberOfWorks']),
      abbreviations: serializer.fromJson<String?>(json['abbreviations']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'about': serializer.toJson<String>(about),
      'image': serializer.toJson<i2.Uint8List>(image),
      'numberOfWorks': serializer.toJson<int>(numberOfWorks),
      'abbreviations': serializer.toJson<String?>(abbreviations),
    };
  }

  i1.LibraryAuthor copyWith({
    String? id,
    String? name,
    String? about,
    i2.Uint8List? image,
    int? numberOfWorks,
    i0.Value<String?> abbreviations = const i0.Value.absent(),
  }) => i1.LibraryAuthor(
    id: id ?? this.id,
    name: name ?? this.name,
    about: about ?? this.about,
    image: image ?? this.image,
    numberOfWorks: numberOfWorks ?? this.numberOfWorks,
    abbreviations: abbreviations.present
        ? abbreviations.value
        : this.abbreviations,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryAuthor(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('image: $image, ')
          ..write('numberOfWorks: $numberOfWorks, ')
          ..write('abbreviations: $abbreviations')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    about,
    i0.$driftBlobEquality.hash(image),
    numberOfWorks,
    abbreviations,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryAuthor &&
          other.id == this.id &&
          other.name == this.name &&
          other.about == this.about &&
          i0.$driftBlobEquality.equals(other.image, this.image) &&
          other.numberOfWorks == this.numberOfWorks &&
          other.abbreviations == this.abbreviations);
}

class LibraryAuthors extends i0.ViewInfo<i1.LibraryAuthors, i1.LibraryAuthor>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryAuthors(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    id,
    name,
    about,
    image,
    numberOfWorks,
    abbreviations,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.Authors';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.Authors" AS WITH AuthorWorks AS (SELECT authorId, COUNT(workId) AS numberOfWorks FROM AuthorsAndWorks GROUP BY authorId) SELECT Authors.id, Authors.name, Authors.about, Authors.image, COALESCE(AuthorWorks.numberOfWorks, 0) AS numberOfWorks, (SELECT GROUP_CONCAT(AuthorAbbreviations.val) FROM AuthorAbbreviations WHERE AuthorAbbreviations.authorId = Authors.id) AS abbreviations FROM Authors LEFT JOIN AuthorWorks ON Authors.id = AuthorWorks.authorId',
  };
  @override
  LibraryAuthors get asDslTable => this;
  @override
  i1.LibraryAuthor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryAuthor(
      id: i1.Authors.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      about: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}about'],
      )!,
      image: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.blob,
        data['${effectivePrefix}image'],
      )!,
      numberOfWorks: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}numberOfWorks'],
      )!,
      abbreviations: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}abbreviations'],
      ),
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.Authors.$converterid);
  late final i0.GeneratedColumn<String> name = i0.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> about = i0.GeneratedColumn<String>(
    'about',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<i2.Uint8List> image =
      i0.GeneratedColumn<i2.Uint8List>(
        'image',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      );
  late final i0.GeneratedColumn<int> numberOfWorks = i0.GeneratedColumn<int>(
    'numberOfWorks',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<String> abbreviations =
      i0.GeneratedColumn<String>(
        'abbreviations',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  @override
  LibraryAuthors createAlias(String alias) {
    return LibraryAuthors(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'AuthorsAndWorks',
    'Authors',
    'AuthorAbbreviations',
    'Works',
  };
}

class LibraryAuthorDetail extends i0.DataClass {
  final String id;
  final String name;
  final String about;
  final i2.Uint8List image;
  final String workId;
  final String workName;
  final int numberOfWords;
  const LibraryAuthorDetail({
    required this.id,
    required this.name,
    required this.about,
    required this.image,
    required this.workId,
    required this.workName,
    required this.numberOfWords,
  });
  factory LibraryAuthorDetail.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryAuthorDetail(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      about: serializer.fromJson<String>(json['about']),
      image: serializer.fromJson<i2.Uint8List>(json['image']),
      workId: serializer.fromJson<String>(json['workId']),
      workName: serializer.fromJson<String>(json['workName']),
      numberOfWords: serializer.fromJson<int>(json['numberOfWords']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'about': serializer.toJson<String>(about),
      'image': serializer.toJson<i2.Uint8List>(image),
      'workId': serializer.toJson<String>(workId),
      'workName': serializer.toJson<String>(workName),
      'numberOfWords': serializer.toJson<int>(numberOfWords),
    };
  }

  i1.LibraryAuthorDetail copyWith({
    String? id,
    String? name,
    String? about,
    i2.Uint8List? image,
    String? workId,
    String? workName,
    int? numberOfWords,
  }) => i1.LibraryAuthorDetail(
    id: id ?? this.id,
    name: name ?? this.name,
    about: about ?? this.about,
    image: image ?? this.image,
    workId: workId ?? this.workId,
    workName: workName ?? this.workName,
    numberOfWords: numberOfWords ?? this.numberOfWords,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryAuthorDetail(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('image: $image, ')
          ..write('workId: $workId, ')
          ..write('workName: $workName, ')
          ..write('numberOfWords: $numberOfWords')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    about,
    i0.$driftBlobEquality.hash(image),
    workId,
    workName,
    numberOfWords,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryAuthorDetail &&
          other.id == this.id &&
          other.name == this.name &&
          other.about == this.about &&
          i0.$driftBlobEquality.equals(other.image, this.image) &&
          other.workId == this.workId &&
          other.workName == this.workName &&
          other.numberOfWords == this.numberOfWords);
}

class LibraryAuthorDetails
    extends i0.ViewInfo<i1.LibraryAuthorDetails, i1.LibraryAuthorDetail>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryAuthorDetails(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    id,
    name,
    about,
    image,
    workId,
    workName,
    numberOfWords,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.AuthorDetails';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.AuthorDetails" AS WITH Aux AS (SELECT Authors.id, Authors.name, Authors.about, Authors.image, AuthorsAndWorks.workId, Works.name AS workName FROM Authors INNER JOIN AuthorsAndWorks ON Authors.id = AuthorsAndWorks.authorId INNER JOIN Works ON AuthorsAndWorks.workId = Works.id), WorksContents AS (SELECT workId, COUNT(*) AS numberOfWords FROM WorkContents WHERE tokenType <= 3 GROUP BY workId) SELECT Aux.*, WorksContents.numberOfWords FROM Aux INNER JOIN WorksContents ON Aux.workId = WorksContents.workId',
  };
  @override
  LibraryAuthorDetails get asDslTable => this;
  @override
  i1.LibraryAuthorDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryAuthorDetail(
      id: i1.Authors.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      about: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}about'],
      )!,
      image: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.blob,
        data['${effectivePrefix}image'],
      )!,
      workId: i1.AuthorsAndWorks.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      workName: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}workName'],
      )!,
      numberOfWords: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}numberOfWords'],
      )!,
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.Authors.$converterid);
  late final i0.GeneratedColumn<String> name = i0.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> about = i0.GeneratedColumn<String>(
    'about',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<i2.Uint8List> image =
      i0.GeneratedColumn<i2.Uint8List>(
        'image',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      );
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.AuthorsAndWorks.$converterworkId);
  late final i0.GeneratedColumn<String> workName = i0.GeneratedColumn<String>(
    'workName',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<int> numberOfWords = i0.GeneratedColumn<int>(
    'numberOfWords',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  @override
  LibraryAuthorDetails createAlias(String alias) {
    return LibraryAuthorDetails(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'Authors',
    'AuthorsAndWorks',
    'Works',
    'WorkContents',
  };
}

class LibraryInstalledEditionsByAnyIdData extends i0.DataClass {
  final String id;
  final String installedId;
  final String permanentId;
  const LibraryInstalledEditionsByAnyIdData({
    required this.id,
    required this.installedId,
    required this.permanentId,
  });
  factory LibraryInstalledEditionsByAnyIdData.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryInstalledEditionsByAnyIdData(
      id: serializer.fromJson<String>(json['id']),
      installedId: serializer.fromJson<String>(json['installedId']),
      permanentId: serializer.fromJson<String>(json['permanentId']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'installedId': serializer.toJson<String>(installedId),
      'permanentId': serializer.toJson<String>(permanentId),
    };
  }

  i1.LibraryInstalledEditionsByAnyIdData copyWith({
    String? id,
    String? installedId,
    String? permanentId,
  }) => i1.LibraryInstalledEditionsByAnyIdData(
    id: id ?? this.id,
    installedId: installedId ?? this.installedId,
    permanentId: permanentId ?? this.permanentId,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryInstalledEditionsByAnyIdData(')
          ..write('id: $id, ')
          ..write('installedId: $installedId, ')
          ..write('permanentId: $permanentId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, installedId, permanentId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryInstalledEditionsByAnyIdData &&
          other.id == this.id &&
          other.installedId == this.installedId &&
          other.permanentId == this.permanentId);
}

class LibraryInstalledEditionsByAnyId
    extends
        i0.ViewInfo<
          i1.LibraryInstalledEditionsByAnyId,
          i1.LibraryInstalledEditionsByAnyIdData
        >
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryInstalledEditionsByAnyId(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [id, installedId, permanentId];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.InstalledEditionsByAnyId';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.InstalledEditionsByAnyId" AS SELECT EditionIds.id, InstalledEditions.workId AS installedId, FirstEditions.id AS permanentId FROM EditionIds INNER JOIN InstalledEditions ON EditionIds.workUrn = InstalledEditions.workUrn INNER JOIN EditionIds AS FirstEditions ON FirstEditions.ordinal = (SELECT MIN(Aux.ordinal) FROM EditionIds AS Aux WHERE Aux.workUrn = InstalledEditions.workUrn) UNION ALL SELECT id, id AS installedId, id AS permanentId FROM Works WHERE id NOT IN (SELECT workId FROM InstalledEditions)',
  };
  @override
  LibraryInstalledEditionsByAnyId get asDslTable => this;
  @override
  i1.LibraryInstalledEditionsByAnyIdData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryInstalledEditionsByAnyIdData(
      id: i1.EditionIds.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      installedId: i1.InstalledEditions.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}installedId'],
        )!,
      ),
      permanentId: i1.EditionIds.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}permanentId'],
        )!,
      ),
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.EditionIds.$converterid);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  installedId = i0.GeneratedColumn<i2.Uint8List>(
    'installedId',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
  ).withConverter<String>(i1.InstalledEditions.$converterworkId);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  permanentId = i0.GeneratedColumn<i2.Uint8List>(
    'permanentId',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
  ).withConverter<String>(i1.EditionIds.$converterid);
  @override
  LibraryInstalledEditionsByAnyId createAlias(String alias) {
    return LibraryInstalledEditionsByAnyId(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'EditionIds',
    'InstalledEditions',
    'Works',
  };
}

class LibraryWorkDetail extends i0.DataClass {
  final String id;
  final String name;
  final String about;
  final i4.SemivowelForm uvLowercase;
  final i4.SemivowelForm uvCapitals;
  final i4.SemivowelForm ijLowercase;
  final i4.SemivowelForm ijCapitals;
  final String permanentId;
  final int numberOfWords;
  final int lastIndex;
  final String? authorId;
  final String? authorName;
  const LibraryWorkDetail({
    required this.id,
    required this.name,
    required this.about,
    required this.uvLowercase,
    required this.uvCapitals,
    required this.ijLowercase,
    required this.ijCapitals,
    required this.permanentId,
    required this.numberOfWords,
    required this.lastIndex,
    this.authorId,
    this.authorName,
  });
  factory LibraryWorkDetail.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryWorkDetail(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      about: serializer.fromJson<String>(json['about']),
      uvLowercase: serializer.fromJson<i4.SemivowelForm>(json['uvLowercase']),
      uvCapitals: serializer.fromJson<i4.SemivowelForm>(json['uvCapitals']),
      ijLowercase: serializer.fromJson<i4.SemivowelForm>(json['ijLowercase']),
      ijCapitals: serializer.fromJson<i4.SemivowelForm>(json['ijCapitals']),
      permanentId: serializer.fromJson<String>(json['permanentId']),
      numberOfWords: serializer.fromJson<int>(json['numberOfWords']),
      lastIndex: serializer.fromJson<int>(json['lastIndex']),
      authorId: serializer.fromJson<String?>(json['authorId']),
      authorName: serializer.fromJson<String?>(json['authorName']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'about': serializer.toJson<String>(about),
      'uvLowercase': serializer.toJson<i4.SemivowelForm>(uvLowercase),
      'uvCapitals': serializer.toJson<i4.SemivowelForm>(uvCapitals),
      'ijLowercase': serializer.toJson<i4.SemivowelForm>(ijLowercase),
      'ijCapitals': serializer.toJson<i4.SemivowelForm>(ijCapitals),
      'permanentId': serializer.toJson<String>(permanentId),
      'numberOfWords': serializer.toJson<int>(numberOfWords),
      'lastIndex': serializer.toJson<int>(lastIndex),
      'authorId': serializer.toJson<String?>(authorId),
      'authorName': serializer.toJson<String?>(authorName),
    };
  }

  i1.LibraryWorkDetail copyWith({
    String? id,
    String? name,
    String? about,
    i4.SemivowelForm? uvLowercase,
    i4.SemivowelForm? uvCapitals,
    i4.SemivowelForm? ijLowercase,
    i4.SemivowelForm? ijCapitals,
    String? permanentId,
    int? numberOfWords,
    int? lastIndex,
    i0.Value<String?> authorId = const i0.Value.absent(),
    i0.Value<String?> authorName = const i0.Value.absent(),
  }) => i1.LibraryWorkDetail(
    id: id ?? this.id,
    name: name ?? this.name,
    about: about ?? this.about,
    uvLowercase: uvLowercase ?? this.uvLowercase,
    uvCapitals: uvCapitals ?? this.uvCapitals,
    ijLowercase: ijLowercase ?? this.ijLowercase,
    ijCapitals: ijCapitals ?? this.ijCapitals,
    permanentId: permanentId ?? this.permanentId,
    numberOfWords: numberOfWords ?? this.numberOfWords,
    lastIndex: lastIndex ?? this.lastIndex,
    authorId: authorId.present ? authorId.value : this.authorId,
    authorName: authorName.present ? authorName.value : this.authorName,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryWorkDetail(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('about: $about, ')
          ..write('uvLowercase: $uvLowercase, ')
          ..write('uvCapitals: $uvCapitals, ')
          ..write('ijLowercase: $ijLowercase, ')
          ..write('ijCapitals: $ijCapitals, ')
          ..write('permanentId: $permanentId, ')
          ..write('numberOfWords: $numberOfWords, ')
          ..write('lastIndex: $lastIndex, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    about,
    uvLowercase,
    uvCapitals,
    ijLowercase,
    ijCapitals,
    permanentId,
    numberOfWords,
    lastIndex,
    authorId,
    authorName,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryWorkDetail &&
          other.id == this.id &&
          other.name == this.name &&
          other.about == this.about &&
          other.uvLowercase == this.uvLowercase &&
          other.uvCapitals == this.uvCapitals &&
          other.ijLowercase == this.ijLowercase &&
          other.ijCapitals == this.ijCapitals &&
          other.permanentId == this.permanentId &&
          other.numberOfWords == this.numberOfWords &&
          other.lastIndex == this.lastIndex &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName);
}

class LibraryWorkDetails
    extends i0.ViewInfo<i1.LibraryWorkDetails, i1.LibraryWorkDetail>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryWorkDetails(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    id,
    name,
    about,
    uvLowercase,
    uvCapitals,
    ijLowercase,
    ijCapitals,
    permanentId,
    numberOfWords,
    lastIndex,
    authorId,
    authorName,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.WorkDetails';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.WorkDetails" AS SELECT Works.id, Works.name, Works.about, Works.uvLowercase, Works.uvCapitals, Works.ijLowercase, Works.ijCapitals, Editions.permanentId, COALESCE((SELECT COUNT(*) FROM WorkContents WHERE WorkContents.workId = Works.id AND WorkContents.tokenType <= 3), 0) AS numberOfWords, COALESCE((SELECT MAX(WorkContents.idx) FROM WorkContents WHERE WorkContents.workId = Works.id), -1) AS lastIndex, AuthorsAndWorks.authorId, Authors.name AS authorName FROM Works INNER JOIN "library.InstalledEditionsByAnyId" AS Editions ON Works.id = Editions.id LEFT OUTER JOIN AuthorsAndWorks ON Works.id = AuthorsAndWorks.workId LEFT OUTER JOIN Authors ON AuthorsAndWorks.authorId = Authors.id',
  };
  @override
  LibraryWorkDetails get asDslTable => this;
  @override
  i1.LibraryWorkDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryWorkDetail(
      id: i1.Works.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}id'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      about: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}about'],
      )!,
      uvLowercase: i1.Works.$converteruvLowercase.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}uvLowercase'],
        )!,
      ),
      uvCapitals: i1.Works.$converteruvCapitals.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}uvCapitals'],
        )!,
      ),
      ijLowercase: i1.Works.$converterijLowercase.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}ijLowercase'],
        )!,
      ),
      ijCapitals: i1.Works.$converterijCapitals.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}ijCapitals'],
        )!,
      ),
      permanentId: i1.EditionIds.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}permanentId'],
        )!,
      ),
      numberOfWords: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}numberOfWords'],
      )!,
      lastIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}lastIndex'],
      )!,
      authorId: i0.NullAwareTypeConverter.wrap(const i3.UuidConverter())
          .fromSql(
            attachedDatabase.typeMapping.read(
              i0.DriftSqlType.blob,
              data['${effectivePrefix}authorId'],
            ),
          ),
      authorName: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}authorName'],
      ),
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> id =
      i0.GeneratedColumn<i2.Uint8List>(
        'id',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.Works.$converterid);
  late final i0.GeneratedColumn<String> name = i0.GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> about = i0.GeneratedColumn<String>(
    'about',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  uvLowercase = i0.GeneratedColumn<String>(
    'uvLowercase',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  ).withConverter<i4.SemivowelForm>(i1.Works.$converteruvLowercase);
  late final i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  uvCapitals = i0.GeneratedColumn<String>(
    'uvCapitals',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  ).withConverter<i4.SemivowelForm>(i1.Works.$converteruvCapitals);
  late final i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  ijLowercase = i0.GeneratedColumn<String>(
    'ijLowercase',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  ).withConverter<i4.SemivowelForm>(i1.Works.$converterijLowercase);
  late final i0.GeneratedColumnWithTypeConverter<i4.SemivowelForm, String>
  ijCapitals = i0.GeneratedColumn<String>(
    'ijCapitals',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  ).withConverter<i4.SemivowelForm>(i1.Works.$converterijCapitals);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List>
  permanentId = i0.GeneratedColumn<i2.Uint8List>(
    'permanentId',
    aliasedName,
    false,
    type: i0.DriftSqlType.blob,
  ).withConverter<String>(i1.EditionIds.$converterid);
  late final i0.GeneratedColumn<int> numberOfWords = i0.GeneratedColumn<int>(
    'numberOfWords',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<int> lastIndex = i0.GeneratedColumn<int>(
    'lastIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List>
  authorId =
      i0.GeneratedColumn<i2.Uint8List>(
        'authorId',
        aliasedName,
        true,
        type: i0.DriftSqlType.blob,
      ).withConverter<String?>(
        i0.NullAwareTypeConverter.wrap(const i3.UuidConverter()),
      );
  late final i0.GeneratedColumn<String> authorName = i0.GeneratedColumn<String>(
    'authorName',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  @override
  LibraryWorkDetails createAlias(String alias) {
    return LibraryWorkDetails(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'Works',
    'AuthorsAndWorks',
    'Authors',
    'WorkContents',
    'EditionIds',
    'InstalledEditions',
  };
}

class LibraryWorkContent extends i0.DataClass {
  final String workId;
  final String? parent;
  final String node;
  final int idx;
  final String word;
  final String macronizedWord;
  final int uncertaintyBitMask;
  final int ictusBitMask;
  final i6.SubdivisionType typ;
  final int depth;
  final String? piece;
  final String? editionLabel;
  final bool startsNodeRow;
  final String? lookupForm;
  final String? macronLookupForm;
  final String? baseNormForm;
  final i5.ProperNounState? properNounState;
  final String language;
  final bool isNumeral;
  final int? numeralValue;
  final bool isAbbreviation;
  final bool isLatin;
  final bool isPrintedShort;
  final bool isUnderBlockquote;
  final String sourceReference;
  const LibraryWorkContent({
    required this.workId,
    this.parent,
    required this.node,
    required this.idx,
    required this.word,
    required this.macronizedWord,
    required this.uncertaintyBitMask,
    required this.ictusBitMask,
    required this.typ,
    required this.depth,
    this.piece,
    this.editionLabel,
    required this.startsNodeRow,
    this.lookupForm,
    this.macronLookupForm,
    this.baseNormForm,
    this.properNounState,
    required this.language,
    required this.isNumeral,
    this.numeralValue,
    required this.isAbbreviation,
    required this.isLatin,
    required this.isPrintedShort,
    required this.isUnderBlockquote,
    required this.sourceReference,
  });
  factory LibraryWorkContent.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryWorkContent(
      workId: serializer.fromJson<String>(json['workId']),
      parent: serializer.fromJson<String?>(json['parent']),
      node: serializer.fromJson<String>(json['node']),
      idx: serializer.fromJson<int>(json['idx']),
      word: serializer.fromJson<String>(json['word']),
      macronizedWord: serializer.fromJson<String>(json['macronizedWord']),
      uncertaintyBitMask: serializer.fromJson<int>(json['uncertaintyBitMask']),
      ictusBitMask: serializer.fromJson<int>(json['ictusBitMask']),
      typ: serializer.fromJson<i6.SubdivisionType>(json['typ']),
      depth: serializer.fromJson<int>(json['depth']),
      piece: serializer.fromJson<String?>(json['piece']),
      editionLabel: serializer.fromJson<String?>(json['editionLabel']),
      startsNodeRow: serializer.fromJson<bool>(json['startsNodeRow']),
      lookupForm: serializer.fromJson<String?>(json['lookupForm']),
      macronLookupForm: serializer.fromJson<String?>(json['macronLookupForm']),
      baseNormForm: serializer.fromJson<String?>(json['baseNormForm']),
      properNounState: serializer.fromJson<i5.ProperNounState?>(
        json['properNounState'],
      ),
      language: serializer.fromJson<String>(json['language']),
      isNumeral: serializer.fromJson<bool>(json['isNumeral']),
      numeralValue: serializer.fromJson<int?>(json['numeralValue']),
      isAbbreviation: serializer.fromJson<bool>(json['isAbbreviation']),
      isLatin: serializer.fromJson<bool>(json['isLatin']),
      isPrintedShort: serializer.fromJson<bool>(json['isPrintedShort']),
      isUnderBlockquote: serializer.fromJson<bool>(json['isUnderBlockquote']),
      sourceReference: serializer.fromJson<String>(json['sourceReference']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'parent': serializer.toJson<String?>(parent),
      'node': serializer.toJson<String>(node),
      'idx': serializer.toJson<int>(idx),
      'word': serializer.toJson<String>(word),
      'macronizedWord': serializer.toJson<String>(macronizedWord),
      'uncertaintyBitMask': serializer.toJson<int>(uncertaintyBitMask),
      'ictusBitMask': serializer.toJson<int>(ictusBitMask),
      'typ': serializer.toJson<i6.SubdivisionType>(typ),
      'depth': serializer.toJson<int>(depth),
      'piece': serializer.toJson<String?>(piece),
      'editionLabel': serializer.toJson<String?>(editionLabel),
      'startsNodeRow': serializer.toJson<bool>(startsNodeRow),
      'lookupForm': serializer.toJson<String?>(lookupForm),
      'macronLookupForm': serializer.toJson<String?>(macronLookupForm),
      'baseNormForm': serializer.toJson<String?>(baseNormForm),
      'properNounState': serializer.toJson<i5.ProperNounState?>(
        properNounState,
      ),
      'language': serializer.toJson<String>(language),
      'isNumeral': serializer.toJson<bool>(isNumeral),
      'numeralValue': serializer.toJson<int?>(numeralValue),
      'isAbbreviation': serializer.toJson<bool>(isAbbreviation),
      'isLatin': serializer.toJson<bool>(isLatin),
      'isPrintedShort': serializer.toJson<bool>(isPrintedShort),
      'isUnderBlockquote': serializer.toJson<bool>(isUnderBlockquote),
      'sourceReference': serializer.toJson<String>(sourceReference),
    };
  }

  i1.LibraryWorkContent copyWith({
    String? workId,
    i0.Value<String?> parent = const i0.Value.absent(),
    String? node,
    int? idx,
    String? word,
    String? macronizedWord,
    int? uncertaintyBitMask,
    int? ictusBitMask,
    i6.SubdivisionType? typ,
    int? depth,
    i0.Value<String?> piece = const i0.Value.absent(),
    i0.Value<String?> editionLabel = const i0.Value.absent(),
    bool? startsNodeRow,
    i0.Value<String?> lookupForm = const i0.Value.absent(),
    i0.Value<String?> macronLookupForm = const i0.Value.absent(),
    i0.Value<String?> baseNormForm = const i0.Value.absent(),
    i0.Value<i5.ProperNounState?> properNounState = const i0.Value.absent(),
    String? language,
    bool? isNumeral,
    i0.Value<int?> numeralValue = const i0.Value.absent(),
    bool? isAbbreviation,
    bool? isLatin,
    bool? isPrintedShort,
    bool? isUnderBlockquote,
    String? sourceReference,
  }) => i1.LibraryWorkContent(
    workId: workId ?? this.workId,
    parent: parent.present ? parent.value : this.parent,
    node: node ?? this.node,
    idx: idx ?? this.idx,
    word: word ?? this.word,
    macronizedWord: macronizedWord ?? this.macronizedWord,
    uncertaintyBitMask: uncertaintyBitMask ?? this.uncertaintyBitMask,
    ictusBitMask: ictusBitMask ?? this.ictusBitMask,
    typ: typ ?? this.typ,
    depth: depth ?? this.depth,
    piece: piece.present ? piece.value : this.piece,
    editionLabel: editionLabel.present ? editionLabel.value : this.editionLabel,
    startsNodeRow: startsNodeRow ?? this.startsNodeRow,
    lookupForm: lookupForm.present ? lookupForm.value : this.lookupForm,
    macronLookupForm: macronLookupForm.present
        ? macronLookupForm.value
        : this.macronLookupForm,
    baseNormForm: baseNormForm.present ? baseNormForm.value : this.baseNormForm,
    properNounState: properNounState.present
        ? properNounState.value
        : this.properNounState,
    language: language ?? this.language,
    isNumeral: isNumeral ?? this.isNumeral,
    numeralValue: numeralValue.present ? numeralValue.value : this.numeralValue,
    isAbbreviation: isAbbreviation ?? this.isAbbreviation,
    isLatin: isLatin ?? this.isLatin,
    isPrintedShort: isPrintedShort ?? this.isPrintedShort,
    isUnderBlockquote: isUnderBlockquote ?? this.isUnderBlockquote,
    sourceReference: sourceReference ?? this.sourceReference,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryWorkContent(')
          ..write('workId: $workId, ')
          ..write('parent: $parent, ')
          ..write('node: $node, ')
          ..write('idx: $idx, ')
          ..write('word: $word, ')
          ..write('macronizedWord: $macronizedWord, ')
          ..write('uncertaintyBitMask: $uncertaintyBitMask, ')
          ..write('ictusBitMask: $ictusBitMask, ')
          ..write('typ: $typ, ')
          ..write('depth: $depth, ')
          ..write('piece: $piece, ')
          ..write('editionLabel: $editionLabel, ')
          ..write('startsNodeRow: $startsNodeRow, ')
          ..write('lookupForm: $lookupForm, ')
          ..write('macronLookupForm: $macronLookupForm, ')
          ..write('baseNormForm: $baseNormForm, ')
          ..write('properNounState: $properNounState, ')
          ..write('language: $language, ')
          ..write('isNumeral: $isNumeral, ')
          ..write('numeralValue: $numeralValue, ')
          ..write('isAbbreviation: $isAbbreviation, ')
          ..write('isLatin: $isLatin, ')
          ..write('isPrintedShort: $isPrintedShort, ')
          ..write('isUnderBlockquote: $isUnderBlockquote, ')
          ..write('sourceReference: $sourceReference')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    workId,
    parent,
    node,
    idx,
    word,
    macronizedWord,
    uncertaintyBitMask,
    ictusBitMask,
    typ,
    depth,
    piece,
    editionLabel,
    startsNodeRow,
    lookupForm,
    macronLookupForm,
    baseNormForm,
    properNounState,
    language,
    isNumeral,
    numeralValue,
    isAbbreviation,
    isLatin,
    isPrintedShort,
    isUnderBlockquote,
    sourceReference,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryWorkContent &&
          other.workId == this.workId &&
          other.parent == this.parent &&
          other.node == this.node &&
          other.idx == this.idx &&
          other.word == this.word &&
          other.macronizedWord == this.macronizedWord &&
          other.uncertaintyBitMask == this.uncertaintyBitMask &&
          other.ictusBitMask == this.ictusBitMask &&
          other.typ == this.typ &&
          other.depth == this.depth &&
          other.piece == this.piece &&
          other.editionLabel == this.editionLabel &&
          other.startsNodeRow == this.startsNodeRow &&
          other.lookupForm == this.lookupForm &&
          other.macronLookupForm == this.macronLookupForm &&
          other.baseNormForm == this.baseNormForm &&
          other.properNounState == this.properNounState &&
          other.language == this.language &&
          other.isNumeral == this.isNumeral &&
          other.numeralValue == this.numeralValue &&
          other.isAbbreviation == this.isAbbreviation &&
          other.isLatin == this.isLatin &&
          other.isPrintedShort == this.isPrintedShort &&
          other.isUnderBlockquote == this.isUnderBlockquote &&
          other.sourceReference == this.sourceReference);
}

class LibraryWorkContents
    extends i0.ViewInfo<i1.LibraryWorkContents, i1.LibraryWorkContent>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryWorkContents(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    parent,
    node,
    idx,
    word,
    macronizedWord,
    uncertaintyBitMask,
    ictusBitMask,
    typ,
    depth,
    piece,
    editionLabel,
    startsNodeRow,
    lookupForm,
    macronLookupForm,
    baseNormForm,
    properNounState,
    language,
    isNumeral,
    numeralValue,
    isAbbreviation,
    isLatin,
    isPrintedShort,
    isUnderBlockquote,
    sourceReference,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.WorkContents';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.WorkContents" AS WITH ClosestSubdivision AS (SELECT WorkContents.workId, WorkContents.idx, WorkContents.word, WorkContents.macronizedWord, WorkContents.uncertaintyBitMask, WorkContents.ictusBitMask, WorkContents.sourceReference, WorkContents.lookupForm, WorkContents.macronLookupForm, WorkContents.baseNormForm, WorkContents.properNounState, COALESCE(Languages.val, \'la\') AS language, WorkContents.tokenType = 3 AS isNumeral, WorkContents.numeralValue, WorkContents.tokenType = 2 AS isAbbreviation, WorkContents.tokenType = 1 AND WorkContents.expansion IS NOT NULL AS isPrintedShort, Blockquotes.workId IS NOT NULL AS isUnderBlockquote, SubdivsHierarchy.node, SubdivsHierarchy.typ, SubdivsHierarchy.parent, SubdivsHierarchy.depth, SubdivsHierarchy.piece, SubdivsHierarchy.editionLabel, WorkContents.idx = SubdivsHierarchy.fromIndex AS startsNodeRow, ROW_NUMBER() OVER (PARTITION BY WorkContents.workId, WorkContents.idx ORDER BY SubdivsHierarchy.fromIndex DESC, SubdivsHierarchy.depth DESC, SubdivsHierarchy.toIndex ASC, SubdivsHierarchy.node) AS rn FROM WorkContents LEFT JOIN WorkContentSupplementary AS Languages ON WorkContents.workId = Languages.workId AND Languages.typ = \'LANG\' AND WorkContents.idx BETWEEN Languages.fromIndex AND Languages.toIndex LEFT JOIN WorkContentSupplementary AS Blockquotes ON WorkContents.workId = Blockquotes.workId AND Blockquotes.typ = \'REND\' AND Blockquotes.val = \'blockquote\' AND WorkContents.idx BETWEEN Blockquotes.fromIndex AND Blockquotes.toIndex INNER JOIN "library.WorkContentSubdivisionsHierarchy" AS SubdivsHierarchy ON WorkContents.workId = SubdivsHierarchy.workId AND WorkContents.idx BETWEEN SubdivsHierarchy.fromIndex AND SubdivsHierarchy.toIndex AND SubdivsHierarchy.typ <> \'TITL\') SELECT workId, parent, node, idx, word, macronizedWord, uncertaintyBitMask, ictusBitMask, typ, depth, piece, editionLabel, startsNodeRow, lookupForm, macronLookupForm, baseNormForm, properNounState, language, isNumeral, numeralValue, isAbbreviation, language = \'la\' AS isLatin, isPrintedShort, isUnderBlockquote, sourceReference FROM ClosestSubdivision WHERE rn = 1 ORDER BY idx',
  };
  @override
  LibraryWorkContents get asDslTable => this;
  @override
  i1.LibraryWorkContent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryWorkContent(
      workId: i1.WorkContents.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      parent: i1.WorkContentSubdivisions.$converterparentn.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}parent'],
        ),
      ),
      node: i1.WorkContentSubdivisions.$converternode.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}node'],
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
      macronizedWord: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronizedWord'],
      )!,
      uncertaintyBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}uncertaintyBitMask'],
      )!,
      ictusBitMask: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}ictusBitMask'],
      )!,
      typ: i1.WorkContentSubdivisions.$convertertyp.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}typ'],
        )!,
      ),
      depth: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}depth'],
      )!,
      piece: i0.NullAwareTypeConverter.wrap(const i3.UuidConverter()).fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}piece'],
        ),
      ),
      editionLabel: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}editionLabel'],
      ),
      startsNodeRow: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}startsNodeRow'],
      )!,
      lookupForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}lookupForm'],
      ),
      macronLookupForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}macronLookupForm'],
      ),
      baseNormForm: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}baseNormForm'],
      ),
      properNounState: i1.WorkContents.$converterproperNounStaten.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.int,
          data['${effectivePrefix}properNounState'],
        ),
      ),
      language: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      isNumeral: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isNumeral'],
      )!,
      numeralValue: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}numeralValue'],
      ),
      isAbbreviation: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isAbbreviation'],
      )!,
      isLatin: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isLatin'],
      )!,
      isPrintedShort: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isPrintedShort'],
      )!,
      isUnderBlockquote: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.bool,
        data['${effectivePrefix}isUnderBlockquote'],
      )!,
      sourceReference: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}sourceReference'],
      )!,
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.WorkContents.$converterworkId);
  late final i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List> parent =
      i0.GeneratedColumn<i2.Uint8List>(
        'parent',
        aliasedName,
        true,
        type: i0.DriftSqlType.blob,
      ).withConverter<String?>(i1.WorkContentSubdivisions.$converterparentn);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> node =
      i0.GeneratedColumn<i2.Uint8List>(
        'node',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.WorkContentSubdivisions.$converternode);
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<String> word = i0.GeneratedColumn<String>(
    'word',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> macronizedWord =
      i0.GeneratedColumn<String>(
        'macronizedWord',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<int> uncertaintyBitMask =
      i0.GeneratedColumn<int>(
        'uncertaintyBitMask',
        aliasedName,
        false,
        type: i0.DriftSqlType.int,
      );
  late final i0.GeneratedColumn<int> ictusBitMask = i0.GeneratedColumn<int>(
    'ictusBitMask',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumnWithTypeConverter<i6.SubdivisionType, String>
  typ = i0.GeneratedColumn<String>(
    'typ',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  ).withConverter<i6.SubdivisionType>(i1.WorkContentSubdivisions.$convertertyp);
  late final i0.GeneratedColumn<int> depth = i0.GeneratedColumn<int>(
    'depth',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List> piece =
      i0.GeneratedColumn<i2.Uint8List>(
        'piece',
        aliasedName,
        true,
        type: i0.DriftSqlType.blob,
      ).withConverter<String?>(
        i0.NullAwareTypeConverter.wrap(const i3.UuidConverter()),
      );
  late final i0.GeneratedColumn<String> editionLabel =
      i0.GeneratedColumn<String>(
        'editionLabel',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<bool> startsNodeRow = i0.GeneratedColumn<bool>(
    'startsNodeRow',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    defaultConstraints: i0.GeneratedColumn.constraintIsAlways(
      'CHECK ("startsNodeRow" IN (0, 1))',
    ),
  );
  late final i0.GeneratedColumn<String> lookupForm = i0.GeneratedColumn<String>(
    'lookupForm',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> macronLookupForm =
      i0.GeneratedColumn<String>(
        'macronLookupForm',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> baseNormForm =
      i0.GeneratedColumn<String>(
        'baseNormForm',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumnWithTypeConverter<i5.ProperNounState?, int>
  properNounState =
      i0.GeneratedColumn<int>(
        'properNounState',
        aliasedName,
        true,
        type: i0.DriftSqlType.int,
      ).withConverter<i5.ProperNounState?>(
        i1.WorkContents.$converterproperNounStaten,
      );
  late final i0.GeneratedColumn<String> language = i0.GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<bool> isNumeral = i0.GeneratedColumn<bool>(
    'isNumeral',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    defaultConstraints: i0.GeneratedColumn.constraintIsAlways(
      'CHECK ("isNumeral" IN (0, 1))',
    ),
  );
  late final i0.GeneratedColumn<int> numeralValue = i0.GeneratedColumn<int>(
    'numeralValue',
    aliasedName,
    true,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<bool> isAbbreviation = i0.GeneratedColumn<bool>(
    'isAbbreviation',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    defaultConstraints: i0.GeneratedColumn.constraintIsAlways(
      'CHECK ("isAbbreviation" IN (0, 1))',
    ),
  );
  late final i0.GeneratedColumn<bool> isLatin = i0.GeneratedColumn<bool>(
    'isLatin',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    defaultConstraints: i0.GeneratedColumn.constraintIsAlways(
      'CHECK ("isLatin" IN (0, 1))',
    ),
  );
  late final i0.GeneratedColumn<bool> isPrintedShort = i0.GeneratedColumn<bool>(
    'isPrintedShort',
    aliasedName,
    false,
    type: i0.DriftSqlType.bool,
    defaultConstraints: i0.GeneratedColumn.constraintIsAlways(
      'CHECK ("isPrintedShort" IN (0, 1))',
    ),
  );
  late final i0.GeneratedColumn<bool> isUnderBlockquote =
      i0.GeneratedColumn<bool>(
        'isUnderBlockquote',
        aliasedName,
        false,
        type: i0.DriftSqlType.bool,
        defaultConstraints: i0.GeneratedColumn.constraintIsAlways(
          'CHECK ("isUnderBlockquote" IN (0, 1))',
        ),
      );
  late final i0.GeneratedColumn<String> sourceReference =
      i0.GeneratedColumn<String>(
        'sourceReference',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  @override
  LibraryWorkContents createAlias(String alias) {
    return LibraryWorkContents(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'WorkContents',
    'WorkContentSupplementary',
    'WorkContentSubdivisions',
    'Works',
  };
}

class LibraryReadingStart extends i0.DataClass {
  final String workId;
  final int idx;
  final int startIdx;
  const LibraryReadingStart({
    required this.workId,
    required this.idx,
    required this.startIdx,
  });
  factory LibraryReadingStart.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryReadingStart(
      workId: serializer.fromJson<String>(json['workId']),
      idx: serializer.fromJson<int>(json['idx']),
      startIdx: serializer.fromJson<int>(json['startIdx']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'idx': serializer.toJson<int>(idx),
      'startIdx': serializer.toJson<int>(startIdx),
    };
  }

  i1.LibraryReadingStart copyWith({String? workId, int? idx, int? startIdx}) =>
      i1.LibraryReadingStart(
        workId: workId ?? this.workId,
        idx: idx ?? this.idx,
        startIdx: startIdx ?? this.startIdx,
      );
  @override
  String toString() {
    return (StringBuffer('LibraryReadingStart(')
          ..write('workId: $workId, ')
          ..write('idx: $idx, ')
          ..write('startIdx: $startIdx')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workId, idx, startIdx);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryReadingStart &&
          other.workId == this.workId &&
          other.idx == this.idx &&
          other.startIdx == this.startIdx);
}

class LibraryReadingStarts
    extends i0.ViewInfo<i1.LibraryReadingStarts, i1.LibraryReadingStart>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryReadingStarts(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [workId, idx, startIdx];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.ReadingStarts';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.ReadingStarts" AS SELECT WorkContents.workId, WorkContents.idx, COALESCE((SELECT MAX(Lines.fromIndex) FROM WorkContentSubdivisions AS Lines WHERE Lines.workId = WorkContents.workId AND Lines.typ IN (\'VERS\', \'TITL\') AND WorkContents.idx BETWEEN Lines.fromIndex AND Lines.toIndex), (SELECT MIN(COALESCE(Lines.fromIndex, Sentence.idx)) FROM WorkContents AS Sentence LEFT JOIN WorkContentSubdivisions AS Lines ON Sentence.workId = Lines.workId AND Lines.typ IN (\'VERS\', \'TITL\') AND Sentence.idx BETWEEN Lines.fromIndex AND Lines.toIndex WHERE Sentence.workId = WorkContents.workId AND Sentence.idx BETWEEN WorkContents.idx - 30 AND WorkContents.idx AND Sentence.sentenceIdx = WorkContents.sentenceIdx), WorkContents.idx) AS startIdx FROM WorkContents',
  };
  @override
  LibraryReadingStarts get asDslTable => this;
  @override
  i1.LibraryReadingStart map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryReadingStart(
      workId: i1.WorkContents.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      idx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}idx'],
      )!,
      startIdx: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}startIdx'],
      )!,
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.WorkContents.$converterworkId);
  late final i0.GeneratedColumn<int> idx = i0.GeneratedColumn<int>(
    'idx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<int> startIdx = i0.GeneratedColumn<int>(
    'startIdx',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  @override
  LibraryReadingStarts createAlias(String alias) {
    return LibraryReadingStarts(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'WorkContents',
    'WorkContentSubdivisions',
    'Works',
  };
}

class LibraryWorkIndexe extends i0.DataClass {
  final String workId;
  final String? parent;
  final String node;
  final int depth;
  final i6.SubdivisionType typ;
  final int cnt;
  final int fromIndex;
  final int toIndex;
  final String editionLabel;
  final String? title;
  final String? numeralWordIndexes;
  final String startReference;
  final String endReference;
  const LibraryWorkIndexe({
    required this.workId,
    this.parent,
    required this.node,
    required this.depth,
    required this.typ,
    required this.cnt,
    required this.fromIndex,
    required this.toIndex,
    required this.editionLabel,
    this.title,
    this.numeralWordIndexes,
    required this.startReference,
    required this.endReference,
  });
  factory LibraryWorkIndexe.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryWorkIndexe(
      workId: serializer.fromJson<String>(json['workId']),
      parent: serializer.fromJson<String?>(json['parent']),
      node: serializer.fromJson<String>(json['node']),
      depth: serializer.fromJson<int>(json['depth']),
      typ: serializer.fromJson<i6.SubdivisionType>(json['typ']),
      cnt: serializer.fromJson<int>(json['cnt']),
      fromIndex: serializer.fromJson<int>(json['fromIndex']),
      toIndex: serializer.fromJson<int>(json['toIndex']),
      editionLabel: serializer.fromJson<String>(json['editionLabel']),
      title: serializer.fromJson<String?>(json['title']),
      numeralWordIndexes: serializer.fromJson<String?>(
        json['numeralWordIndexes'],
      ),
      startReference: serializer.fromJson<String>(json['startReference']),
      endReference: serializer.fromJson<String>(json['endReference']),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'parent': serializer.toJson<String?>(parent),
      'node': serializer.toJson<String>(node),
      'depth': serializer.toJson<int>(depth),
      'typ': serializer.toJson<i6.SubdivisionType>(typ),
      'cnt': serializer.toJson<int>(cnt),
      'fromIndex': serializer.toJson<int>(fromIndex),
      'toIndex': serializer.toJson<int>(toIndex),
      'editionLabel': serializer.toJson<String>(editionLabel),
      'title': serializer.toJson<String?>(title),
      'numeralWordIndexes': serializer.toJson<String?>(numeralWordIndexes),
      'startReference': serializer.toJson<String>(startReference),
      'endReference': serializer.toJson<String>(endReference),
    };
  }

  i1.LibraryWorkIndexe copyWith({
    String? workId,
    i0.Value<String?> parent = const i0.Value.absent(),
    String? node,
    int? depth,
    i6.SubdivisionType? typ,
    int? cnt,
    int? fromIndex,
    int? toIndex,
    String? editionLabel,
    i0.Value<String?> title = const i0.Value.absent(),
    i0.Value<String?> numeralWordIndexes = const i0.Value.absent(),
    String? startReference,
    String? endReference,
  }) => i1.LibraryWorkIndexe(
    workId: workId ?? this.workId,
    parent: parent.present ? parent.value : this.parent,
    node: node ?? this.node,
    depth: depth ?? this.depth,
    typ: typ ?? this.typ,
    cnt: cnt ?? this.cnt,
    fromIndex: fromIndex ?? this.fromIndex,
    toIndex: toIndex ?? this.toIndex,
    editionLabel: editionLabel ?? this.editionLabel,
    title: title.present ? title.value : this.title,
    numeralWordIndexes: numeralWordIndexes.present
        ? numeralWordIndexes.value
        : this.numeralWordIndexes,
    startReference: startReference ?? this.startReference,
    endReference: endReference ?? this.endReference,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryWorkIndexe(')
          ..write('workId: $workId, ')
          ..write('parent: $parent, ')
          ..write('node: $node, ')
          ..write('depth: $depth, ')
          ..write('typ: $typ, ')
          ..write('cnt: $cnt, ')
          ..write('fromIndex: $fromIndex, ')
          ..write('toIndex: $toIndex, ')
          ..write('editionLabel: $editionLabel, ')
          ..write('title: $title, ')
          ..write('numeralWordIndexes: $numeralWordIndexes, ')
          ..write('startReference: $startReference, ')
          ..write('endReference: $endReference')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    workId,
    parent,
    node,
    depth,
    typ,
    cnt,
    fromIndex,
    toIndex,
    editionLabel,
    title,
    numeralWordIndexes,
    startReference,
    endReference,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryWorkIndexe &&
          other.workId == this.workId &&
          other.parent == this.parent &&
          other.node == this.node &&
          other.depth == this.depth &&
          other.typ == this.typ &&
          other.cnt == this.cnt &&
          other.fromIndex == this.fromIndex &&
          other.toIndex == this.toIndex &&
          other.editionLabel == this.editionLabel &&
          other.title == this.title &&
          other.numeralWordIndexes == this.numeralWordIndexes &&
          other.startReference == this.startReference &&
          other.endReference == this.endReference);
}

class LibraryWorkIndexes
    extends i0.ViewInfo<i1.LibraryWorkIndexes, i1.LibraryWorkIndexe>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryWorkIndexes(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    parent,
    node,
    depth,
    typ,
    cnt,
    fromIndex,
    toIndex,
    editionLabel,
    title,
    numeralWordIndexes,
    startReference,
    endReference,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.WorkIndexes';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.WorkIndexes" AS SELECT SubdivsHierarchy.workId, SubdivsHierarchy.parent, SubdivsHierarchy.node, SubdivsHierarchy.depth, SubdivsHierarchy.typ, SubdivsHierarchy.cnt, SubdivsHierarchy.fromIndex, SubdivsHierarchy.toIndex, COALESCE(SubdivsHierarchy.editionLabel, \'\') AS editionLabel, Titles.name AS title, (SELECT GROUP_CONCAT((SELECT COUNT(*) FROM WorkContents AS Words WHERE Words.workId = Numerals.workId AND Words.idx >= Titles.fromIndex AND Words.idx < Numerals.idx AND Words.tokenType <= 3)) FROM WorkContents AS Numerals WHERE Numerals.workId = Titles.workId AND Numerals.idx BETWEEN Titles.fromIndex AND Titles.toIndex AND Numerals.tokenType = 3) AS numeralWordIndexes, StartToken.sourceReference AS startReference, EndToken.sourceReference AS endReference FROM "library.WorkContentSubdivisionsHierarchy" AS SubdivsHierarchy LEFT JOIN WorkContentSubdivisions AS Titles ON SubdivsHierarchy.workId = Titles.workId AND SubdivsHierarchy.node = Titles.parent AND \'TITL\' = Titles.typ INNER JOIN WorkContents AS StartToken ON SubdivsHierarchy.workId = StartToken.workId AND SubdivsHierarchy.fromIndex = StartToken.idx INNER JOIN WorkContents AS EndToken ON SubdivsHierarchy.workId = EndToken.workId AND SubdivsHierarchy.toIndex = EndToken.idx WHERE SubdivsHierarchy.typ IN (\'BOOK\', \'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'ACT\', \'SCEN\', \'LETT\', \'ORAT\') OR (SubdivsHierarchy.typ = \'SECT\' AND NOT EXISTS (SELECT 1 FROM WorkContentSubdivisions AS ChaptersAndLetters WHERE ChaptersAndLetters.workId = SubdivsHierarchy.workId AND ChaptersAndLetters.node = SubdivsHierarchy.parent AND ChaptersAndLetters.typ IN (\'CHAP\', \'LETT\'))) ORDER BY SubdivsHierarchy.fromIndex, SubdivsHierarchy.toIndex DESC, SubdivsHierarchy.depth, SubdivsHierarchy.cnt, SubdivsHierarchy.node',
  };
  @override
  LibraryWorkIndexes get asDslTable => this;
  @override
  i1.LibraryWorkIndexe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryWorkIndexe(
      workId: i1.WorkContentSubdivisions.$converterworkId.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      parent: i1.WorkContentSubdivisions.$converterparentn.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}parent'],
        ),
      ),
      node: i1.WorkContentSubdivisions.$converternode.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}node'],
        )!,
      ),
      depth: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}depth'],
      )!,
      typ: i1.WorkContentSubdivisions.$convertertyp.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.string,
          data['${effectivePrefix}typ'],
        )!,
      ),
      cnt: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}cnt'],
      )!,
      fromIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}fromIndex'],
      )!,
      toIndex: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.int,
        data['${effectivePrefix}toIndex'],
      )!,
      editionLabel: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}editionLabel'],
      )!,
      title: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      numeralWordIndexes: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}numeralWordIndexes'],
      ),
      startReference: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}startReference'],
      )!,
      endReference: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}endReference'],
      )!,
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.WorkContentSubdivisions.$converterworkId);
  late final i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List> parent =
      i0.GeneratedColumn<i2.Uint8List>(
        'parent',
        aliasedName,
        true,
        type: i0.DriftSqlType.blob,
      ).withConverter<String?>(i1.WorkContentSubdivisions.$converterparentn);
  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> node =
      i0.GeneratedColumn<i2.Uint8List>(
        'node',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.WorkContentSubdivisions.$converternode);
  late final i0.GeneratedColumn<int> depth = i0.GeneratedColumn<int>(
    'depth',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumnWithTypeConverter<i6.SubdivisionType, String>
  typ = i0.GeneratedColumn<String>(
    'typ',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  ).withConverter<i6.SubdivisionType>(i1.WorkContentSubdivisions.$convertertyp);
  late final i0.GeneratedColumn<int> cnt = i0.GeneratedColumn<int>(
    'cnt',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<int> fromIndex = i0.GeneratedColumn<int>(
    'fromIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<int> toIndex = i0.GeneratedColumn<int>(
    'toIndex',
    aliasedName,
    false,
    type: i0.DriftSqlType.int,
  );
  late final i0.GeneratedColumn<String> editionLabel =
      i0.GeneratedColumn<String>(
        'editionLabel',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> title = i0.GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> numeralWordIndexes =
      i0.GeneratedColumn<String>(
        'numeralWordIndexes',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> startReference =
      i0.GeneratedColumn<String>(
        'startReference',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> endReference =
      i0.GeneratedColumn<String>(
        'endReference',
        aliasedName,
        false,
        type: i0.DriftSqlType.string,
      );
  @override
  LibraryWorkIndexes createAlias(String alias) {
    return LibraryWorkIndexes(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'WorkContentSubdivisions',
    'WorkContents',
    'Works',
  };
}

class LibraryCatalogData extends i0.DataClass {
  final String workId;
  final String workName;
  final String? authorId;
  final String? authorName;
  final String? workAbbreviations;
  final String? authorAbbreviations;
  const LibraryCatalogData({
    required this.workId,
    required this.workName,
    this.authorId,
    this.authorName,
    this.workAbbreviations,
    this.authorAbbreviations,
  });
  factory LibraryCatalogData.fromJson(
    Map<String, dynamic> json, {
    i0.ValueSerializer? serializer,
  }) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return LibraryCatalogData(
      workId: serializer.fromJson<String>(json['workId']),
      workName: serializer.fromJson<String>(json['workName']),
      authorId: serializer.fromJson<String?>(json['authorId']),
      authorName: serializer.fromJson<String?>(json['authorName']),
      workAbbreviations: serializer.fromJson<String?>(
        json['workAbbreviations'],
      ),
      authorAbbreviations: serializer.fromJson<String?>(
        json['authorAbbreviations'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({i0.ValueSerializer? serializer}) {
    serializer ??= i0.driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workId': serializer.toJson<String>(workId),
      'workName': serializer.toJson<String>(workName),
      'authorId': serializer.toJson<String?>(authorId),
      'authorName': serializer.toJson<String?>(authorName),
      'workAbbreviations': serializer.toJson<String?>(workAbbreviations),
      'authorAbbreviations': serializer.toJson<String?>(authorAbbreviations),
    };
  }

  i1.LibraryCatalogData copyWith({
    String? workId,
    String? workName,
    i0.Value<String?> authorId = const i0.Value.absent(),
    i0.Value<String?> authorName = const i0.Value.absent(),
    i0.Value<String?> workAbbreviations = const i0.Value.absent(),
    i0.Value<String?> authorAbbreviations = const i0.Value.absent(),
  }) => i1.LibraryCatalogData(
    workId: workId ?? this.workId,
    workName: workName ?? this.workName,
    authorId: authorId.present ? authorId.value : this.authorId,
    authorName: authorName.present ? authorName.value : this.authorName,
    workAbbreviations: workAbbreviations.present
        ? workAbbreviations.value
        : this.workAbbreviations,
    authorAbbreviations: authorAbbreviations.present
        ? authorAbbreviations.value
        : this.authorAbbreviations,
  );
  @override
  String toString() {
    return (StringBuffer('LibraryCatalogData(')
          ..write('workId: $workId, ')
          ..write('workName: $workName, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('workAbbreviations: $workAbbreviations, ')
          ..write('authorAbbreviations: $authorAbbreviations')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    workId,
    workName,
    authorId,
    authorName,
    workAbbreviations,
    authorAbbreviations,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is i1.LibraryCatalogData &&
          other.workId == this.workId &&
          other.workName == this.workName &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.workAbbreviations == this.workAbbreviations &&
          other.authorAbbreviations == this.authorAbbreviations);
}

class LibraryCatalog
    extends i0.ViewInfo<i1.LibraryCatalog, i1.LibraryCatalogData>
    implements i0.HasResultSet {
  final String? _alias;
  @override
  final i0.GeneratedDatabase attachedDatabase;
  LibraryCatalog(this.attachedDatabase, [this._alias]);
  @override
  List<i0.GeneratedColumn> get $columns => [
    workId,
    workName,
    authorId,
    authorName,
    workAbbreviations,
    authorAbbreviations,
  ];
  @override
  String get aliasedName => _alias ?? entityName;
  @override
  String get entityName => 'library.Catalog';
  @override
  Map<i0.SqlDialect, String> get createViewStatements => {
    i0.SqlDialect.sqlite: 'CREATE VIEW "library.Catalog" AS SELECT Works.id AS workId, Works.name AS workName, Authors.id AS authorId, Authors.name AS authorName, (SELECT GROUP_CONCAT(WorkAbbreviations.val) FROM WorkAbbreviations WHERE WorkAbbreviations.workId = Works.id) AS workAbbreviations, (SELECT GROUP_CONCAT(AuthorAbbreviations.val) FROM AuthorAbbreviations WHERE AuthorAbbreviations.authorId = Authors.id) AS authorAbbreviations FROM Works LEFT OUTER JOIN AuthorsAndWorks ON Works.id = AuthorsAndWorks.workId LEFT OUTER JOIN Authors ON AuthorsAndWorks.authorId = Authors.id ORDER BY Authors.name, Works.name',
  };
  @override
  LibraryCatalog get asDslTable => this;
  @override
  i1.LibraryCatalogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return i1.LibraryCatalogData(
      workId: i1.Works.$converterid.fromSql(
        attachedDatabase.typeMapping.read(
          i0.DriftSqlType.blob,
          data['${effectivePrefix}workId'],
        )!,
      ),
      workName: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}workName'],
      )!,
      authorId: i0.NullAwareTypeConverter.wrap(const i3.UuidConverter())
          .fromSql(
            attachedDatabase.typeMapping.read(
              i0.DriftSqlType.blob,
              data['${effectivePrefix}authorId'],
            ),
          ),
      authorName: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}authorName'],
      ),
      workAbbreviations: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}workAbbreviations'],
      ),
      authorAbbreviations: attachedDatabase.typeMapping.read(
        i0.DriftSqlType.string,
        data['${effectivePrefix}authorAbbreviations'],
      ),
    );
  }

  late final i0.GeneratedColumnWithTypeConverter<String, i2.Uint8List> workId =
      i0.GeneratedColumn<i2.Uint8List>(
        'workId',
        aliasedName,
        false,
        type: i0.DriftSqlType.blob,
      ).withConverter<String>(i1.Works.$converterid);
  late final i0.GeneratedColumn<String> workName = i0.GeneratedColumn<String>(
    'workName',
    aliasedName,
    false,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumnWithTypeConverter<String?, i2.Uint8List>
  authorId =
      i0.GeneratedColumn<i2.Uint8List>(
        'authorId',
        aliasedName,
        true,
        type: i0.DriftSqlType.blob,
      ).withConverter<String?>(
        i0.NullAwareTypeConverter.wrap(const i3.UuidConverter()),
      );
  late final i0.GeneratedColumn<String> authorName = i0.GeneratedColumn<String>(
    'authorName',
    aliasedName,
    true,
    type: i0.DriftSqlType.string,
  );
  late final i0.GeneratedColumn<String> workAbbreviations =
      i0.GeneratedColumn<String>(
        'workAbbreviations',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  late final i0.GeneratedColumn<String> authorAbbreviations =
      i0.GeneratedColumn<String>(
        'authorAbbreviations',
        aliasedName,
        true,
        type: i0.DriftSqlType.string,
      );
  @override
  LibraryCatalog createAlias(String alias) {
    return LibraryCatalog(attachedDatabase, alias);
  }

  @override
  i0.Query? get query => null;
  @override
  Set<String> get readTables => const {
    'Works',
    'AuthorsAndWorks',
    'Authors',
    'WorkAbbreviations',
    'AuthorAbbreviations',
  };
}

class LibraryDrift extends i7.ModularAccessor {
  LibraryDrift(i0.GeneratedDatabase db) : super(db);
  i0.Selectable<i8.Author> getLibraryAuthors() {
    return customSelect(
      'SELECT * FROM "library.Authors"',
      variables: [],
      readsFrom: {
        this.authorsAndWorks,
        this.authors,
        this.authorAbbreviations,
        this.works,
      },
    ).map(
      (i0.QueryRow row) => i8.Author.fromSql(
        id: i1.Authors.$converterid.fromSql(row.read<i2.Uint8List>('id')),
        name: row.read<String>('name'),
        about: row.read<String>('about'),
        image: row.read<i2.Uint8List>('image'),
        numberOfWorks: row.read<int>('numberOfWorks'),
        abbreviations: row.readNullable<String>('abbreviations'),
      ),
    );
  }

  i0.Selectable<i1.LibraryAuthorDetail> getLibraryAuthorDetails(String var1) {
    return customSelect(
      'SELECT * FROM "library.AuthorDetails" WHERE id = ?1',
      variables: [
        i0.Variable<i2.Uint8List>(i1.Authors.$converterid.toSql(var1)),
      ],
      readsFrom: {
        this.authors,
        this.authorsAndWorks,
        this.works,
        this.workContents,
      },
    ).asyncMap(this.libraryAuthorDetails.mapFromRow);
  }

  i0.Selectable<GetLibraryIdsOfEarlierEditionsResult>
  getLibraryIdsOfEarlierEditions() {
    return customSelect(
      'SELECT id, installedId FROM "library.InstalledEditionsByAnyId" WHERE id <> installedId',
      variables: [],
      readsFrom: {this.editionIds, this.installedEditions, this.works},
    ).map(
      (i0.QueryRow row) => GetLibraryIdsOfEarlierEditionsResult(
        id: i1.EditionIds.$converterid.fromSql(row.read<i2.Uint8List>('id')),
        installedId: i1.InstalledEditions.$converterworkId.fromSql(
          row.read<i2.Uint8List>('installedId'),
        ),
      ),
    );
  }

  i0.Selectable<i9.WorkDetails> getLibraryWorkDetails({
    required String idOfAnyEdition,
  }) {
    return customSelect(
      'SELECT * FROM "library.WorkDetails" WHERE id = (SELECT installedId FROM "library.InstalledEditionsByAnyId" WHERE id = ?1)',
      variables: [
        i0.Variable<i2.Uint8List>(
          i1.EditionIds.$converterid.toSql(idOfAnyEdition),
        ),
      ],
      readsFrom: {
        this.works,
        this.authorsAndWorks,
        this.authors,
        this.workContents,
        this.editionIds,
        this.installedEditions,
      },
    ).map(
      (i0.QueryRow row) => i9.WorkDetails(
        id: i1.Works.$converterid.fromSql(row.read<i2.Uint8List>('id')),
        permanentId: i1.EditionIds.$converterid.fromSql(
          row.read<i2.Uint8List>('permanentId'),
        ),
        name: row.read<String>('name'),
        about: row.read<String>('about'),
        lastIndex: row.read<int>('lastIndex'),
        numberOfWords: row.read<int>('numberOfWords'),
        authorId: i0.NullAwareTypeConverter.wrapFromSql(
          i1.AuthorsAndWorks.$converterauthorId,
          row.readNullable<i2.Uint8List>('authorId'),
        ),
        authorName: row.readNullable<String>('authorName'),
        uvLowercase: i1.Works.$converteruvLowercase.fromSql(
          row.read<String>('uvLowercase'),
        ),
        uvCapitals: i1.Works.$converteruvCapitals.fromSql(
          row.read<String>('uvCapitals'),
        ),
        ijLowercase: i1.Works.$converterijLowercase.fromSql(
          row.read<String>('ijLowercase'),
        ),
        ijCapitals: i1.Works.$converterijCapitals.fromSql(
          row.read<String>('ijCapitals'),
        ),
      ),
    );
  }

  i0.Selectable<i10.WorkContentsSegment> getLibraryWorkContentsPartial({
    required String workId,
    required int toIndex,
    required int fromIndex,
  }) {
    return customSelect(
      'WITH RECURSIVE SubdivisionsOverThePage AS (SELECT *, 0 AS depth, CASE WHEN typ IN (\'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'SCEN\', \'LETT\') THEN node ELSE NULL END AS piece FROM WorkContentSubdivisions WHERE workId = ?1 AND parent IS NULL AND fromIndex <= ?2 AND toIndex >= ?3 UNION ALL SELECT s.*, Parents.depth + 1, CASE WHEN s.typ IN (\'POEM\', \'PROL\', \'EPIL\', \'CHAP\', \'SCEN\', \'LETT\') THEN s.node WHEN Parents.typ IN (\'BOOK\', \'ORAT\') THEN Parents.node ELSE Parents.piece END FROM WorkContentSubdivisions AS s INNER JOIN SubdivisionsOverThePage AS Parents ON s.workId = Parents.workId AND s.parent = Parents.node WHERE s.fromIndex <= ?2 AND s.toIndex >= ?3), ClosestSubdivision AS (SELECT WorkContents.workId, WorkContents.idx, WorkContents.word, WorkContents.macronizedWord, WorkContents.uncertaintyBitMask, WorkContents.ictusBitMask, WorkContents.sourceReference, WorkContents.lookupForm, WorkContents.macronLookupForm, WorkContents.baseNormForm, WorkContents.properNounState, COALESCE(Languages.val, \'la\') AS language, WorkContents.tokenType = 3 AS isNumeral, WorkContents.numeralValue, WorkContents.tokenType = 2 AS isAbbreviation, WorkContents.tokenType = 1 AND WorkContents.expansion IS NOT NULL AS isPrintedShort, Blockquotes.workId IS NOT NULL AS isUnderBlockquote, Subdivisions.node, Subdivisions.typ, Subdivisions.parent, Subdivisions.depth, Subdivisions.piece, Subdivisions.editionLabel, WorkContents.idx = Subdivisions.fromIndex AS startsNodeRow, ROW_NUMBER() OVER (PARTITION BY WorkContents.workId, WorkContents.idx ORDER BY Subdivisions.fromIndex DESC, Subdivisions.depth DESC, Subdivisions.toIndex ASC, Subdivisions.node) AS rn FROM WorkContents LEFT JOIN WorkContentSupplementary AS Languages ON WorkContents.workId = Languages.workId AND Languages.typ = \'LANG\' AND WorkContents.idx BETWEEN Languages.fromIndex AND Languages.toIndex LEFT JOIN WorkContentSupplementary AS Blockquotes ON WorkContents.workId = Blockquotes.workId AND Blockquotes.typ = \'REND\' AND Blockquotes.val = \'blockquote\' AND WorkContents.idx BETWEEN Blockquotes.fromIndex AND Blockquotes.toIndex INNER JOIN SubdivisionsOverThePage AS Subdivisions ON WorkContents.workId = Subdivisions.workId AND WorkContents.idx BETWEEN Subdivisions.fromIndex AND Subdivisions.toIndex AND Subdivisions.typ <> \'TITL\' WHERE WorkContents.workId = ?1 AND WorkContents.idx BETWEEN ?3 AND ?2) SELECT workId, parent, node, idx, word, macronizedWord, uncertaintyBitMask, ictusBitMask, typ, depth, piece, editionLabel, startsNodeRow, lookupForm, macronLookupForm, baseNormForm, properNounState, language, isNumeral, numeralValue, isAbbreviation, language = \'la\' AS isLatin, isPrintedShort, isUnderBlockquote, sourceReference FROM ClosestSubdivision WHERE rn = 1 ORDER BY idx',
      variables: [
        i0.Variable<i2.Uint8List>(
          i1.WorkContents.$converterworkId.toSql(workId),
        ),
        i0.Variable<int>(toIndex),
        i0.Variable<int>(fromIndex),
      ],
      readsFrom: {
        this.workContentSubdivisions,
        this.workContents,
        this.workContentSupplementary,
      },
    ).map(
      (i0.QueryRow row) => i10.WorkContentsSegment(
        workId: i1.WorkContents.$converterworkId.fromSql(
          row.read<i2.Uint8List>('workId'),
        ),
        parent: i0.NullAwareTypeConverter.wrapFromSql(
          i1.WorkContentSubdivisions.$converterparent,
          row.readNullable<i2.Uint8List>('parent'),
        ),
        node: i1.WorkContentSubdivisions.$converternode.fromSql(
          row.read<i2.Uint8List>('node'),
        ),
        idx: row.read<int>('idx'),
        word: row.read<String>('word'),
        macronizedWord: row.read<String>('macronizedWord'),
        uncertaintyBitMask: row.read<int>('uncertaintyBitMask'),
        ictusBitMask: row.read<int>('ictusBitMask'),
        typ: i1.WorkContentSubdivisions.$convertertyp.fromSql(
          row.read<String>('typ'),
        ),
        depth: row.read<int>('depth'),
        piece: i0.NullAwareTypeConverter.wrapFromSql(
          i1.WorkContentSubdivisions.$converternode,
          row.readNullable<i2.Uint8List>('piece'),
        ),
        editionLabel: row.readNullable<String>('editionLabel'),
        startsNodeRow: row.read<bool>('startsNodeRow'),
        lookupForm: row.readNullable<String>('lookupForm'),
        macronLookupForm: row.readNullable<String>('macronLookupForm'),
        baseNormForm: row.readNullable<String>('baseNormForm'),
        properNounState: i0.NullAwareTypeConverter.wrapFromSql(
          i1.WorkContents.$converterproperNounState,
          row.readNullable<int>('properNounState'),
        ),
        language: row.read<String>('language'),
        isNumeral: row.read<bool>('isNumeral'),
        numeralValue: row.readNullable<int>('numeralValue'),
        isAbbreviation: row.read<bool>('isAbbreviation'),
        isLatin: row.read<bool>('isLatin'),
        isPrintedShort: row.read<bool>('isPrintedShort'),
        isUnderBlockquote: row.read<bool>('isUnderBlockquote'),
        sourceReference: row.read<String>('sourceReference'),
      ),
    );
  }

  i0.Selectable<int> getLibraryReadingStart({
    required String workId,
    required int idx,
  }) {
    return customSelect(
      'SELECT startIdx FROM "library.ReadingStarts" WHERE workId = ?1 AND idx = ?2',
      variables: [
        i0.Variable<i2.Uint8List>(
          i1.WorkContents.$converterworkId.toSql(workId),
        ),
        i0.Variable<int>(idx),
      ],
      readsFrom: {this.workContents, this.workContentSubdivisions, this.works},
    ).map((i0.QueryRow row) => row.read<int>('startIdx'));
  }

  i0.Selectable<i11.WorkIndexEntry> getLibraryWorkIndexes(String var1) {
    return customSelect(
      'SELECT * FROM "library.WorkIndexes" WHERE workId = ?1',
      variables: [
        i0.Variable<i2.Uint8List>(
          i1.WorkContentSubdivisions.$converterworkId.toSql(var1),
        ),
      ],
      readsFrom: {this.workContentSubdivisions, this.workContents, this.works},
    ).map(
      (i0.QueryRow row) => i11.WorkIndexEntry.fromSql(
        workId: i1.WorkContentSubdivisions.$converterworkId.fromSql(
          row.read<i2.Uint8List>('workId'),
        ),
        node: i1.WorkContentSubdivisions.$converternode.fromSql(
          row.read<i2.Uint8List>('node'),
        ),
        parent: i0.NullAwareTypeConverter.wrapFromSql(
          i1.WorkContentSubdivisions.$converterparent,
          row.readNullable<i2.Uint8List>('parent'),
        ),
        depth: row.read<int>('depth'),
        typ: i1.WorkContentSubdivisions.$convertertyp.fromSql(
          row.read<String>('typ'),
        ),
        cnt: row.read<int>('cnt'),
        fromIndex: row.read<int>('fromIndex'),
        toIndex: row.read<int>('toIndex'),
        editionLabel: row.read<String>('editionLabel'),
        title: row.readNullable<String>('title'),
        numeralWordIndexes: row.readNullable<String>('numeralWordIndexes'),
        startReference: row.read<String>('startReference'),
        endReference: row.read<String>('endReference'),
      ),
    );
  }

  i0.Selectable<i1.LibraryCatalogData> getLibraryCatalog() {
    return customSelect(
      'SELECT * FROM "library.Catalog"',
      variables: [],
      readsFrom: {
        this.works,
        this.authorsAndWorks,
        this.authors,
        this.workAbbreviations,
        this.authorAbbreviations,
      },
    ).asyncMap(this.libraryCatalog.mapFromRow);
  }

  i1.LibraryAuthors get libraryAuthors =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.LibraryAuthors>('library.Authors');
  i1.AuthorsAndWorks get authorsAndWorks =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.AuthorsAndWorks>('AuthorsAndWorks');
  i1.Authors get authors =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.Authors>('Authors');
  i1.AuthorAbbreviations get authorAbbreviations =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.AuthorAbbreviations>('AuthorAbbreviations');
  i1.Works get works =>
      i7.ReadDatabaseContainer(attachedDatabase).resultSet<i1.Works>('Works');
  i1.LibraryAuthorDetails get libraryAuthorDetails =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.LibraryAuthorDetails>('library.AuthorDetails');
  i1.WorkContents get workContents =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.WorkContents>('WorkContents');
  i1.LibraryInstalledEditionsByAnyId get libraryInstalledEditionsByAnyId =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.LibraryInstalledEditionsByAnyId>(
            'library.InstalledEditionsByAnyId',
          );
  i1.EditionIds get editionIds =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.EditionIds>('EditionIds');
  i1.InstalledEditions get installedEditions =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.InstalledEditions>('InstalledEditions');
  i1.LibraryWorkDetails get libraryWorkDetails =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.LibraryWorkDetails>('library.WorkDetails');
  i1.WorkContentSubdivisions get workContentSubdivisions =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.WorkContentSubdivisions>('WorkContentSubdivisions');
  i1.WorkContentSupplementary get workContentSupplementary =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.WorkContentSupplementary>('WorkContentSupplementary');
  i1.LibraryReadingStarts get libraryReadingStarts =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.LibraryReadingStarts>('library.ReadingStarts');
  i1.LibraryWorkIndexes get libraryWorkIndexes =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.LibraryWorkIndexes>('library.WorkIndexes');
  i1.LibraryCatalog get libraryCatalog =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.LibraryCatalog>('library.Catalog');
  i1.WorkAbbreviations get workAbbreviations =>
      i7.ReadDatabaseContainer(attachedDatabase)
          .resultSet<i1.WorkAbbreviations>('WorkAbbreviations');
}

class GetLibraryIdsOfEarlierEditionsResult {
  final String id;
  final String installedId;
  GetLibraryIdsOfEarlierEditionsResult({
    required this.id,
    required this.installedId,
  });
}
