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

class _SavedFilters extends FrequencyFilterSettingsNotifier {
  //
  @override
  Future<FrequencyFilterSettings> build() async => const FrequencyFilterSettings(
    pageSize: 50,
    ascending: false,
    groupByLemma: false,
    showMacrons: false,
  );
  //
}

const _fables = 'fables';
const _duties = 'duties';

final _catalog = LibraryCatalog(
  authors: UnmodifiableListView(const []),
  anonymousWorks: UnmodifiableListView(const [
    CatalogWork(id: _fables, name: _fables),
    CatalogWork(id: _duties, name: _duties),
  ]),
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
      final container = ProviderContainer(
        overrides: [
          libraryCatalogProvider.overrideWith((_) => loading.future),
          frequencyFilterSettingsNotifierProvider.overrideWith(_SavedFilters.new),
        ],
        observers: const [ProviderFailureLogger()],
        retry: neverRetry,
      );
      addTearDown(container.dispose);
      final filter = container.listen(activeFrequencyFilterProvider.future, (_, _) {});
      final selection = container.read(librarySelectionNotifierProvider.notifier);

      await Future.forEach([_fables, _duties], (work) async {
        selection.updateSelection(_only(work));
        await container.pump();
      });
      loading.complete(_catalog);

      expect((await filter.read()).workIds, [_duties]);
      expect(logged, isEmpty);
    });
  });
}
