// core/errors/failures.dart

import 'package:equatable/equatable.dart';

/// Base failure class for all failures in the app
/// Failures represent errors at the domain/presentation layer
/// Exceptions are converted to Failures in the repository layer
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure(this.message, [this.statusCode]);

  @override
  List<Object?> get props => [message, statusCode];

  @override
  String toString() => message;
}

// ═══════════════════════════════════════════════════════════
// SERVER FAILURES (Converted from ServerException)
// ═══════════════════════════════════════════════════════════

/// Failure when server/API call fails
class ServerFailure extends Failure {
  const ServerFailure(super.message, [super.statusCode]);

  factory ServerFailure.fromStatusCode(int statusCode) {
    switch (statusCode) {
      case 400:
        return const ServerFailure('Bad request', 400);
      case 401:
        return const ServerFailure('Unauthorized', 401);
      case 403:
        return const ServerFailure('Forbidden', 403);
      case 404:
        return const ServerFailure('Not found', 404);
      case 409:
        return const ServerFailure('Conflict', 409);
      case 500:
        return const ServerFailure('Internal server error', 500);
      case 503:
        return const ServerFailure('Service unavailable', 503);
      default:
        return ServerFailure('Server error: $statusCode', statusCode);
    }
  }
}

/// Failure when there's no internet connection
class NetworkFailure extends Failure {
  const NetworkFailure([
    String message = 'No internet connection. Please check your network.',
  ]) : super(message);
}

/// Failure when request times out
class TimeoutFailure extends Failure {
  const TimeoutFailure([
    String message = 'Request timeout. Please try again.',
  ]) : super(message);
}

/// Failure when API response parsing fails
class DataParsingFailure extends Failure {
  const DataParsingFailure([
    String message = 'Failed to process data. Please try again.',
  ]) : super(message);
}

// ═══════════════════════════════════════════════════════════
// AUTHENTICATION FAILURES
// ═══════════════════════════════════════════════════════════

/// Failure when user is not authenticated
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([
    String message = 'Session expired. Please login again.',
  ]) : super(message, 401);
}

/// Failure when user doesn't have permission
class ForbiddenFailure extends Failure {
  const ForbiddenFailure([
    String message = 'You don\'t have permission to perform this action.',
  ]) : super(message, 403);
}

/// Failure when login/authentication fails
class AuthenticationFailure extends Failure {
  const AuthenticationFailure([
    String message = 'Authentication failed. Please check your credentials.',
  ]) : super(message);

  factory AuthenticationFailure.invalidCredentials() {
    return const AuthenticationFailure(
      'Invalid email or password. Please try again.',
    );
  }

  factory AuthenticationFailure.userNotFound() {
    return const AuthenticationFailure(
      'No account found with this email.',
    );
  }

  factory AuthenticationFailure.emailAlreadyInUse() {
    return const AuthenticationFailure(
      'An account already exists with this email.',
    );
  }

  factory AuthenticationFailure.weakPassword() {
    return const AuthenticationFailure(
      'Password is too weak. Please use a stronger password.',
    );
  }
}

/// Failure when token refresh fails
class TokenRefreshFailure extends Failure {
  const TokenRefreshFailure([
    String message = 'Failed to refresh session. Please login again.',
  ]) : super(message);
}

// ═══════════════════════════════════════════════════════════
// VALIDATION FAILURES
// ═══════════════════════════════════════════════════════════

/// Failure when input validation fails
class ValidationFailure extends Failure {
  const ValidationFailure(String message) : super(message);

  factory ValidationFailure.invalidEmail() {
    return const ValidationFailure('Please enter a valid email address.');
  }

  factory ValidationFailure.passwordTooShort() {
    return const ValidationFailure(
      'Password must be at least 6 characters long.',
    );
  }

  factory ValidationFailure.fieldRequired(String fieldName) {
    return ValidationFailure('$fieldName is required.');
  }

  factory ValidationFailure.invalidFormat(String fieldName) {
    return ValidationFailure('Invalid $fieldName format.');
  }
}

// ═══════════════════════════════════════════════════════════
// STORAGE FAILURES
// ═══════════════════════════════════════════════════════════

/// Failure when local storage operations fail
class CacheFailure extends Failure {
  const CacheFailure([
    String message = 'Failed to access local data. Please try again.',
  ]) : super(message);
}

/// Failure when data is not found in cache
class CacheNotFoundFailure extends Failure {
  const CacheNotFoundFailure([
    String message = 'Data not found locally.',
  ]) : super(message);
}

// ═══════════════════════════════════════════════════════════
// RESOURCE FAILURES
// ═══════════════════════════════════════════════════════════

/// Failure when requested resource is not found
class NotFoundFailure extends Failure {
  const NotFoundFailure([
    String message = 'Requested resource not found.',
  ]) : super(message, 404);
}

/// Failure when trying to create duplicate resource
class ConflictFailure extends Failure {
  const ConflictFailure([
    String message = 'Resource already exists.',
  ]) : super(message, 409);
}

// ═══════════════════════════════════════════════════════════
// BUSINESS LOGIC FAILURES
// ═══════════════════════════════════════════════════════════

/// Failure when business rule is violated
class BusinessLogicFailure extends Failure {
  const BusinessLogicFailure(String message) : super(message);

  factory BusinessLogicFailure.insufficientBalance() {
    return const BusinessLogicFailure(
      'Insufficient balance to complete this transaction.',
    );
  }

  factory BusinessLogicFailure.operationNotAllowed() {
    return const BusinessLogicFailure(
      'This operation is not allowed at this time.',
    );
  }

  factory BusinessLogicFailure.limitExceeded(String limit) {
    return BusinessLogicFailure('$limit limit exceeded.');
  }
}

// ═══════════════════════════════════════════════════════════
// FILE/MEDIA FAILURES
// ═══════════════════════════════════════════════════════════

/// Failure when file operations fail
class FileFailure extends Failure {
  const FileFailure(String message) : super(message);

  factory FileFailure.uploadFailed() {
    return const FileFailure('Failed to upload file. Please try again.');
  }

  factory FileFailure.downloadFailed() {
    return const FileFailure('Failed to download file. Please try again.');
  }

  factory FileFailure.fileTooLarge(int maxSizeMB) {
    return FileFailure('File size exceeds $maxSizeMB MB limit.');
  }

  factory FileFailure.invalidFormat(List<String> allowedFormats) {
    return FileFailure(
      'Invalid file format. Allowed: ${allowedFormats.join(", ")}',
    );
  }
}

// ═══════════════════════════════════════════════════════════
// PLATFORM FAILURES
// ═══════════════════════════════════════════════════════════

/// Failure when platform-specific operations fail
class PlatformFailure extends Failure {
  const PlatformFailure(String message) : super(message);

  factory PlatformFailure.permissionDenied(String permission) {
    return PlatformFailure(
      '$permission permission is required. Please grant permission in settings.',
    );
  }

  factory PlatformFailure.serviceDisabled(String service) {
    return PlatformFailure(
      '$service is disabled. Please enable it in settings.',
    );
  }

  factory PlatformFailure.featureNotSupported() {
    return const PlatformFailure(
      'This feature is not supported on your device.',
    );
  }
}

// ═══════════════════════════════════════════════════════════
// GENERIC FAILURE
// ═══════════════════════════════════════════════════════════

/// Generic failure for unexpected errors
class UnknownFailure extends Failure {
  const UnknownFailure([
    String message = 'Something went wrong. Please try again.',
  ]) : super(message);
}