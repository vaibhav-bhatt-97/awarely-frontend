// features/home/presentation/bloc/home_state.dart

import 'package:equatable/equatable.dart';
import '../../domain/entities/article.dart';
import 'home_event.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<Article> articles;
  final int currentIndex;
  final bool hasMore;
  final bool isLoadingMore;
  final OverlayType? selectedOverlay;
  final int overlayCardIndex;

  const HomeLoaded({
    required this.articles,
    this.currentIndex = 0,
    this.hasMore = true,
    this.isLoadingMore = false,
    this.selectedOverlay,
    this.overlayCardIndex = 0,
  });

  HomeLoaded copyWith({
    List<Article>? articles,
    int? currentIndex,
    bool? hasMore,
    bool? isLoadingMore,
    OverlayType? selectedOverlay,
    bool clearOverlay = false,
    int? overlayCardIndex,
  }) {
    return HomeLoaded(
      articles: articles ?? this.articles,
      currentIndex: currentIndex ?? this.currentIndex,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      selectedOverlay: clearOverlay ? null : (selectedOverlay ?? this.selectedOverlay),
      overlayCardIndex: overlayCardIndex ?? this.overlayCardIndex,
    );
  }

  Article get currentArticle => articles[currentIndex];

  @override
  List<Object?> get props => [
    articles,
    currentIndex,
    hasMore,
    isLoadingMore,
    selectedOverlay,
    overlayCardIndex,
  ];
}

class HomeRefreshing extends HomeState {
  final List<Article> previousArticles;

  const HomeRefreshing(this.previousArticles);

  @override
  List<Object?> get props => [previousArticles];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}