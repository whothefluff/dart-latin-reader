import 'dart:convert';

import '../../external/database.dart';
import '../../external/db_oracle.dart';
import '../../external/populated_works.dart';
import '../../external/population_operation.dart';

// Type not important
// ignore: specify_nonobvious_property_types
final operations = [..._sharedAnalysisOperations, ...workOperations, ..._sharedSpellingOperations];

// Type not important
// ignore: specify_nonobvious_property_types
final _sharedAnalysisOperations = [
  (
    id: 'ConcordanceDetails',
    delete: (AppDb db) async {
      await db.delete(db.concordanceDetails).go();
    },
    insert: (AppDb db, List<String> workIds) async {
      await db.customStatement(
        '''
        INSERT INTO ConcordanceDetails( form, item, dictionaryRef, sublemma )
            SELECT DISTINCT Details.form,
                            Details.item,
                            Details.dictionaryRef,
                            Details.sublemma
                FROM CountableWordCandidateAnalyses AS Candidate
                INNER JOIN MorphologicalDetails AS Details
                    ON Details.form = Candidate.form
                       AND Details.item = Candidate.item
                WHERE Candidate.workId IN ( $populatedWorkIds )
            ON CONFLICT DO NOTHING -- of a word that other works have too
      ''',
        [jsonEncode(workIds)],
      );
    },
  ),
  (
    id: 'ConcordanceDetailInflections',
    delete: (AppDb db) async {
      await db.delete(db.concordanceDetailInflections).go();
    },
    insert: (AppDb db, List<String> _) async {
      await db.customStatement('''
        INSERT INTO ConcordanceDetailInflections( form, item, cnt, partOfSpeech, gramCase, number, gender, declension, person, verbForm, tense, voice )
            SELECT Infl.form,
                   Infl.item,
                   Infl.cnt,
                   Infl.partOfSpeech,
                   Infl.gramCase,
                   Infl.number,
                   Infl.gender,
                   Infl.declension,
                   Infl.person,
                   Infl.verbForm,
                   Infl.tense,
                   Infl.voice
                FROM ConcordanceDetails AS Details
                INNER JOIN MorphologicalDetailInflections AS Infl
                    ON Infl.form = Details.form
                       AND Infl.item = Details.item
                WHERE NOT EXISTS ( SELECT 1 -- of a word that other works have too
                                       FROM ConcordanceDetailInflections AS Present
                                       WHERE Present.form = Details.form
                                             AND Present.item = Details.item )
      ''');
    },
  ),
  (
    id: 'ConcordanceResolvedLnsRefs',
    delete: (AppDb db) async {
      await db.delete(db.concordanceResolvedLnsRefs).go();
    },
    insert: (AppDb db, List<String> _) async {
      await db.customStatement('''
        INSERT INTO ConcordanceResolvedLnsRefs( dictionaryRef, lnsEntryKey, partOfSpeech, inflection )
            SELECT dictionaryRef,
                   key,
                   partOfSpeech,
                   inflection
                FROM "dictionary.ResolvedLnsRefs"
                WHERE dictionaryRef IN ( SELECT dictionaryRef FROM ConcordanceDetails )
            ON CONFLICT DO NOTHING -- of a word that other works have too
      ''');
    },
  ),
];

// Type not important
// ignore: specify_nonobvious_property_types
final workOperations = [
  (
    id: 'ConcordanceWorkContents',
    delete: (AppDb db) async {
      await db.delete(db.concordanceWorkContents).go();
    },
    insert: (AppDb db, List<String> workIds) async {
      await db.customStatement(
        '''
        INSERT INTO ConcordanceWorkContents( workId, idx, word, sourceReference, sentenceIdx, wordIdx, enclitic, isPrintedShort, macronizedWord, isTitle, encliticHostForm, macronEncliticHostForm, lookupForm, macronLookupForm )
            SELECT workId,
                   idx,
                   word,
                   sourceReference,
                   sentenceIdx,
                   wordIdx,
                   enclitic,
                   tokenType = 1 AND expansion IS NOT NULL,
                   macronizedWord,
                   isTitle,
                   CASE WHEN enclitic IS NOT NULL
                        THEN baseNormForm
                   END,
                   CASE WHEN enclitic IS NOT NULL
                        THEN macronBaseNormForm
                   END,
                   lookupForm,
                   macronLookupForm
                FROM WorkContents
                WHERE workId IN ( $populatedWorkIds )
      ''',
        [jsonEncode(workIds)],
      );
    },
  ),
  (
    id: 'ConcordanceCountableWordCandidateAnalyses',
    delete: (AppDb db) async {
      await db.delete(db.concordanceCountableWordCandidateAnalyses).go();
    },
    insert: (AppDb db, List<String> workIds) async {
      await db.customStatement(
        '''
        INSERT INTO ConcordanceCountableWordCandidateAnalyses( workId, idx, componentOrdinal, form, item )
            SELECT workId,
                   idx,
                   componentOrdinal,
                   form,
                   item
                FROM CountableWordCandidateAnalyses
                WHERE workId IN ( $populatedWorkIds )
      ''',
        [jsonEncode(workIds)],
      );
    },
  ),
];

