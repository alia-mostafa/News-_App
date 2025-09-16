part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class GetArticleLoading extends HomeState {}

final class GetArticleSuccess extends HomeState {
  final List<Articles> articles;
  GetArticleSuccess(this.articles);
}

final class GetArticleError extends HomeState {
  final String message;
  GetArticleError(this.message);
}
