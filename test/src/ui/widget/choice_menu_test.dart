import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/ui/widget/choice_menu.dart';
import 'package:material_ui/material_ui.dart';

const _prose = 'prose';
const _verse = 'verse';
const _both = 'both';

/// Shows the menu's button, a text field and another button, on a page over another one.
Future<({List<String> picked, List<String> otherTaps})> _pumpPage(WidgetTester tester) async {
  final picked = <String>[];
  final otherTaps = <String>[];
  await tester.pumpWidget(
    MaterialApp(
      initialRoute: '/library',
      routes: {
        '/': (_) => const SizedBox(),
        '/library': (_) => Scaffold(
          body: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ChoiceMenu<String>(
                labelsByChoice: const {_prose: 'Prose', _verse: 'Verse', _both: 'Both'},
                current: _verse,
                onPicked: picked.add,
                buttonBuilder: (openOrClose) => IconButton(
                  icon: const Icon(Icons.sort),
                  onPressed: openOrClose,
                ),
              ),
              const TextField(),
              OutlinedButton(onPressed: () => otherTaps.add('tap'), child: const Text('Other')),
            ],
          ),
        ),
      },
    ),
  );
  return (picked: picked, otherTaps: otherTaps);
}

Finder get _menuButton => find.byIcon(Icons.sort);

Finder get _otherButton => find.byType(OutlinedButton);

Finder _choice(String choice) => find.byKey(ValueKey(choice));

Future<void> _openTheMenu(WidgetTester tester) async {
  await tester.tap(_menuButton);
  await tester.pumpAndSettle();
}

double _opacityOf(WidgetTester tester, String choice) => tester
    .widget<FadeTransition>(
      find.ancestor(of: _choice(choice), matching: find.byType(FadeTransition)).first,
    )
    .opacity
    .value;

void main() {
  testWidgets('a pick closes the menu', (tester) async {
    final page = await _pumpPage(tester);
    await _openTheMenu(tester);

    await tester.tap(_choice(_both));
    await tester.pumpAndSettle();

    expect(page.picked, [_both]);
    expect(_choice(_both), findsNothing);
  });

  testWidgets('the choices fade in one after another', (tester) async {
    await _pumpPage(tester);

    await tester.tap(_menuButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(_opacityOf(tester, _prose), greaterThan(_opacityOf(tester, _verse)));
    expect(_opacityOf(tester, _verse), greaterThan(_opacityOf(tester, _both)));
    await tester.pumpAndSettle();
  });

  testWidgets('Back closes the menu and leaves its page open', (tester) async {
    await _pumpPage(tester);
    await _openTheMenu(tester);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(_choice(_verse), findsNothing);
    expect(_menuButton, findsOneWidget);
  });

  testWidgets('a tap beside the menu closes it and does nothing else', (tester) async {
    final page = await _pumpPage(tester);
    await _openTheMenu(tester);

    await tester.tap(_otherButton);
    await tester.pumpAndSettle();

    expect(_choice(_verse), findsNothing);
    expect(page.otherTaps, isEmpty);
  });

  testWidgets('the arrow keys start at the current choice', (tester) async {
    final page = await _pumpPage(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(page.picked, [_both]);
  });

  testWidgets('null can be the current choice', (tester) async {
    String? picked;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ChoiceMenu<String?>(
            labelsByChoice: const {_prose: 'Prose', _verse: 'Verse', null: 'Any'},
            onPicked: (choice) => picked = choice,
            buttonBuilder: (openOrClose) => IconButton(
              icon: const Icon(Icons.sort),
              onPressed: openOrClose,
            ),
          ),
        ),
      ),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(picked, _verse);
  });

  testWidgets('on a touch screen, the menu leaves the on-screen keyboard open', (tester) async {
    await _pumpPage(tester);
    await tester.showKeyboard(find.byType(TextField));

    await _openTheMenu(tester);

    expect(_choice(_verse), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);
  });
}
