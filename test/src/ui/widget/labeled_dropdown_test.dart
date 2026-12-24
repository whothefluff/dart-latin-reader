import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/ui/widget/labeled_dropdown.dart';
import 'package:material_ui/material_ui.dart';

Future<double> _widthWith(WidgetTester tester, int value) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Row(
          children: [
            LabeledDropdown<int>(
              label: 'Per page',
              value: value,
              labelsByValue: const {5: '5', 1000: '1,000'},
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    ),
  );
  return tester.getSize(find.byType(LabeledDropdown<int>)).width;
}

void main() {
  testWidgets('another value leaves the width as it was', (tester) async {
    final widthWithTheShortValue = await _widthWith(tester, 5);

    expect(await _widthWith(tester, 1000), widthWithTheShortValue);
  });
}
