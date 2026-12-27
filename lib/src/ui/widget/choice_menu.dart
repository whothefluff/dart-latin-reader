import 'package:material_ui/material_ui.dart';

/// An animated menu of choices at its button, with the current choice marked.
class const ChoiceMenu<T>({
  super.key,
  required final Map<T, String> labelsByChoice,

  /// Null for a menu without a current choice, unless null is a choice itself
  final T? current,
  final MenuStyle? menuStyle,

  /// Null disables the button
  // Contravariant in T.
  // Safe because this field is only read through this instance, with its original T
  required final ValueChanged<T>? _onPicked,
  required final Widget Function(VoidCallback? openOrClose) buttonBuilder,
}) extends StatelessWidget {
  //
  static final _unfocusableNode = FocusNode(canRequestFocus: false);

  @override
  Widget build(context) {
    final firstFocused = labelsByChoice.containsKey(current) ? current : labelsByChoice.keys.first;
    return MenuAnchor(
      animated: true,
      consumeOutsideTap: true,
      // Without a node the menu takes the focus, which closes the on-screen keyboard
      childFocusNode: _unfocusableNode,
      style: menuStyle,
      // By default a fixed width in the style widens the space around the menu, and not the menu
      crossAxisUnconstrained: false,
      menuChildren: labelsByChoice.entries
          .map(
            (entry) => _Choice(
              key: ValueKey(entry.key),
              label: entry.value,
              isCurrent: entry.key == current,
              isFirstFocused: entry.key == firstFocused,
              onPicked: () => _onPicked?.call(entry.key),
            ),
          )
          .toList(),
      builder: (_, menu, _) => PopScope(
        // The menu is no route, so Back would leave its page and not the menu
        canPop: !menu.isOpen,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) {
            menu.close();
          }
        },
        child: buttonBuilder(_onPicked == null ? null : (menu.isOpen ? menu.close : menu.open)),
      ),
    );
  }

  //
}

class const _Choice({
  super.key,
  required final String label,
  required final bool isCurrent,
  required final bool isFirstFocused,
  required final VoidCallback onPicked,
}) extends StatelessWidget {
  //
  @override
  Widget build(context) {
    final colors = ColorScheme.of(context);
    return MenuItemButton(
      // On a touch screen the focus would close the on-screen keyboard, and later open it again
      autofocus:
          isFirstFocused && FocusManager.instance.highlightMode == FocusHighlightMode.traditional,
      style: isCurrent
          ? MenuItemButton.styleFrom(
              backgroundColor: colors.secondaryContainer,
              foregroundColor: colors.onSecondaryContainer,
            )
          : null,
      onPressed: onPicked,
      child: Text(label),
    );
  }

  //
}
