import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';

class Newstile extends StatefulWidget {
  final String author;
  final String title;
  final String time;
  final String imageurl;
  final VoidCallback ontap;
  const Newstile({super.key, required this.author, required this.title, required this.time, required this.imageurl, required this.ontap});

  @override
  State<Newstile> createState() => _NewstileState();
}

class _NewstileState extends State<Newstile> {
  
  
  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: widget.ontap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(8),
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
        child: Row(
          children: [
            Container(
              margin: const EdgeInsets.only(right: 8),
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.black
              ),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    widget.imageurl,
                  fit: BoxFit.cover,)
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    //mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 10,
                        backgroundColor: AppColors.darkPrimary2,
                      ),
                      const SizedBox(width: 4,),
                      Expanded(
                        child: Text( widget.author,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: AppColors.black,
                            overflow: TextOverflow.ellipsis
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14,),
                  Text(widget.title,
                    maxLines: 2,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600, // Regular
                        height: 20 / 16, // Line height is 24px, font size is 16px
                        color: AppColors.black,
                        overflow: TextOverflow.ellipsis
                    ),
                  ),
                  const SizedBox(height: 14,),
                   Text(widget.time,
                    style: const TextStyle(fontSize: 12,
                      fontWeight: FontWeight.normal, // Regular
                      height: 20 / 16, // Line height is 24px, font size is 16px
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
