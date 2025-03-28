// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/app_routes/app_routes.dart';
import 'widget/custom_social_button.dart';

class SocialScreen extends StatelessWidget {
  const SocialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomText(
              text: AppStrings.signUp,
              fontSize: 48.w,
              color: AppColors.white,
              fontWeight: FontWeight.w400,
              bottom: 20.h,
            ),
            CustomText(
              text:
                  "Join thousands of donors in supporting local\nmosques, projects and charities by round ups",
              fontSize: 14.w,
              color: AppColors.white,
              fontWeight: FontWeight.w400,
              maxLines: 2,
              bottom: 40.h,
            ),
            CustomSocialButton(
             // imagePath: AppIcons.google,
              name: AppStrings.createAccount,
            ),
            CustomSocialButton(
              imagePath: AppIcons.google,
              name: AppStrings.signUpwithGoogle,
            ),
            CustomSocialButton(
              imagePath: AppIcons.fb,
              name: AppStrings.signUpwithFacebook,
            ),
            CustomSocialButton(
              imagePath: AppIcons.apple,
              name: AppStrings.signUpwithApple,
            ),
            SizedBox(
              height: 10,
            ),
            Center(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: AppStrings.alreadyHaveAnAccount,
                    fontSize: 16.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                    right: 10.w,
                  ),
                  GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.signUpScreen);
                      },
                      child: CustomText(
                        text: AppStrings.logIn,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                      )),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
