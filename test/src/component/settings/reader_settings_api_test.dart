import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/semivowel_orthography.dart';
import 'package:latin_reader/src/component/settings/reader_settings_api.dart';
import 'package:latin_reader/src/core/fonts_for_macronized_latin.dart';
import 'package:latin_reader/src/external/settings.dart';

/// Set explicitly so the tests don't depend on the defaults
const _uOnlyAndCapitalJ = ReaderSettings(
  showMacrons: true,
  showIctus: true,
  fontFamily: null,
  fontSize: 20.0,
  lineHeight: 1.5,
  letterSpacing: 0.0,
  wordSpacing: 0.0,
  markCommonWords: false,
  commonWordsPercent: 25,
  markUncommonWords: true,
  uncommonWordsPercent: 5,
  frequencyScope: .work,
  semivowelOrthographyChoice: .manual,
  uvLowercase: SemivowelForm.vocalic,
  uvCapitals: null,
  ijLowercase: SemivowelForm.vocalicConsonantal,
  ijCapitals: SemivowelForm.consonantal,
);

const _vAndJOnlyEdition = SemivowelOrthography(
  uvLowercase: SemivowelForm.consonantal,
  uvCapitals: SemivowelForm.consonantal,
  ijLowercase: SemivowelForm.consonantal,
  ijCapitals: SemivowelForm.consonantal,
);

const _familyInNoVersionOfGoogleFonts = 'No Such Family';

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

Future<ReaderSettings> _loadAfterRestart(SettingsRepository repository) =>
    _containerFor(repository).read(readerSettingsProvider.future);

Future<void> _save(SettingsRepository repository, ReaderSettings settings) async {
  final container = _containerFor(repository);
  await container.read(readerSettingsProvider.future);
  await container.read(readerSettingsProvider.notifier).updateSettings(settings);
}

void main() {
  group('ReaderSettingsNotifier', () {
    test('a font of google_fonts is kept after a restart', () async {
      final repository = _InMemorySettings({});
      final inLora = _uOnlyAndCapitalJ.copyWith(fontFamily: 'Lora');

      await _save(repository, inLora);

      expect(await _loadAfterRestart(repository), inLora);
    });

    test('a saved font outside the picker is kept after a restart', () async {
      const duplicateOfNotoSans = 'Noto Sans Adlam';
      expect(fontsForMacronizedLatin, isNot(contains(duplicateOfNotoSans)));
      final repository = _InMemorySettings({
        'reader.fontFamily': const PrefString(duplicateOfNotoSans),
      });

      final settings = await _loadAfterRestart(repository);

      expect(settings.fontFamily, duplicateOfNotoSans);
    });

    test("a saved font that google_fonts lacks gives way to the system's font", () async {
      final repository = _InMemorySettings({
        'reader.fontFamily': const PrefString(_familyInNoVersionOfGoogleFonts),
      });

      final settings = await _loadAfterRestart(repository);

      expect(settings.fontFamily, isNull);
    });
  });

  group('ReaderSettings.semivowelOrthographyFor', () {
    test("the original edition is the edition's orthography", () {
      final edition = _uOnlyAndCapitalJ.copyWith(
        semivowelOrthographyChoice: .edition,
      );

      expect(edition.semivowelOrthographyFor(_vAndJOnlyEdition), _vAndJOnlyEdition);
    });

    test('u and v, i and j ignores the edition and the manual choices', () {
      final allVocalicConsonantal = _uOnlyAndCapitalJ.copyWith(
        semivowelOrthographyChoice: .allVocalicConsonantal,
      );

      expect(
        allVocalicConsonantal.semivowelOrthographyFor(_vAndJOnlyEdition),
        SemivowelOrthography.allVocalicConsonantal,
      );
    });

    test('manual is the manual choices, with unset capitals like the lowercase', () {
      expect(
        _uOnlyAndCapitalJ.semivowelOrthographyFor(_vAndJOnlyEdition),
        const SemivowelOrthography(
          uvLowercase: SemivowelForm.vocalic,
          uvCapitals: SemivowelForm.vocalic,
          ijLowercase: SemivowelForm.vocalicConsonantal,
          ijCapitals: SemivowelForm.consonantal,
        ),
      );
    });
  });
}
