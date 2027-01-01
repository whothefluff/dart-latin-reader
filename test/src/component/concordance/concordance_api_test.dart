import 'dart:convert';
import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/concordance/concordance_api.dart';
import 'package:latin_reader/src/component/concordance/concordance_query.dart';
import 'package:latin_reader/src/component/library/work_index_api.dart';
import 'package:latin_reader/src/component/settings/general_settings_api.dart';
import 'package:latin_reader/src/component/word_frequency/library_selection_api.dart';
import 'package:latin_reader/src/core/semivowel_search.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/uuid_converter.dart';

import 'concordance_fixture.dart';

/// A subdivision of an invented work, with its own words or with further subdivisions.
class const _Division(
  final String typ, {
  required final String editionLabel,
  final String? title,
  final List<String> ownWords = const [],
  final List<_Division> divisions = const [],
}) {
  //
  List<String> get words => [...ownWords, ...divisions.expand((division) => division.words)];
  //
}

const _asTyped = GeneralSettings(
  themeMode: .light,
  accentColor: null,
  semivowelSearchRules: SemivowelSearchRules(iFindsJ: false, uFindsV: false),
);

const _poem10 = _Division(
  'POEM',
  editionLabel: '10',
  ownWords: ['levis', 'speculum', 'et', 'Roma', 'est', 'levis'],
);
const _poem10WithoutItsLastVerse = _Division(
  'POEM',
  editionLabel: '10',
  ownWords: ['levis', 'speculum', 'et', 'Roma'],
);
const _poem10a = _Division('POEM', editionLabel: '10a', ownWords: ['Roma', 'est', "levi's"]);

/// Returns the oration with [editionLabel] and [title], of one section without a title.
_Division _orationOfOneSection(String editionLabel, String title) => _Division(
  'ORAT',
  editionLabel: editionLabel,
  title: title,
  divisions: const [
    _Division('SECT', editionLabel: '1', ownWords: ['Roma']),
  ],
);

/// Returns a library whose [workId] is a book of [poems].
Future<AppDb> _bookOf(List<_Division> poems, {String workId = work}) => _workOf(
  [
    _Division('BOOK', editionLabel: '1', divisions: poems),
  ],
  workId: workId,
);

/// Returns a library whose [workId] has [divisions].
Future<AppDb> _workOf(List<_Division> divisions, {String workId = work}) async {
  final db = FixtureDb();
  addTearDown(db.close);
  await seedCatalog(db);
  final words = divisions.expand((division) => division.words);
  await Future.wait(words.mapIndexed((idx, word) => token(db, idx, word, workId: workId)));
  await _addDivisions(db, workId, divisions);
  await populateConcordanceTables(db);
  return db;
}

/// Adds [divisions] and those in them, from the token [start] on.
///
/// A node comes from its place in the work, whatever is there, like the producer's.
Future<void> _addDivisions(
  AppDb db,
  String workId,
  List<_Division> divisions, {
  String placeOfTheParent = '',
  int start = 0,
}) => Future.wait(
  divisions.mapIndexed((position, division) async {
    final place = '$placeOfTheParent${position + 1}';
    final fromIndex = start + divisions.take(position).expand((earlier) => earlier.words).length;
    await db.customStatement(
      '''
      INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex, editionLabel )
          VALUES ( unhex( ?, '-' ), ?, ?, ?, '', ?, ?, ?, ? )
      ''',
      [
        workId,
        _nodeAt(place),
        division.typ,
        position,
        if (placeOfTheParent.isEmpty) null else _nodeAt(placeOfTheParent),
        fromIndex,
        fromIndex + division.words.length - 1,
        division.editionLabel,
      ],
    );
    if (division.title != null) {
      await db.customStatement(
        '''
        INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex, editionLabel )
            VALUES ( unhex( ?1, '-' ), randomblob( 16 ), 'TITL', 0, ?2, ?3, ?4, ?4, NULL )
        ''',
        [workId, division.title, _nodeAt(place), fromIndex],
      );
    }
    await _addDivisions(
      db,
      workId,
      division.divisions,
      placeOfTheParent: place,
      start: fromIndex,
    );
  }),
);

Uint8List _nodeAt(String place) =>
    const UuidConverter().toSql('00000000-0000-0000-0000-${place.padLeft(12, '0')}');

