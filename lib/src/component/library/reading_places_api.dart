import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart' show immutable;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../external/settings.dart';

part 'reading_places_api.g.dart';

//infrastructure

@Riverpod(keepAlive: true)
class ReadingPlacesNotifier() extends _$ReadingPlacesNotifier {
  //

  // Its value holds bare indices of tokens, which an update of the edition can displace for good
  String get _key => 'library.readingPlaces.$workId';

  ReadingPlaces? _placesInStorage;

  Future<void> _newestSave = Future.value();

  /// Returns the saved places, or `null` for a work without a visit.
  @override
  Future<ReadingPlaces?> build(String workId) async {
    final saved = await ref.watch(settingsRepositoryProvider).get(_key, PrefString.hint);
    return _placesInStorage = saved == null ? null : ReadingPlaces.fromJson(saved.value);
  }

  /// Saves [newPlaces] after the saves before it, where `null` forgets the work.
  Future<void> updatePlaces(ReadingPlaces? newPlaces) async {
    log.entry(args: [newPlaces]);
    // No guard against a null, because it's the state before the first save
    if (state.value != newPlaces) {
      // Ahead of the write, because the next page turn starts from this state
      state = AsyncData(newPlaces);
      final save = _newestSave.then((_) => _write(newPlaces));
      _newestSave = save;
      await save;
      // The state of a newer save stays, whatever the end of this one
      if (identical(save, _newestSave)) {
        state = AsyncData(_placesInStorage);
      }
    } else {
      log.fine('no-op: reading places unchanged');
    }
    log.exit<void>();
  }

  Future<void> _write(ReadingPlaces? places) async {
    try {
      await ref
          .read(settingsRepositoryProvider)
          .set(_key, places == null ? null : PrefString(places.toJson()));
      _placesInStorage = places;
    } on Exception catch (e, st) {
      log
        ..catching(e, stackTrace: st)
        ..warning(() => 'Reading places still at $_placesInStorage in the storage');
    }
  }

  //
}

//domain

typedef TokenRange = ({int first, int last});

/// Either of the two places in [ReadingPlaces].
enum ReadingPlace() {
  lastVisit,
  progress,
}

/// The places where a reader can go on with a work.
@immutable
class const ReadingPlaces({
  required final int lastVisitedPageStart,

  /// The page up to which the work has been read with no jump.
  ///
  /// `null` before the first page turn forward, and after the end of the work.
  required final TokenRange? progress,
}) {
  const new firstVisit(
    int pageStart,
  ) : this(lastVisitedPageStart: pageStart, progress: null);

  /// Reads the places written by [toJson].
  factory fromJson(String source) {
    final map = jsonDecode(source) as Map<String, Object?>;
    final progress = map['progress'] as Map<String, Object?>?;
    return ReadingPlaces(
      lastVisitedPageStart: map['lastVisitedPageStart']! as int,
      progress: progress == null
          ? null
          : (first: progress['first']! as int, last: progress['last']! as int),
    );
  }

  String toJson() => jsonEncode({
    'lastVisitedPageStart': lastVisitedPageStart,
    'progress': switch (progress) {
      final progress? => {'first': progress.first, 'last': progress.last},
      null => null,
    },
  });

  /// Returns the places with [page] on screen.
  ///
  /// After a page back or an opening, the progress can only take a page with its own first token.
  ReadingPlaces withPageOnScreen(
    TokenRange page, {
    required bool cameByTurnForwardOrJump,
    required int lastIndex,
  }) => ReadingPlaces(
    lastVisitedPageStart: page.first,
    progress: cameByTurnForwardOrJump || page.first == progress?.first
        ? _progressMovedTo(page)
        : progress,
  ).withoutFinishedProgress(lastIndex);

  /// Returns the places after a page turn forward from [page], where the progress starts if there
  /// is none.
  ReadingPlaces withTurnForwardFrom(TokenRange page, {required int lastIndex}) => ReadingPlaces(
    lastVisitedPageStart: lastVisitedPageStart,
    progress: progress == null ? page : _progressMovedTo(page),
  ).withoutFinishedProgress(lastIndex);

  /// Returns the progress as the only place, or `null` when there is none.
  ReadingPlaces? withoutLastVisit() => switch (progress) {
    final progress? => ReadingPlaces(lastVisitedPageStart: progress.first, progress: progress),
    null => null,
  };

  ReadingPlaces withoutProgress() =>
      ReadingPlaces(lastVisitedPageStart: lastVisitedPageStart, progress: null);

  /// Returns the places without a progress at [lastIndex], or past it after a cut of the edition.
  ReadingPlaces withoutFinishedProgress(int lastIndex) {
    final progress = this.progress;
    return progress != null && progress.last >= lastIndex ? withoutProgress() : this;
  }

  /// Returns the progress, moved to [page] unless [page] is behind it or doesn't touch it.
  TokenRange? _progressMovedTo(TokenRange page) {
    final progress = this.progress;
    final counts =
        progress != null &&
        page.first <= progress.last + 1 &&
        (page.first >= progress.first || page.last > progress.last);
    return counts ? (first: page.first, last: max(page.last, progress.last)) : progress;
  }

  @override
  String toString() =>
      'ReadingPlaces{lastVisitedPageStart: $lastVisitedPageStart, progress: $progress}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingPlaces &&
          other.lastVisitedPageStart == lastVisitedPageStart &&
          other.progress == progress);

  @override
  int get hashCode => Object.hash(lastVisitedPageStart, progress);
  //
}
