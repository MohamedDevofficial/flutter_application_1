import 'package:NewsApp/Models/article_model.dart';
import 'package:flutter/material.dart';

class NewsTile extends StatelessWidget {
   NewsTile({super.key , required this.articlesList});
 final ArticleModel articlesList;

  @override
  Widget build(BuildContext context) {
    return Column(
      //mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(articlesList.imageUrl??'',
                      // width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        Text(
          articlesList.title??'',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          maxLines: 2,
        ),
        SizedBox(height: 12),
        Text(
          articlesList.suptitle??'',
          style: TextStyle(fontSize: 14, color: Colors.grey),
          maxLines: 2,
        ),
      ],
    );
  }
}
