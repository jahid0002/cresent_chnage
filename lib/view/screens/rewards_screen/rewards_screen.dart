// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/rewards_screen/inner_widget/custom_reward_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../components/custom_text_field/custom_text_field.dart';
import '../home/inner_widget/custom_home_three_button.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(leftIcon: true, titleName: AppStrings.yourRewards, textColor: AppColors.white,),
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            CustomTextField(
              isDens: true,
              hintText: AppStrings.search,
              prefixIcon: Icon(
                Icons.search,
                size: 28,
              ),
              fillColor: AppColors.white,
            ),
            SizedBox(height: 15.h,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  CustomHomeThreeButton(
                  color: AppColors.lightGreen2,
                    textClr: AppColors.primary,
                    onTap: () {
                      // Get.toNamed(AppRoutes.duplicateScreen);
                    },
                    name: "All",
                    fontSize: 20.w,

                  ),
                  CustomHomeThreeButton(
                    color: AppColors.lightGreen2,
                    textClr: AppColors.primary,
                    onTap: () {
                      // Get.toNamed(AppRoutes.duplicateScreen);
                    },
                    name: "Entertainment",
                    fontSize: 20.w,
                  ),
                  CustomHomeThreeButton(
                    color: AppColors.lightGreen2,
                    textClr: AppColors.primary,
                    onTap: () {
                      // Get.toNamed(AppRoutes.duplicateScreen);
                    },
                    name: "Food",
                    fontSize: 20.w,
                  ),
                  CustomHomeThreeButton(
                    color: AppColors.lightGreen2,
                    textClr: AppColors.primary,
                    onTap: () {
                      // Get.toNamed(AppRoutes.duplicateScreen);
                    },
                    name: "Clothing",
                    fontSize: 20.w,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h,),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: List.generate(3, (index) {
                  return CustomRewardContainer();
                }),
              ),
            )
          ],
        ),
      ),
    );
  }
}
