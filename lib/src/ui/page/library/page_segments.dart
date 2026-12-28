import 'dart:math';

import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/library/punctuation.dart';
import '../../../component/library/semivowel_orthography.dart';
import '../../../component/library/subdivision_type.dart';
import '../../../component/library/work_contents_api.dart';

SemivowelOrthography semivowelOrthographyOf(
  WorkContentsSegment segment,
  SemivowelOrthography orthography,
) => segment.isNumeral || !segment.isLatin
    ? SemivowelOrthography.allVocalicConsonantal
    : orthography;

/// The acute that marks the ictus, written after the letter that it goes on.
const _ictusMark = '\u0301';

/// Returns one string for each stored character of [segment], as the text shows it: with or
/// without macrons, in [orthography], and with the acute of the ictus where the edition prints
/// one, when [showIctus] is set.
List<String> shownLetters(
  WorkContentsSegment segment,
  SemivowelOrthography orthography, {
  required bool showMacrons,
  required bool showIctus,
}) {
  final word = showMacrons ? segment.macronizedWord : segment.word;
  final ictusBitMask = showIctus ? segment.ictusBitMask : 0;
  return semivowelOrthographyOf(segment, orthography)
      .respellEach(word)
      .mapIndexed((i, letter) => ((ictusBitMask >> i) & 1) != 0 ? '$letter$_ictusMark' : letter)
      .toList();
}

/// Returns how many line breaks go before [segment], which comes after [previous].
///
/// The next word of a verse or title stays on the same line, and the next verse starts a new line.
/// Where one kind of block follows another, like the verses after a title, the new kind decides,
/// but a speech's paragraph starts on the line of its title
int lineBreaksBefore(WorkContentsSegment? previous, WorkContentsSegment segment) {
  final lineBreaks = _startsTheParagraphOfASpeech(previous, segment)
      ? 0
      : previous != null && segment.typ != previous.typ
      ? _lineBreaksBefore(segment.typ)
      : (segment.node != previous?.node ? 1 : 0);
  final pieceLineBreaks = _lineBreaksBefore(SubdivisionType.poem);
  return _belongsToAnotherPiece(previous, segment) ? max(lineBreaks, pieceLineBreaks) : lineBreaks;
}

/// A speech's tokens outside its blocks are its title's, so [previous] ends the speech's title
bool _startsTheParagraphOfASpeech(WorkContentsSegment? previous, WorkContentsSegment segment) =>
    previous?.typ == SubdivisionType.speech && segment.typ == SubdivisionType.paragraph;

/// Returns how many line breaks go before a block of [type] when the block before it is of
/// another kind.
int _lineBreaksBefore(SubdivisionType type) => switch (type) {
  SubdivisionType.book => 3,
  SubdivisionType.act => 3,
  SubdivisionType.oration => 3,
  SubdivisionType.prologue => 2,
  SubdivisionType.epilogue => 2,
  SubdivisionType.poem => 2,
  SubdivisionType.chapter => 2,
  SubdivisionType.scene => 2,
  SubdivisionType.letter => 2,
  SubdivisionType.section => 1,
  SubdivisionType.lineGroup => 1,
  SubdivisionType.speech => 1,
  SubdivisionType.title => 1,
  SubdivisionType.verse => 1,
  SubdivisionType.paragraph => 1,
};

const _twoEmSpaces = '\u2003\u2003';

String indentAtNodeRowStart(WorkContentsSegment segment) =>
    segment.startsNodeRow && _isNodeRowIndented(segment) ? _twoEmSpaces : '';

bool _isNodeRowIndented(WorkContentsSegment segment) =>
    segment.isUnderBlockquote || _isInQuotedVerse(segment);

bool _isInQuotedVerse(WorkContentsSegment segment) =>
    segment.typ == SubdivisionType.verse && segment.editionLabel == null;

