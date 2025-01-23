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
class SignUpAboutScreen extends StatelessWidget {
  const SignUpAboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 80),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomImage(imageSrc: AppIcons.two),
                SizedBox(height: 25.h,),
                CustomText(
                  text: AppStrings.aboutYou,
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
                CustomFormCard(title: AppStrings.legalFirstNameT,
                    titleColor: AppColors.white,
                    controller: TextEditingController()),
                CustomFormCard(title: AppStrings.legalLasttNameT,
                    titleColor: AppColors.white,
                    controller: TextEditingController()),
                CustomFormCard(title: AppStrings.password,
                    titleColor: AppColors.white,
                    controller: TextEditingController()),
                CustomFormCard(title: AppStrings.phoneNumber,
                    titleColor: AppColors.white,
                    controller: TextEditingController()),
                CustomFormCard(title: AppStrings.streetAddress,
                    titleColor: AppColors.white,
                    controller: TextEditingController()),
                CustomFormCard(title: AppStrings.streetAddress,
                    titleColor: AppColors.white,
                    controller: TextEditingController()),
                Row(children: [
                  Flexible(
                    child: CustomFormCard(title: AppStrings.state,
                        titleColor: AppColors.white,
                        controller: TextEditingController()),
                  ),
                  SizedBox(width: 10.w,),
                  Flexible(
                    child: CustomFormCard(title: AppStrings.postCode,
                        titleColor: AppColors.white,
                        controller: TextEditingController()),
                  ),
                ],),
              CustomFormCard(title: AppStrings.streetAddress,
              titleColor: AppColors.white,
              controller: TextEditingController()),
                const SizedBox(height: 20,),
                CustomButton(onTap: (){
                 Get.toNamed(AppRoutes.signUpCardScreen);
                },title: AppStrings.iaccept,fillColor: AppColors.offWhite,textColor: AppColors.primary,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
