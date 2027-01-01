import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/external/database.dart';
import 'package:latin_reader/src/external/provider_ext.dart';
import 'package:latin_reader/src/ui/page/library/author_details_page.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/library/library_fixture.dart';

const _pixelInPng =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==';

Finder get _portrait => find.byType(Image);

Finder get _retryButton => find.byType(TextButton);

void main() {
  testWidgets('an open page has no error after the loss of its last work to another author', (
    tester,
  ) async {
    final db = await poems84To88();
    await db.customStatement('UPDATE Authors SET image = ?', [base64Decode(_pixelInPng)]);
    await tester.pumpWidget(
      ProviderScope(
        retry: neverRetry,
        overrides: [dbConnectionProvider.overrideWith((_) => db)],
        child: const MaterialApp(home: AuthorDetailsPage(phaedrus)),
      ),
    );
    await tester.pumpAndSettle();
    expect(_portrait, findsOneWidget);

    await db.customStatement("DELETE FROM AuthorsAndWorks WHERE authorId = unhex( ?, '-' )", [
      phaedrus,
    ]);
    tester.container().read(libraryCommitsProvider.notifier).add();
    await tester.pumpAndSettle();

    expect(_portrait, findsNothing);
    expect(_retryButton, findsNothing);
  });
}
