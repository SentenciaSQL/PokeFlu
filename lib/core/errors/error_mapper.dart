import '../errors/exceptions.dart';
import '../errors/failures.dart';

Failure mapExceptionToFailure(Object error) {
  if (error is Failure) return error;
  if (error is NetworkException) return NetworkFailure(error.message);
  if (error is ServerException) return ServerFailure(error.message);
  if (error is CacheException) return CacheFailure(error.message);
  if (error is NotFoundException) return NotFoundFailure(error.message);
  if (error is TimeoutException) return TimeoutFailure(error.message);
  if (error is ParsingException) return ServerFailure(error.message);
  if (error is AppException) return UnknownFailure(error.message);
  return UnknownFailure(error.toString());
}
