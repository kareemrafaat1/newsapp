import 'package:flutter/material.dart';
import 'package:testingapp/Models/new_model.dart';

class NewsCard extends StatelessWidget {
  final NewsModel neW;

  const NewsCard({super.key, required this.neW});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Container(
          height: 200,
           width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(image: NetworkImage(neW.image??"")),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          neW.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          neW.subtitle??"",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        )
      ],
    );
  }
}
