import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/logger.dart';
import 'package:latin_reader/src/external/provider_lifecycle_logger.dart';
import 'package:logging/logging.dart';

const _fifthTitle = 'Ad amicum';

void main() {
  final titleProvider = FutureProvider.autoDispose.family<String, int>(
    (ref, id) async => _fifthTitle,
    name: 'titleProvider',
  );

  group('ProviderLifecycleLogger', () {
    late ProviderContainer container;
    late List<LogRecord> logged;

    setUp(() {
      final earlierLevel = Logger.root.level;
      Logger.root.level = Level.FINE;
      addTearDown(() => Logger.root.level = earlierLevel);
      logged = [];
      addTearDown(log.onRecord.listen(logged.add).cancel);
      container = ProviderContainer(observers: const [ProviderLifecycleLogger()]);
      addTearDown(container.dispose);
    });

    test('logs a creation and each change with the arguments, and never the value', () async {
      final title = container.listen(titleProvider(5).future, (_, _) {});
      await title.read();

      expect(logged, hasLength(2));
      expect(
        logged.map((record) => record.message),
        everyElement(allOf(contains('titleProvider(5)'), isNot(contains(_fifthTitle)))),
      );
    });

    test('logs a disposal once nothing listens, and none for a rebuild', () async {
      final title = container.listen(titleProvider(5).future, (_, _) {});
      await title.read();
      logged.clear();

      container.invalidate(titleProvider(5));
      await container.pump();
      await title.read();
      expect(logged, hasLength(2));

      logged.clear();
      title.close();
      await container.pump();
      expect(logged, hasLength(1));
    });
  });
}
