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

class _EmptyDb extends AppDb {
  _EmptyDb({
    super.csvSource,
  }) : super(executor: NativeDatabase.memory(setup: util.setupRegExp));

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
