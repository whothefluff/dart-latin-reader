"""Writes lib/src/core/fonts_for_macronized_latin.dart: the families of google_fonts that draw every macron vowel right,
without the ones whose Latin another family draws as well or better.

Usage, with uharfbuzz and fonttools installed, and after `flutter pub get`:
    python3 tool/generate_fonts_for_macronized_latin.py <checkout of github.com/google/fonts>
"""
import argparse
import hashlib
import json
import re
import string
import subprocess
from concurrent.futures import ThreadPoolExecutor
from functools import lru_cache
from itertools import accumulate
from pathlib import Path
from typing import Dict, FrozenSet, Iterable, List, NamedTuple, Optional, Tuple
from urllib.parse import urlparse
from urllib.request import url2pathname, urlopen

import uharfbuzz as hb
from fontTools.pens.areaPen import AreaPen
from fontTools.pens.recordingPen import RecordingPen

READER = Path(__file__).resolve().parents[1]
FONT_LIST = READER / 'lib' / 'src' / 'core' / 'fonts_for_macronized_latin.dart'
BUNDLED_FONTS = READER / 'assets' / 'google_fonts'
DOWNLOADS = READER / '.dart_tool' / 'google_fonts_files'

MACRON = '\u0304'
BREVE = '\u0306'
ICTUS = '\u0301'
#: Without a capital Y: Latin writes an H before a Greek one
VOWELS = 'aeiouyAEIOU'
MACRON_VOWELS = [vowel + MACRON for vowel in VOWELS]
MARKED_VOWELS = [vowel + marks for marks in (MACRON, BREVE, ICTUS, MACRON + ICTUS) for vowel in VOWELS]
LETTER_PAIRS = [first + second for first in string.ascii_letters for second in string.ascii_letters]
#: The weights of the text styles on the reader's page
PAGE_WEIGHTS = (400, 500)
#: In the names of the bundled files, from 100 to 900
WEIGHT_NAMES = ('Thin', 'ExtraLight', 'Light', 'Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold', 'Black')

UNITS_PER_EM = 10_000
#: Two drawings of one letter differ by this much between releases of one design
SAME_LETTER_TOLERANCE = UNITS_PER_EM // 50
#: A macron may touch its letter: some calligraphic ones do by design
MARK_OVERLAP_TOLERANCE = UNITS_PER_EM // 20
#: Releases of one design differ in a few pairs of their kerning
PAIRS_OUT_OF_TOLERANCE_ALLOWED = len(LETTER_PAIRS) // 100

#: Google's subsets that say nothing of a script outside the European ones
GENERAL_SUBSETS = frozenset({
    'braille', 'cyrillic', 'cyrillic-ext', 'greek', 'greek-ext', 'latin', 'latin-ext', 'math', 'menu', 'symbols',
    'symbols2', 'vietnamese',
})


class Ink(NamedTuple):
    left: int
    bottom: int
    right: int
    top: int


class Glyph(NamedTuple):
    id: int
    ink: Ink
    outline: Tuple[object, ...]


class Variant(NamedTuple):
    weight: int
    style: str
    sha256: str
    length: int


class Font:
    """A font file, with every measure in the same units per em"""

    def __init__(self, path: Path) -> None:
        self.path = path
        self._font = hb.Font(hb.Face(hb.Blob.from_file_path(str(path))))
        self._font.scale = (UNITS_PER_EM, UNITS_PER_EM)

    @lru_cache(maxsize=None)
    def glyphs(self, text: str) -> Tuple[Glyph, ...]:
        """The glyphs with ink that draw the text, in their places"""
        shaped = self._shaped(text)
        starts = accumulate((position.x_advance for position in shaped.glyph_positions), initial=0)
        placed = [
            Glyph(info.codepoint, self._ink(info.codepoint, start + position.x_offset, position.y_offset),
                  self._outline(info.codepoint))
            for info, position, start in zip(shaped.glyph_infos, shaped.glyph_positions, starts)
        ]
        return tuple(glyph for glyph in placed if glyph.outline)

    @lru_cache(maxsize=None)
    def width(self, text: str) -> int:
        return sum(position.x_advance for position in self._shaped(text).glyph_positions)

    @lru_cache(maxsize=None)
    def letter_measures(self, letter: str) -> Tuple[float, ...]:
        area = AreaPen()
        for glyph in self.glyphs(letter):
            self._font.draw_glyph_with_pen(glyph.id, area)
        return (*_ink_around(self.glyphs(letter)), self.width(letter), abs(area.value) ** 0.5)

    def lacks(self, text: str) -> bool:
        glyphs = self._shaped(text).glyph_infos
        return any(glyph.codepoint == 0 for glyph in glyphs) or not self.glyphs(text)

    def _shaped(self, text: str) -> hb.Buffer:
        buffer = hb.Buffer()
        buffer.add_str(text)
        buffer.guess_segment_properties()
        hb.shape(self._font, buffer)
        return buffer

    def _ink(self, glyph_id: int, x: int, y: int) -> Ink:
        extents = self._font.get_glyph_extents(glyph_id)
        return Ink(x + extents.x_bearing, y + extents.y_bearing + extents.height,
                   x + extents.x_bearing + extents.width, y + extents.y_bearing)

    @lru_cache(maxsize=None)
    def _outline(self, glyph_id: int) -> Tuple[object, ...]:
        pen = RecordingPen()
        self._font.draw_glyph_with_pen(glyph_id, pen)
        return tuple(pen.value)


