import 'package:dio/dio.dart';

import '../models/news_model.dart';

class NewsService {
  static final Dio _dio = Dio();

  static Future<NewsModel> getData({required String category, required String catogry}) async {
    Response response = await _dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=a410b1724f84452c8df8a810efe34642",
    );

    if (response.statusCode == 200) {
      return NewsModel.getData(response.data);
    } else {
      throw Exception("Error fetching data");
    }
  }
}
