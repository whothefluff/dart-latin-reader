import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';

import 'custom_adaptive_scaffold/breakpoints.dart';

@immutable
class const GridSlot({
  required final int row,
  required final int col,
  required final Widget child,
});

class const ResponsiveCoordinateGrid({
  super.key,
  required final List<GridSlot> slots,
  // Breakpoint scaffold uses to extend the rail (labels next to icons)
  final Breakpoint twoColumnBreakpoint = Breakpoints.mediumLargeAndUp,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) {
    final twoColumns = twoColumnBreakpoint.isActive(context);
    final numColumns = twoColumns ? 2 : 1;
    final spacing = twoColumnBreakpoint.spacing;
    final sorted = [...slots]
      ..sort((a, b) {
        final r = a.row.compareTo(b.row);
        return r != 0 ? r : a.col.compareTo(b.col);
      });
    if (numColumns == 1) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: sorted.map((s) => s.child).toList(),
      );
    } else {
      final columns = sorted.fold(
        List<List<Widget>>.generate(numColumns, (_) => []),
        (columnAccumulator, slot) {
          columnAccumulator[(slot.col - 1).clamp(0, numColumns - 1)].add(slot.child);
          return columnAccumulator;
        },
      );
      final rowChildren = columns
          .expandIndexed(
            (i, column) => [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: column,
                ),
              ),
              if (i < numColumns - 1) SizedBox(width: spacing),
            ],
          )
          .toList();
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: rowChildren,
      );
    }
  }

  //
}