/// Returns whether a space separates [segment] from [next].
bool isSpacedFromNext(
  WorkContentsSegment? previous,
  WorkContentsSegment segment,
  WorkContentsSegment? next,
) {
  final nextGoesRightAfter =
      next != null &&
      (signsWithoutSpaceBefore.any(next.word.startsWith) ||
          isGreekRaisedPoint(next.word, wordBefore: segment.word) ||
          isDividedWordHyphen(next.word, wordBeforeIsPrintedShort: segment.isPrintedShort));
  final endsWithOpeningSign = signsWithoutSpaceAfter.any(segment.word.endsWith);
  final joinsContraction = isContractionApostrophe(
    segment.word,
    wordBeforeIsPrintedShort: previous?.isPrintedShort ?? false,
    wordAfterIsPrintedShort: next?.isPrintedShort ?? false,
  );
  return !(nextGoesRightAfter || endsWithOpeningSign || joinsContraction);
}

/// Whether tokens of [type] introduce the text after them
bool _isHeadingType(SubdivisionType type) => switch (type) {
  (SubdivisionType.book ||
      SubdivisionType.prologue ||
      SubdivisionType.poem ||
      SubdivisionType.epilogue ||
      SubdivisionType.chapter ||
      SubdivisionType.section ||
      SubdivisionType.act ||
      SubdivisionType.scene ||
      SubdivisionType.letter ||
      SubdivisionType.oration ||
      SubdivisionType.speech ||
      SubdivisionType.title) =>
    true,
  SubdivisionType.lineGroup || SubdivisionType.verse || SubdivisionType.paragraph => false,
};

/// Whether nodes of [type] never break across pages
bool _isUnbreakableType(SubdivisionType type) =>
    type == SubdivisionType.verse || _isHeadingType(type);

/// Where a page of segments may start or end without splitting a unit or stranding a heading.
class const PageUnits(
  final WorkContentsSegments _segments,
) {
  //
  static const segmentsReadBeforeAnIndex = 2;

  int get _length => _segments.length;

  /// Moves [end] back to avoid splitting a unit or stranding a heading
  int settleEnd(int end) {
    final splitsUnit = _continuesPrevious(end + 1);
    final strandsHeading = end + 1 < _length && _isHeading(end);
    final unitStart = _unitStart(end);
    return (splitsUnit || strandsHeading) && unitStart > 0 ? settleEnd(unitStart - 1) : end;
  }

  /// Moves [start] forward to avoid splitting a unit or stranding a heading
  int settleStart(int start) {
    final splitsUnit = _continuesPrevious(start);
    final strandsHeading = start > 0 && _isHeading(start - 1);
    final nextUnit = _unitEnd(start) + 1;
    return (splitsUnit || strandsHeading) && nextUnit < _length ? settleStart(nextUnit) : start;
  }

  /// Moves [start] forward to avoid splitting a unit, and leaves it right after a heading
  int skipSplitUnit(int start) => _continuesPrevious(start) ? _unitEnd(start) + 1 : start;

  int _unitStart(int index) => _continuesPrevious(index) ? _unitStart(index - 1) : index;

  int _unitEnd(int index) => _continuesPrevious(index + 1) ? _unitEnd(index + 1) : index;

  /// Whether [index] belongs to the same unit as the segment before it
  bool _continuesPrevious(int index) =>
      index > 0 &&
      index < _length &&
      (_isUnbreakableType(_segments[index].typ)
          ? _segments[index - 1].node == _segments[index].node
          : _goesRightAfterPrevious(index));

  bool _goesRightAfterPrevious(int index) => !isSpacedFromNext(
    index > 1 ? _segments[index - 2] : null,
    _segments[index - 1],
    _segments[index],
  );

  bool _isHeading(int index) => _isHeadingType(_segments[index].typ);
  //
}

/// True when [segment] belongs to another poem, prologue, epilogue, chapter, scene or letter than
/// [previous], or to another book or oration when no such division holds them.
bool _belongsToAnotherPiece(WorkContentsSegment? previous, WorkContentsSegment segment) =>
    switch (previous?.piece) {
      final piece? => piece != segment.piece,
      null => false,
    };

