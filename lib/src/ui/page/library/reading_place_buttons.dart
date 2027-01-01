import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/library/reading_places_api.dart';
import '../../../component/library/reading_start_api.dart';
import '../../../component/library/work_contents_api.dart';
import '../../../component/settings/library_settings_api.dart';
import '../../router/config.dart';
import '../../widget/show_error.dart';
import '../../widget/show_loading.dart';

const double heightOfAChip = 32;

const double _lowestHeightOfAShape = 28;

const double touchHeightUnderTheLastButton = kMinInteractiveDimension - _lowestHeightOfAShape;

const double touchWidthAfterAPlaceButton = kMinInteractiveDimension - heightOfAChip;

const double _labelInset = 16;

const double _gapBeforeTheLine = 8;

const _cornerOfAChip = Radius.circular(8);

const chipSizedButtonStyle = ButtonStyle(
  minimumSize: WidgetStatePropertyAll(Size(0, heightOfAChip)),
  padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: _labelInset)),
  shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: .all(_cornerOfAChip))),
  // A desktop's default has no touch area around the button
  tapTargetSize: MaterialTapTargetSize.padded,
  // A desktop's default is lower than a chip
  visualDensity: .standard,
);

/// The buttons to a work's reading places, the main one first.
class const ReadingPlaceButtons({
  super.key,
  required final String workId,
  required final String permanentWorkId,
  required final int lastIndex,
  required final ReadingPlaces places,
}) extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) {
    final lastVerseStart = readingStartProvider(workId, lastIndex);
    // A cut of the edition can leave the last visit past the text, or on the period at its end
    final lastVisitStart = places.lastVisitedPageStart >= lastIndex
        ? ref.watch(lastVerseStart)
        : AsyncData(places.lastVisitedPageStart);
    final librarySettings =
        ref.watch(librarySettingsProvider).value ?? const LibrarySettings.defaults();
    return lastVisitStart.when(
      data: (start) => IntrinsicWidth(
        child: Column(
          crossAxisAlignment: .stretch,
          children: _buttons(
            lastVisitStart: start,
            mainPlace: librarySettings.mainReadingPlace,
          ),
        ),
      ),
      loading: showLoading,
      error: showError(ref, lastVerseStart),
    );
  }

  List<_PlaceButton> _buttons({required int lastVisitStart, required ReadingPlace mainPlace}) {
    final progressStart = places.progress?.first;
    return progressStart == null || progressStart == lastVisitStart
        ? [_onlyButton(lastVisitStart)]
        : switch (mainPlace) {
            ReadingPlace.lastVisit => [
              _lastVisitButton(lastVisitStart, isMain: true),
              _progressButton(progressStart, isMain: false),
            ],
            ReadingPlace.progress => [
              _progressButton(progressStart, isMain: true),
              _lastVisitButton(lastVisitStart, isMain: false),
            ],
          };
  }

  _PlaceButton _onlyButton(int start) => _PlaceButton(
    workId: workId,
    permanentWorkId: permanentWorkId,
    place: .onlyPlace,
    start: start,
    isMain: true,
    placesLeftOnceForgotten: null,
  );

  _PlaceButton _lastVisitButton(int start, {required bool isMain}) => _PlaceButton(
    workId: workId,
    permanentWorkId: permanentWorkId,
    place: .lastVisit,
    start: start,
    isMain: isMain,
    placesLeftOnceForgotten: places.withoutLastVisit(),
  );

  _PlaceButton _progressButton(int start, {required bool isMain}) => _PlaceButton(
    workId: workId,
    permanentWorkId: permanentWorkId,
    place: .progress,
    start: start,
    isMain: isMain,
    placesLeftOnceForgotten: places.withoutProgress(),
  );

  //
}

enum _Place({
  required final String _label,
  required final String _separatorFromReference,
  required final String nameInASentence,
  required final String consequenceOfTheLoss,
}) {
  onlyPlace(
    label: 'Continue',
    separatorFromReference: ' at ',
    nameInASentence: 'your place',
    consequenceOfTheLoss: "You'll start from the beginning.",
  ),
  lastVisit(
    label: 'Last visit',
    separatorFromReference: ': ',
    nameInASentence: 'your last visit',
    consequenceOfTheLoss: "This won't affect your reading progress.",
  ),
  progress(
    label: 'Reading progress',
    separatorFromReference: ': ',
    nameInASentence: 'your reading progress',
    consequenceOfTheLoss: "This won't affect your last visit.",
  ),
  ;

  String labelWith(String? reference) =>
      reference == null ? _label : '$_label$_separatorFromReference$reference';
}

/// Shrinks the labels of [buttons] in a narrow room, and never their touch areas.
class const PlaceButtonsWithLabelsToFit({
  super.key,
  required final ReadingPlaceButtons buttons,
}) extends StatelessWidget {
  //
  static const double _labelSize = 14;

  static const double _smallestSizeOfMaterialsLabels = 11;

  // 'Reading progress: 2.25.1' in Roboto, and 3 pixels for its letter spacing, the same at any size
  static const double _widthOfAUsualLabel = 162;

  static const double _widthBesideTheLabel =
      _labelInset + _gapBeforeTheLine + _SplitButton.lineWidth + kMinInteractiveDimension;

  @override
  Widget build(context) => LayoutBuilder(
    builder: (context, constraints) {
      final scaleToFit = (constraints.maxWidth - _widthBesideTheLabel) / _widthOfAUsualLabel;
      final scale = scaleToFit.clamp(_smallestSizeOfMaterialsLabels / _labelSize, 1);
      final mediaQuery = MediaQuery.of(context);
      return MediaQuery(
        data: mediaQuery.copyWith(
          textScaler: TextScaler.linear(
            mediaQuery.textScaler.scale(_labelSize) / _labelSize * scale,
          ),
        ),
        child: buttons,
      );
    },
  );
  //
}

