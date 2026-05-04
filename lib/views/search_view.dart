import 'package:flutter/material.dart';
import 'package:news_app/widget/search_view_item.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SearchViewItem());
  }
}
