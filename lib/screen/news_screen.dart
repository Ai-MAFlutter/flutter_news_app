import 'package:flutter/material.dart';
import 'package:news_application/provider/news_provider.dart';
import 'package:news_application/widget/news_item.dart';
import 'package:provider/provider.dart';

class NewsScreen extends StatefulWidget {
  final String category;
  const NewsScreen({super.key, required this.category});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<NewsProvider>(context, listen: false).getNews(category: widget.category));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        title: Text("${widget.category} News", style: TextStyle(color: Colors.white)),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
      body: Consumer<NewsProvider>(
        builder: (context, providerObject, child) {
          var news = providerObject.newsModel?.news;

          if (news == null) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.separated(
              itemCount: news.length,
              itemBuilder: (context, index) {
                var newsReport = news[index];
                if (newsReport["urlToImage"] != null &&
                    newsReport["title"] != null &&
                    newsReport["description"] != null &&
                    newsReport["url"] != null) {
                  return NewsItem(
                    image: newsReport["urlToImage"],
                    title: newsReport["title"],
                    description: newsReport["description"],
                    url: newsReport["url"],
                  );
                } else {
                  return const SizedBox();
                }
              },
              separatorBuilder: (context, index) => const SizedBox(height: 15),
            );
          }
        },
      ),
    );
  }
}