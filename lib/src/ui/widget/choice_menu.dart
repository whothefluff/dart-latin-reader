import 'package:material_ui/material_ui.dart';

/// An animated menu of choices at its button, with the current choice marked.
class ChoiceMenu<T> extends StatelessWidget {
  const ChoiceMenu({
    super.key,
    required this.labelsByChoice,
    this.current,
    this.menuStyle,
    required ValueChanged<T>? onPicked,
    required this.buttonBuilder,
  }) : _onPicked = onPicked;

  final Map<T, String> labelsByChoice;

  /// Null for a menu without a current choice, unless null is a choice itself
  final T? current;

  final MenuStyle? menuStyle;

  /// Null disables the button
  // Safe because this field is only read through this instance, with its original T
  // ignore: unsafe_variance
  final ValueChanged<T>? _onPicked;

  final Widget Function(VoidCallback? openOrClose) buttonBuilder;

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

class _Choice extends StatelessWidget {
  const _Choice({
    super.key,
    required this.label,
    required this.isCurrent,
    required this.isFirstFocused,
    required this.onPicked,
  });

  final String label;
  final bool isCurrent;
  final bool isFirstFocused;
  final VoidCallback onPicked;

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
