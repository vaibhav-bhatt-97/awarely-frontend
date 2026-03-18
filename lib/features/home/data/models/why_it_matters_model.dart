// features/home/data/models/why_it_matters_model.dart

import '../../domain/entities/why_it_matters.dart';

class WhyItMattersModel extends WhyItMatters {
  const WhyItMattersModel({
    required super.id,
    required super.text,
    required super.model,
    required super.createdAt,
  });

  factory WhyItMattersModel.fromJson(Map<String, dynamic> json) {
    return WhyItMattersModel(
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

  WhyItMatters toEntity() => WhyItMatters(
    id: id,
    text: text,
    model: model,
    createdAt: createdAt,
  );
}