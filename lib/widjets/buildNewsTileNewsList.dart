import 'package:NewsApp/Models/article_model.dart';
import 'package:NewsApp/services/news_services.dart';
import 'package:NewsApp/widjets/error.dart';
import 'package:NewsApp/widjets/loadingWidget.dart';
import 'package:NewsApp/widjets/news_tile_ListView.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class buildNewsTileListView  extends StatefulWidget {
   buildNewsTileListView({super.key, required this.category});

 final category;
  @override
  State<buildNewsTileListView> createState() => _buildNewsTileListViewState();
}

class _buildNewsTileListViewState extends State<buildNewsTileListView> {
   var newsData;
  @override
  void initState() {
    super.initState();
      newsData= NewsService().getTechnologyNews(widget.category);
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future:  newsData,
     builder: (context, snapshot) {
      if(snapshot.hasData){
        return NewsTileListView(articlesList: snapshot.data ?? []);
      }else if(snapshot.hasError){
        return errorDataWidget(errolMessage: snapshot.error.toString());
      }
      return loadingWidget();
     }
     
     );

  } 
}

