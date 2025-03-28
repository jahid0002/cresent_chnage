// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'widget/custom_reoccuring_card.dart';

class TotalReoccuringPage extends StatelessWidget {
  const TotalReoccuringPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(
        leftIcon: true,
        arrowBackColor: AppColors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: AppStrings.totalreccurring,
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
            CustomText(
              text: "\$50",
              fontSize: 80.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
            CustomText(
              text: 'Contributing to 3 organisations',
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
              bottom: 50.h,
            ),
            CustomText(
              text: 'Summary Re- Occurring donations',
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
              bottom: 10.h,
            ),
            Column(
              children: List.generate(3, (index){return CustomReoccuringCard();}),
            )
          ],
        ),
      ),
    );
  }
}
