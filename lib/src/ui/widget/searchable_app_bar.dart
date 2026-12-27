import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'keyboard_closing_search_bar.dart';
import 'search_results.dart';

class SearchableAppBar({
  super.key,
  final VoidCallback? onFilterPressed,
  final String? searchHintText,
  required final FutureOr<Iterable<Widget>> Function(BuildContext, SearchController)
  searchSuggestionsBuilder,
  required final VoidCallback onSortPressed,
  required final VoidCallback onSettingsPressed,
  List<Widget> extraActions = const [],
}) extends AppBar {
  this
    : super(
        leading: onFilterPressed != null
            ? IconButton(icon: const Icon(Icons.filter_list), onPressed: onFilterPressed)
            : null,
        title: Row(
          children: [
            Expanded(
              child: KeyboardClosingSearchBar(
                barHintText: searchHintText,
                viewBuilder: searchResultsView,
                suggestionsBuilder: searchSuggestionsBuilder,
              ),
            ),
          ],
        ),
        actions: [
          ...extraActions,
          IconButton(icon: const Icon(Icons.sort), onPressed: onSortPressed),
          const VerticalDivider(),
          IconButton(icon: const Icon(Icons.settings), onPressed: onSettingsPressed),
        ],
      );

  //
}
