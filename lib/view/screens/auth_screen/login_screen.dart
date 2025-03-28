// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_from_card/custom_from_card.dart';
import 'package:crescent_changes/view/components/custom_image/custom_image.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/app_routes/app_routes.dart';
import '../../../utils/app_icons/app_icons.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomRoyelAppbar(
        titleName: AppStrings.logIn,
        textColor: AppColors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40),
        child: Column(
          children: [
            Center(
                child: CustomImage(
              imageSrc: AppIcons.crescentLogo,
              height: 60,
              width: 100,
            )),
            SizedBox(height: 50.h,),
            CustomFormCard(title: "Email",
                titleColor: AppColors.white,
                hintText: "Enter your email",
                controller: TextEditingController()),
            CustomFormCard(title: "Password",
                titleColor: AppColors.white,
                hintText: "Enter your Password",
                controller: TextEditingController()),
            Align(
              alignment: Alignment.centerRight,
                child: CustomText(text: AppStrings.forgetPassword,fontSize: 14.w,fontWeight: FontWeight.w400,)),
            SizedBox(height: 40.h,),
            CustomButton(onTap: (){
              Get.toNamed(AppRoutes.homeScreen);
            }, title: AppStrings.logIn,fillColor: AppColors.lightBlue3,textColor: AppColors.primary,),
            SizedBox(height: 20.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(text: AppStrings.donthaveanyaccount, fontSize: 16.w,fontWeight: FontWeight.w400,right: 8.w,),
                GestureDetector(
                  onTap: (){
                    Get.toNamed(AppRoutes.socialScreen);
                  },
                    child: CustomText(text: AppStrings.signupnow, fontSize: 16.w,fontWeight: FontWeight.w400,)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
