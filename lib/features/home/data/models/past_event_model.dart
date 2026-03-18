// features/home/data/models/past_event_model.dart

import '../../domain/entities/past_event.dart';

class PastEventModel extends PastEvent {
  const PastEventModel({
    required super.id,
    required super.text,
    required super.model,
    required super.createdAt,
  });

  factory PastEventModel.fromJson(Map<String, dynamic> json) {
    return PastEventModel(
      id: json['id'] as String,
      text: json['text'] as String,
      model: json['model'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'model': model,
      'created_at': createdAt.toIso8601String(),
    };
  }

  PastEvent toEntity() => PastEvent(
    id: id,
    text: text,
    model: model,
    createdAt: createdAt,
  );
}