import 'package:material_ui/material_ui.dart';

import 'compact_dropdown.dart';

/// Dropdown with a label beside the selected value
class const LabeledDropdown<T>({
  super.key,
  required final String label,
  required final T value,
  required final Map<T, String> labelsByValue,

  /// Null disables the dropdown
  // Contravariant in T.
  // Safe because this field is only read through this instance, with its original T
  required final ValueChanged<T>? _onChanged,
}) extends StatelessWidget {
  //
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
