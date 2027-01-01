import 'package:flutter_test/flutter_test.dart';
import 'package:latin_reader/src/core/last_page_start.dart';

void main() {
  test('a full last page has no empty one after it, and no results have one page', () {
    expect([0, 1, 25, 26, 50, 51].map((total) => lastPageStart(total: total, pageSize: 25)), [
      0,
      0,
      0,
      25,
      25,
      50,
    ]);
  });
}