class Family(NamedTuple):
    name: str
    font_by_page_weight: Dict[int, Font]
    #: The page's weights with a file of their own, where google_fonts gives the closest file for the others
    own_weights: FrozenSet[int]
    subsets: FrozenSet[str]
    primary_script: Optional[str]


def _ink_around(glyphs: Iterable[Glyph]) -> Ink:
    inks = [glyph.ink for glyph in glyphs]
    return Ink(min(ink.left for ink in inks), min(ink.bottom for ink in inks), max(ink.right for ink in inks),
               max(ink.top for ink in inks))


def _outlines(font: Font, text: str) -> List[Tuple[object, ...]]:
    return [glyph.outline for glyph in font.glyphs(text)]


def _draws_a_small_letter_as_its_capital(font: Font, marked_vowel: str) -> bool:
    capital = marked_vowel.upper()
    return (marked_vowel != capital and _outlines(font, marked_vowel) == _outlines(font, capital)
            and _outlines(font, marked_vowel[0]) != _outlines(font, capital[0]))


def _keeps_the_dot_under_the_mark(font: Font, marked_vowel: str) -> bool:
    return (marked_vowel[0] == 'i' and _outlines(font, 'i') != _outlines(font, 'ı')
            and len(font.glyphs(marked_vowel)) > 1 and _outlines(font, marked_vowel)[:1] == _outlines(font, 'i'))


def _has_each_mark_over_its_letter(font: Font, marked_vowel: str) -> bool:
    letter, *marks = [glyph.ink for glyph in font.glyphs(marked_vowel)]
    return all(letter.left <= (mark.left + mark.right) / 2 <= letter.right
               and mark.bottom >= below.top - MARK_OVERLAP_TOLERANCE
               for below, mark in zip([letter, *marks], marks))


def draws_right(font: Font, marked_vowel: str) -> bool:
    return (not font.lacks(marked_vowel)
            and _outlines(font, marked_vowel) != _outlines(font, marked_vowel[0])
            and not _draws_a_small_letter_as_its_capital(font, marked_vowel)
            and not _keeps_the_dot_under_the_mark(font, marked_vowel)
            and _has_each_mark_over_its_letter(font, marked_vowel))


def draws_every_macron_vowel_right(family: Family) -> bool:
    return all(draws_right(font, vowel) for font in family.font_by_page_weight.values() for vowel in MACRON_VOWELS)


def _has_the_letters_of(font: Font, other: Font) -> bool:
    return all(abs(measure - other_measure) <= SAME_LETTER_TOLERANCE
               for letter in string.ascii_letters
               for measure, other_measure in zip(font.letter_measures(letter), other.letter_measures(letter)))


def _has_the_kerning_of(font: Font, other: Font) -> bool:
    out_of_tolerance = [pair for pair in LETTER_PAIRS
                        if abs(font.width(pair) - other.width(pair)) > SAME_LETTER_TOLERANCE]
    return len(out_of_tolerance) <= PAIRS_OUT_OF_TOLERANCE_ALLOWED


def _marks_vowels_as_well_as(font: Font, other: Font) -> bool:
    return all(draws_right(font, vowel) or not draws_right(other, vowel) for vowel in MARKED_VOWELS)


def stands_in_for(family: Family, other: Family) -> bool:
    """Whether the family draws the other one's Latin letters, with marks and weights at least as good"""
    fonts = [(family.font_by_page_weight[weight], other.font_by_page_weight[weight]) for weight in other.own_weights]
    return (family.own_weights >= other.own_weights
            and all(_has_the_letters_of(*pair) for pair in fonts)
            and all(_has_the_kerning_of(*pair) for pair in fonts)
            and all(_marks_vowels_as_well_as(*pair) for pair in fonts))


def _is_for_another_script(family: Family) -> bool:
    return not family.subsets <= GENERAL_SUBSETS


def _most_general_first(family: Family) -> Tuple[bool, bool, int, int, str]:
    return (_is_for_another_script(family), family.primary_script not in (None, 'Latn'),
            -len(family.subsets & GENERAL_SUBSETS), len(family.name.split()), family.name)


def without_duplicates_for_other_scripts(families: List[Family]) -> List[Family]:
    kept: List[Family] = []
    for family in sorted(families, key=_most_general_first):
        if not (_is_for_another_script(family) and any(stands_in_for(general, family) for general in kept)):
            kept.append(family)
    return kept


def _root_of_the_google_fonts_package() -> Path:
    config = json.loads((READER / '.dart_tool' / 'package_config.json').read_text(encoding='utf-8'))
    [root] = [package['rootUri'] for package in config['packages'] if package['name'] == 'google_fonts']
    return Path(url2pathname(urlparse(root).path))


