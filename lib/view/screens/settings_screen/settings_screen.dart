// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text_field/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          CustomRoyelAppbar(
            leftIcon: true,
            textColor: AppColors.white,
            titleName: AppStrings.setting,
          ),
          SizedBox(
            height: 40.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
            child: Column(
              children: [
                //========= personal =========
                CustomTextField(
                  onTap: (){
                    Get.toNamed(AppRoutes.personalScreen);
                  },
                  readOnly: true,
                  fillColor: AppColors.white,
                  hintText: AppStrings.personal,
                  suffixIcon: Icon(
                    Icons.add_circle_outline,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 8.h,),
                //========= Security =========
                CustomTextField(
                  onTap: (){
                    Get.toNamed(AppRoutes.securityScreen);
                  },
                  readOnly: true,
                  fillColor: AppColors.white,
                  hintText: AppStrings.security,
                  suffixIcon: Icon(
                    Icons.add_circle_outline,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 8.h,),
                //========= Notifications =========
                CustomTextField(
                  onTap: (){
                    Get.toNamed(AppRoutes.notificationScreen);
                  },
                  readOnly: true,
                  fillColor: AppColors.white,
                  hintText: AppStrings.notifications,
                  suffixIcon: Icon(
                    Icons.add_circle_outline,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 8.h,),
                //========= Finance =========
                CustomTextField(
                  onTap: (){
                    Get.toNamed(AppRoutes.subscriptionsScreen);
                  },
                  readOnly: true,
                  fillColor: AppColors.white,
                  hintText: AppStrings.subscriptions,
                  suffixIcon: Icon(
                    Icons.add_circle_outline,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 8.h,),
                //========= Support =========
                CustomTextField(
                  onTap: (){},
                  readOnly: true,
                  fillColor: AppColors.white,
                  hintText: AppStrings.support,
                  suffixIcon: Icon(
                    Icons.add_circle_outline,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 60.h,),

              ],
            ),
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30.0),
        child: CustomButton(onTap: (){}, title: AppStrings.logOut,fillColor: AppColors.lightGreen2,textColor: AppColors.primary,),
      ),
    );
  }
}
