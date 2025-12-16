import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app/controllers/news_controller.dart';

import '../../utils/constants/colors.dart';

class SearchWidget extends StatefulWidget {
  const SearchWidget({super.key});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {

  NewsController newsController = Get.find();

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 56,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
                blurRadius: 4,
                color: AppColors.darkGrey
            )
          ]
      ),
      child: TextFormField(
        controller: searchController,
        onChanged: (value){
          newsController.searchNews(value);
        },
        decoration: InputDecoration(
            hintText: 'Search News',
            hintStyle: const TextStyle(color: AppColors.darkGrey),
            prefixIcon: InkWell(
              onTap: (){
                newsController.searchNews(searchController.text);
              },
                child: const Icon(Icons.search, color: AppColors.darkerGrey,)),
            suffixIcon: Obx((){
              if(newsController.isNewsForYouLoading.value){
                return const SizedBox(
                  height: 20,
                  width: 20,
                  child: Padding(padding: EdgeInsets.all(12),
                  child: CircularProgressIndicator(strokeWidth: 2,),
                  ),
                );
              }
              else if(searchController.text.isNotEmpty){
                return InkWell(
                  onTap: (){
                    searchController.clear();
                    newsController.newsForYouList.clear();
                  },
                  child: const Icon(Icons.clear, color: AppColors.darkerGrey,),
                );
              }
              else{
                return const SizedBox.shrink();
              }
            } ),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none
            ),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none
            )
        ),
      ),
    );
  }
}
