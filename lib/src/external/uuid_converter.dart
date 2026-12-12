import 'dart:typed_data';

import 'package:drift/drift.dart' show TypeConverter;

//infrastructure

/// Stores a UUID's text as its 16 bytes
class UuidConverter extends TypeConverter<String, Uint8List> {
  const UuidConverter();

  @override
  String fromSql(Uint8List fromDb) => _inUuidGroups(
    fromDb.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join(),
  );

  @override
  Uint8List toSql(String value) => Uint8List.fromList(
    _byteInHex.allMatches(value).map((byte) => int.parse(byte[0]!, radix: 16)).toList(),
  );
  //
}

final _byteInHex = RegExp('[0-9a-fA-F]{2}');

String _inUuidGroups(String hexDigits) => [
  hexDigits.substring(0, 8),
  hexDigits.substring(8, 12),
  hexDigits.substring(12, 16),
  hexDigits.substring(16, 20),
  hexDigits.substring(20),
].join('-');
