// features/home/domain/usecases/save_article.dart

import '../../../../core/utils/typedef.dart';
import '../repositories/news_repository.dart';

class SaveArticle {
  final NewsRepository _repository;

  const SaveArticle(this._repository);

  ResultVoid call(String articleId) async {
    return await _repository.saveArticle(articleId);
  }
}