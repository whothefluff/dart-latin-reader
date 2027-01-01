import 'package:collection/collection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/catalog_api.dart';
import 'package:latin_reader/src/component/word_frequency/library_selection_api.dart';

const _caesar = 'Caesar';
const _hirtius = 'Hirtius';
const _gallicWar = 'De bello Gallico';
const _africanWar = 'De bello Africo';

CatalogAuthor _author(String name, List<String> works) => CatalogAuthor(
  id: name,
  name: name,
  works: UnmodifiableListView(works.map(_work)),
);

CatalogWork _work(String name) => CatalogWork(id: name, name: name);

void main() {
  group('LibrarySelection.reconciledWith', () {
    /// The Gallic War by two authors, and the African War by one of them.
    final catalog = LibraryCatalog(
      authors: UnmodifiableListView([
        _author(_caesar, [_gallicWar]),
        _author(_hirtius, [_gallicWar, _africanWar]),
      ]),
      anonymousWorks: UnmodifiableListView(const []),
    );

    test('a work without an author goes under its new one', () {
      final selection = LibrarySelection(const {
        null: {_africanWar},
      });

      expect(
        selection.reconciledWith(catalog),
        LibrarySelection(const {
          _hirtius: {_africanWar},
        }),
      );
    });

    test('a work goes from its old author to each of the new ones', () {
      final selection = LibrarySelection(const {
        'Pseudo-Caesar': {_gallicWar},
      });

      expect(
        selection.reconciledWith(catalog),
        LibrarySelection(const {
          _caesar: {_gallicWar},
          _hirtius: {_gallicWar},
        }),
      );
    });

    test('a work goes under no author after the loss of its attribution', () {
      final selection = LibrarySelection(const {
        _hirtius: {_africanWar},
      });
      final withoutAuthors = LibraryCatalog(
        authors: UnmodifiableListView(const []),
        anonymousWorks: UnmodifiableListView([_work(_africanWar)]),
      );

      expect(
        selection.reconciledWith(withoutAuthors),
        LibrarySelection(const {
          null: {_africanWar},
        }),
      );
    });

    test('a work selected under one of its two authors stays under that one alone', () {
      final selection = LibrarySelection(const {
        _caesar: {_gallicWar},
      });

      expect(selection.reconciledWith(catalog), selection);
    });

    test('an earlier edition of a work gives way to the installed one', () {
      final selection = LibrarySelection(const {
        _hirtius: {'De bello Africo in an earlier edition'},
      });
      final withAnotherEdition = LibraryCatalog(
        authors: catalog.authors,
        anonymousWorks: catalog.anonymousWorks,
        installedIdsByEarlierId: const {'De bello Africo in an earlier edition': _africanWar},
      );

      expect(
        selection.reconciledWith(withAnotherEdition),
        LibrarySelection(const {
          _hirtius: {_africanWar},
        }),
      );
    });

    test('a work outside the catalog is out of the selection', () {
      final selection = LibrarySelection(const {
        _hirtius: {_africanWar, 'De bello Alexandrino'},
      });

      expect(selection.reconciledWith(catalog).allWorkIds, {_africanWar});
    });
  });
}
