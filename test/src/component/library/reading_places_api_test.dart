import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/reading_places_api.dart';
import 'package:latin_reader/src/external/settings.dart';

import 'library_fixture.dart';

/// Verses of Catullus's Carmina, with their tokens in the bundled work.
const _verses = <String, TokenRange>{
  '83.6': (first: 13869, last: 13878),
  '84.1': (first: 13879, last: 13885),
  '84.5': (first: 13906, last: 13915),
  '84.6': (first: 13916, last: 13922),
  '84.7': (first: 13923, last: 13930),
  '84.8': (first: 13931, last: 13937),
  '84.10': (first: 13945, last: 13949),
  '84.12': (first: 13958, last: 13965),
  '85.1': (first: 13966, last: 13975),
  '86.1': (first: 13984, last: 13993),
  '86.2': (first: 13994, last: 14002),
  '86.6': (first: 14033, last: 14039),
  '115.1': (first: 15337, last: 15343),
  '115.8': (first: 15393, last: 15401),
  '116.1': (first: 15402, last: 15407),
  '116.4': (first: 15420, last: 15427),
  '116.6': (first: 15437, last: 15444),
  '116.8': (first: 15453, last: 15459),
};

const _lastIndex = 15459;

TokenRange _page(String firstVerse, String lastVerse) =>
    (first: _verses[firstVerse]!.first, last: _verses[lastVerse]!.last);

ReadingPlaces _readUpTo(TokenRange page) =>
    ReadingPlaces(lastVisitedPageStart: page.first, progress: page);

/// The steps of a reader through the Carmina.
extension on ReadingPlaces {
  //
  ReadingPlaces opening(TokenRange page) =>
      withPageOnScreen(page, cameByTurnForwardOrJump: false, lastIndex: _lastIndex);

  ReadingPlaces jumpingTo(TokenRange page) =>
      withPageOnScreen(page, cameByTurnForwardOrJump: true, lastIndex: _lastIndex);

  ReadingPlaces turningBackTo(TokenRange page) =>
      withPageOnScreen(page, cameByTurnForwardOrJump: false, lastIndex: _lastIndex);

  ReadingPlaces turningForward(TokenRange page, {required TokenRange to}) => withTurnForwardFrom(
    page,
    lastIndex: _lastIndex,
  ).withPageOnScreen(to, cameByTurnForwardOrJump: true, lastIndex: _lastIndex);
  //
}

class _InMemorySettings(
  final Map<String, Pref> _values,
) implements SettingsRepository {
  //
  @override
  Future<T?> get<T extends Pref>(String key, T typeHint) async => _values[key] as T?;

  @override
  Future<void> set(String key, Pref? value) async {
    if (value == null) {
      _values.remove(key);
    } else {
      _values[key] = value;
    }
  }

  @override
  Future<void> clearAll() async => _values.clear();

  //
}

class _FullStorage() extends _InMemorySettings {
  this : super({});

  @override
  Future<void> set(String key, Pref? value) async => throw Exception('no space left');
  //
}

/// Storage with each write on hold until its completer's end, a failure or not.
class _HeldStorage(
  super._values,
) extends _InMemorySettings {
  //
  final writes = <Completer<void>>[];

  @override
  Future<void> set(String key, Pref? value) async {
    final write = Completer<void>();
    writes.add(write);
    await write.future;
    await super.set(key, value);
  }

  //
}

ProviderContainer _containerFor(SettingsRepository repository) => ProviderContainer.test(
  overrides: [settingsRepositoryProvider.overrideWithValue(repository)],
);

Future<ReadingPlaces?> _loadAfterRestart(SettingsRepository repository, String work) =>
    _containerFor(repository).read(readingPlacesProvider(work).future);

Future<void> _save(SettingsRepository repository, String work, ReadingPlaces? places) async {
  final container = _containerFor(repository);
  await container.read(readingPlacesProvider(work).future);
  await container.read(readingPlacesProvider(work).notifier).updatePlaces(places);
}

