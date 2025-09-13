import '../models/news_model.dart';

abstract class NewsState {}

final class NewsInitial extends NewsState {}

final class NewsLoading extends NewsState {}

final class NewsSuccess extends NewsState {
  final NewsModel newsData;
  NewsSuccess({required this.newsData});
}

final class NewsFailure extends NewsState {
  final String errorMessage;
  NewsFailure({required this.errorMessage});
}