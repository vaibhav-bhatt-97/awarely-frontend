// core/utils/typedef.dart

import 'package:dartz/dartz.dart';
import '../errors/failures.dart';

/// Type alias for Future that returns Either<Failure, T>
/// Used throughout the app for consistent error handling
///
/// Example:
/// ```dart
/// ResultFuture<User> loginUser() async {
///   try {
///     final user = await apiCall();
///     return Right(user);
///   } catch (e) {
///     return Left(ServerFailure(e.toString()));
///   }
/// }
/// ```
typedef ResultFuture<T> = Future<Either<Failure, T>>;

/// Type alias for Future that returns Either<Failure, void>
/// Used for operations that don't return data (e.g., logout, delete)
///
/// Example:
/// ```dart
/// ResultVoid logout() async {
///   try {
///     await logoutApiCall();
///     return const Right(null);
///   } catch (e) {
///     return Left(ServerFailure(e.toString()));
///   }
/// }
/// ```
typedef ResultVoid = Future<Either<Failure, void>>;

/// Type alias for Stream that returns Either<Failure, T>
/// Used for real-time data streams
///
/// Example:
/// ```dart
/// ResultStream<User> watchUser() {
///   return userStream.map((user) => Right(user))
///     .handleError((e) => Left(ServerFailure(e.toString())));
/// }
/// ```
typedef ResultStream<T> = Stream<Either<Failure, T>>;

/// Type alias for synchronous Either<Failure, T>
/// Used for operations that don't require async
///
/// Example:
/// ```dart
/// Result<int> parseAge(String input) {
///   final age = int.tryParse(input);
///   if (age == null) {
///     return Left(ValidationFailure('Invalid age'));
///   }
///   return Right(age);
/// }
/// ```
typedef Result<T> = Either<Failure, T>;

/// Type alias for data transformation functions
/// Used in repository pattern for mapping models to entities
///
/// Example:
/// ```dart
/// final DataMap json = {'id': '123', 'name': 'John'};
/// final user = UserModel.fromJson(json);
/// ```
typedef DataMap = Map<String, dynamic>;