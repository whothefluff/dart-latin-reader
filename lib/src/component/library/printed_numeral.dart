import 'dart:convert';

import 'package:flutter/foundation.dart';

/// A numeral in the letters of its edition, with its Arabic value.
@immutable
class const PrintedNumeral({
  required final String letters,
  required final int value,
}) {
  //
  /// Reads a numeral written by [toJson].
  factory fromJson(String source) {
    final map = jsonDecode(source) as Map<String, Object?>;
    return PrintedNumeral(letters: map['letters']! as String, value: map['value']! as int);
  }

  String toJson() => jsonEncode({'letters': letters, 'value': value});

  @override
  String toString() => 'PrintedNumeral{letters: $letters, value: $value}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrintedNumeral && other.letters == letters && other.value == value);

  @override
  int get hashCode => Object.hash(letters, value);
  //
}
