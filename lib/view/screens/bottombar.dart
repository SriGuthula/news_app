import 'package:flutter/material.dart';
import 'package:news_app/view/screens/article_screen.dart';
import 'package:news_app/view/screens/home_screen.dart';
import 'package:news_app/view/screens/news_details.dart';
import 'package:news_app/view/screens/profile_screen.dart';

import '../../utils/constants/colors.dart';

class Bottombar extends StatefulWidget {
  const Bottombar({super.key});

  @override
  State<Bottombar> createState() => _BottombarState();
}

class _BottombarState extends State<Bottombar> {

 int selectedIndex = 0;
 final List<Widget> screens = [
   const HomeScreen(),
    ArticleScreen(),
   const ProfileScreen()
 ];

 void onItemTapped(int index){
   setState(() {
     selectedIndex = index;
   });
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16)),
            boxShadow: [
              BoxShadow(
                  color: AppColors.grey.withOpacity(0.16),
                  blurRadius: 10,
                  offset:  const Offset(0, -2)
              )
            ]
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16)),
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.home_outlined, size: 30,),
                  activeIcon: Icon(Icons.home, size: 30,),
                  label: 'Home'
                ),
                BottomNavigationBarItem(
                    icon: Icon(Icons.book_outlined, size: 30,),
                  activeIcon: Icon(Icons.book, size: 30,),
                  label: 'Article'
                ),
                BottomNavigationBarItem(
                    icon: Icon(Icons.settings_applications_outlined, size: 30,),
                  activeIcon: Icon(Icons.settings_applications, size: 30,),
                  label: 'Profile'
                )
              ],
            currentIndex: selectedIndex,
            selectedItemColor: AppColors.black,
            unselectedItemColor: AppColors.black,
            onTap: onItemTapped,

          ),
        ),
      ),
    );
  }
}
