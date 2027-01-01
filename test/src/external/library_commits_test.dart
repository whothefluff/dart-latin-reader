import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/external/database.dart';

import '../component/library/library_fixture.dart';

void main() {
  test('a commit reaches a cached provider without a listener, over the same connection', () async {
    var openings = 0;
    final library = await smallLibrary();
    final container = ProviderContainer.test(
      overrides: [
        dbConnectionProvider.overrideWith((_) {
          openings++;
          return library;
        }),
      ],
    );
    final before = await container.read(libraryCatalogProvider.future);
    await library.customStatement(
      '''
      INSERT INTO Works( id, name, about, uvLowercase, uvCapitals, ijLowercase, ijCapitals )
          VALUES ( unhex( '00000000-0000-0000-0000-0000000000b4', '-' ), 'Eunuchus', '', 'uv', 'UV', 'i', 'I' )
      ''',
    );
    final cached = await container.read(libraryCatalogProvider.future);

    container.read(libraryCommitsProvider.notifier).add();
    final after = await container.read(libraryCatalogProvider.future);

    expect(cached, same(before));
    expect(after.anonymousWorks.map((work) => work.name), ['Carmina', 'Eunuchus']);
    expect(openings, 1);
  });

  test('a commit after the end of the app has no effect', () {
    final container = ProviderContainer();
    final commits = container.read(libraryCommitsProvider.notifier);
    container.dispose();

    expect(commits.add, returnsNormally);
  });
}
