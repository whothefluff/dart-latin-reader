import 'package:collection/collection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/word_frequency/library_selection_api.dart';
import 'package:latin_reader/src/ui/widget/library_filter_dialog.dart';
import 'package:material_ui/material_ui.dart';

const _moretum = CatalogWork(id: 'moretum', name: 'Moretum');

Finder get _checkboxOfMoretum => find.widgetWithText(CheckboxListTile, _moretum.name);

Finder get _doneButton => find.byType(FilledButton);

void main() {
  testWidgets('a work selected before its attribution can be deselected under its author', (
    tester,
  ) async {
    LibrarySelection? picked;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => picked = await showDialog<LibrarySelection>(
              context: context,
              builder: (_) => LibraryFilterDialog(
                catalog: LibraryCatalog(
                  authors: UnmodifiableListView([
                    CatalogAuthor(
                      id: 'vergil',
                      name: 'Vergil',
                      works: UnmodifiableListView(const [_moretum]),
                    ),
                  ]),
                  anonymousWorks: UnmodifiableListView(const []),
                ),
                selection: LibrarySelection({
                  null: {_moretum.id},
                }),
              ),
            ),
            child: const SizedBox.shrink(),
          ),
        ),
      ),
    );
    await tester.tap(find.byType(TextButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vergil'));
    await tester.pumpAndSettle();
    expect(tester.widget<CheckboxListTile>(_checkboxOfMoretum).value, isTrue);

    await tester.tap(_checkboxOfMoretum);
    await tester.pumpAndSettle();
    await tester.tap(_doneButton);
    await tester.pumpAndSettle();

    expect(picked, const LibrarySelection.empty());
  });
}