/// Makes [otherWork] in [db] a later edition of [work].
Future<void> _replaceTheEdition(AppDb db) async {
  await db.customStatement("DELETE FROM Works WHERE id = unhex( ?, '-' )", [work]);
  await db.customStatement(
    '''
    INSERT INTO InstalledEditions( workId, workUrn, editionUrn, revision )
        VALUES ( unhex( ?, '-' ), 'urn:cts:latinLit:phi0000.phi001', 'urn:cts:latinLit:phi0000.phi001.perseus-lat2', 2 )
    ''',
    [otherWork],
  );
  await db.customStatement(
    '''
    INSERT INTO EditionIds( id, workUrn )
        VALUES ( unhex( ?, '-' ), 'urn:cts:latinLit:phi0000.phi001' ),
               ( unhex( ?, '-' ), 'urn:cts:latinLit:phi0000.phi001' )
    ''',
    [work, otherWork],
  );
}

ProviderContainer _appOver(AppDb db) => ProviderContainer.test(
  overrides: [
    dbProvider.overrideWith((_) => db),
    generalSettingsProvider.overrideWithBuild((_, _) async => _asTyped),
  ],
);

/// Returns a saved search for Roma in the poem or section of [db] with [editionLabel].
Future<String> _searchForRoma(AppDb db, {required String editionLabel}) async {
  final index = await _appOver(db).listen(workIndexProvider(work).future, (_, _) {}).read();
  final division = index.entries.singleWhere(
    (entry) => entry.parent != null && entry.editionLabel == editionLabel,
  );
  return ConcordanceQuery(
    slots: const [FormCriterion('Roma')],
    part: WorkPart(
      workId: work,
      citation: index.citationOf(division),
      labelWhenPicked: division.typeLabel,
    ),
  ).toJson();
}

/// Returns the page of two hits from [offset] on of a search for [form] in [db].
Future<ConcordanceHits> _pageOfTwo(
  AppDb db, {
  required String form,
  required int offset,
  LibrarySelection selection = const LibrarySelection.empty(),
}) async {
  final query = ConcordanceQuery(slots: [FormCriterion(form)], selection: selection);
  final page = _appOver(db).listen(concordanceHitsProvider(query, offset, 2).future, (_, _) {});
  return (await page.read())!;
}

