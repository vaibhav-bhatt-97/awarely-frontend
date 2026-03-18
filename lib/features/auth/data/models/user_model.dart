// features/auth/data/models/user_model.dart

import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.isAnonymous,
    required super.createdAt,
  });

  factory UserModel.fromSupabaseUser(supabase.User user) {
    return UserModel(
      id: user.id,
      email: user.email ?? '',
      isAnonymous: user.isAnonymous,
      createdAt: DateTime.parse(user.createdAt),
    );
  }

  User toEntity() => User(
    id: id,
    email: email,
    isAnonymous: isAnonymous,
    createdAt: createdAt,
  );
}