// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/helper/shared_prefe/shared_prefe.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_const/app_const.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class EnvelopTypeScreen extends StatelessWidget {
  const EnvelopTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomNetworkImage(
            imageUrl: AppConstants.banner1,
            height: MediaQuery.sizeOf(context).height / 3.5,
            width: MediaQuery.sizeOf(context).width,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomRoyelAppbar(
                  leftIcon: true,
                ),
                CustomText(
                  left: 20.w,
                  text: "Daar Ibn Abas",
                  fontSize: 32.w,
                  fontWeight: FontWeight.w500,
                ),
                CustomText(
                  left: 20.w,
                  text: "@DIA",
                  fontSize: 16.w,
                  fontWeight: FontWeight.w400,
                )
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 30.w),
            width: MediaQuery.sizeOf(context).width,
            decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20.r),
                  bottomRight: Radius.circular(20.r),
                )),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: "Envelop",
                  fontSize: 32.w,
                  fontWeight: FontWeight.w400,
                  right: 4.w,
                ),
                CustomText(
                  text: "Type",
                  fontSize: 32.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.lightBlue2,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 80,
          ),
          //================== Button =========
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Column(
              children: [
                CustomButton( 
                   fillColor: AppColors.white02,
                  textColor: AppColors.black,
                  onTap: () async{
                    final type = await SharePrefsHelper.getString(AppConstants.donationType);

                    if(type == AppStrings.roundUp){
                      Get.toNamed(AppRoutes.roundUpThreshholdScreen);
                    }else if (type == AppStrings.oneTime){
                      Get.toNamed(AppRoutes.oneTimeScreen);
                    }else {
                      Get.toNamed(AppRoutes.reOccurring);
                    }
                  },
                  title: AppStrings.youth,
                ),
                SizedBox(
                  height: 20,
                ),
                CustomButton(
                  fillColor: AppColors.white02,
                  textColor: AppColors.black,
                  onTap: () async{
                    final type = await SharePrefsHelper.getString(AppConstants.donationType);

                    if(type == AppStrings.roundUp){
                      Get.toNamed(AppRoutes.roundUpThreshholdScreen);
                    }else if (type == AppStrings.oneTime){
                     Get.toNamed(AppRoutes.oneTimeScreen);
                    }else {
                     Get.toNamed(AppRoutes.reOccurring);
                    }

                    // Get.toNamed(AppRoutes.donationSummaryScreen);
                  },
                  title: AppStrings.utilities,
                ),
                SizedBox(
                  height: 20,
                ),
                CustomButton(
                  fillColor: AppColors.white02,
                  textColor: AppColors.black,
                  onTap: () async{
                    final type = await SharePrefsHelper.getString(AppConstants.donationType);

                    if(type == AppStrings.roundUp){
                      Get.toNamed(AppRoutes.roundUpThreshholdScreen);
                    }else if (type == AppStrings.oneTime){
                      Get.toNamed(AppRoutes.oneTimeScreen);
                    }else {
                      Get.toNamed(AppRoutes.reOccurring);
                    }
                  },
                  title: AppStrings.imamAndSheikh,
                ),
                SizedBox(
                  height: 20,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
