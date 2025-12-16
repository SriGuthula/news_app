import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:news_app/data/models/news_info.dart';


class NewsController extends GetxController implements GetxService {
  RxList<NewsModel> trendingNewsList = <NewsModel>[].obs;
  RxList<NewsModel> trendingNews5 = <NewsModel>[].obs;
  RxList<NewsModel> newsForYouList = <NewsModel>[].obs;
  RxList<NewsModel> newsForYou5 = <NewsModel>[].obs;
  RxList<NewsModel> appleList = <NewsModel>[].obs;
  RxList<NewsModel> appleList5 = <NewsModel>[].obs;
  RxList<NewsModel> teslaList = <NewsModel>[].obs;
  RxList<NewsModel> teslaList5 = <NewsModel>[].obs;
  RxList<NewsModel> businessHeadlinesList = <NewsModel>[].obs;
  RxList<NewsModel> businessHeadlinesList5 = <NewsModel>[].obs;
  RxBool isTrendingLoading = false.obs;
  RxBool isNewsForYouLoading = false.obs;
  RxBool isAppleLoading = false.obs;
  RxBool isTeslaLoading = false.obs;
  RxBool isBusinessLoading = false.obs;


  // NewsController(){
  //   getTrendingNews();
  //   getNewsForYou();
  // }

  @override
  void onInit() async{
    super.onInit();
    getTrendingNews();
    getNewsForYou();
    getAppleNews();
    getTeslaNews();
    getBusinessNews();
  }

  Future<void> getTrendingNews() async {
    isTrendingLoading.value = true;
    var baseURL = 'https://newsapi.org/v2/everything?q=tech&from=${DateFormat('yyyy-mm-dd').format(DateTime.now())}&sortBy=publishedAt&apiKey=a6a3b885634040a18db36e7e211f3a38';
    try{
      final response = await http.get(Uri.parse(baseURL));

      if (response.statusCode == 200) {
        print(response.body);
        var data = jsonDecode(response.body);
        var articles = data["articles"];
        update();
        print("articles::::::::");
        print(articles);
        for (var news in articles) {
          trendingNewsList.add(NewsModel.fromJson(news));
        }
        trendingNews5.value = trendingNewsList.sublist(0,5).obs;
      }
      else{
        var data = jsonDecode(response.body);
        Get.snackbar("error",data['message'].toString(), snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.black, colorText: Colors.white);
        print('something went wrong');
      }
    }
    catch(ex){
      Get.snackbar("An error occured", ex.toString());
    }
    isTrendingLoading.value = false;
  }

  Future<void> getNewsForYou() async {
    isNewsForYouLoading.value = true;
    var baseURL = 'https://newsapi.org/v2/everything?domains=wsj.com&apiKey=a6a3b885634040a18db36e7e211f3a38';
    try{
      final response = await http.get(Uri.parse(baseURL));

      if (response.statusCode == 200) {
        print(response.body);
        var data = jsonDecode(response.body);
        var articles = data["articles"];
        update();
        print(articles);
        for (var news in articles) {
          newsForYouList.add(NewsModel.fromJson(news));
        }
        newsForYou5.value = newsForYouList.sublist(0,5).obs;
      }
      else{
        print('something went wrong');
      }
    }
    catch(ex){
      print(ex);
    }
    isNewsForYouLoading.value = false;

  }

  Future<void> getAppleNews() async {
    isAppleLoading.value = true;

    var baseURL = "https://newsapi.org/v2/everything?q=apple&from=2025-02-19&to=2025-02-19&sortBy=popularity&apiKey=a6a3b885634040a18db36e7e211f3a38";
    try{
      final response = await http.get(Uri.parse(baseURL));

      if (response.statusCode == 200) {
        print(response.body);
        var data = jsonDecode(response.body);
        var articles = data["articles"];
        update();
        print(articles);
        for (var news in articles) {
          appleList.add(NewsModel.fromJson(news));
        }
        appleList5.value = appleList.sublist(0,5).obs;
      }
      else{
        print('something went wrong');
      }
    }
    catch(ex){
      print(ex);
    }
    isAppleLoading.value = false;
  }

  Future<void> getTeslaNews() async {
    isTeslaLoading.value = true;

    var baseURL = 'https://newsapi.org/v2/everything?q=tesla&from=2025-01-20&sortBy=publishedAt&apiKey=a6a3b885634040a18db36e7e211f3a38';
    try{
      final response = await http.get(Uri.parse(baseURL));

      if (response.statusCode == 200) {
        print(response.body);
        var data = jsonDecode(response.body);
        var articles = data["articles"];
        update();
        print(articles);
        for (var news in articles) {
          teslaList.add(NewsModel.fromJson(news));
        }
        teslaList5.value = teslaList.sublist(0,5).obs;
      }
      else{
        print('something went wrong');
      }
    }
    catch(ex){
      print(ex);
    }
    isTeslaLoading.value = false;

  }

  Future<void> getBusinessNews() async {
    isBusinessLoading.value = true;

    var baseURL = 'https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=a6a3b885634040a18db36e7e211f3a38';
    try{
      final response = await http.get(Uri.parse(baseURL));

      if (response.statusCode == 200) {
        print(response.body);
        var data = jsonDecode(response.body);
        var articles = data["articles"];
        update();
        print(articles);
        for (var news in articles) {
          businessHeadlinesList.add(NewsModel.fromJson(news));
        }
        businessHeadlinesList5.value = businessHeadlinesList.sublist(0,5).obs;
      }
      else{
        print('something went wrong');
      }
    }
    catch(ex){
      print(ex);
    }
    isBusinessLoading.value = false;
  }

  Future<void> searchNews(String search) async {
    isNewsForYouLoading.value = true;

    var baseURL = 'https://newsapi.org/v2/everything?q=$search&apiKey=a6a3b885634040a18db36e7e211f3a38';
    try{
      final response = await http.get(Uri.parse(baseURL));

      if (response.statusCode == 200) {
        print(response.body);
        var data = jsonDecode(response.body);
        var articles = data["articles"];
        newsForYouList.clear();
        update();
        print(articles);
        int i = 0;
        for (var news in articles) {
          i++;
          newsForYouList.add(NewsModel.fromJson(news));
          if(i >= 10){
            break;
          }
        }
      }
      else{
        print('something went wrong');
      }
    }
    catch(ex){
      print(ex);
    }
    isNewsForYouLoading.value = false;
  }
}