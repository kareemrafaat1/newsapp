
import 'package:flutter/material.dart';
import 'package:testingapp/Widgets/category_list.dart';
import 'package:testingapp/Widgets/news_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  centerTitle: true,
  backgroundColor: Colors.transparent,
  elevation: 0,
  title: const Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text("News",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.orange)),
      Text("Cloud",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold)),

    ],
  ),
    ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          shrinkWrap: true,
          children: const [
            CategoryList(),
            NewsList(category: 'general',)
          ],
        ),
      ),




    );
  }
}





