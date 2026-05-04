import 'package:flutter/material.dart';
import 'package:news_app/widget/news_list_view.dart';

class NewsViewItem extends StatelessWidget {
  const NewsViewItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: Text(
              'Good morning, Mohamed',
              style: TextStyle(color: Colors.grey, fontSize: 18),
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Today\'s Headlines',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Top News',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'see all',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xffE2533A),
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Expanded(child: NewsListView()),
        ],
      ),
    );
  }
}
