import 'package:flutter/foundation.dart' show immutable;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../logger.dart';
import '../../external/settings.dart';
import '../library/reading_places_api.dart' show ReadingPlace;

part 'library_settings_api.g.dart';

//infrastructure

@Riverpod(keepAlive: true)
class LibrarySettingsNotifier() extends _$LibrarySettingsNotifier {
  //
  static const _prefix = 'library.';
  static const _view = '${_prefix}view';
  static const _mainReadingPlace = '${_prefix}mainReadingPlace';

  /// Stored by name.
  /// A renamed value falls back to the default.
  static final Map<String, LibraryView> _viewsByName = LibraryView.values.asNameMap();

  /// Stored by name.
  /// A renamed value falls back to the default.
  static final Map<String, ReadingPlace> _readingPlacesByName = ReadingPlace.values.asNameMap();

  @override
  Future<LibrarySettings> build() async {
    final repo = ref.watch(settingsRepositoryProvider);
    final savedView = await repo.get(_view, PrefString.hint);
    final savedMainReadingPlace = await repo.get(_mainReadingPlace, PrefString.hint);
    return LibrarySettings(
      view: _viewsByName[savedView?.value] ?? LibrarySettings._defaultView,
      mainReadingPlace:
          _readingPlacesByName[savedMainReadingPlace?.value] ??
          LibrarySettings._defaultMainReadingPlace,
    );
  }

  Future<void> updateSettings(LibrarySettings newSettings) async {
    log.entry(args: [newSettings]);
    final previous = state.value;
    if (previous != null && previous != newSettings) {
      // Optimistic update: state reflects the change before persistence completes
      state = AsyncData(newSettings);
      // Persist (with rollback on failure)
      try {
        final repo = ref.read(settingsRepositoryProvider);
        await repo.set(_view, PrefString(newSettings.view.name));
        await repo.set(_mainReadingPlace, PrefString(newSettings.mainReadingPlace.name));
      } on Exception catch (e, st) {
        log
          ..catching(e, stackTrace: st)
          ..warning(() => 'Rolling back settings to $previous');
        state = AsyncData(previous);
      }
    } else {
      log.fine('no-op: settings unchanged');
    }
    log.exit<void>();
  }

  //
}

//domain

/// Whether the library shows a list of authors or a list of works
enum LibraryView() {
  authors,
  works,
}

/// Holds the settings for the library's lists and for the pages of its works
@immutable
class const LibrarySettings({
  /// Current library view.
  ///
  /// The button in the app bar saves it, so the library opens with whichever was shown last
  required final LibraryView view,

  /// The place behind a work's main button, the solid one and the first.
  ///
  /// It changes nothing while a work has one button alone
  required final ReadingPlace mainReadingPlace,
}) {
  const new defaults()
    : this(
        view: _defaultView,
        mainReadingPlace: _defaultMainReadingPlace,
      );

  static const LibraryView _defaultView = LibraryView.authors;
  static const ReadingPlace _defaultMainReadingPlace = ReadingPlace.progress;

  LibrarySettings copyWith({LibraryView? view, ReadingPlace? mainReadingPlace}) => LibrarySettings(
    view: view ?? this.view,
    mainReadingPlace: mainReadingPlace ?? this.mainReadingPlace,
  );

  @override
  String toString() => 'LibrarySettings{view: $view, mainReadingPlace: $mainReadingPlace}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LibrarySettings &&
          other.view == view &&
          other.mainReadingPlace == mainReadingPlace);

  @override
  int get hashCode => Object.hash(view, mainReadingPlace);
  //
}
