// features/home/data/datasources/news_remote_datasource.dart

import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/api_manager.dart';
import '../../../../core/network/api_routes.dart';
import '../models/article_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<ArticleModel>> getArticles({
    String? category,
    String? country,
    String? lang,
    String? search,
    int max = 10,
    int offset = 0,
  });
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final ApiManager _apiManager;

  NewsRemoteDataSourceImpl(this._apiManager);

  @override
  Future<List<ArticleModel>> getArticles({
    String? category,
    String? country,
    String? lang,
    String? search,
    int max = 10,
    int offset = 0,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        if (category != null) 'category': category,
        if (country != null) 'country': country,
        if (lang != null) 'lang': lang,
        if (search != null) 'search': search,
        'max': max,
      };

      final response = await _apiManager.get(
        ApiRoutes.getArticles,
        queryParameters: queryParams,
      );

      if (response.data['success'] == true) {
        final articles = (response.data['data'] as List<dynamic>)
            .map((json) => ArticleModel.fromJson(json as Map<String, dynamic>))
            .toList();

        return articles;
      } else {
        throw ServerException(
          response.data['message'] ?? 'Failed to fetch articles',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }
}