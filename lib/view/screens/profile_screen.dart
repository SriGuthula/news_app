import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
          child: AppBar(
            title: const Padding(
              padding: EdgeInsets.only(top: 16.0),
              child: Text('Profile',
                style: TextStyle( fontSize: 22,
                    fontWeight: FontWeight.bold, // Regular
                    height: 20 / 16, // Line height is 24px, font size is 16px
                    color: AppColors.black,
                    fontFamily: 'Poppins'
                ),
              ),
            ),
            centerTitle: true,
          )
      ),
    );
  }
}
