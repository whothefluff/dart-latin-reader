import 'package:material_ui/material_ui.dart';

import 'choice_menu.dart';

/// Dropdown with the width of its widest label
class CompactDropdown<T> extends StatelessWidget {
  const CompactDropdown({
    super.key,
    required this.value,
    required this.labelsByValue,
    required ValueChanged<T>? onChanged,
  }) : _onChanged = onChanged;

  final T value;
  final Map<T, String> labelsByValue;

  /// Null disables the dropdown
  // Safe because this field is only read through this instance, with its original T
  // ignore: unsafe_variance
  final ValueChanged<T>? _onChanged;

  @override
  Widget build(context) => ChoiceMenu<T>(
    labelsByChoice: labelsByValue,
    current: value,
    onPicked: _onChanged,
    buttonBuilder: (openOrClose) => TextButton(
      style: TextButton.styleFrom(
        foregroundColor: ColorScheme.of(context).onSurface,
        textStyle: TextTheme.of(context).titleMedium,
        iconSize: 24,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
        // Padding keeps the highlight clear of the text
        padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 4, 4),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.standard,
      ),
      onPressed: openOrClose,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // As wide as the widest label, so that another value moves nothing beside it
          IndexedStack(
            alignment: AlignmentDirectional.centerStart,
            index: labelsByValue.keys.toList().indexOf(value),
            children: labelsByValue.values.map(Text.new).toList(),
          ),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    ),
  );

  //
}
