// Exception for APIs
// ignore_for_file: one_member_abstracts

import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../core/search_term.dart';
import '../../core/semivowel_search.dart';
import '../../external/database.dart';
import '../../external/provider_ext.dart';
import '../settings/general_settings_api.dart';

part 'dictionary_entries_api.g.dart';

//infrastructure

@riverpod
Future<DictionaryEntries> dictionaryEntries(Ref ref, String dictionary) async {
  log.info(() => '@riverpod - using $dictionary');
  ref.cacheFor(const Duration(minutes: 2));
  final db = await ref.watch(dbProvider.future);
  final repo = DictionaryRepository(db);
  return GetEntriesUseCase(repo, dictionary).invoke();
}

@riverpod
Future<DictionaryEntries> dictionaryEntriesSearch(
  Ref ref,
  String dictionary,
  String headword,
) async {
  log.info(() => '@riverpod - using $headword in $dictionary');
  ref.cacheFor(const Duration(minutes: 2));
  final settings = await ref.watch(generalSettingsNotifierProvider.future);
  final db = await ref.watch(dbProvider.future);
  final repo = DictionaryRepository(db);
  return SearchEntriesUseCase(repo, dictionary, headword, settings.semivowelSearchRules).invoke();
}

class DictionaryRepository implements IDictionaryRepository {
  DictionaryRepository(
    this._db,
  );

  final AppDb _db;

  @override
  Future<DictionaryEntries> getEntriesOf(String dictionary) async {
    log.fine('reading all entries of dictionary "$dictionary" from db');
    final dbData = await _db.dictionaryDrift.getDictionaryEntries(dictionary).get();
    return DictionaryEntries(
      dbData
          .map(
            (row) => Entry(
              dictionary: dictionary, //saves decoding a UUID for each row
              key: row.key,
              inflection: row.inflection,
              partOfSpeech: row.partOfSpeech,
              numberOfSenses: row.numberOfSenses,
            ),
          )
          .toList(),
    );
  }

  @override
  Future<DictionaryEntries> getEntriesMatching(String dictionary, SearchTerm term) async {
    log.fine(() => 'reading entries of "$dictionary" whose headword matches ${term.query} from db');
    final drift = _db.dictionaryDrift;
    final query = term.useLike
        ? drift.searchDictionaryEntriesWithLike(term: term.query, dictionary: dictionary)
        : drift.searchDictionaryEntriesWithFts(term: term.query, dictionary: dictionary);
    return DictionaryEntries(await query.get());
  }

  @override
  Future<DictionaryEntries> getEntriesMatchingInVowelLetters(
    String dictionary,
    SearchTerm term,
  ) async {
    log.fine(() => 'reading entries of "$dictionary" matching ${term.query} in vowel letters');
    final drift = _db.dictionaryDrift;
    final query = term.useLike
        ? drift.searchDictionaryEntriesInVowelLettersWithLike(
            term: term.query,
            dictionary: dictionary,
          )
        : drift.searchDictionaryEntriesInVowelLettersWithFts(
            term: term.query,
            dictionary: dictionary,
          );
    return DictionaryEntries(await query.get());
  }

  //
}

//interactors

abstract interface class IDictionaryRepository {
  //
  Future<DictionaryEntries> getEntriesOf(String dictionary);

  Future<DictionaryEntries> getEntriesMatching(String dictionary, SearchTerm term);

  Future<DictionaryEntries> getEntriesMatchingInVowelLetters(String dictionary, SearchTerm term);
  //
}

class GetEntriesUseCase implements IGetEntriesUseCase {
  GetEntriesUseCase(
    this._repository,
    this._dictionary,
  );

  final IDictionaryRepository _repository;
  final String _dictionary;

  @override
  Future<DictionaryEntries> invoke() async => _repository.getEntriesOf(_dictionary);
  //
}

class SearchEntriesUseCase implements ISearchEntriesUseCase {
  SearchEntriesUseCase(
    this._repository,
    this._dictionary,
    this._headword,
    this._semivowelSearchRules,
  );

  final IDictionaryRepository _repository;
  final String _dictionary;
  final String _headword;
  final SemivowelSearchRules _semivowelSearchRules;
  static final RegExp _homographNumber = RegExp(r'\d+$');

  @override
  Future<DictionaryEntries> invoke() async {
    // headwords are written without macrons
    final term = SearchTerm(_headword).withoutMacrons;
    return term.isEmpty ? DictionaryEntries(const []) : await _entriesMatching(term);
  }

  Future<DictionaryEntries> _entriesMatching(SearchTerm term) async {
    final found = await _repository.getEntriesMatching(_dictionary, term);
    final foundInVowelLetters = await _repository.getEntriesMatchingInVowelLetters(
      _dictionary,
      term.inVowelLetters,
    );
    final semivowelPattern = term.semivowelPatternWith(_semivowelSearchRules);
    return DictionaryEntries({
      ...found,
      ...foundInVowelLetters.where((entry) => semivowelPattern.hasMatch(_headwordOf(entry))),
    });
  }

  /// Returns the entry key of [entry] without its homograph number.
  static String _headwordOf(Entry entry) => entry.key.replaceFirst(_homographNumber, '');
  //
}

//domain

abstract interface class IGetEntriesUseCase {
  //
  Future<DictionaryEntries> invoke();
  //
}

abstract interface class ISearchEntriesUseCase {
  //
  Future<DictionaryEntries> invoke();
  //
}

@immutable
extension type const DictionaryEntries._(UnmodifiableListView<Entry> unm)
    implements UnmodifiableListView<Entry> {
  DictionaryEntries(
    Iterable<Entry> iter,
  ) : this._(UnmodifiableListView(iter));
}

@immutable
class Entry {
  const Entry({
    required this.dictionary,
    required this.key,
    required this.inflection,
    required this.partOfSpeech,
    required this.numberOfSenses,
  });

  /// The entry's key, unique within [dictionary]
  final String key;
  final String dictionary;
  final String? inflection;
  final String? partOfSpeech;
  final int numberOfSenses;

  @override
  String toString() => 'Entry{key: $key}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Entry && other.dictionary == dictionary && other.key == key);

  @override
  int get hashCode => Object.hash(dictionary, key);
  //
}
