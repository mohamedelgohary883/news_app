import 'package:flutter/material.dart';
import 'package:news_app/widget/category_news_view.dart';
import 'package:news_app/widget/custom_category.dart';
import 'package:news_app/widget/custom_text_field.dart';

class SearchViewItem extends StatelessWidget {
  const SearchViewItem({super.key});
  final List<Map<String, String>> categories = const [
    {'name': 'Sports', 'image': 'assets/sports.avif'},
    {'name': 'Technology', 'image': 'assets/technology.jpeg'},
    {'name': 'Business', 'image': 'assets/business.avif'},
    {'name': 'Health', 'image': 'assets/health.avif'},
    {'name': 'Science', 'image': 'assets/science.avif'},
    {'name': 'Entertainment', 'image': 'assets/entertaiment.avif'},
    {'name': 'general', 'image': 'assets/general.avif'},
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: Text(
              'Explore Categories',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
            ),
          ),
          SizedBox(height: 10),

          Text(
            'Pick a topic you\'re interested in',
            style: TextStyle(color: Colors.grey, fontSize: 18),
          ),
          SizedBox(height: 20),
          CustomTextField(),
          SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 18, // مسافة أفقية بين الكارد
                mainAxisSpacing: 18, // مسافة رأسية بين الكارد
                childAspectRatio: 1.2,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return CustomCategory(
                  categoryName: categories[index]['name']!,
                  image: categories[index]['image']!,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return CategoryNewsView(
                            categoryName: categories[index]['name']!
                                .toLowerCase(),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
