import 'package:flutter/material.dart';
import 'package:news_app/model/news_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widget/news_card.dart';

class NewsListView extends StatefulWidget {
  const NewsListView({super.key});

  @override
  State<NewsListView> createState() => _NewsListViewState();
}

class _NewsListViewState extends State<NewsListView> {
  List<NewsModel> newsList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getNews();
  }

  void getNews() async {
    final articles = await NewsService().getNews('general');
    setState(() {
      newsList = articles.map((e) => NewsModel.fromJson(e)).toList();
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return Center(child: CircularProgressIndicator());

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: newsList.length,
      itemBuilder: (context, index) {
        return NewsCard(newsModel: newsList[index]);
      },
    );
  }
}
