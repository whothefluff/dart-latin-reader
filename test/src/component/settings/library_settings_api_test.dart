import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/reading_places_api.dart';
import 'package:latin_reader/src/component/settings/library_settings_api.dart';
import 'package:latin_reader/src/external/settings.dart';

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

ProviderContainer _containerFor(SettingsRepository repository) => ProviderContainer.test(
  overrides: [settingsRepositoryProvider.overrideWithValue(repository)],
);

void main() {
  test(
    'LibrarySettingsNotifier keeps the view and the main reading place after a restart',
    () async {
      final repository = _InMemorySettings({
        'library.view': const PrefString('authors'),
        'library.mainReadingPlace': const PrefString('lastVisit'),
      });
      const settings = LibrarySettings(
        view: LibraryView.works,
        mainReadingPlace: ReadingPlace.progress,
      );
      final container = _containerFor(repository);
      await container.read(librarySettingsProvider.future);

      await container.read(librarySettingsProvider.notifier).updateSettings(settings);

      expect(await _containerFor(repository).read(librarySettingsProvider.future), settings);
    },
  );
}
