// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_image/custom_image.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_icons/app_icons.dart';
import '../../../../utils/app_strings/app_strings.dart';
import '../../../components/custom_royel_appbar/custom_royel_appbar.dart';
import '../../../components/custom_text_field/custom_text_field.dart';

class RoundupAccountsScreen extends StatelessWidget {
  const RoundupAccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 120.h,
            width: MediaQuery.sizeOf(context).width,
            decoration: BoxDecoration(color: AppColors.primary),
            child: CustomRoyelAppbar(
              titleName: AppStrings.roundUpAccounts,
             // rightIcon: AppIcons.settings,
              textColor: AppColors.white,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Column(
              children: [
                CustomText(
                  text:
                      "Penny Pledger purchases on these accounts for Round-Ups. The money to donate comes from the linked on the accounts setting screen",
                  fontSize: 14.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black_05,
                  maxLines: 5,
                  bottom: 30.h
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                   Row(
                     children: [
                       CustomImage(imageSrc: AppIcons.lion),
                       CustomText(text: "IGN",fontSize: 20.w,fontWeight: FontWeight.w400,color: AppColors.black,left: 6.w,),
                     ],
                   ),
                    CustomText(text: "Unlink",fontSize: 16.w,fontWeight: FontWeight.w400,color: AppColors.primary,),
                  ],
                ),
                SizedBox(height: 20.h,),
                CustomTextField(
                  onTap: (){
                   // Get.toNamed(AppRoutes.notificationScreen);
                  },
                  readOnly: true,
                  fillColor: AppColors.white3,
                  hintText: "Bank account 1 ",
                  suffixIcon: Icon(
                    Icons.add_circle_outline,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 12.h,),
                CustomTextField(
                  onTap: (){
                    // Get.toNamed(AppRoutes.notificationScreen);
                  },
                  readOnly: true,
                  fillColor: AppColors.white3,
                  hintText: "Bank account 1 ",
                  suffixIcon: Icon(
                    Icons.add_circle_outline,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 12.h,),
                CustomTextField(
                  onTap: (){
                    // Get.toNamed(AppRoutes.notificationScreen);
                  },
                  readOnly: true,
                  fillColor: AppColors.white3,
                  hintText: "Bank account 1 ",
                  suffixIcon: Icon(
                    Icons.add_circle_outline,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 12.h,),
              ],
            ),
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 40.0),
        child: CustomButton(onTap: (){}, title: "Add Round-Up Account",fillColor: AppColors.primary,),
      ),
    );
  }
}
