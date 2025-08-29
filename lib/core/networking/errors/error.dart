abstract class Error {
  final String message;

  Error({required this.message});
}


class ServerError extends Error {
  ServerError({required super.message});
}
