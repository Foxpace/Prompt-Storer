/// An expected input or configuration problem the CLI can report to the user.
final class UserException implements Exception {
  const UserException(this.message);

  final String message;

  @override
  String toString() => message;
}
