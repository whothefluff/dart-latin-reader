import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/db_util.dart' as util;

const phaedrus = '00000000-0000-0000-0000-0000000000a1';
const cicero = '00000000-0000-0000-0000-0000000000a2';
const fables = '00000000-0000-0000-0000-0000000000b1';
const duties = '00000000-0000-0000-0000-0000000000b2';
const anonymous = '00000000-0000-0000-0000-0000000000b3';

/// The id of an edition of [fables] that is no longer in the library.
const earlierFables = '00000000-0000-0000-0000-0000000000b4';

class _EmptyDb({
  super.csvSource,
}) extends AppDb {
  this : super(executor: NativeDatabase.memory(setup: util.setupRegExp));

  @override
  MigrationStrategy get migration => MigrationStrategy(onCreate: (m) => m.createAll());
  //
}

/// Two authors with abbreviations, a work by one, a work by both with an abbreviation, and an
/// anonymous work
Future<AppDb> smallLibrary({util.CsvSource? csvSource}) async {
  final db = _EmptyDb(csvSource: csvSource);
  addTearDown(db.close);
  await db.customStatement(
    '''
    INSERT INTO Authors( id, name, about, image ) VALUES ( unhex( ?, '-' ), 'Phaedrus', '', x'00' ),
                                                         ( unhex( ?, '-' ), 'Cicero', '', x'00' )
    ''',
    [phaedrus, cicero],
  );
  await db.customStatement(
    '''
    INSERT INTO AuthorAbbreviations( authorId, id, val ) VALUES ( unhex( ?, '-' ), 0, 'Phaedr.' ),
                                                                ( unhex( ?, '-' ), 1, 'Phaed.' ),
                                                                ( unhex( ?, '-' ), 0, 'Cic.' )
    ''',
    [phaedrus, phaedrus, cicero],
  );
  await db.customStatement(
    '''
    INSERT INTO Works( id, name, about, uvLowercase, uvCapitals, ijLowercase, ijCapitals )
        VALUES ( unhex( ?, '-' ), 'Fabulae Aesopiae', '', 'u', 'V', 'ij', 'J' ),
               ( unhex( ?, '-' ), 'De officiis', '', 'uv', 'UV', 'i', 'I' ),
               ( unhex( ?, '-' ), 'Carmina', '', 'uv', 'UV', 'ij', 'IJ' )
    ''',
    [fables, duties, anonymous],
  );
  await db.customStatement(
    "INSERT INTO WorkAbbreviations( workId, id, val ) VALUES ( unhex( ?, '-' ), 0, 'Off.' )",
    [duties],
  );
  await db.customStatement(
    '''
    INSERT INTO AuthorsAndWorks( authorId, workId ) VALUES ( unhex( ?, '-' ), unhex( ?, '-' ) ),
                                                           ( unhex( ?, '-' ), unhex( ?, '-' ) ),
                                                           ( unhex( ?, '-' ), unhex( ?, '-' ) )
    ''',
    [phaedrus, fables, cicero, duties, phaedrus, duties],
  );
  return db;
}

/// Records [fables] as the edition after [earlierFables].
Future<void> recordTheEditionsOfFables(AppDb db) async {
  await db.customStatement(
    '''
    INSERT INTO InstalledEditions( workId, workUrn, editionUrn, revision )
        VALUES ( unhex( ?, '-' ), 'urn:cts:latinLit:phi0975.phi001', 'urn:cts:latinLit:phi0975.phi001.perseus-lat2', 2 )
    ''',
    [fables],
  );
  await db.customStatement(
    '''
    INSERT INTO EditionIds( id, workUrn )
        VALUES ( unhex( ?, '-' ), 'urn:cts:latinLit:phi0975.phi001' ),
               ( unhex( ?, '-' ), 'urn:cts:latinLit:phi0975.phi001' )
    ''',
    [earlierFables, fables],
  );
}

/// The verses of Catullus's poems 84 to 88, by their references.
final List<String> _poems84To88 = const {
  84: 12,
  85: 2,
  86: 6,
  87: 4,
  88: 8,
}.entries.expand((poem) => List.generate(poem.value, (i) => '${poem.key}.${i + 1}')).toList();

/// [fables] as Catullus's poems 84 to 88, with two words for each verse and a period at the end.
Future<AppDb> poems84To88() async {
  final db = await smallLibrary();
  await db.customStatement(
    '''
    WITH Verses( verse, reference ) AS ( SELECT "key", value FROM json_each( ? ) ),
         Words( wordIdx ) AS ( VALUES ( 0 ), ( 1 ) )
    INSERT INTO WorkContents( workId, idx, word, sourceReference, tokenType, sentenceIdx, wordIdx,
                              macronizedWord, uncertaintyBitMask, isTitle )
        SELECT unhex( ?, '-' ), 2 * verse + wordIdx, 'verbum', reference, 1, 0, 2 * verse + wordIdx, 'verbum', 0, FALSE
            FROM Verses, Words
        UNION ALL
        SELECT unhex( ?, '-' ), 2 * MAX( verse ) + 2, '.', reference, 4, 0, NULL, '.', 0, FALSE
            FROM Verses
    ''',
    [jsonEncode(_poems84To88), fables, fables],
  );
  await db.customStatement(
    '''
    INSERT INTO WorkContentSubdivisions( workId, node, typ, cnt, name, parent, fromIndex, toIndex,
                                         editionLabel )
        SELECT workId, unhex( printf( '%032x', MIN( idx ) ) ), 'VERS', MIN( idx ) / 2, '', NULL, MIN( idx ), MAX( idx ),
               sourceReference
            FROM WorkContents
            GROUP BY workId, sourceReference
    ''',
  );
  return db;
}

/// The first word of [verse] in [poems84To88].
int firstTokenOf(String verse) => 2 * _poems84To88.indexOf(verse);

/// The last word of [verse] in [poems84To88].
int lastTokenOf(String verse) => firstTokenOf(verse) + 1;