/// A page's rendered text and its source segments.
@immutable
class PageSegments {
  /// [spans] and [segments] must have the same length and order.
  /// Each span's [TextSpan.text] contains only the line breaks and the indent before it;
  /// its children contain the segment's text.
  new(
    List<TextSpan> spans,
    Iterable<WorkContentsSegment> segments, {
    required bool showMacrons,
    required bool showIctus,
    required SemivowelOrthography semivowelOrthography,
  }) : this._(
         TextSpan(children: spans),
         List.unmodifiable(segments),
         Map.unmodifiable(Map.fromIterables(_textStartsOf(spans), segments)),
         showMacrons: showMacrons,
         showIctus: showIctus,
         semivowelOrthography: semivowelOrthography,
       );

  new _(
    this.text,
    this._segments,
    this._byTextStart, {
    required this.showMacrons,
    required this.showIctus,
    required this.semivowelOrthography,
  }) : _plainText = text.toPlainText();

  const new empty()
    : text = const TextSpan(text: ''),
      _plainText = '',
      _segments = const [],
      _byTextStart = const {},
      showMacrons = false,
      showIctus = false,
      semivowelOrthography = SemivowelOrthography.allVocalicConsonantal;

  /// The page's styled text.
  final TextSpan text;
  final String _plainText;
  final List<WorkContentsSegment> _segments;
  final Map<int, WorkContentsSegment> _byTextStart;
  final bool showMacrons;
  final bool showIctus;
  final SemivowelOrthography semivowelOrthography;

  /// Returns the segment whose full text is selected, or `null` if there is no exact match.
  /// Ignores surrounding whitespace.
  WorkContentsSegment? selectedSegment(TextSelection selection) {
    final selected = _selectedText(selection);
    final segment = _firstSelected(selected, selection);
    return segment != null && shownText(segment) == selected ? segment : null;
  }

  /// Returns the word whose full text is selected, an abbreviation selected with its period, or the
  /// two words of a selected contraction.
  List<WorkContentsSegment> selectedWords(TextSelection selection) {
    final word = selectedSegment(selection);
    return word != null ? [word] : _wordsSelectedOverSeveralSegments(selection);
  }

  /// Returns an abbreviation such as L. when it's selected with its period, the two words of a
  /// contraction such as locutu's when its full text is selected, or none.
  List<WorkContentsSegment> _wordsSelectedOverSeveralSegments(TextSelection selection) {
    final selected = _selectedText(selection);
    final first = _firstSelected(selected, selection);
    final fromTheFirst = _segments.skipWhile((segment) => segment != first).take(3).toList();
    return switch (fromTheFirst) {
      [final abbreviation, final period, ...]
          when abbreviation.isAbbreviation &&
              '${shownText(abbreviation)}${shownText(period)}' == selected =>
        [abbreviation],
      [final word, final sign, final next]
          when isContractionApostrophe(
                sign.word,
                wordBeforeIsPrintedShort: word.isPrintedShort,
                wordAfterIsPrintedShort: next.isPrintedShort,
              ) &&
              fromTheFirst.map(shownText).join() == selected =>
        [word, next],
      _ => const [],
    };
  }

  String _selectedText(TextSelection selection) =>
      selection.isValid && selection.end <= _plainText.length
      ? selection.textInside(_plainText).trim()
      : '';

  /// Returns the segment whose text starts where [selected] does, or `null`.
  WorkContentsSegment? _firstSelected(String selected, TextSelection selection) =>
      selected.isEmpty ? null : _byTextStart[_plainText.indexOf(selected, selection.start)];

  String shownText(WorkContentsSegment segment) => shownLetters(
    segment,
    semivowelOrthography,
    showMacrons: showMacrons,
    showIctus: showIctus,
  ).join();

  static Iterable<int> _textStartsOf(List<TextSpan> spans) {
    final spanStarts = spans.fold(
      <int>[0],
      (starts, span) => starts..add(starts.last + span.toPlainText().length),
    );
    return spans.mapIndexed((i, span) => spanStarts[i] + (span.text?.length ?? 0));
  }

  //
}