// Type not important
// ignore: specify_nonobvious_property_types
final _sharedSpellingOperations = [
  (
    id: 'ConcordanceSpellingsWithSemivowels',
    delete: (AppDb db) async {
      await db.delete(db.concordanceSpellingsWithSemivowels).go();
    },
    insert: (AppDb db, List<String> workIds) async {
      await db.customStatement(
        '''
        INSERT INTO ConcordanceSpellingsWithSemivowels( spellingInVowelLetters, spelling )
            WITH Spellings AS ( SELECT lookupForm AS spelling
                                    FROM ConcordanceWorkContents
                                    WHERE workId IN ( $populatedWorkIds )
                                          AND lookupForm IS NOT NULL
                                UNION
                                SELECT macronLookupForm
                                    FROM ConcordanceWorkContents
                                    WHERE workId IN ( $populatedWorkIds )
                                          AND macronLookupForm IS NOT NULL
                                UNION
                                SELECT enclitic
                                    FROM ConcordanceWorkContents
                                    WHERE workId IN ( $populatedWorkIds )
                                          AND enclitic IS NOT NULL
                                UNION
                                SELECT encliticHostForm
                                    FROM ConcordanceWorkContents
                                    WHERE workId IN ( $populatedWorkIds )
                                          AND encliticHostForm IS NOT NULL
                                UNION
                                SELECT macronEncliticHostForm
                                    FROM ConcordanceWorkContents
                                    WHERE workId IN ( $populatedWorkIds )
                                          AND macronEncliticHostForm IS NOT NULL )
            SELECT "REPLACE"( "REPLACE"( "REPLACE"( "REPLACE"( spelling, 'j', 'i' ), 'J', 'I' ), 'v', 'u' ), 'V', 'U' ),
                   spelling
                FROM Spellings
                WHERE spelling GLOB '*[jvJV]*'
            ON CONFLICT DO NOTHING -- of a word that other works have too
      ''',
        [jsonEncode(workIds)],
      );
    },
  ),
];

/// Deletes the analyses, entries and spellings of words outside every work.
Future<void> deleteRowsOfAbsentWords(AppDb db, {required List<String> installedWorkIds}) async {
  await db.customStatement('''
    DELETE FROM ConcordanceDetails
        WHERE NOT EXISTS ( SELECT 1
                               FROM ConcordanceCountableWordCandidateAnalyses AS Candidate
                               WHERE Candidate.form = ConcordanceDetails.form
                                     AND Candidate.item = ConcordanceDetails.item )
  ''');
  await db.customStatement('''
    DELETE FROM ConcordanceDetailInflections
        WHERE NOT EXISTS ( SELECT 1
                               FROM ConcordanceDetails AS Details
                               WHERE Details.form = ConcordanceDetailInflections.form
                                     AND Details.item = ConcordanceDetailInflections.item )
  ''');
  await db.customStatement('''
    DELETE FROM ConcordanceResolvedLnsRefs
        WHERE dictionaryRef NOT IN ( SELECT dictionaryRef FROM ConcordanceDetails )
  ''');
  // No index leads from a macronized spelling to its tokens, so these are filled again whole
  await refill(db, _sharedSpellingOperations, installedWorkIds);
}

/// Fills the tables that the works share again, whole.
Future<void> refillSharedTables(AppDb db, {required List<String> installedWorkIds}) =>
    refill(db, [..._sharedAnalysisOperations, ..._sharedSpellingOperations], installedWorkIds);

const List<DbOracle> oracles = [];
