// features/home/domain/entities/why_it_matters.dart

import 'package:equatable/equatable.dart';

class WhyItMatters extends Equatable {
  final String id;
  final String text;
  final String model;
  final DateTime createdAt;

  const WhyItMatters({
    required this.id,
    required this.text,
    required this.model,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, text, model, createdAt];
}