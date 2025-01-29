import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_from_card/custom_from_card.dart';
import 'package:crescent_changes/view/components/custom_image/custom_image.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(titleName: AppStrings.createAccountT,textColor: AppColors.white,),
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomImage(imageSrc: AppIcons.one),
              SizedBox(height: 25.h,),
              CustomText(
                text: AppStrings.letsStart,
                fontSize: 48.w,
                fontWeight: FontWeight.w400,
                bottom: 20.h,
              ),
              CustomText(
                text:
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros.",
                fontSize: 12.w,
                fontWeight: FontWeight.w400,
                maxLines: 2,
                bottom: 30.h,
              ),
              CustomFormCard(title: AppStrings.enteryouremail,
                   titleColor: AppColors.white,
                  prefixIcon: Icon(Icons.mail_outline),
                  controller: TextEditingController()),
              CustomFormCard(title: AppStrings.password,
                  titleColor: AppColors.white,
                  prefixIcon: Icon(Icons.password),
                  controller: TextEditingController()),
              CustomFormCard(title: AppStrings.password,
                  titleColor: AppColors.white,
                  prefixIcon: Icon(Icons.password),
                  controller: TextEditingController()),
              SizedBox(height: 20,),
              CustomButton(onTap: (){
                Get.toNamed(AppRoutes.signUpAboutScreen);
              },title: AppStrings.proceed,fillColor: AppColors.offWhite,textColor: AppColors.primary,),
            ],
          ),
        ),
      ),
    );
  }
}
