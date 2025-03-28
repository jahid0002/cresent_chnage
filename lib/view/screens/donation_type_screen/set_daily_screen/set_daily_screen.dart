// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/inner_widget/custom_home_banner.dart';
import 'package:crescent_changes/view/screens/home/inner_widget/custom_home_three_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../auth_screen/widget/custom_social_button.dart';
import '../controller/donation_type_controller.dart';

class SetDailyScreen extends StatelessWidget {
  SetDailyScreen({super.key});
 final donationTypeControler =Get.find<DonationTypeControler>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHomeBanner(
            titleNameText: "Set",
            lasttitleNameText: "Daily",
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
                  "A donation will be automatically deposited Daily at ",
                  fontSize: 16.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  maxLines: 3,
                  bottom: 20.h,
                ),

                CustomSocialButton(name: "9: 00 AM",onTap: (){
                  donationTypeControler.pickDate();
                },imagePath: AppIcons.calendar,color: AppColors.white3),
                SizedBox(height: 50.h,),
                CustomButton(onTap: (){
                  Get.toNamed(AppRoutes.homeScreen);
                }, title: AppStrings.proceed,fillColor: AppColors.primary,)
              ],
            ),
          )
        ],
      ),
    );
  }
}
