import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app/controllers/news_controller.dart';
import 'package:news_app/data/models/news_info.dart';
import '../../utils/constants/colors.dart';

class NewsDetails extends StatefulWidget {
  final NewsModel info;
  const NewsDetails({super.key, required this.info, });

  @override
  State<NewsDetails> createState() => _NewsDetailsState();
}

class _NewsDetailsState extends State<NewsDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
          child: AppBar(
            leadingWidth: 40,
            leading: InkWell(
              onTap: (){
                Get.back();
              },
              child: const Icon(Icons.arrow_back_ios_rounded),
            ),
            title: const Text('Back'),
            backgroundColor: Colors.white,
          )
      ),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Center(
                    child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: GetBuilder<NewsController>(
                builder: (NewsController controller){
                 return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 300,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow:const [
                        BoxShadow(
                            blurRadius: 4,
                            color: AppColors.darkGrey
                        )
                      ],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(widget.info.urlToImage,fit: BoxFit.cover, width: Get.size.width,)),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                   Text(widget.info.title,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w700, // Regular
                      height: 20 / 16, // Line height is 24px, font size is 16px
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                 Text('${widget.info.publishedAt.day.toString()} days ago',
                    style: const TextStyle(fontSize: 12,
                      fontWeight: FontWeight.normal, // Regular
                      height: 20 / 16, // Line height is 24px, font size is 16px
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                   Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppColors.darkPrimary2,
                        radius: 15,
                      ),
                      const SizedBox(width: 4,),
                      Text(widget.info.author,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.normal,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Text(widget.info.description,
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: AppColors.black.withOpacity(0.8),
                              letterSpacing: 0.5
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }
            )
                    ),
                  ),
          ),
      ),
    );
  }
}
