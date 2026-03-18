// features/home/data/models/article_model.dart

import '../../domain/entities/article.dart';
import 'why_it_matters_model.dart';
import 'past_event_model.dart';

class ArticleModel extends Article {
  const ArticleModel({
    required super.id,
    required super.gnewsId,
    required super.title,
    required super.description,
    required super.content,
    required super.url,
    super.imageUrl,
    required super.publishedAt,
    required super.sourceName,
    required super.sourceUrl,
    required super.lang,
    required super.whyItMatters,
    required super.pastEvents,
    super.isSaved,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'] as String,
      gnewsId: json['gnews_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      content: json['content'] as String,
      url: json['url'] as String,
      imageUrl: json['image'] as String?,
      publishedAt: DateTime.parse(json['published_at'] as String),
      sourceName: json['source_name'] as String,
      sourceUrl: json['source_url'] as String,
      lang: json['lang'] as String,
      whyItMatters: (json['why_it_matters'] as List<dynamic>?)
          ?.map((e) => WhyItMattersModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      pastEvents: (json['past_events'] as List<dynamic>?)
          ?.map((e) => PastEventModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      isSaved: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'gnews_id': gnewsId,
      'title': title,
      'description': description,
      'content': content,
      'url': url,
      'image': imageUrl,
      'published_at': publishedAt.toIso8601String(),
      'source_name': sourceName,
      'source_url': sourceUrl,
      'lang': lang,
      'why_it_matters': whyItMatters
          .map((e) => WhyItMattersModel(
        id: e.id,
        text: e.text,
        model: e.model,
        createdAt: e.createdAt,
      ).toJson())
          .toList(),
      'past_events': pastEvents
          .map((e) => PastEventModel(
        id: e.id,
        text: e.text,
        model: e.model,
        createdAt: e.createdAt,
      ).toJson())
          .toList(),
    };
  }

  Article toEntity() => Article(
    id: id,
    gnewsId: gnewsId,
    title: title,
    description: description,
    content: content,
    url: url,
    imageUrl: imageUrl,
    publishedAt: publishedAt,
    sourceName: sourceName,
    sourceUrl: sourceUrl,
    lang: lang,
    whyItMatters: whyItMatters,
    pastEvents: pastEvents,
    isSaved: isSaved,
  );
}