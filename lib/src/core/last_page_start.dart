import 'dart:math';

/// Returns how many of the [total] results are on the pages before the last one.
int lastPageStart({required int total, required int pageSize}) =>
    max(0, total - 1) ~/ pageSize * pageSize;
