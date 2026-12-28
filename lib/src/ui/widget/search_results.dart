import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderBase;
import 'package:material_ui/material_ui.dart';

import 'show_error.dart';
import 'show_loading.dart';

/// The results of one search in a search view
///
/// It's a sliver, laid out by [searchResultsView].
/// A search view can show several, and each one loads and fails on its own
class const SearchResults<T>({
  super.key,
  required final ProviderBase<AsyncValue<T>> provider,

  // Contravariant in T.
  // Safe because this field is only read through this instance, with its original T
  required final Iterable<Widget> Function(T found) _tiles,
}) extends ConsumerWidget {
  //
  @override
  Widget build(context, ref) => ref
      .watch(provider)
      .when(
        data: (found) => SliverList.list(children: _tiles(found).toList()),
        loading: () => SliverToBoxAdapter(child: showLoading()),
        error: (e, stack) => SliverToBoxAdapter(child: showError(ref, provider)(e, stack)),
      );
  //
}

/// A search view's list of the slivers that its suggestions builder returns
///
/// [SearchAnchor]'s own list takes finished tiles, so its builder would have to await the search,
/// and it can't build them again for a Retry. Returning [SearchResults] right away avoids both,
/// and this list lays them out lazily.
/// It ends above the on-screen keyboard, and it's padded at the bottom for the system bars.
Widget searchResultsView(Iterable<Widget> results) => Builder(
  builder: (context) => Padding(
    padding: MediaQuery.viewInsetsOf(context),
    child: CustomScrollView(
      slivers: [
        ...results,
        SliverPadding(padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom)),
      ],
    ),
  ),
);
