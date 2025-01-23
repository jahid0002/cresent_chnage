import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/app_routes/app_routes.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../../../utils/app_icons/app_icons.dart';
import '../../../utils/app_strings/app_strings.dart';
import '../../components/custom_button/custom_button.dart';
import '../../components/custom_from_card/custom_from_card.dart';
import '../../components/custom_image/custom_image.dart';
import '../../components/custom_text/custom_text.dart';
class SignUpCardScreen extends StatelessWidget {
  const SignUpCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 120),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomImage(imageSrc: AppIcons.three),
                SizedBox(height: 25.h,),
                CustomText(
                  text: AppStrings.cardTax,
                  fontSize: 48.w,
                  fontWeight: FontWeight.w400,
                  bottom: 20.h,
                ),
                CustomFormCard(title: AppStrings.numberonCard,
                    titleColor: AppColors.white,
                    controller: TextEditingController()),
                Row(children: [
                  Flexible(
                    child: CustomFormCard(title: "",
                        titleColor: AppColors.white,
                        controller: TextEditingController()),
                  ),
                  SizedBox(width: 10.w,),
                  Flexible(
                    child: CustomFormCard(title: "",
                        titleColor: AppColors.white,
                        controller: TextEditingController()),
                  ),
                ],),
                CustomFormCard(title: AppStrings.taxNumber,
                    titleColor: AppColors.white,
                    controller: TextEditingController()),
                const SizedBox(height: 20,),
                Row(
                  children: [
                    Flexible(
                      child: CustomButton(onTap: (){
                        //Get.toNamed(AppRoutes.signUpCardScreen);
                      },title: AppStrings.addApplePay,fillColor: AppColors.black,textColor: AppColors.white,),
                    ),
                    SizedBox(width: 12.w,),
                    Flexible(
                      child: CustomButton(onTap: (){
                        Get.toNamed(AppRoutes.signUpConsentScreen);
                      },title: AppStrings.proceed,fillColor: AppColors.offWhite,textColor: AppColors.primary,),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
