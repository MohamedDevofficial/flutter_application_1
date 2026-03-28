
import 'package:NewsApp/Models/article_model.dart';
import 'package:dio/dio.dart';

class NewsService {
  final Dio dio=Dio();



  // Technology News
  Future<List<ArticleModel>> getTechnologyNews(category) async {
    var response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=01d38f5433c44fa4b3123f1232db8301",
    );
     Map<String, dynamic> jsonData = response.data;
     List<dynamic> articles = jsonData['articles'];
     List<ArticleModel> articlesList = [];
      for (var article in articles) {
        articlesList.add(
          ArticleModel(
            imageUrl: article['urlToImage']??'',
            title: article['title']??'',
            suptitle:article['description']??'',
          ),
        );
      }
     return articlesList;
  }
}
 