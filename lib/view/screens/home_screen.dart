import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app/controllers/news_controller.dart';
import 'package:news_app/view/screens/news_details.dart';
import 'package:news_app/view/screens/profile_screen.dart';
import '../../utils/constants/colors.dart';
import '../widgets/cardwidget.dart';
import '../widgets/newstile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key,});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  NewsController newsController = Get.put(NewsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: AppBar(
          backgroundColor: Colors.white,
          leading:  const Icon(Icons.dashboard,color: AppColors.black, size: 40,),
          title: const Text('Daily Bulletin',
            style: TextStyle( fontSize: 22,
            fontWeight: FontWeight.bold, // Regular
            height: 20 / 16, // Line height is 24px, font size is 16px
            color: AppColors.black,
              fontFamily: 'Poppins'
            ),
          ),
          actions: [
           Padding(
             padding: const EdgeInsets.only(right: 16.0),
             child: InkWell(
               onTap: (){
                 //newsController.getTrendingNews();
                 Get.to(() => const ProfileScreen());
               },
               child: const CircleAvatar(
                 backgroundColor: AppColors.grey,
                   child: Icon(Icons.person, size: 30,color: AppColors.black,)
               ),
             ),
           )
          ],
        ),
      ),
      body: SafeArea(
          child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16,),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hottest News',
                            style: TextStyle(fontSize: 18,
                            fontWeight: FontWeight.w600, // Regular
                            height: 20 / 16, // Line height is 24px, font size is 16px
                            color: AppColors.black,),
                          ),
                          Spacer(),
                          InkWell(
                            child: Text('See All',
                              style: TextStyle(fontSize: 14,
                                fontWeight: FontWeight.normal, // Regular
                                height: 20 / 16, // Line height is 24px, font size is 16px
                                color: AppColors.black,),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 8,),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: GetBuilder<NewsController>(
                          builder: (NewsController controller) {
                          return controller.isTrendingLoading.value ? const Center(child: CircularProgressIndicator(),)
                              :Row(
                            children: controller.trendingNewsList.map((data) => Cardwidget(
                              imageUrl: data.urlToImage,
                                tag: 'Trending No.1',
                                time: "${data.publishedAt.weekday.toString()} days ago",
                                title: data.title,
                                author: data.author,
                                ontap: (){
                                Get.to(()=>  NewsDetails( info: data,));
                                })
                            ).toList()
                          );
                         },
                        ),
                      ),

                      const SizedBox(height: 24,),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('News For You',
                            style: TextStyle(fontSize: 18,
                              fontWeight: FontWeight.w600, // Regular
                              height: 20 / 16, // Line height is 24px, font size is 16px
                              color: AppColors.black,),
                          ),
                          Spacer(),
                          InkWell(
                            child: Text('See All',
                              style: TextStyle(fontSize: 14,
                                fontWeight: FontWeight.normal, // Regular
                                height: 20 / 16, // Line height is 24px, font size is 16px
                                color: AppColors.black,),
                            ),
                          )
                        ],
                      ),
                      GetBuilder<NewsController>(
                        builder: (NewsController controller) {
                        return controller.isNewsForYouLoading.value ? const Center(child: CircularProgressIndicator(),) : Column(
                            children: controller.newsForYou5.map((e) =>Newstile(
                                author: e.author,
                                title: e.title,
                                time: e.publishedAt.toString(),
                                imageurl: e.urlToImage,
                              ontap: () {
                                  Get.to(() => NewsDetails(info: e));
                              },
                            )
                            ).toList()
                        );
                        }
                      ),

                      const SizedBox(height: 24,),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Apple News',
                            style: TextStyle(fontSize: 18,
                              fontWeight: FontWeight.w600, // Regular
                              height: 20 / 16, // Line height is 24px, font size is 16px
                              color: AppColors.black,),
                          ),
                          Spacer(),
                          InkWell(
                            child: Text('See All',
                              style: TextStyle(fontSize: 14,
                                fontWeight: FontWeight.normal, // Regular
                                height: 20 / 16, // Line height is 24px, font size is 16px
                                color: AppColors.black,),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 8,),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: GetBuilder<NewsController>(
                          builder: (NewsController controller) {
                            return controller.isAppleLoading.value ? const Center(child: CircularProgressIndicator(),)
                                :Row(
                                children: controller.appleList5.map((data) => Cardwidget(
                                    imageUrl: data.urlToImage,
                                    tag: 'Trending No.1',
                                    time: "${data.publishedAt.day.toString()} days ago",
                                    title: data.title,
                                    author: data.author,
                                    ontap: (){
                                      Get.to(()=>  NewsDetails( info: data,));
                                    })
                                ).toList()
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 24,),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Tesla News',
                            style: TextStyle(fontSize: 18,
                              fontWeight: FontWeight.w600, // Regular
                              height: 20 / 16, // Line height is 24px, font size is 16px
                              color: AppColors.black,),
                          ),
                          Spacer(),
                          InkWell(
                            child: Text('See All',
                              style: TextStyle(fontSize: 14,
                                fontWeight: FontWeight.normal, // Regular
                                height: 20 / 16, // Line height is 24px, font size is 16px
                                color: AppColors.black,),
                            ),
                          )
                        ],
                      ),
                      GetBuilder<NewsController>(
                          builder: (NewsController controller) {
                            return controller.isTeslaLoading.value ? const Center(child: CircularProgressIndicator(),) : Column(
                                children: controller.teslaList5.map((e) =>Newstile(
                                  author: e.author,
                                  title: e.title,
                                  time: e.publishedAt.toString(),
                                  imageurl: e.urlToImage,
                                  ontap: () {
                                    Get.to(() => NewsDetails(info: e));
                                  },
                                )
                                ).toList()
                            );
                          }
                      ),

                      const SizedBox(height: 24,),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Business News',
                            style: TextStyle(fontSize: 18,
                              fontWeight: FontWeight.w600, // Regular
                              height: 20 / 16, // Line height is 24px, font size is 16px
                              color: AppColors.black,),
                          ),
                          Spacer(),
                          InkWell(
                            child: Text('See All',
                              style: TextStyle(fontSize: 14,
                                fontWeight: FontWeight.normal, // Regular
                                height: 20 / 16, // Line height is 24px, font size is 16px
                                color: AppColors.black,),
                            ),
                          )
                        ],
                      ),
                      GetBuilder<NewsController>(
                          builder: (NewsController controller) {
                            return controller.isBusinessLoading.value ? const Center(child: CircularProgressIndicator(),) : Column(
                                children: controller.businessHeadlinesList5.map((e) =>Newstile(
                                  author: e.author,
                                  title: e.title,
                                  time: e.publishedAt.toString(),
                                  imageurl: e.urlToImage,
                                  ontap: () {
                                    Get.to(() => NewsDetails(info: e));
                                  },
                                )
                                ).toList()
                            );
                          }
                      ),
                    ],
                  ),
                ),
              ),
          ),
      ),
    );
  }
}
