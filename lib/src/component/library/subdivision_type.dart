import 'package:drift/drift.dart' show TypeConverter;

//infrastructure

/// Stores a [SubdivisionType] as its [SubdivisionType.code]
class const SubdivisionTypeConverter() extends TypeConverter<SubdivisionType, String> {
  //
  @override
  SubdivisionType fromSql(String fromDb) => SubdivisionType.fromCode(fromDb);

  @override
  String toSql(SubdivisionType value) => value.code;
  //
}

//domain

/// What a row of `WorkContentSubdivisions` represents
enum SubdivisionType(this.code) {
  book('BOOK'),
  prologue('PROL'),
  poem('POEM'),
  epilogue('EPIL'),
  chapter('CHAP'),
  section('SECT'),
  act('ACT'),
  scene('SCEN'),
  letter('LETT'),
  oration('ORAT'),
  lineGroup('LGRP'),
  speech('SPCH'),
  title('TITL'),
  verse('VERS'),
  paragraph('PARA'),
  ;

  /// Throws a [StateError] for a code the table's CHECK would reject
  factory SubdivisionType.fromCode(String code) => values.firstWhere((type) => type.code == code);

  /// The value stored in WorkContentSubdivisions.typ
  final String code;
}
