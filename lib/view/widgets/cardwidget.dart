import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';

class Cardwidget extends StatefulWidget {

  final String imageUrl;
  final String tag;
  final String time;
  final String title;
  final String author;
  final VoidCallback ontap;
  const Cardwidget({super.key, required this.imageUrl, required this.tag, required this.time, required this.title, required this.author, required this.ontap});

  @override
  State<Cardwidget> createState() => _CardwidgetState();
}

class _CardwidgetState extends State<Cardwidget> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.ontap,
      child: Container(
        margin: const EdgeInsets.only(left: 1,top: 2,bottom: 2,right: 16),
        padding: const EdgeInsets.all(8),
        height:370,
        width:250,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow:const [
            BoxShadow(
                blurRadius: 4,
                color: AppColors.darkGrey
            )
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                height: 200,
                width: 218,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColors.black
                ),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(widget.imageUrl, fit: BoxFit.cover,)),
              ),
            ),
            const SizedBox(height: 8,),
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.tag,
                  style: const TextStyle(fontSize: 14,
                    fontWeight: FontWeight.normal, // Regular
                    height: 20 / 16, // Line height is 24px, font size is 16px
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(width: 8,),
                Text(widget.time,
                  style: const TextStyle(fontSize: 12,
                    fontWeight: FontWeight.normal, // Regular
                    height: 20 / 16, // Line height is 24px, font size is 16px
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
             const SizedBox(height: 8,),
             Flexible(
              child: Text(widget.title,
                maxLines: 4,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600, // Regular
                  height: 20 / 16, // Line height is 24px, font size is 16px
                  color: AppColors.black,
                ),
              ),
            ),
            const SizedBox(height: 8,),
             Row(
              children: [
                const CircleAvatar(
                  radius: 15,
                  backgroundColor: AppColors.darkPrimary2,
                ),
                const SizedBox(width: 4,),
                Flexible(
                  child: Text(widget.author,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

      ),
    );
  }
}
