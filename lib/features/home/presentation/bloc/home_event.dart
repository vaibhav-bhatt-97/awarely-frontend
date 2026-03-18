// features/home/presentation/bloc/home_event.dart

import 'package:equatable/equatable.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class LoadArticles extends HomeEvent {
  final bool isRefresh;

  const LoadArticles({this.isRefresh = false});

  @override
  List<Object?> get props => [isRefresh];
}

class LoadMoreArticles extends HomeEvent {
  const LoadMoreArticles();
}

class SwipeToArticle extends HomeEvent {
  final int index;

  const SwipeToArticle(this.index);

  @override
  List<Object?> get props => [index];
}

class ToggleSaveArticle extends HomeEvent {
  final String articleId;

  const ToggleSaveArticle(this.articleId);

  @override
  List<Object?> get props => [articleId];
}

class ShareArticle extends HomeEvent {
  final String articleId;
  final String url;

  const ShareArticle({
    required this.articleId,
    required this.url,
  });

  @override
  List<Object?> get props => [articleId, url];
}

class OpenOverlay extends HomeEvent {
  final OverlayType type;

  const OpenOverlay(this.type);

  @override
  List<Object?> get props => [type];
}

class CloseOverlay extends HomeEvent {
  const CloseOverlay();
}

class SwipeOverlayCard extends HomeEvent {
  final int direction; // -1 = left, 1 = right

  const SwipeOverlayCard(this.direction);

  @override
  List<Object?> get props => [direction];
}

enum OverlayType { whyItMatters, pastEvents }