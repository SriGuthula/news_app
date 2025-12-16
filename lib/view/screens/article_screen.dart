import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app/controllers/news_controller.dart';
import 'package:news_app/view/screens/news_details.dart';
import 'package:news_app/view/widgets/searchWidget.dart';

import '../widgets/newstile.dart';

class ArticleScreen extends StatelessWidget {
  ArticleScreen({super.key});

  NewsController newsController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      //appBar: AppBar(backgroundColor: Colors.white,),
      body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                padding: const EdgeInsets.all(2),
                children:  [
                  const SearchWidget(),
                  const SizedBox(height: 16,),
                  GetBuilder<NewsController>(
                      builder: (NewsController controller) {
                        return Column(
                          children: controller.newsForYouList.map((e) => Newstile(
                              author: e.author,
                              title: e.title,
                              time: "${e.publishedAt.day.toString()} days ago",
                              imageurl: e.urlToImage,
                              ontap: (){
                                Get.to(() => NewsDetails(info: e));
                              }
                          )).toList(),
                        );
                      }
                  ),
                ],
              ),
            ),
          )
      ),
    );
  }
}



