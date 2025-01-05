// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/components/custom_text_field/custom_text_field.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/inner_widget/custom_home_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class CustomAmountScreen extends StatelessWidget {
  const CustomAmountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
       // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          CustomHomeBanner(
            titleNameText: "Custom Amount",
          ),
          SizedBox(
            height: 100,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                CustomTextField(
                  fillColor: AppColors.white02,
                  maxLines: 3,
                  prefixIcon: Icon(Icons.currency_bitcoin, size: 40,color: AppColors.primary,),
                ),
                SizedBox(height: 80.h,),
                CustomButton(onTap: (){
                  Get.toNamed(AppRoutes.thankYouScreen);
                }, title: AppStrings.donate,)
              ],
            ),

          )
        ],
      ),
    );
  }
}
