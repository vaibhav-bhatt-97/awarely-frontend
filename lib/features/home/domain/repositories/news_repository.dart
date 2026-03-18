// features/home/domain/repositories/news_repository.dart

import '../../../../core/utils/typedef.dart';
import '../entities/article.dart';

abstract class NewsRepository {
  ResultFuture<List<Article>> getArticles({
    String? category,
    String? country,
    String? lang,
    String? search,
    int max = 10,
    int offset = 0,
  });

  ResultVoid saveArticle(String articleId);

  ResultVoid unsaveArticle(String articleId);

  ResultFuture<List<Article>> getSavedArticles();
}