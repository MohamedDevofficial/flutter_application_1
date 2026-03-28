import 'package:NewsApp/widjets/buildNewsTileNewsList.dart';
import 'package:flutter/material.dart';
import 'package:NewsApp/widjets/Categories_Listvew.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("News "),
            Text("Cloud", style: TextStyle(color: Colors.orangeAccent)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: CategoryListView()),
              buildNewsTileListView(category: "technology"),
          ],
        ),
      ),
    );
  }


}
