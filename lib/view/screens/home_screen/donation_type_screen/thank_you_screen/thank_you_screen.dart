// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/view/components/custom_image/custom_image.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xffD9EEEF),
                Color(0xffFFFFFF),
              ]),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 160.h),
          child: Column(
            children: [
              CustomText(
                text: "Thank you for\nhelping the Ummah",
                fontSize: 32.w,
                fontWeight: FontWeight.w400,
                color: AppColors.primary,
                bottom: 10.h,
              ),
              CustomImage(imageSrc: AppIcons.loveIcon,),
              CustomText(
                text: "You are already contributing a round up to an organisation on this bank account. Swap your contribution or select another bank account",
                fontSize: 16.w,
                fontWeight: FontWeight.w400,
                color: AppColors.primary,
                maxLines: 5,
                bottom: 20.h,
              ),
              CustomText(
                text: "Daar ibn Abas Team",
                fontSize: 20.w,
                fontWeight: FontWeight.w400,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
