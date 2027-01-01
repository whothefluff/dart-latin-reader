import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../component/library/reading_places_api.dart';
import '../../../component/library/work_details_api.dart';
import '../../router/config.dart';
import '../../widget/custom_adaptive_scaffold/adaptive_scaffold.dart';
import '../../widget/page_scaffold.dart';
import '../../widget/show_error.dart';
import '../../widget/show_loading.dart';
import 'reading_place_buttons.dart';

class const WorkDetailsPage(
  /// The id of any edition of the work
  final String workId, {
  super.key,

  /// The author's ID, **if** this page was opened from that author's details page
  final String? underAuthor,
}) extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) {
    final workDetailsAsync = ref.watch(workDetailsProvider(workId));
    return SafeBodyScaffold(
      appBar: AppBar(
        title: workDetailsAsync.maybeWhen(
          data: (workDetails) => Text(workDetails.name),
          orElse: () => const Text('Work details'),
        ),
      ),
      body: workDetailsAsync.when(
        data: (workDetails) => ref
            .watch(readingPlacesProvider(workDetails.permanentId))
            .when(
              data: (readingPlaces) => ListView(
                children: [
                  BookThingy(
                    id: workDetails.id,
                    permanentId: workDetails.permanentId,
                    title: workDetails.name,
                    lastIndex: workDetails.lastIndex,
                    readingPlaces: readingPlaces?.withoutFinishedProgress(workDetails.lastIndex),
                    numberOfWords: workDetails.numberOfWords,
                    authorId: workDetails.authorId,
                    authorName: workDetails.authorName,
                    underAuthor: underAuthor,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        RichText(
                          text: TextSpan(
                            text: workDetails.about,
                            style: DefaultTextStyle.of(context).style,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              loading: showLoading,
              error: showError(ref, readingPlacesProvider(workDetails.permanentId)),
            ),
        loading: showLoading,
        error: showError(ref, workDetailsProvider(workId)),
      ),
    );
  }

  //
}

class const BookThingy({
  super.key,
  required final String id,
  required final String permanentId,
  required final String title,
  required final int lastIndex,
  required final ReadingPlaces? readingPlaces,
  required final int numberOfWords,
  required final String? authorId,
  required final String? authorName,

  /// If this is the work's author, 'Go to author' goes back to their page
  /// instead of opening a new one
  required final String? underAuthor,
}) extends StatelessWidget {
  //
  static const double _gap = 16;

  static const double _inkPastTheLabelToAuthor = 8;

  @override
  Widget build(context) => Padding(
    padding: const EdgeInsets.all(8.0),
    child: Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24 - touchWidthAfterAPlaceButton, 12),
        child: LayoutBuilder(
          builder: (context, constraints) => _coverAndButtons(
            context,
            widthOfTheCoversThird:
                (constraints.maxWidth - touchWidthAfterAPlaceButton - 2 * _gap) / 3,
          ),
        ),
      ),
    ),
  );

  Widget _coverAndButtons(BuildContext context, {required double widthOfTheCoversThird}) {
    final cover = PseudoCover(
      width: min(200, widthOfTheCoversThird),
      bookTitle: title,
      bookAuthor: authorName,
    );
    return Row(
      crossAxisAlignment: .start,
      spacing: _gap - _inkPastTheLabelToAuthor,
      children: [
        SizedBox(
          width: widthOfTheCoversThird,
          child: Center(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                cover,
                _footnote(context, '$numberOfWords words'),
              ],
            ),
          ),
        ),
        Expanded(
          child: ConstrainedBox(
            // The shape of the last button ends level with the cover, and its touch area goes past both
            constraints: BoxConstraints(minHeight: cover.height + touchHeightUnderTheLastButton),
            child: Column(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: .start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: _spaceOverTheButtonToAuthor(cover)),
                  child: _toAuthorButton(context),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: _inkPastTheLabelToAuthor),
                  child: _placeButtons() ?? _readButton(context),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _footnote(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(left: kMaterialPadding * 2, top: kMaterialPadding * 2),
    child: Text(
      text,
      style: TextTheme.of(
        context,
      ).labelSmall?.copyWith(color: ColorScheme.of(context).onSurfaceVariant),
    ),
  );

  double _spaceOverTheButtonToAuthor(PseudoCover cover) =>
      max(0, (cover.heightOfTheAuthorsPart - kMinInteractiveDimension) / 2);

  Widget _readButton(BuildContext context) => Padding(
    padding: const EdgeInsets.only(
      bottom: touchHeightUnderTheLastButton - (kMinInteractiveDimension - heightOfAChip) / 2,
    ),
    child: FilledButton(
      style: chipSizedButtonStyle,
      onPressed: () async => await ReaderRoute(id, savesReadingPlaces: true).push<void>(context),
      child: const Text('Read'),
    ),
  );

  TextButton? _toAuthorButton(BuildContext context) => switch (authorId) {
    final authorId? => TextButton(
      style: chipSizedButtonStyle.copyWith(
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: _inkPastTheLabelToAuthor),
        ),
      ),
      onPressed: () async {
        if (authorId == underAuthor) {
          context.pop();
        } else {
          await AuthorDetailsRoute(authorId).push<void>(context);
        }
      },
      child: const Text('Go to author'),
    ),
    null => null,
  };

  PlaceButtonsWithLabelsToFit? _placeButtons() => switch (readingPlaces) {
    final readingPlaces? => PlaceButtonsWithLabelsToFit(
      buttons: ReadingPlaceButtons(
        workId: id,
        permanentWorkId: permanentId,
        lastIndex: lastIndex,
        places: readingPlaces,
      ),
    ),
    null => null,
  };
  //
}

class const PseudoCover({
  super.key,
  required final double width,
  required final String bookTitle,
  required final String? bookAuthor,
}) extends StatelessWidget {
  //
  static const proportion = (2, 3);

  double get height => width * proportion.$2 / proportion.$1;

  double get heightOfTheAuthorsPart => height * proportion.$1 / (proportion.$1 + proportion.$2);

  @override
  Widget build(context) {
    final themeColor = ColorScheme.of(context);
    final upper = Expanded(
      flex: proportion.$1,
      child: Container(
        color: themeColor.primary,
        padding: const EdgeInsets.all(8),
        child: Center(
          child: Text(
            bookAuthor ?? 'Unknown',
            style: TextStyle(color: themeColor.onPrimary),
            textAlign: .center,
          ),
        ),
      ),
    );
    final lower = Expanded(
      flex: proportion.$2,
      child: Container(
        color: themeColor.secondary,
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Text(
            bookTitle,
            style: TextStyle(color: themeColor.onSecondary),
            textAlign: .center,
          ),
        ),
      ),
    );
    return SizedBox(
      width: width,
      height: height,
      child: Column(
        children: [
          upper,
          lower,
        ],
      ),
    );
  }

  //
}