void main() {
  group('the reading progress', () {
    final from84v1 = _page('84.1', '84.7');
    final from84v6 = _page('84.6', '84.12');
    final from84v8 = _page('84.8', '84.12');
    final from85v1 = _page('85.1', '86.1');
    final lastPoem = _page('116.1', '116.8');

    test('starts at the first page turn, and moves with the pages after it', () {
      final opened = ReadingPlaces.firstVisit(from84v1.first).opening(from84v1);
      expect(opened.progress, isNull);

      final atTheTurn = opened.withTurnForwardFrom(from84v1, lastIndex: _lastIndex);
      expect(atTheTurn, _readUpTo(from84v1));

      final onTheNextPage = opened.turningForward(from84v1, to: from84v8);
      expect(onTheNextPage, _readUpTo(from84v8));
      expect(onTheNextPage.turningForward(from84v8, to: from85v1), _readUpTo(from85v1));
    });

    test('stays at a jump past it or behind it, and at the page turns from there', () {
      final past = _readUpTo(from84v1).jumpingTo(from85v1);
      expect(past.progress, from84v1);
      expect(past.turningForward(from85v1, to: _page('86.2', '86.6')).progress, from84v1);

      final from83v6 = _page('83.6', '83.6');
      final behind = _readUpTo(from85v1).jumpingTo(from83v6);
      expect(behind.progress, from85v1);
      expect(behind.turningForward(from83v6, to: from84v1).progress, from85v1);
    });

    test('takes a jump to a page with all of it and more', () {
      final aroundIt = _page('83.6', '84.8');

      expect(_readUpTo(from84v1).jumpingTo(aroundIt), _readUpTo(aroundIt));
    });

    test('takes a jump to the token right behind it, and not one over an unread token', () {
      expect(_readUpTo(from84v1).jumpingTo(from84v8), _readUpTo(from84v8));

      final afterAnUnreadToken = (first: from84v8.first + 1, last: from84v8.last);
      expect(_readUpTo(from84v1).jumpingTo(afterAnUnreadToken).progress, from84v1);
    });

    test('stays at a page back, also at one with its last tokens and the ones after them', () {
      final onePageBack = _readUpTo(from84v1).turningBackTo(_page('83.6', '83.6'));
      expect(onePageBack.progress, from84v1);

      final backFromAJump = _readUpTo(from84v1).jumpingTo(from85v1).turningBackTo(from84v6);
      expect(backFromAJump.progress, from84v1);
    });

    test('moves at the page turn forward after such a page back', () {
      final backFromAJump = _readUpTo(from84v1).jumpingTo(from85v1).turningBackTo(from84v6);

      expect(backFromAJump.turningForward(from84v6, to: from85v1), _readUpTo(from85v1));
    });

    test('stays at an opening of such a page back, in a larger window too, until a page turn', () {
      final from84v6InALargerWindow = _page('84.6', '86.1');
      final lastVisitAt84v6 = _readUpTo(from84v1).jumpingTo(from85v1).turningBackTo(from84v6);

      final reopened = lastVisitAt84v6.opening(from84v6);
      expect(reopened.progress, from84v1);
      final resized = reopened.opening(from84v6InALargerWindow);
      expect(resized.progress, from84v1);

      final from86v2 = _page('86.2', '86.6');
      expect(
        resized.turningForward(from84v6InALargerWindow, to: from86v2),
        _readUpTo(from86v2),
      );
    });

    test('has another end after its own opening, and none with the last token on screen', () {
      final jumpedAway = _readUpTo(_page('116.1', '116.4')).jumpingTo(from84v1);
      final inALargerWindow = _page('116.1', '116.6');

      expect(jumpedAway.opening(inALargerWindow), _readUpTo(inALargerWindow));
      expect(jumpedAway.opening(lastPoem), ReadingPlaces.firstVisit(lastPoem.first));
    });

    test('starts at the last visit in a read on from it in a smaller window', () {
      final wholePoem = _page('84.1', '84.12');
      final firstVerses = _page('84.1', '84.5');
      final nextVerses = _page('84.6', '84.10');

      final reopened = _readUpTo(wholePoem).jumpingTo(lastPoem).opening(firstVerses);
      expect(reopened, _readUpTo(wholePoem));

      final afterATurn = reopened.turningForward(firstVerses, to: nextVerses);
      expect(afterATurn.lastVisitedPageStart, nextVerses.first);
      expect(afterATurn.progress, _page('84.6', '84.12'));
    });

    test('ends with the page of the last token after a read, and not after a jump over a gap', () {
      final from115v1 = _page('115.1', '115.8');

      final read = _readUpTo(from115v1).turningForward(from115v1, to: lastPoem);
      expect(read, ReadingPlaces.firstVisit(lastPoem.first));

      final jumped = _readUpTo(from84v1).jumpingTo(lastPoem);
      expect(jumped.progress, from84v1);
    });

    test('ends with a jump from 115.8 to 116.1, with the last verse on the same page', () {
      final to115v8 = _readUpTo(_page('115.1', '115.8'));

      expect(to115v8.jumpingTo(lastPoem), ReadingPlaces.firstVisit(lastPoem.first));
    });

    test("is none with an end at the work's last token, or past it", () {
      const onlyALastVisit = ReadingPlaces.firstVisit(0);
      const endAtTheLastToken = ReadingPlaces(
        lastVisitedPageStart: 0,
        progress: (first: 15402, last: _lastIndex),
      );
      const endPastTheLastToken = ReadingPlaces(
        lastVisitedPageStart: 0,
        progress: (first: 15402, last: _lastIndex + 1),
      );

      expect(endAtTheLastToken.withoutFinishedProgress(_lastIndex), onlyALastVisit);
      expect(endPastTheLastToken.withoutFinishedProgress(_lastIndex), onlyALastVisit);
      expect(
        endPastTheLastToken.withTurnForwardFrom(from84v1, lastIndex: _lastIndex),
        onlyALastVisit,
      );
    });

    test('is none after its ✕, until the next page turn', () {
      final forgotten = _readUpTo(from84v1).jumpingTo(from85v1).withoutProgress();
      expect(forgotten, ReadingPlaces.firstVisit(from85v1.first));

      final atTheTurn = forgotten.withTurnForwardFrom(from85v1, lastIndex: _lastIndex);
      expect(atTheTurn, _readUpTo(from85v1));
    });

    test("is the only place after the last visit's ✕", () {
      final jumpedAway = _readUpTo(from84v1).jumpingTo(from85v1);

      expect(jumpedAway.withoutLastVisit(), _readUpTo(from84v1));
    });
  });

  group('ReadingPlacesNotifier', () {
    const withProgress = ReadingPlaces(
      lastVisitedPageStart: 13966,
      progress: (first: 13879, last: 13930),
    );

    test('the first save of a work, at its first token, is there after a restart', () async {
      final repository = _InMemorySettings({});
      const atTheStart = ReadingPlaces.firstVisit(0);

      await _save(repository, fables, atTheStart);

      expect(await _loadAfterRestart(repository, fables), atTheStart);
    });

    test('each work keeps its own places after a restart', () async {
      final repository = _InMemorySettings({});
      const inAnotherWork = ReadingPlaces(
        lastVisitedPageStart: 7,
        progress: (first: 7, last: 20),
      );

      await _save(repository, fables, withProgress);
      await _save(repository, duties, inAnotherWork);

      expect(await _loadAfterRestart(repository, fables), withProgress);
      expect(await _loadAfterRestart(repository, duties), inAnotherWork);
    });

    test('a forgotten progress is gone after a restart', () async {
      final repository = _InMemorySettings({});
      await _save(repository, fables, withProgress);

      await _save(repository, fables, withProgress.withoutProgress());

      expect(await _loadAfterRestart(repository, fables), withProgress.withoutProgress());
    });

    test('a forgotten work leaves nothing in the storage', () async {
      final storedValues = <String, Pref>{};
      final repository = _InMemorySettings(storedValues);
      await _save(repository, fables, withProgress);
      expect(storedValues, hasLength(1));

      await _save(repository, fables, null);

      expect(storedValues, isEmpty);
      expect(await _loadAfterRestart(repository, fables), isNull);
    });

    test('new places are there ahead of their save, and gone after a failed one', () async {
      final container = _containerFor(_FullStorage());
      final provider = readingPlacesProvider(fables);
      await container.read(provider.future);

      final save = container.read(provider.notifier).updatePlaces(withProgress);
      expect(container.read(provider).requireValue, withProgress);

      await save;
      expect(container.read(provider).requireValue, isNull);
    });

    group('with overlapping saves', () {
      const older = ReadingPlaces.firstVisit(13879);
      const newer = ReadingPlaces.firstVisit(13931);
      final provider = readingPlacesProvider(fables);
      final noSpaceLeft = Exception('no space left');
      late _HeldStorage storage;
      late ProviderContainer container;

      Future<void> openWorkWith(ReadingPlaces? savedPlaces) async {
        final storedValues = <String, Pref>{};
        await _save(_InMemorySettings(storedValues), fables, savedPlaces);
        storage = _HeldStorage(storedValues);
        container = _containerFor(storage);
        await container.read(provider.future);
      }

      Future<void> startSaves(List<ReadingPlaces?> places) async {
        places.map(container.read(provider.notifier).updatePlaces).forEach(unawaited);
        await pumpEventQueue();
      }

      Future<void> endWrite(int index, {bool fails = false}) async {
        final write = storage.writes[index];
        fails ? write.completeError(noSpaceLeft) : write.complete();
        await pumpEventQueue();
      }

      Future<void> expectPlaces(ReadingPlaces? places) async {
        expect(container.read(provider).requireValue, places);
        expect(await _loadAfterRestart(storage, fables), places);
      }

      test('writes one at a time, and shows the newest places at once', () async {
        await openWorkWith(withProgress);
        await startSaves([older, newer]);
        expect(storage.writes, hasLength(1));
        expect(container.read(provider).requireValue, newer);

        await endWrite(0);
        expect(storage.writes, hasLength(2));
        expect(container.read(provider).requireValue, newer);
        expect(await _loadAfterRestart(storage, fables), older);

        await endWrite(1);
        await expectPlaces(newer);
      });

      test('keeps the newest places after the failure of an older save', () async {
        await openWorkWith(withProgress);
        // The same places twice, so the failed save has the value of the newest one
        await startSaves([newer, older, newer]);

        await endWrite(0, fails: true);
        expect(container.read(provider).requireValue, newer);

        await endWrite(1);
        await endWrite(2);
        await expectPlaces(newer);
      });

      test('goes back to the older places after the failure of the newest save', () async {
        await openWorkWith(withProgress);
        await startSaves([older, newer]);

        await endWrite(0);
        await endWrite(1, fails: true);

        await expectPlaces(older);
      });

      test('goes back to the places in the storage after two failures in a row', () async {
        await openWorkWith(withProgress);
        await startSaves([older, newer]);

        await endWrite(0, fails: true);
        expect(container.read(provider).requireValue, newer);
        await endWrite(1, fails: true);

        await expectPlaces(withProgress);
      });

      test('goes back to no places after two failures in a row for a work never saved', () async {
        await openWorkWith(null);
        await startSaves([older, newer]);

        await endWrite(0, fails: true);
        await endWrite(1, fails: true);

        await expectPlaces(null);
      });

      test('saves again after a failure', () async {
        await openWorkWith(withProgress);
        await startSaves([older]);
        await endWrite(0, fails: true);

        await startSaves([newer]);
        await endWrite(1);

        await expectPlaces(newer);
      });
    });
  });
}
