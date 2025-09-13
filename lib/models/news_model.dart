class NewsModel {
  List news;
  NewsModel({required this.news});
  factory NewsModel.getData(Map<String,dynamic>json){
    return NewsModel(news: json["articles"]);

  }
}