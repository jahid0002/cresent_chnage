// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/home_screen/rewards_screen/inner_widget/custom_reward_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: MediaQuery.sizeOf(context).width,
            height: 180.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20)),
                color: AppColors.primary),
            child: Column(
              children: [
                CustomRoyelAppbar(
                  titleName: AppStrings.yourRewards,
                  textColor: AppColors.white,
                ),
                CustomText(
                  text: "Contribute more to unlock more",
                  fontSize: 13.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                )
              ],
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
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
    );
  }
}
