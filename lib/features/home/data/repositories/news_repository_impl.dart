// features/home/data/repositories/news_repository_impl.dart

import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/typedef.dart';
import '../../domain/entities/article.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_local_datasource.dart';
import '../datasources/news_remote_datasource.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource _remoteDataSource;
  final NewsLocalDataSource _localDataSource;

  NewsRepositoryImpl({
    required NewsRemoteDataSource remoteDataSource,
    required NewsLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  @override
  ResultFuture<List<Article>> getArticles({
    String? category,
    String? country,
    String? lang,
    String? search,
    int max = 10,
    int offset = 0,
  }) async {
    try {
      final articles = await _remoteDataSource.getArticles(
        category: category,
        country: country,
        lang: lang,
        search: search,
        max: max,
        offset: offset,
      );

      // Check which articles are saved
      final savedIds = await _localDataSource.getSavedArticleIds();

      final articlesWithSavedStatus = articles
          .map((article) => article.toEntity().copyWith(
        isSaved: savedIds.contains(article.id),
      ))
          .toList();

      return Right(articlesWithSavedStatus);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  ResultVoid saveArticle(String articleId) async {
    try {
      await _localDataSource.saveArticleId(articleId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  ResultVoid unsaveArticle(String articleId) async {
    try {
      await _localDataSource.unsaveArticleId(articleId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  ResultFuture<List<Article>> getSavedArticles() async {
    // TODO: Implement when backend supports fetching by IDs
    return const Right([]);
  }
}