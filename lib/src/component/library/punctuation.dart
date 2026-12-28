/// Sentence-ending punctuation, + the colon, which can open a quote.
const sentenceBreakPunctSigns = ['.', '!', '?', ':'];

/// Punctuation that ends a sentence or clause, or closes a parenthesis or bracket.
const List<String> closingPunctSigns = [...sentenceBreakPunctSigns, ',', ';', ')', ']'];

const openingQuotationMarks = ['“', '‘'];
const closingQuotationMarks = ['”', '’'];
const apostrophe = "'";
const List<String> signsWithoutSpaceBefore = [
  ...closingPunctSigns,
  ...closingQuotationMarks,
  apostrophe,
];
const List<String> signsWithoutSpaceAfter = ['(', '[', ...openingQuotationMarks];

/// Returns `true` when [sign] and the words around it correspond to something like `locutu's`.
bool isContractionApostrophe(
  String sign, {
  required bool wordBeforeIsPrintedShort,
  required bool wordAfterIsPrintedShort,
}) => wordBeforeIsPrintedShort && sign == apostrophe && wordAfterIsPrintedShort;

const _hyphen = '-';

/// Returns `true` when [sign] and the word before it correspond to something like `ulti-`.
bool isDividedWordHyphen(String sign, {required bool wordBeforeIsPrintedShort}) =>
    wordBeforeIsPrintedShort && sign == _hyphen;

const _raisedPoint = '·';
final _greekScript = RegExp(r'\p{Script=Greek}', unicode: true);

/// Returns `true` when [sign] and [wordBefore] correspond to something like `ὀνομάζουσιν·`.
bool isGreekRaisedPoint(String sign, {required String wordBefore}) =>
    sign == _raisedPoint && _greekScript.hasMatch(wordBefore);