/// Returns the tokens that [savedSearch] finds in [db], or `null` while its part has to be picked again.
Future<List<int>?> _found(AppDb db, String savedSearch) async {
  final provider = concordanceHitsProvider(ConcordanceQuery.fromJson(savedSearch), 0, 25);
  final page = await _appOver(db).listen(provider.future, (_, _) {}).read();
  return page?.hits.map((hit) => hit.firstIdx).toList();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('a page past the last hit', () {
    late AppDb db;

    setUp(() async {
      db = await _bookOf(const [
        _Division('POEM', editionLabel: '1', ownWords: ['Roma', 'est', 'Roma', 'est', 'Roma']),
      ]);
    });

    test('gives way to the last page with hits', () async {
      final page = await _pageOfTwo(db, form: 'Roma', offset: 6);

      expect((page.hits.single.firstIdx, page.offset, page.total), (4, 2, 3));
    });

    test('gives way to the one page of a few hits', () async {
      final page = await _pageOfTwo(db, form: 'est', offset: 2);

      expect(page.hits.map((hit) => hit.firstIdx), [1, 3]);
      expect(page.offset, 0);
    });

    test('is the first one without any hit', () async {
      final page = await _pageOfTwo(db, form: 'Carthago', offset: 2);

      expect((page.hits.length, page.offset, page.total), (0, 0, 0));
    });

    test('is the first one without any work to search', () async {
      final page = await _pageOfTwo(
        db,
        form: 'Roma',
        offset: 2,
        selection: LibrarySelection(const {
          null: {'a work outside the library'},
        }),
      );

      expect((page.hits.length, page.offset, page.total), (0, 0, 0));
    });
  });

  group('a saved search in a part', () {
    test('finds that part alone in a text with a shorter poem', () async {
      final before = await _bookOf(const [_poem10, _poem10a]);
      final after = await _bookOf(const [_poem10WithoutItsLastVerse, _poem10a]);

      expect(await _found(before, await _searchForRoma(before, editionLabel: '10')), [3]);
      expect(await _found(after, await _searchForRoma(before, editionLabel: '10')), [3]);
      expect(await _found(after, await _searchForRoma(before, editionLabel: '10a')), [4]);
    });

    test('finds that part alone in another edition with a shorter poem', () async {
      final before = await _bookOf(const [_poem10, _poem10a]);
      final after = await _bookOf(
        const [_poem10WithoutItsLastVerse, _poem10a],
        workId: otherWork,
      );
      await _replaceTheEdition(after);

      expect(await _found(after, await _searchForRoma(before, editionLabel: '10')), [3]);
      expect(await _found(after, await _searchForRoma(before, editionLabel: '10a')), [4]);
    });

    test('is another search than the one in the part next to it', () async {
      final db = await _bookOf(const [_poem10, _poem10a]);

      expect(
        ConcordanceQuery.fromJson(await _searchForRoma(db, editionLabel: '10')),
        isNot(ConcordanceQuery.fromJson(await _searchForRoma(db, editionLabel: '10a'))),
      );
    });

    test('finds that part in a text with another poem before it', () async {
      final before = await _bookOf(const [_poem10a]);
      final after = await _bookOf(const [_poem10, _poem10a]);

      expect(await _found(after, await _searchForRoma(before, editionLabel: '10a')), [6]);
    });

    test('waits for another pick in a text without the part', () async {
      final before = await _bookOf(const [_poem10, _poem10a]);
      final after = await _bookOf(const [_poem10a]);

      expect(await _found(after, await _searchForRoma(before, editionLabel: '10')), isNull);
    });

    test('waits for another pick after a renumbering of the titled poems', () async {
      final before = await _bookOf(const [
        _Division('POEM', editionLabel: '1', title: 'De speculo', ownWords: ['Roma']),
      ]);
      final after = await _bookOf(const [
        _Division('POEM', editionLabel: '1', title: 'Ad amicum', ownWords: ['Roma']),
        _Division('POEM', editionLabel: '2', title: 'De speculo', ownWords: ['Roma']),
      ]);

      expect(await _found(before, await _searchForRoma(before, editionLabel: '1')), [0]);
      expect(await _found(after, await _searchForRoma(before, editionLabel: '1')), isNull);
    });

    test('waits for another pick after a renumbering of the titled orations over it', () async {
      final before = await _workOf([_orationOfOneSection('1', 'Philippica')]);
      final after = await _workOf([
        _orationOfOneSection('1', 'Pro Caelio'),
        _orationOfOneSection('2', 'Philippica'),
      ]);

      expect(await _found(before, await _searchForRoma(before, editionLabel: '1')), [0]);
      expect(await _found(after, await _searchForRoma(before, editionLabel: '1')), isNull);
    });

    test('waits for another pick after such a renumbering in another edition', () async {
      final before = await _workOf([_orationOfOneSection('1', 'Philippica')]);
      final after = await _workOf(
        [
          _orationOfOneSection('1', 'Pro Caelio'),
          _orationOfOneSection('2', 'Philippica'),
        ],
        workId: otherWork,
      );
      await _replaceTheEdition(after);

      expect(await _found(after, await _searchForRoma(before, editionLabel: '1')), isNull);
    });

    test('goes by the number alone after a renumbering without any title', () async {
      final before = await _bookOf(const [
        _Division('POEM', editionLabel: '1', ownWords: ['Roma']),
      ]);
      final after = await _bookOf(const [
        _Division('POEM', editionLabel: '1', ownWords: ['levis', 'Roma']),
        _Division('POEM', editionLabel: '2', ownWords: ['Roma']),
      ]);

      expect(await _found(after, await _searchForRoma(before, editionLabel: '1')), [1]);
    });

    test('waits for another pick when an earlier version of the app saved it', () async {
      final db = await _bookOf(const [_poem10, _poem10a]);
      final search =
          jsonDecode(await _searchForRoma(db, editionLabel: '10')) as Map<String, Object?>;
      final searchWithTokenNumbers = {
        ...search,
        'part': {'work': work, 'from': 0, 'to': 5, 'label': 'Poem 10'},
      };

      expect(await _found(db, jsonEncode(searchWithTokenNumbers)), isNull);
    });
  });
}
