import 'package:flutter/material.dart';
import 'package:news_app/model/news_model.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({super.key, required this.newsModel});
  final NewsModel newsModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () async {
            {
              final url = Uri.parse(newsModel.url ?? '');
              await launchUrl(url, mode: LaunchMode.inAppWebView);
            }
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 8),
            width: MediaQuery.of(context).size.width,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                fit: BoxFit.fill,
                image: NetworkImage(
                  newsModel.image ?? 'https://via.placeholder.com/400',
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          newsModel.title ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 4),
        Text(
          newsModel.categoryName ?? '',
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
        Divider(),
      ],
    );
  }
}