def variants_by_family(google_fonts: Path) -> Dict[str, List[Variant]]:
    """The variants of each family in the package's own table, in its order, with the file that it expects for each"""
    source = (google_fonts / 'lib' / 'src' / 'google_fonts_lite.dart').read_text(encoding='utf-8')
    entries = re.findall(r'^    ([\'"])([^\n]*)\1: \{\n(.*?)^    \},$', source, re.MULTILINE | re.DOTALL)
    return {
        name.replace("\\'", "'"): [
            Variant(int(weight), style, sha256, int(length)) for weight, style, sha256, length in re.findall(
                r"FontWeight\.w(\d+),\s*fontStyle: FontStyle\.(\w+),\s*\): "
                r"const GoogleFontsFile\(\s*'(\w+)',\s*(\d+)", variants)
        ]
        for _, name, variants in entries
    }


def _closest(variants: List[Variant], weight: int) -> Variant:
    """The variant that google_fonts takes for a weight that it lacks, by its own scores"""
    return min(variants, key=lambda variant: abs(variant.weight - weight) // 100 + 2 * (variant.style == 'italic'))


def _values(metadata: str, field: str) -> List[str]:
    return re.findall(rf'^ *{field}: "?(.*?)"?(?: #.*)?$', metadata, re.MULTILINE)


def _bundled_file(family_name: str, variant: Variant) -> Path:
    return BUNDLED_FONTS / f"{family_name.replace(' ', '')}-{WEIGHT_NAMES[variant.weight // 100 - 1]}.ttf"


def _pinned_file(variant: Variant) -> Path:
    """The variant's file from Google's server, downloaded once"""
    path = DOWNLOADS / f'{variant.sha256}.ttf'
    if not path.exists():
        with urlopen(f'https://fonts.gstatic.com/s/a/{variant.sha256}.ttf') as response:
            path.write_bytes(response.read())
    data = path.read_bytes()
    if (len(data), hashlib.sha256(data).hexdigest()) != (variant.length, variant.sha256):
        raise SystemExit(f"{path} isn't the file in google_fonts' table: delete it and start again")
    return path


def file_in_the_app(family_name: str, variant: Variant) -> Path:
    """The variant's file by google_fonts' own order: a bundled one comes before any download"""
    bundled = _bundled_file(family_name, variant)
    return bundled if bundled.exists() else _pinned_file(variant)


def read_family(name: str, directory: Path, variants: List[Variant]) -> Family:
    metadata = _metadata_in(directory)
    variant_by_weight = {weight: _closest(variants, weight) for weight in PAGE_WEIGHTS}
    return Family(
        name=name,
        font_by_page_weight={
            weight: Font(file_in_the_app(name, variant)) for weight, variant in variant_by_weight.items()
        },
        own_weights=frozenset(weight for weight, variant in variant_by_weight.items() if variant.weight == weight),
        subsets=frozenset(_values(metadata, 'subsets')),
        primary_script=next(iter(_values(metadata, 'primary_script')), None),
    )


def _metadata_in(directory: Path) -> str:
    return (directory / 'METADATA.pb').read_text(encoding='utf-8')


def _directories_by_family(checkout: Path) -> Dict[str, Path]:
    return {_values(_metadata_in(metadata.parent), 'name')[0]: metadata.parent
            for metadata in sorted(checkout.glob('*/*/METADATA.pb'))}


def read_families(checkout: Path, google_fonts: Path) -> List[Family]:
    """The families of the package with their scripts in google/fonts"""
    directories = _directories_by_family(checkout)
    families = {name: variants for name, variants in variants_by_family(google_fonts).items() if name in directories}
    DOWNLOADS.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor() as pool:
        return list(pool.map(read_family, families, [directories[name] for name in families], families.values()))


def _commit_of(checkout: Path) -> str:
    return subprocess.run(['git', '-C', str(checkout), 'rev-parse', 'HEAD'], check=True, capture_output=True,
                          text=True).stdout.strip()


def write_font_list(families: List[Family], checkout: Path, google_fonts: Path) -> None:
    names = '\n'.join(f"  '{name}'," for name in sorted(family.name for family in families))
    FONT_LIST.write_text(f'''\
// GENERATED FILE - DO NOT EDIT BY HAND
// Run `python3 tool/{Path(__file__).name} <google/fonts checkout>` to update this list.
// From the font files of {google_fonts.name},
// and from the scripts of google/fonts at {_commit_of(checkout)}.

/// The families of google_fonts with every macron vowel, each Latin design once.
const fontsForMacronizedLatin = {{
{names}
}};
''', encoding='utf-8', newline='\n')


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('checkout', type=Path)
    checkout = parser.parse_args().checkout
    google_fonts = _root_of_the_google_fonts_package()
    candidates = read_families(checkout, google_fonts)
    print(f'{len(candidates)} families of {google_fonts.name} are in google/fonts too')
    right = [family for family in candidates if draws_every_macron_vowel_right(family)]
    print(f'{len(right)} of them draw every macron vowel right')
    kept = without_duplicates_for_other_scripts(right)
    print(f'{len(kept)} of those are left without the duplicates for other scripts')
    write_font_list(kept, checkout, google_fonts)


if __name__ == '__main__':
    main()
