import 'package:flutter/material.dart';
import 'package:testingapp/Models/category_model.dart';
import 'category_card.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CategoryModel> categories =[
      CategoryModel(image: "assets/images/kkk.png", title: 'business'),
      CategoryModel(image: "assets/images/kkk.png", title: 'health'),
      CategoryModel(image: "assets/images/kkk.png", title: 'general'),
      CategoryModel(image: "assets/images/kkk.png", title: 'sports'),
      CategoryModel(image: "assets/images/kkk.png", title: 'science'),
      CategoryModel(image: "assets/images/kkk.png", title: 'technology'),


      CategoryModel(image: "assets/images/kkk.png", title: 'entertainment')
    ];

    return SizedBox(
      height: 150,

      child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,itemBuilder: (context ,index){
        return CategoryCard(
          category: categories[index],
        );

      }),
    );
  }
}
