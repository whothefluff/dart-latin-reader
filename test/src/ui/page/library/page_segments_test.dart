import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/component/library/semivowel_orthography.dart';
import 'package:latin_reader/src/component/library/subdivision_type.dart';
import 'package:latin_reader/src/component/library/work_contents_api.dart';
import 'package:latin_reader/src/ui/page/library/page_segments.dart';
import 'package:material_ui/material_ui.dart';

WorkContentsSegment _segment(
  int idx,
  String word, {
  String? macronized,
  int ictusBitMask = 0,
  int? numeralValue,
  bool isAbbreviation = false,
  String language = 'la',
  bool isPrintedShort = false,
  String node = 'verse',
  SubdivisionType typ = SubdivisionType.verse,
  String? piece = 'poem',
  String? editionLabel = '1',
  bool startsNodeRow = true,
  bool isUnderBlockquote = false,
}) => WorkContentsSegment(
  workId: 'fables',
  parent: null,
  node: node,
  idx: idx,
  word: word,
  macronizedWord: macronized ?? word,
  uncertaintyBitMask: 0,
  ictusBitMask: ictusBitMask,
  typ: typ,
  depth: 1,
  piece: piece,
  editionLabel: editionLabel,
  startsNodeRow: startsNodeRow,
  lookupForm: word,
  macronLookupForm: macronized ?? word,
  baseNormForm: word,
  properNounState: null,
  language: language,
  isNumeral: numeralValue != null,
  numeralValue: numeralValue,
  isAbbreviation: isAbbreviation,
  isLatin: language == 'la',
  isPrintedShort: isPrintedShort,
  isUnderBlockquote: isUnderBlockquote,
  sourceReference: '1',
);

WorkContentsSegment _paragraph(
  int idx,
  String word, {
  required String node,
  required String piece,
  bool startsNodeRow = true,
  bool isUnderBlockquote = false,
}) => _segment(
  idx,
  word,
  node: node,
  typ: SubdivisionType.paragraph,
  piece: piece,
  editionLabel: null,
  startsNodeRow: startsNodeRow,
  isUnderBlockquote: isUnderBlockquote,
);

/// A page with two verses, each preceded by a line break, and no spaces before punctuation.
PageSegments _page({
  required bool showMacrons,
  bool showIctus = false,
  SemivowelOrthography semivowelOrthography = SemivowelOrthography.allVocalicConsonantal,
}) => _pageOf(
  [
    (_segment(10, 'Lupus'), before: '\n', after: ' '),
    (_segment(11, 'et'), before: '', after: ' '),
    (_segment(12, 'agnus', ictusBitMask: 1), before: '', after: ''),
    (_segment(13, ','), before: '', after: ' '),
    (_segment(14, 'et'), before: '\n', after: ' '),
    (_segment(15, 'venerunt', macronized: 'vēnērunt'), before: '', after: ''),
    (_segment(16, '.'), before: '', after: ''),
    (_segment(17, 'IV', numeralValue: 4), before: '\n', after: ''),
  ],
  showMacrons: showMacrons,
  showIctus: showIctus,
  semivowelOrthography: semivowelOrthography,
);

/// A verse with the contraction locutu's, an apostrophe that ends a word, and a word, an apostrophe
/// and an s that aren't a contraction.
PageSegments _contractionPage({required bool showMacrons}) => _pageOf(
  [
    (_segment(20, 'locutu', macronized: 'locūtu', isPrintedShort: true), before: '\n', after: ''),
    (_segment(21, "'"), before: '', after: ''),
    (_segment(22, 's', isPrintedShort: true), before: '', after: ' '),
    (_segment(23, 'talin'), before: '', after: ''),
    (_segment(24, "'"), before: '', after: ''),
    (_segment(25, 's'), before: '', after: ''),
  ],
  showMacrons: showMacrons,
  showIctus: false,
  semivowelOrthography: .allVocalicConsonantal,
);

/// A verse with the abbreviation L. before a name, and the name before a period that ends the
/// sentence.
PageSegments _abbreviationPage() => _pageOf(
  [
    (_segment(30, 'L', isAbbreviation: true), before: '\n', after: ''),
    (_segment(31, '.'), before: '', after: ' '),
    (_segment(32, 'Pisone'), before: '', after: ''),
    (_segment(33, '.'), before: '', after: ''),
  ],
  showMacrons: false,
  showIctus: false,
  semivowelOrthography: .allVocalicConsonantal,
);

