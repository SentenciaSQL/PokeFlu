/// Base exception hierarchy for the data layer.
sealed class AppException implements Exception {
  const AppException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

class NetworkException extends AppException {
  const NetworkException([
    super.message = 'Unable to connect to the internet.',
    super.cause,
  ]);
}

class ServerException extends AppException {
  const ServerException([
    super.message = 'Server error. Please try again.',
    super.cause,
  ]);
}

class CacheException extends AppException {
  const CacheException([
    super.message = 'Failed to access local cache.',
    super.cause,
  ]);
}

class NotFoundException extends AppException {
  const NotFoundException([
    super.message = 'Pokémon not found.',
    super.cause,
  ]);
}

class UnknownException extends AppException {
  const UnknownException([
    super.message = 'Something went wrong.',
    super.cause,
  ]);
}

class TimeoutException extends AppException {
  const TimeoutException([
    super.message = 'The request timed out. Please try again.',
    super.cause,
  ]);
}

class ParsingException extends AppException {
  const ParsingException([
    super.message = 'Failed to parse server response.',
    super.cause,
  ]);
}
