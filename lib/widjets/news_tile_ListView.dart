import 'package:NewsApp/Models/article_model.dart';
import 'package:NewsApp/widjets/news_tile.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class NewsTileListView extends StatelessWidget {
   NewsTileListView({super.key, required this.articlesList});
    List<ArticleModel> articlesList ;
    
  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return NewsTile(articlesList: articlesList[index],);
      }, childCount: articlesList.length),
    );
  }
}