PageSegments _pageOf(
  List<(WorkContentsSegment, {String before, String after})> laidOut, {
  required bool showMacrons,
  required bool showIctus,
  required SemivowelOrthography semivowelOrthography,
}) => PageSegments(
  laidOut
      .map(
        (entry) => TextSpan(
          text: entry.before,
          children: [
            TextSpan(
              text: shownLetters(
                entry.$1,
                semivowelOrthography,
                showMacrons: showMacrons,
                showIctus: showIctus,
              ).join(),
            ),
            TextSpan(text: entry.after),
          ],
        ),
      )
      .toList(),
  laidOut.map((entry) => entry.$1),
  showMacrons: showMacrons,
  showIctus: showIctus,
  semivowelOrthography: semivowelOrthography,
);

/// A selection covering occurrence [occurrence] of [text] on [page], counting from zero.
TextSelection _select(PageSegments page, String text, {int occurrence = 0}) {
  final match = text.allMatches(page.text.toPlainText()).elementAt(occurrence);
  return TextSelection(baseOffset: match.start, extentOffset: match.end);
}

void main() {
  group('PageSegments.selectedSegment', () {
    final page = _page(showMacrons: false);

    test('a word is found where it was selected, not where its text first appears', () {
      expect(page.selectedSegment(_select(page, 'et'))?.idx, 11);
      expect(page.selectedSegment(_select(page, 'et', occurrence: 1))?.idx, 14);
    });

    test('the first word after the page-start break is found', () {
      expect(page.selectedSegment(_select(page, 'Lupus'))?.idx, 10);
    });

    test('spaces around the word are ignored', () {
      expect(page.selectedSegment(_select(page, ' et '))?.idx, 11);
    });

    test('part of a word, two words or a word with its punctuation select no segment', () {
      expect(page.selectedSegment(_select(page, 'gnus')), isNull);
      expect(page.selectedSegment(_select(page, 'et agnus')), isNull);
      expect(page.selectedSegment(_select(page, 'agnus,')), isNull);
    });

    test('an empty selection or one past the page selects no segment', () {
      expect(page.selectedSegment(const TextSelection.collapsed(offset: 2)), isNull);
      expect(page.selectedSegment(const TextSelection(baseOffset: 40, extentOffset: 45)), isNull);
    });

    test('a word is found by the text shown, with or without macrons', () {
      final withMacrons = _page(showMacrons: true);

      expect(withMacrons.selectedSegment(_select(withMacrons, 'vēnērunt'))?.idx, 15);
      expect(page.selectedSegment(_select(page, 'venerunt'))?.idx, 15);
      expect(withMacrons.selectedSegment(_select(withMacrons, 'et', occurrence: 1))?.idx, 14);
    });

    test('a word is found by the letters shown', () {
      const uOnly = SemivowelOrthography(
        uvLowercase: SemivowelForm.vocalic,
        uvCapitals: SemivowelForm.vocalic,
        ijLowercase: SemivowelForm.vocalicConsonantal,
        ijCapitals: SemivowelForm.vocalicConsonantal,
      );
      final withMacrons = _page(showMacrons: true, semivowelOrthography: uOnly);

      expect(withMacrons.selectedSegment(_select(withMacrons, 'uēnērunt'))?.idx, 15);
      expect(withMacrons.selectedSegment(_select(withMacrons, 'IV'))?.idx, 17);
    });

    test('a word is found by the text shown, with or without its ictus, and so are the next', () {
      final withIctus = _page(showMacrons: false, showIctus: true);

      expect(withIctus.selectedSegment(_select(withIctus, 'a\u0301gnus'))?.idx, 12);
      expect(withIctus.selectedSegment(_select(withIctus, 'et', occurrence: 1))?.idx, 14);
      expect(page.selectedSegment(_select(page, 'agnus'))?.idx, 12);
    });

    test('a word that starts an indented line is found by its selection', () {
      final quoted = _segment(
        17,
        'cum',
        node: 'quoted verse',
        piece: 'chapter 1',
        editionLabel: null,
      );
      final indented = _pageOf(
        [
          (_paragraph(16, 'ait', node: 'paragraph', piece: 'chapter 1'), before: '\n', after: ''),
          (quoted, before: '\n${indentAtNodeRowStart(quoted)}', after: ''),
        ],
        showMacrons: false,
        showIctus: false,
        semivowelOrthography: .allVocalicConsonantal,
      );

      expect(indented.selectedSegment(_select(indented, 'cum'))?.idx, 17);
    });
  });

  group('PageSegments.selectedWords', () {
    final page = _contractionPage(showMacrons: false);

    test('a selected word is the one word', () {
      expect(page.selectedWords(_select(page, 'talin')).map((word) => word.idx), [23]);
    });

    test('a selected contraction is both its words, with or without macrons', () {
      final withMacrons = _contractionPage(showMacrons: true);

      expect(page.selectedWords(_select(page, "locutu's")).map((word) => word.idx), [20, 22]);
      expect(
        withMacrons.selectedWords(_select(withMacrons, "locūtu's")).map((word) => word.idx),
        [20, 22],
      );
    });

    test('part of a contraction, or a word with an apostrophe and an s, is no word', () {
      expect(page.selectedWords(_select(page, "locutu'")), isEmpty);
      expect(page.selectedWords(_select(page, "'s")), isEmpty);
      expect(page.selectedWords(_select(page, "talin's")), isEmpty);
    });

    test('a selected abbreviation is the one word, with or without its period', () {
      final withL = _abbreviationPage();

      expect(withL.selectedWords(_select(withL, 'L')).map((word) => word.idx), [30]);
      expect(withL.selectedWords(_select(withL, 'L.')).map((word) => word.idx), [30]);
    });

    test('a word with its period, or an abbreviation with more than its period, is no word', () {
      final withL = _abbreviationPage();

      expect(withL.selectedWords(_select(withL, 'Pisone.')), isEmpty);
      expect(withL.selectedWords(_select(withL, 'L. Pisone')), isEmpty);
    });
  });

  group('isSpacedFromNext', () {
    final word = _segment(1, 'est');

    test('a word is spaced from the next word', () {
      expect(isSpacedFromNext(null, word, _segment(2, 'levis')), isTrue);
    });

    test('punctuation, a closing quotation mark and an apostrophe go right after a word', () {
      expect(
        [',', '”', '’', "'"].map((sign) => isSpacedFromNext(null, word, _segment(2, sign))),
        everyElement(isFalse),
      );
    });

    test('a word goes right after an opening parenthesis, square bracket or quotation mark', () {
      expect(
        ['(', '[', '“', '‘'].map((sign) => isSpacedFromNext(word, _segment(2, sign), word)),
        everyElement(isFalse),
      );
    });

    test('the second word of a contraction goes right after its apostrophe', () {
      expect(
        isSpacedFromNext(
          _segment(1, 'locutu', isPrintedShort: true),
          _segment(2, "'"),
          _segment(3, 's', isPrintedShort: true),
        ),
        isFalse,
      );
    });

    test('a hyphen goes right after the start of a divided word, and is spaced from a numeral', () {
      final ulti = _segment(1, 'ulti', isPrintedShort: true);
      expect(isSpacedFromNext(null, ulti, _segment(2, '-')), isFalse);
      expect(isSpacedFromNext(null, _segment(1, 'V', numeralValue: 5), _segment(2, '-')), isTrue);
    });

    test('a raised point goes right after a Greek word, and keeps its space after a Latin one', () {
      expect(isSpacedFromNext(null, _segment(1, 'ὀνομάζουσιν'), _segment(2, '·')), isFalse);
      expect(isSpacedFromNext(null, _segment(1, 'IMP'), _segment(2, '·')), isTrue);
    });

    test('a word after the apostrophe that ends another word is spaced from it', () {
      expect(
        isSpacedFromNext(_segment(1, 'talin'), _segment(2, "'"), _segment(3, 'pavidissime')),
        isTrue,
      );
      expect(
        isSpacedFromNext(
          _segment(1, 'talin'),
          _segment(2, "'"),
          _segment(3, 's', isPrintedShort: true),
        ),
        isTrue,
      );
      expect(
        isSpacedFromNext(
          _segment(1, 'talin', isPrintedShort: true),
          _segment(2, "'"),
          _segment(3, 'pavidissime'),
        ),
        isTrue,
      );
    });
  });

  group('shownLetters', () {
    final levis = _segment(1, 'levis', macronized: 'lēvis', ictusBitMask: 2);

    test('the acute of the ictus goes after its letter, with or without macrons', () {
      expect(
        shownLetters(
          levis,
          SemivowelOrthography.allVocalicConsonantal,
          showMacrons: true,
          showIctus: true,
        ),
        ['l', 'ē\u0301', 'v', 'i', 's'],
      );
      expect(
        shownLetters(
          levis,
          SemivowelOrthography.allVocalicConsonantal,
          showMacrons: false,
          showIctus: true,
        ),
        ['l', 'e\u0301', 'v', 'i', 's'],
      );
    });

    test('a word shown without its ictus has no acute', () {
      expect(
        shownLetters(
          levis,
          SemivowelOrthography.allVocalicConsonantal,
          showMacrons: false,
          showIctus: false,
        ),
        ['l', 'e', 'v', 'i', 's'],
      );
    });

    test(
      'the acute of the ictus goes on the stored letter that it marks, however it is spelled',
      () {
        const iOnly = SemivowelOrthography(
          uvLowercase: SemivowelForm.vocalicConsonantal,
          uvCapitals: SemivowelForm.vocalicConsonantal,
          ijLowercase: SemivowelForm.vocalic,
          ijCapitals: SemivowelForm.vocalic,
        );

        expect(
          shownLetters(
            _segment(1, 'jussu', ictusBitMask: 2),
            iOnly,
            showMacrons: false,
            showIctus: true,
          ),
          ['i', 'u\u0301', 's', 's', 'u'],
        );
      },
    );

    test('a word of another language keeps its letters, however Latin is spelled', () {
      const vOnly = SemivowelOrthography(
        uvLowercase: SemivowelForm.consonantal,
        uvCapitals: SemivowelForm.consonantal,
        ijLowercase: SemivowelForm.vocalicConsonantal,
        ijCapitals: SemivowelForm.vocalicConsonantal,
      );

      expect(
        shownLetters(
          _segment(1, 'ualonuth', language: 'xpu-Latn'),
          vOnly,
          showMacrons: false,
          showIctus: false,
        ).join(),
        'ualonuth',
      );
    });
  });

  group('PageUnits', () {
    final greekWithARaisedPoint = PageUnits(
      WorkContentsSegments([
        _paragraph(1, 'παιδαγωγοὺς', node: 'paragraph', piece: 'chapter 1'),
        _paragraph(2, 'ὀνομάζουσιν', node: 'paragraph', piece: 'chapter 1'),
        _paragraph(3, '·', node: 'paragraph', piece: 'chapter 1'),
        _paragraph(4, 'εἰσὶν', node: 'paragraph', piece: 'chapter 1'),
      ]),
    );

    test('a Greek word goes to the next page with the raised point after it', () {
      expect(greekWithARaisedPoint.settleEnd(1), 0);
    });

    test('a raised point goes to the previous page with the Greek word before it', () {
      expect(greekWithARaisedPoint.settleStart(2), 3);
    });

    final quotedWord = PageUnits(
      WorkContentsSegments([
        _paragraph(1, 'resisteretur', node: 'paragraph', piece: 'chapter 1'),
        _paragraph(2, '“', node: 'paragraph', piece: 'chapter 1'),
        _paragraph(3, 'Vincite', node: 'paragraph', piece: 'chapter 1'),
        _paragraph(4, ',', node: 'paragraph', piece: 'chapter 1'),
        _paragraph(5, '”', node: 'paragraph', piece: 'chapter 1'),
        _paragraph(6, 'inquit', node: 'paragraph', piece: 'chapter 1'),
      ]),
    );

    test('a word goes to the next page with the quotation marks and the comma around it', () {
      expect([1, 2, 3].map(quotedWord.settleEnd), everyElement(0));
    });

    test('a word goes to the previous page with the quotation marks and the comma around it', () {
      expect([2, 3, 4].map(quotedWord.settleStart), everyElement(5));
    });

    test('a start between a word and the marks around it moves to the next word', () {
      expect([1, 2, 3, 4].map(quotedWord.skipSplitUnit), [1, 5, 5, 5]);
    });

    test('a start right after a heading stays at the first word of its text', () {
      final firstBook = PageUnits(
        WorkContentsSegments([
          _segment(1, 'Primus', node: 'book', typ: SubdivisionType.book, piece: null),
          _paragraph(2, 'Gallia', node: 'paragraph', piece: 'chapter 1'),
          _paragraph(3, 'est', node: 'paragraph', piece: 'chapter 1'),
        ]),
      );

      expect(firstBook.skipSplitUnit(1), 1);
    });

    test('the two words of a contraction go to the next page together', () {
      const paragraph = SubdivisionType.paragraph;
      final contraction = PageUnits(
        WorkContentsSegments([
          _segment(1, 'sic', typ: paragraph),
          _segment(2, 'locutu', typ: paragraph, isPrintedShort: true),
          _segment(3, "'", typ: paragraph),
          _segment(4, 's', typ: paragraph, isPrintedShort: true),
        ]),
      );

      expect([1, 2].map(contraction.settleEnd), everyElement(0));
    });

    test("a letter's greeting goes to the next page with the text after it", () {
      final secondLetter = PageUnits(
        WorkContentsSegments([
          _paragraph(1, 'diligentius', node: 'paragraph 1', piece: 'letter 8'),
          _segment(2, 'Cicero', node: 'letter 9', typ: SubdivisionType.letter, piece: 'letter 9'),
          _segment(3, 'Bruto', node: 'letter 9', typ: SubdivisionType.letter, piece: 'letter 9'),
          _paragraph(4, 'fungerer', node: 'paragraph 2', piece: 'letter 9'),
        ]),
      );

      expect(secondLetter.settleEnd(2), 0);
    });

    test("an oration's title goes to the next page with the text after it", () {
      final secondOration = PageUnits(
        WorkContentsSegments([
          _paragraph(1, 'dixi', node: 'paragraph 1', piece: 'oration 1'),
          _segment(2, 'ORATIO', node: 'oration 2', typ: SubdivisionType.oration, piece: null),
          _segment(3, 'SECVNDA', node: 'oration 2', typ: SubdivisionType.oration, piece: null),
          _paragraph(4, 'Quonam', node: 'paragraph 2', piece: 'oration 2'),
        ]),
      );

      expect(secondOration.settleEnd(2), 0);
    });
  });

  group('lineBreaksBefore', () {
    final lastVerse = _segment(16, '.', node: 'last verse', piece: 'poem 1');

    test('the first verse of the next untitled poem comes after a blank line', () {
      expect(
        lineBreaksBefore(lastVerse, _segment(17, 'Ranae', node: 'first verse', piece: 'poem 2')),
        2,
      );
    });

    test('the speaker who opens the next untitled poem comes after a blank line', () {
      expect(
        lineBreaksBefore(
          lastVerse,
          _segment(17, 'Damon', node: 'speaker', typ: SubdivisionType.speech, piece: 'poem 2'),
        ),
        2,
      );
    });

    test('the title of the next book comes after two blank lines', () {
      expect(
        lineBreaksBefore(
          lastVerse,
          _segment(17, 'LIBER', node: 'book title', typ: SubdivisionType.book, piece: null),
        ),
        3,
      );
    });

    test("the greeting of a book's first letter comes after a blank line", () {
      expect(
        lineBreaksBefore(
          _segment(16, 'I', node: 'book', typ: SubdivisionType.book, piece: null),
          _segment(17, 'Cicero', node: 'letter 1', typ: SubdivisionType.letter, piece: 'letter 1'),
        ),
        2,
      );
    });

    test('the title of the next oration comes after two blank lines', () {
      expect(
        lineBreaksBefore(
          _paragraph(16, '.', node: 'last paragraph', piece: 'oration 1'),
          _segment(17, 'ORATIO', node: 'oration 2', typ: SubdivisionType.oration, piece: null),
        ),
        3,
      );
    });

    test('a verse of another line group of the same poem comes on the next line', () {
      expect(
        lineBreaksBefore(lastVerse, _segment(17, 'Ranae', node: 'next verse', piece: 'poem 1')),
        1,
      );
    });

    test('the speaker of another speech of the same poem comes on the next line', () {
      expect(
        lineBreaksBefore(
          lastVerse,
          _segment(17, 'Damon', node: 'speaker', typ: SubdivisionType.speech, piece: 'poem 1'),
        ),
        1,
      );
    });

    test('a word of the same verse comes on the same line', () {
      expect(
        lineBreaksBefore(
          _segment(16, 'Ranae', piece: 'poem 1'),
          _segment(17, 'regem', piece: 'poem 1'),
        ),
        0,
      );
    });

    test('the first paragraph of the next chapter comes after a blank line', () {
      expect(
        lineBreaksBefore(
          _paragraph(16, '.', node: 'last paragraph', piece: 'chapter 1'),
          _paragraph(17, 'Apud', node: 'first paragraph', piece: 'chapter 2'),
        ),
        2,
      );
    });

    test('a paragraph of the next section of the same chapter comes on the next line', () {
      expect(
        lineBreaksBefore(
          _paragraph(16, '.', node: 'paragraph', piece: 'chapter 1'),
          _paragraph(17, 'Hi', node: 'next paragraph', piece: 'chapter 1'),
        ),
        1,
      );
    });

    test('the speaker who opens the next scene comes after a blank line', () {
      expect(
        lineBreaksBefore(
          _segment(16, '.', node: 'last verse', piece: 'scene 1'),
          _segment(17, 'Sosia', node: 'speaker', typ: SubdivisionType.speech, piece: 'scene 2'),
        ),
        2,
      );
    });

    test('the first segment starts a line, whatever poem it belongs to', () {
      expect(lineBreaksBefore(null, _segment(17, 'Ranae', piece: 'poem 2')), 1);
    });

    test("a speech's paragraph starts on the line of its title, the speaker's label", () {
      expect(
        lineBreaksBefore(
          _segment(16, 'PH.', node: 'speech', typ: SubdivisionType.speech, piece: 'book 1'),
          _paragraph(17, 'Quaesierat', node: 'paragraph', piece: 'book 1'),
        ),
        0,
      );
    });

    test("a speech's verse comes on the line after its speaker", () {
      expect(
        lineBreaksBefore(
          _segment(16, 'Sosia', node: 'speech', typ: SubdivisionType.speech, piece: 'scene 1'),
          _segment(17, 'Qui', piece: 'scene 1'),
        ),
        1,
      );
    });

    test("a chapter's paragraph comes on the line after the chapter's title", () {
      expect(
        lineBreaksBefore(
          _segment(16, 'I', node: 'chapter', typ: SubdivisionType.chapter, piece: 'chapter 1'),
          _paragraph(17, 'Apud', node: 'paragraph', piece: 'chapter 1'),
        ),
        1,
      );
    });

    test("the next speech's title comes on the line after the paragraph of the speech before", () {
      expect(
        lineBreaksBefore(
          _paragraph(16, '?', node: 'paragraph', piece: 'book 1'),
          _segment(17, 'L.', node: 'next speech', typ: SubdivisionType.speech, piece: 'book 1'),
        ),
        1,
      );
    });
  });

  group('indentAtNodeRowStart', () {
    final quotedVerse = _segment(
      17,
      'cum',
      node: 'quoted verse',
      piece: 'chapter 1',
      editionLabel: null,
    );
    final quotedParagraph = _paragraph(
      17,
      'Philippus',
      node: 'quoted paragraph',
      piece: 'chapter 1',
      isUnderBlockquote: true,
    );

    test('a verse that prose quotes starts its line with an indent', () {
      expect(indentAtNodeRowStart(quotedVerse), isNotEmpty);
    });

    test('a verse that prose quotes goes on with no indent', () {
      expect(
        indentAtNodeRowStart(
          _segment(
            18,
            'saxum',
            node: 'quoted verse',
            piece: 'chapter 1',
            editionLabel: null,
            startsNodeRow: false,
          ),
        ),
        isEmpty,
      );
    });

    test('a numbered verse starts its line at the margin', () {
      expect(
        indentAtNodeRowStart(_segment(17, 'Ranae', node: 'next verse', piece: 'poem 1')),
        isEmpty,
      );
    });

    test('a paragraph under a blockquote starts its line with an indent', () {
      expect(indentAtNodeRowStart(quotedParagraph), isNotEmpty);
    });

    test("a paragraph under a blockquote that goes on at a page's top has no indent", () {
      expect(
        indentAtNodeRowStart(
          _paragraph(
            18,
            'Macedonum',
            node: 'quoted paragraph',
            piece: 'chapter 1',
            startsNodeRow: false,
            isUnderBlockquote: true,
          ),
        ),
        isEmpty,
      );
    });

    test('the paragraph after a blockquote starts its line at the margin', () {
      expect(
        indentAtNodeRowStart(
          _paragraph(18, 'Valerius', node: 'next paragraph', piece: 'chapter 1'),
        ),
        isEmpty,
      );
    });

    test("a paragraph's words after a verse in an indented quote start a line with no indent", () {
      final verseEnd = _segment(
        18,
        'saxum',
        node: 'verse of the quote',
        piece: 'chapter 1',
        editionLabel: null,
        startsNodeRow: false,
        isUnderBlockquote: true,
      );
      final after = _paragraph(
        19,
        'inquit',
        node: 'quoted paragraph',
        piece: 'chapter 1',
        startsNodeRow: false,
        isUnderBlockquote: true,
      );

      expect((lineBreaksBefore(verseEnd, after), indentAtNodeRowStart(after)), (1, ''));
    });
  });
}
