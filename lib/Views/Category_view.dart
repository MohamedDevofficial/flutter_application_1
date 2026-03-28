import 'package:NewsApp/widjets/buildNewsTileNewsList.dart';
import 'package:flutter/material.dart';

class  CategoryView extends StatelessWidget {
    CategoryView({super.key, required this.categoryName});
final categoryName;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: CustomScrollView(
          slivers: [
              buildNewsTileListView(category: categoryName,),
          ],
        ),
      ),
    );
  }
}