// features/home/domain/usecases/unsave_article.dart

import '../../../../core/utils/typedef.dart';
import '../repositories/news_repository.dart';

class UnsaveArticle {
  final NewsRepository _repository;

  const UnsaveArticle(this._repository);

  ResultVoid call(String articleId) async {
    return await _repository.unsaveArticle(articleId);
  }
}