// features/home/presentation/bloc/home_bloc.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import '../../domain/entities/article.dart';
import '../../domain/usecases/get_articles.dart';
import '../../domain/usecases/save_article.dart';
import '../../domain/usecases/unsave_article.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetArticles _getArticles;
  final SaveArticle _saveArticle;
  final UnsaveArticle _unsaveArticle;

  int _currentOffset = 0;
  static const int _articlesPerPage = 10;

  HomeBloc({
    required GetArticles getArticles,
    required SaveArticle saveArticle,
    required UnsaveArticle unsaveArticle,
  })  : _getArticles = getArticles,
        _saveArticle = saveArticle,
        _unsaveArticle = unsaveArticle,
        super(const HomeInitial()) {
    on<LoadArticles>(_onLoadArticles);
    on<LoadMoreArticles>(_onLoadMoreArticles);
    on<SwipeToArticle>(_onSwipeToArticle);
    on<ToggleSaveArticle>(_onToggleSaveArticle);
    on<ShareArticle>(_onShareArticle);
    on<OpenOverlay>(_onOpenOverlay);
    on<CloseOverlay>(_onCloseOverlay);
    on<SwipeOverlayCard>(_onSwipeOverlayCard);
  }

  Future<void> _onLoadArticles(
      LoadArticles event,
      Emitter<HomeState> emit,
      ) async {
    if (event.isRefresh && state is HomeLoaded) {
      emit(HomeRefreshing((state as HomeLoaded).articles));
    } else {
      emit(const HomeLoading());
    }

    _currentOffset = 0;

    final result = await _getArticles(
      country: 'in',
      lang: 'en',
      search: 'top-headlines',
      max: _articlesPerPage,
      offset: _currentOffset,
    );

    result.fold(
          (failure) => emit(HomeError(failure.message)),
          (articles) {
        emit(HomeLoaded(
          articles: articles,
          currentIndex: 0,
          hasMore: articles.length >= _articlesPerPage,
        ));
      },
    );
  }

  Future<void> _onLoadMoreArticles(
      LoadMoreArticles event,
      Emitter<HomeState> emit,
      ) async {
    final currentState = state;
    if (currentState is! HomeLoaded || currentState.isLoadingMore || !currentState.hasMore) {
      return;
    }

    emit(currentState.copyWith(isLoadingMore: true));

    _currentOffset += _articlesPerPage;

    final result = await _getArticles(
      country: 'in',
      lang: 'en',
      search: 'top-headlines',
      max: _articlesPerPage,
      offset: _currentOffset,
    );

    result.fold(
          (failure) {
        emit(currentState.copyWith(isLoadingMore: false));
        // Could show error snackbar here
      },
          (newArticles) {
        final updatedArticles = [...currentState.articles, ...newArticles];
        emit(currentState.copyWith(
          articles: updatedArticles,
          isLoadingMore: false,
          hasMore: newArticles.length >= _articlesPerPage,
        ));
      },
    );
  }

  void _onSwipeToArticle(
      SwipeToArticle event,
      Emitter<HomeState> emit,
      ) {
    final currentState = state;
    if (currentState is HomeLoaded) {
      emit(currentState.copyWith(currentIndex: event.index));

      // Auto-load more when reaching 3 articles from end
      if (event.index >= currentState.articles.length - 3 &&
          currentState.hasMore &&
          !currentState.isLoadingMore) {
        add(const LoadMoreArticles());
      }
    }
  }

  Future<void> _onToggleSaveArticle(
      ToggleSaveArticle event,
      Emitter<HomeState> emit,
      ) async {
    final currentState = state;
    if (currentState is! HomeLoaded) return;

    final articleIndex = currentState.articles.indexWhere((a) => a.id == event.articleId);
    if (articleIndex == -1) return;

    final article = currentState.articles[articleIndex];
    final newSavedStatus = !article.isSaved;

    // Optimistic update
    final updatedArticles = List<Article>.from(currentState.articles);
    updatedArticles[articleIndex] = article.copyWith(isSaved: newSavedStatus);

    emit(currentState.copyWith(articles: updatedArticles));

    // Call backend
    final result = newSavedStatus
        ? await _saveArticle(event.articleId)
        : await _unsaveArticle(event.articleId);

    result.fold(
          (failure) {
        // Revert on failure
        final revertedArticles = List<Article>.from(updatedArticles);
        revertedArticles[articleIndex] = article;
        emit(currentState.copyWith(articles: revertedArticles));
      },
          (_) {
        // Success - already updated optimistically
      },
    );
  }

  void _onShareArticle(
      ShareArticle event,
      Emitter<HomeState> emit,
      ) {
    Share.share(
      event.url,
      subject: 'Check out this article on Awarely',
    );
  }

  void _onOpenOverlay(
      OpenOverlay event,
      Emitter<HomeState> emit,
      ) {
    final currentState = state;
    if (currentState is HomeLoaded) {
      emit(currentState.copyWith(
        selectedOverlay: event.type,
        overlayCardIndex: 0,
      ));
    }
  }

  void _onCloseOverlay(
      CloseOverlay event,
      Emitter<HomeState> emit,
      ) {
    final currentState = state;
    if (currentState is HomeLoaded) {
      emit(currentState.copyWith(clearOverlay: true));
    }
  }

  void _onSwipeOverlayCard(
      SwipeOverlayCard event,
      Emitter<HomeState> emit,
      ) {
    final currentState = state;
    if (currentState is! HomeLoaded || currentState.selectedOverlay == null) return;

    final maxIndex = currentState.selectedOverlay == OverlayType.whyItMatters
        ? currentState.currentArticle.whyItMatters.length - 1
        : currentState.currentArticle.pastEvents.length - 1;

    final newIndex = (currentState.overlayCardIndex + event.direction).clamp(0, maxIndex);

    emit(currentState.copyWith(overlayCardIndex: newIndex));
  }
}