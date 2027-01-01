import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/logger.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/settings/frequency_filter_settings_api.dart';
import 'package:latin_reader/src/component/word_frequency/active_frequency_filter_api.dart';
import 'package:latin_reader/src/component/word_frequency/library_selection_api.dart';
import 'package:latin_reader/src/external/provider_ext.dart';
import 'package:latin_reader/src/external/provider_failure_logger.dart';
import 'package:logging/logging.dart';

const _byForm = FrequencyFilterSettings(
  pageSize: 50,
  ascending: false,
  groupByLemma: false,
  showMacrons: false,
);

const _fables = 'fables';
const _duties = 'duties';
const _earlierDuties = 'duties in an earlier edition';

final _catalog = LibraryCatalog(
  authors: UnmodifiableListView(const []),
  anonymousWorks: UnmodifiableListView(const [
    CatalogWork(id: _fables, name: _fables),
    CatalogWork(id: _duties, name: _duties),
  ]),
  installedIdsByEarlierId: const {_earlierDuties: _duties},
);

LibrarySelection _only(String workId) => LibrarySelection({
  null: {workId},
});

void main() {
  group('activeFrequencyFilterProvider', () {
    test('a selection made while the catalog loads replaces the one before it', () async {
      final loading = Completer<LibraryCatalog>();
      final logged = <LogRecord>[];
      addTearDown(log.onRecord.where((r) => r.level >= Level.SEVERE).listen(logged.add).cancel);
      final container = ProviderContainer.test(
        overrides: [
          libraryCatalogProvider.overrideWith((_) => loading.future),
          frequencyFilterSettingsProvider.overrideWithBuild((_, _) async => _byForm),
        ],
        observers: const [ProviderFailureLogger()],
        retry: neverRetry,
      );
      final filter = container.listen(activeFrequencyFilterProvider.future, (_, _) {});
      final selection = container.read(librarySelectionProvider.notifier);

      await Future.forEach([_fables, _duties], (work) async {
        selection.updateSelection(_only(work));
        await container.pump();
      });
      loading.complete(_catalog);

      expect((await filter.read()).workIds, [_duties]);
      expect(logged, isEmpty);
    });

    test('a selection from before a change of the library has its own works alone', () async {
      final container = ProviderContainer.test(
        overrides: [
          libraryCatalogProvider.overrideWith((_) async => _catalog),
          frequencyFilterSettingsProvider.overrideWithBuild((_, _) async => _byForm),
        ],
      );
      final selection = container.listen(librarySelectionProvider.notifier, (_, _) {}).read();
      final filter = container.listen(activeFrequencyFilterProvider.future, (_, _) {});

      selection.updateSelection(_only(_earlierDuties));
      expect((await filter.read()).workIds, [_duties]);

      selection.updateSelection(_only('a work outside the library'));
      expect((await filter.read()).workIds, isEmpty);
    });
  });
}
