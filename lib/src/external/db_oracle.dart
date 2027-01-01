import 'package:logging/logging.dart';

/// Column name the oracle runner uses for a result set
const oracleViolationsColumn = 'oracleViolations';

enum DbOracleSeverity(
  final Level level,
) {
  /// For unacceptable findings
  error(Level.SEVERE),

  /// For results that must be checked manually
  warning(Level.WARNING),
}

/// A population-time invariant exclusively used to enforce data ingegrity
///
/// `sql` must be a single SELECT that returns only violations and usable as a
/// subquery: i.e. no trailing semicolon.
/// It checks the works of `populatedWorkIds` alone.
typedef DbOracle = ({String id, String sql, DbOracleSeverity severity});

/// Thrown when at least one [DbOracleSeverity.error] oracle returns
class DbIntegrityError(
  final List<String> failed,
) extends Error {
  //
  @override
  String toString() => 'Database integrity check failed: ${failed.join(', ')}';
  //
}
