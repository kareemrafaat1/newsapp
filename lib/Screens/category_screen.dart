import 'package:flutter/material.dart';
import 'package:testingapp/Widgets/news_list.dart';

class CategoryScreen extends StatelessWidget {
  final String category ;

  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$category News"),
      ),
      body:SingleChildScrollView(
        child: NewsList(category: category,),
      ),
      
      
      //  NewsList(category: category,),
    );
  }
}
