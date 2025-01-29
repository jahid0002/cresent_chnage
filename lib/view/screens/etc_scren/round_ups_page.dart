// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoundUpsPage extends StatelessWidget {
  const RoundUpsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(
        leftIcon: true,
        titleName: "Round - Ups",
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomText(
              text: "\$30",
              fontSize: 80.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
              bottom: 20.h,
            ),
            CustomText(
              text: "Lebanese Muslim Association",
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
              bottom: 4.h,
            ),
            CustomText(
              text: "Monday Dec 3 2024",
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.primary2,
              bottom: 4.h,
            ),
            CustomText(
              text: "10:00 AM (Syd/Melb Time)",
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
              bottom: 4.h,
            ),
            CustomText(
              text: "Receipt No. 121212112",
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30.0),
        child: CustomButton(onTap: (){}, title: AppStrings.downloadReceipt,fillColor: AppColors.primary,),
      ),
    );
  }
}
