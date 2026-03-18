// features/home/data/datasources/news_local_datasource.dart

import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../../../core/errors/exceptions.dart';

abstract class NewsLocalDataSource {
  Future<void> saveArticleId(String articleId);
  Future<void> unsaveArticleId(String articleId);
  Future<List<String>> getSavedArticleIds();
}

class NewsLocalDataSourceImpl implements NewsLocalDataSource {
  final SharedPreferences _prefs;
  static const String _savedArticlesKey = 'saved_articles';

  NewsLocalDataSourceImpl(this._prefs);

  @override
  Future<void> saveArticleId(String articleId) async {
    try {
      final savedIds = await getSavedArticleIds();
      if (!savedIds.contains(articleId)) {
        savedIds.add(articleId);
        await _prefs.setString(_savedArticlesKey, json.encode(savedIds));
      }
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> unsaveArticleId(String articleId) async {
    try {
      final savedIds = await getSavedArticleIds();
      savedIds.remove(articleId);
      await _prefs.setString(_savedArticlesKey, json.encode(savedIds));
    } catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<List<String>> getSavedArticleIds() async {
    try {
      final savedIdsString = _prefs.getString(_savedArticlesKey);
      if (savedIdsString == null) return [];

      final List<dynamic> decodedList = json.decode(savedIdsString);
      return decodedList.cast<String>();
    } catch (e) {
      throw CacheException(e.toString());
    }
  }
}