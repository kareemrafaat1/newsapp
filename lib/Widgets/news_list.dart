import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:testingapp/Models/new_model.dart';
import 'package:testingapp/api_service.dart';

import 'news_card.dart';

class NewsList extends StatefulWidget {
  final String category ;

  const NewsList({super.key, required this.category});

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  List <NewsModel>news = [];
  bool isLoading = true ;
 @override
  void initState() {
    super.initState();
    getNews();
  }
  getNews()async{

   news = await ApiServices(Dio()).getNewsData(category:widget.category );
    isLoading = false;
    setState(() {

    });

  }
  @override
  Widget build(BuildContext context) {


    return isLoading ? const CircularProgressIndicator():ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: news.length,
        itemBuilder: (context, index) {
          return NewsCard(neW: news[index]);
        });
  }
}
