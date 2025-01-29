// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/inner_widget/custom_home_banner.dart';
import 'package:crescent_changes/view/screens/home/inner_widget/custom_home_three_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ReOccurringChoosePeriod extends StatelessWidget {
  const ReOccurringChoosePeriod({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHomeBanner(
            titleNameText: "Choose a",
            lasttitleNameText: "Period",
          ),
          SizedBox(
            height: 100,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                     Row(
                       children: [
                         CustomHomeThreeButton(
                           onTap: () {
                             Get.toNamed(AppRoutes.setDailyScreen);
                           },
                           name: "Daily",
                           fontSize: 20.w,
                         ),
                         CustomHomeThreeButton(
                           onTap: () {
                             Get.toNamed(AppRoutes.setDailyScreen);
                           },
                           name: "Weekly",
                           fontSize: 20.w,
                         ),
                       ],
                     ),
                     SizedBox(height: 10.h,),
                     Row(
                       children: [
                         CustomHomeThreeButton(
                           onTap: () {
                             Get.toNamed(AppRoutes.setDailyScreen);
                           },
                           name: "Bi-Weekly",
                           fontSize: 20.w,
                         ),
                         CustomHomeThreeButton(
                           onTap: () {
                             Get.toNamed(AppRoutes.setDailyScreen);
                           },
                           name: "Monthly",
                           fontSize: 20.w,
                         ),
                       ],
                     ),
                      SizedBox(height: 10.h,),
                      CustomHomeThreeButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.setDailyScreen);
                        },
                        name: "Yearly",
                        fontSize: 20.w,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
