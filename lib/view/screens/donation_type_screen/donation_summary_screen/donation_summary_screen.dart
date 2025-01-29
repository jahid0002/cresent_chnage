// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_from_card/custom_from_card.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/inner_widget/custom_home_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DonationSummaryScreen extends StatelessWidget {
  const DonationSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHomeBanner(
            titleNameText: "Summary",
          ),
          SizedBox(
            height: 20,
          ),
          CustomText(
            text: "Your are Rounding\nup to Youth Project",
            fontSize: 20.w,
            fontWeight: FontWeight.w400,
            color: AppColors.black,
            bottom: 20.h,
          ),
          CustomText(
            text: "Round up will be enabled and a limit\nof  __ for the month",
            fontSize: 16.w,
            fontWeight: FontWeight.w400,
            color: AppColors.black,
            bottom: 40.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                CustomFormCard(
                   hasBackgroundColor: true,
                  maxLine: 3,
                    title: "Write a message",
                    controller: TextEditingController()),
                SizedBox(height: 20.h,),
                CustomButton(onTap: (){
                  Get.toNamed(AppRoutes.homeScreen);
                }, title: AppStrings.donate,fillColor: AppColors.primary,)
              ],
            ),
            
          )
        ],
      ),
    );
  }
}
