// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/inner_widget/custom_home_banner.dart';
import 'package:crescent_changes/view/screens/home/inner_widget/custom_home_three_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ReOccurring extends StatelessWidget {
  const ReOccurring({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHomeBanner(
            titleNameText: "Re",
            lasttitleNameText: "Occurring",
          ),
          SizedBox(
            height: 100,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                CustomText(
                  text:
                  "Set a limit to your round up deposit per month ( leave blank) ",
                  fontSize: 16.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  maxLines: 3,
                  bottom: 20.h,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomHomeThreeButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.reOccurringChoosePeriod);
                        },
                        name: "\$10",
                        fontSize: 20.w,
                      ),
                      CustomHomeThreeButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.reOccurringChoosePeriod);
                        },
                        name: "\$20",
                        fontSize: 20.w,
                      ),
                      CustomHomeThreeButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.reOccurringChoosePeriod);
                        },
                        name: "\$30",
                        fontSize: 20.w,
                      ),
                      CustomHomeThreeButton(
                        onTap: () {
                          Get.toNamed(AppRoutes.reOccurringChoosePeriod);
                        },
                        name: "\$40",
                        fontSize: 20.w,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                GestureDetector(
                    onDoubleTap: () {
                      Get.toNamed(AppRoutes.customAmountScreen);
                    },
                    child: CustomHomeThreeButton(
                      name: "Custom",
                      fontSize: 20.w,
                    )),
              ],
            ),
          )
        ],
      ),
    );
  }
}
