import 'package:NewsApp/Views/Category_view.dart';
import 'package:flutter/material.dart';
import 'package:NewsApp/Models/Category_Model.dart';

class CategoryCard extends StatelessWidget {
   CategoryCard({super.key, required this.category, });
  final CategoryModel category;
  

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
        Navigator.of(context).push(MaterialPageRoute(builder: (context){
          return CategoryView(categoryName: category.name,);
        }));
      },

      child: Container(
        height: 85,
        width: 160,
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: NetworkImage(category.image),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.black.withOpacity(0.35),
          ),
          child: Center(
            child: Text(
              category.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
