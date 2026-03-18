// features/home/domain/entities/past_event.dart

import 'package:equatable/equatable.dart';

class PastEvent extends Equatable {
  final String id;
  final String text;
  final String model;
  final DateTime createdAt;

  const PastEvent({
    required this.id,
    required this.text,
    required this.model,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, text, model, createdAt];
}