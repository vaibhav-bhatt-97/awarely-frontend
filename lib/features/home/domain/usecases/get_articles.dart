// features/home/domain/usecases/get_articles.dart

import '../../../../core/utils/typedef.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class GetArticles {
  final NewsRepository _repository;

  const GetArticles(this._repository);

  ResultFuture<List<Article>> call({
    String? category,
    String? country,
    String? lang,
    String? search,
    int max = 10,
    int offset = 0,
  }) async {
    return await _repository.getArticles(
      category: category,
      country: country,
      lang: lang,
      search: search,
      max: max,
      offset: offset,
    );
  }
}