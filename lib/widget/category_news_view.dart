import 'package:flutter/material.dart';
import 'package:news_app/model/news_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widget/news_card.dart';

class CategoryNewsView extends StatefulWidget {
  const CategoryNewsView({super.key, required this.categoryName});
  final String categoryName;

  @override
  State<CategoryNewsView> createState() => _CategoryNewsViewState();
}

class _CategoryNewsViewState extends State<CategoryNewsView> {
  List<NewsModel> newsList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getNews();
  }

  void getNews() async {
    final articles = await NewsService().getNews(widget.categoryName);
    setState(() {
      newsList = articles.map((e) => NewsModel.fromJson(e)).toList();
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName.toUpperCase()),
        backgroundColor: Color(0xff0D0D18),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ListView.builder(
                itemCount: newsList.length,
                itemBuilder: (context, index) {
                  return NewsCard(newsModel: newsList[index]);
                },
              ),
            ),
    );
  }
}
