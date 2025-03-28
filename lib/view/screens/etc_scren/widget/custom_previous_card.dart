// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../components/custom_text/custom_text.dart';
class CustomPreviousCard extends StatelessWidget {
  final String? price;
  final String? date;
  const CustomPreviousCard({super.key, this.price, this.date});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Container(
        width: MediaQuery.sizeOf(context).width,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.white02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: price?? "\$0.5",
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
            CustomText(
              text: date ??"23rd Nov 2024",
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            )
          ],
        ),
      ),
    );
  }
}
