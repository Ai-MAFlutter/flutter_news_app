import 'package:bloc/bloc.dart';
import 'package:news_application/services/news_services.dart';
import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());

  Future<void> fetchNews(String category) async {
    emit(NewsLoading());
    try {
      final newsData = await NewsService.getData(category: category, catogry: category);
      emit(NewsSuccess(newsData: newsData));
    } catch (e) {
      emit(NewsFailure(errorMessage: e.toString()));
    }
  }
}