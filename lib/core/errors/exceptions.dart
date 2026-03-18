// core/errors/exceptions.dart

import 'package:equatable/equatable.dart';

/// Base exception class for all custom exceptions in the app
/// All exceptions should extend this class
abstract class AppException extends Equatable implements Exception {
  final String message;
  final int? statusCode;

  const AppException(this.message, [this.statusCode]);

  @override
  List<Object?> get props => [message, statusCode];

  @override
  String toString() => message;
}

// ═══════════════════════════════════════════════════════════
// SERVER EXCEPTIONS (API/Network Related)
// ═══════════════════════════════════════════════════════════

/// Exception thrown when server returns an error
/// Used for: API errors, HTTP errors (400, 500, etc.)
class ServerException extends AppException {
  const ServerException(super.message, [super.statusCode]);

  factory ServerException.fromStatusCode(int statusCode, String message) {
    return ServerException(message, statusCode);
  }
}

/// Exception thrown when there's no internet connection
/// Used for: Network connectivity issues
class NetworkException extends AppException {
  const NetworkException([
    String message = 'No internet connection. Please check your network.',
  ]) : super(message);
}

/// Exception thrown when request times out
/// Used for: Slow connections, server not responding
class TimeoutException extends AppException {
  const TimeoutException([
    String message = 'Request timeout. Please try again.',
  ]) : super(message);
}

/// Exception thrown when API response format is unexpected
/// Used for: JSON parsing errors, missing fields
class DataParsingException extends AppException {
  const DataParsingException([
    String message = 'Failed to parse response data.',
  ]) : super(message);
}

// ═══════════════════════════════════════════════════════════
// AUTHENTICATION EXCEPTIONS
// ═══════════════════════════════════════════════════════════

/// Exception thrown when user is not authenticated
/// Used for: 401 Unauthorized, expired tokens
class UnauthorizedException extends AppException {
  const UnauthorizedException([
    String message = 'Session expired. Please login again.',
  ]) : super(message, 401);
}

/// Exception thrown when user doesn't have permission
/// Used for: 403 Forbidden, insufficient privileges
class ForbiddenException extends AppException {
  const ForbiddenException([
    String message = 'You don\'t have permission to access this resource.',
  ]) : super(message, 403);
}

/// Exception thrown when authentication fails
/// Used for: Wrong credentials, invalid OTP
class AuthenticationException extends AppException {
  const AuthenticationException([
    String message = 'Authentication failed. Please check your credentials.',
  ]) : super(message);
}

/// Exception thrown when token refresh fails
/// Used for: Refresh token expired, invalid refresh token
class TokenRefreshException extends AppException {
  const TokenRefreshException([
    String message = 'Failed to refresh session. Please login again.',
  ]) : super(message);
}

// ═══════════════════════════════════════════════════════════
// VALIDATION EXCEPTIONS
// ═══════════════════════════════════════════════════════════

/// Exception thrown when input validation fails
/// Used for: Form validation, business rule violations
class ValidationException extends AppException {
  const ValidationException(super.message) : super();

  factory ValidationException.invalidEmail() {
    return const ValidationException('Please enter a valid email address.');
  }

  factory ValidationException.passwordTooShort() {
    return const ValidationException(
      'Password must be at least 6 characters long.',
    );
  }

  factory ValidationException.fieldRequired(String fieldName) {
    return ValidationException('$fieldName is required.');
  }
}

// ═══════════════════════════════════════════════════════════
// STORAGE EXCEPTIONS
// ═══════════════════════════════════════════════════════════

/// Exception thrown when local storage operations fail
/// Used for: Cache errors, secure storage failures
class CacheException extends AppException {
  const CacheException([
    String message = 'Failed to access local storage.',
  ]) : super(message);
}

/// Exception thrown when data is not found in cache
/// Used for: Cache miss, expired cache
class CacheNotFoundException extends AppException {
  const CacheNotFoundException([
    String message = 'Requested data not found in cache.',
  ]) : super(message);
}

// ═══════════════════════════════════════════════════════════
// RESOURCE EXCEPTIONS
// ═══════════════════════════════════════════════════════════

/// Exception thrown when requested resource is not found
/// Used for: 404 Not Found, resource deleted
class NotFoundException extends AppException {
  const NotFoundException([
    String message = 'Requested resource not found.',
  ]) : super(message, 404);
}

/// Exception thrown when trying to create duplicate resource
/// Used for: 409 Conflict, duplicate email/username
class ConflictException extends AppException {
  const ConflictException([
    String message = 'Resource already exists.',
  ]) : super(message, 409);
}

// ═══════════════════════════════════════════════════════════
// BUSINESS LOGIC EXCEPTIONS
// ═══════════════════════════════════════════════════════════

/// Exception thrown when business rule is violated
/// Used for: Custom business logic errors
class BusinessLogicException extends AppException {
  const BusinessLogicException(super.message) : super();

  factory BusinessLogicException.insufficientBalance() {
    return const BusinessLogicException('Insufficient balance.');
  }

  factory BusinessLogicException.operationNotAllowed() {
    return const BusinessLogicException('This operation is not allowed.');
  }
}

// ═══════════════════════════════════════════════════════════
// FILE/MEDIA EXCEPTIONS
// ═══════════════════════════════════════════════════════════

/// Exception thrown when file operations fail
/// Used for: File upload/download errors, file too large
class FileException extends AppException {
  const FileException(super.message) : super();

  factory FileException.fileTooLarge(int maxSizeMB) {
    return FileException('File size exceeds $maxSizeMB MB limit.');
  }

  factory FileException.invalidFormat(List<String> allowedFormats) {
    return FileException(
      'Invalid file format. Allowed: ${allowedFormats.join(", ")}',
    );
  }
}

// ═══════════════════════════════════════════════════════════
// PLATFORM EXCEPTIONS
// ═══════════════════════════════════════════════════════════

/// Exception thrown when platform-specific operations fail
/// Used for: Camera, GPS, permissions errors
class PlatformException extends AppException {
  const PlatformException(super.message) : super();

  factory PlatformException.permissionDenied(String permission) {
    return PlatformException('$permission permission denied.');
  }

  factory PlatformException.serviceDisabled(String service) {
    return PlatformException('$service is disabled. Please enable it.');
  }
}

// ═══════════════════════════════════════════════════════════
// GENERIC EXCEPTION
// ═══════════════════════════════════════════════════════════

/// Generic exception for unexpected errors
/// Used as fallback when specific exception type is unknown
class UnknownException extends AppException {
  const UnknownException([
    String message = 'An unexpected error occurred. Please try again.',
  ]) : super(message);
}