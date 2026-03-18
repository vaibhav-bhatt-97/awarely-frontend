// features/home/domain/entities/article.dart

import 'package:equatable/equatable.dart';
import 'why_it_matters.dart';
import 'past_event.dart';

class Article extends Equatable {
  final String id;
  final String gnewsId;
  final String title;
  final String description;
  final String content;
  final String url;
  final String? imageUrl;
  final DateTime publishedAt;
  final String sourceName;
  final String sourceUrl;
  final String lang;
  final List<WhyItMatters> whyItMatters;
  final List<PastEvent> pastEvents;
  final bool isSaved;

  const Article({
    required this.id,
    required this.gnewsId,
    required this.title,
    required this.description,
    required this.content,
    required this.url,
    this.imageUrl,
    required this.publishedAt,
    required this.sourceName,
    required this.sourceUrl,
    required this.lang,
    required this.whyItMatters,
    required this.pastEvents,
    this.isSaved = false,
  });

  Article copyWith({
    bool? isSaved,
  }) {
    return Article(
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
      isSaved: isSaved ?? this.isSaved,
    );
  }

  @override
  List<Object?> get props => [
    id,
    gnewsId,
    title,
    description,
    content,
    url,
    imageUrl,
    publishedAt,
    sourceName,
    sourceUrl,
    lang,
    whyItMatters,
    pastEvents,
    isSaved,
  ];
}