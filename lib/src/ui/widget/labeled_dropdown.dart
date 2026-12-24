import 'package:material_ui/material_ui.dart';

import 'compact_dropdown.dart';

/// Dropdown with a label beside the selected value
class LabeledDropdown<T> extends StatelessWidget {
  const LabeledDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.labelsByValue,
    required ValueChanged<T>? onChanged,
  }) : _onChanged = onChanged;

  final String label;
  final T value;
  final Map<T, String> labelsByValue;

  /// Null disables the dropdown
  // Safe because this field is only read through this instance, with its original T
  // ignore: unsafe_variance
  final ValueChanged<T>? _onChanged;

  @override
  Widget build(context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(label),
      const SizedBox(width: 4),
      CompactDropdown<T>(value: value, labelsByValue: labelsByValue, onChanged: _onChanged),
    ],
  );

  //
}
