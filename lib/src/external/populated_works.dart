/// The ids of the works that a population statement is about, for an `IN ( … )`.
///
/// They come from the statement's first argument, a JSON array of UUIDs.
const populatedWorkIds = "SELECT UNHEX( value, '-' ) FROM JSON_EACH( ?1 )";
