// features/auth/domain/entities/user.dart

import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String email;
  final bool isAnonymous;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.email,
    required this.isAnonymous,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, email, isAnonymous, createdAt];
}