class const _PlaceButton({
  required final String workId,
  required final String permanentWorkId,
  required final _Place place,
  required final int start,
  required final bool isMain,
  required final ReadingPlaces? placesLeftOnceForgotten,
}) extends ConsumerWidget {
  //
  static const double _gapBetweenTwoShapes = 8;

  @override
  Widget build(context, ref) {
    final firstToken = ref.watch(workContentsProvider(workId, start, start)).value?.first;
    final isFirst = isMain;
    final isLast = !isMain || place == _Place.onlyPlace;
    return _SplitButton(
      touchPadding: EdgeInsets.only(
        top: isFirst ? kMinInteractiveDimension - _lowestHeightOfAShape - _gapBetweenTwoShapes : 0,
        right: touchWidthAfterAPlaceButton,
        bottom: isLast ? touchHeightUnderTheLastButton : _gapBetweenTwoShapes,
      ),
      isSolid: isMain,
      label: place.labelWith(firstToken?.sourceReference),
      labelTooltip: 'Open at ${place.nameInASentence}',
      onLabelPressed: () async => await ReaderRoute(
        workId,
        startingPoint: start,
        savesReadingPlaces: true,
      ).push<void>(context),
      closeTooltip: 'Forget ${place.nameInASentence}',
      onClosePressed: () async => await _forgetOnceConfirmed(context, ref),
    );
  }

  Future<void> _forgetOnceConfirmed(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(readingPlacesProvider(permanentWorkId).notifier);
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Forget ${place.nameInASentence}?'),
        content: Text(place.consequenceOfTheLoss),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Forget')),
        ],
      ),
    );
    if (isConfirmed ?? false) {
      await notifier.updatePlaces(placesLeftOnceForgotten);
    }
  }

  //
}

/// One shape with two buttons, a label and an ✕, and a thin line between them.
class const _SplitButton({
  required final EdgeInsets touchPadding,
  required final bool isSolid,
  required final String label,
  required final String labelTooltip,
  required final VoidCallback onLabelPressed,
  required final String closeTooltip,
  required final VoidCallback onClosePressed,
}) extends StatelessWidget {
  //
  static const double lineWidth = 1;

  @override
  Widget build(context) {
    final colors = ColorScheme.of(context);
    final foreground = isSolid ? colors.onPrimary : colors.primary;
    return Stack(
      children: [
        Positioned.fill(
          child: Padding(
            padding: touchPadding,
            child: DecoratedBox(decoration: _shape(colors)),
          ),
        ),
        // A Material of its own, because the shape would cover the ink of the card's
        Material(
          type: MaterialType.transparency,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: kMinInteractiveDimension),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: .stretch,
                children: [
                  Expanded(child: _labelPart(context, foreground)),
                  VerticalDivider(
                    width: lineWidth,
                    thickness: lineWidth,
                    indent: touchPadding.top,
                    endIndent: touchPadding.bottom,
                    color: isSolid ? foreground.withValues(alpha: 0.4) : colors.outline,
                  ),
                  _closePart(foreground),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  ShapeDecoration _shape(ColorScheme colors) => ShapeDecoration(
    color: isSolid ? colors.primary : null,
    shape: RoundedRectangleBorder(
      borderRadius: const .all(_cornerOfAChip),
      side: isSolid ? BorderSide.none : BorderSide(color: colors.outline),
    ),
  );

  Widget _labelPart(BuildContext context, Color foreground) => _part(
    tooltip: labelTooltip,
    onPressed: onLabelPressed,
    touchPadding: touchPadding.copyWith(right: 0),
    borderRadius: const .horizontal(left: _cornerOfAChip),
    foreground: foreground,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(_labelInset, 6, _gapBeforeTheLine, 6),
      child: Align(
        alignment: .centerLeft,
        child: Text(
          label,
          style: TextTheme.of(context).labelLarge?.copyWith(color: foreground),
        ),
      ),
    ),
  );

  Widget _closePart(Color foreground) => _part(
    tooltip: closeTooltip,
    onPressed: onClosePressed,
    touchPadding: touchPadding,
    borderRadius: const .horizontal(right: _cornerOfAChip),
    foreground: foreground,
    child: SizedBox(
      width: heightOfAChip,
      child: Icon(Icons.close, size: 18, color: foreground),
    ),
  );

  Widget _part({
    required String tooltip,
    required VoidCallback onPressed,
    required EdgeInsets touchPadding,
    required BorderRadius borderRadius,
    required Color foreground,
    required Widget child,
  }) => Semantics(
    container: true,
    button: true,
    child: Tooltip(
      message: tooltip,
      child: _InsetInkWell(
        touchPadding: touchPadding,
        onTap: onPressed,
        borderRadius: borderRadius,
        overlayColor: TextButton.styleFrom(foregroundColor: foreground).overlayColor,
        child: Padding(padding: touchPadding, child: child),
      ),
    ),
  );

  //
}

/// An [InkWell] with a touch area that goes past its ink by [touchPadding].
class const _InsetInkWell({
  required final EdgeInsets touchPadding,
  super.onTap,
  super.borderRadius,
  super.overlayColor,
  super.child,
}) extends InkWell {
  //
  @override
  RectCallback getRectCallback(RenderBox referenceBox) =>
      () => touchPadding.deflateRect(Offset.zero & referenceBox.size);
  //
}
