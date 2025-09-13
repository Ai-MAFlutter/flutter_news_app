import 'package:flutter/material.dart';
import 'package:news_application/models/news_model.dart';
import 'package:news_application/services/news_services.dart';

class NewsProvider extends ChangeNotifier {
  NewsModel? newsModel;

  Future<void> getNews({required String category}) async {
    // 1. جلب البيانات باستخدام الفئة المحددة
    newsModel = await NewsService.getData(category: category, catogry: '');
    
    // 2. إخطار المستمعين بعد تحديث النموذج
    notifyListeners();
  }
}