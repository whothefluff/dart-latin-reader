import 'package:collection/collection.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

/// Every page size offered, smallest first.
const pageSizes = [25, 50, 100, 250, 500];

/// Dropdown value of the "Custom…" entry (real page sizes are always positive)
const _customPageSize = -1;

/// A page size dropdown's entries:
/// - the [offered] sizes,
/// - [current] if it's another,
/// - and "Custom…"
Map<int, String> pageSizeLabels(
  Iterable<int> offered,
  int current,
  NumberFormat count,
) => {
  ...Map.fromEntries(
    _sizes(offered, current).map((size) => MapEntry(size, count.format(size))),
  ),
  _customPageSize: 'Custom…',
};

/// The size [picked] in [pageSizeLabels].
///
/// Null when the dialog is cancelled
Future<int?> pickPageSize(
  BuildContext context,
  int picked, {
  required int current,
  required String title,
}) async {
  final size = picked == _customPageSize
      ? await showDialog<int>(
          context: context,
          builder: (_) => _CustomPageSizeDialog(title: title, initial: current),
        )
      : picked;
  return size != null && size > 0 ? size : null;
}

List<int> _sizes(Iterable<int> offered, int current) =>
    {...offered, current}.sorted((a, b) => a - b);

/// Keeps its text controller alive until the dialog finishes closing
class _CustomPageSizeDialog extends StatefulWidget {
  const _CustomPageSizeDialog({
    required this.title,
    required this.initial,
  });

  final String title;
  final int initial;

  @override
  State<_CustomPageSizeDialog> createState() => _CustomPageSizeDialogState();
  //
}

class _CustomPageSizeDialogState extends State<_CustomPageSizeDialog> {
  //
  late final _controller = TextEditingController(text: '${widget.initial}');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(context) => AlertDialog(
    title: Text(widget.title),
    content: TextField(
      controller: _controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      autofocus: true,
      onSubmitted: (_) => _apply(),
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      FilledButton(onPressed: _apply, child: const Text('Apply')),
    ],
  );

  void _apply() => Navigator.pop(context, int.tryParse(_controller.text));

  //
}
