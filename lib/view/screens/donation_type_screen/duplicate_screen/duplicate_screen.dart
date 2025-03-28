// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/inner_widget/custom_home_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/app_routes/app_routes.dart';
import '../../../components/custom_button/custom_button.dart';

class DuplicateScreen extends StatelessWidget {
  const DuplicateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomHomeBanner(
              titleNameText: "Duplicate",
              lasttitleNameText: "Round Up",
            ),
            SizedBox(
              height: 60,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  CustomText(
                    text: "Daar Ibn Abas",
                    fontSize: 24.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                    bottom: 20.h,
                  ),
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(AppRoutes.roundupSetupScreen);
                    },
                    child: Container(
                      height: 40.h,
                      width: 160
                          .w, // padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.lightGreen2,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: "Replace",
                            fontSize: 16.w,
                            fontWeight: FontWeight.w400,
                            color: AppColors.lightGreen,
                            right: 8.w,
                          ),
                          Icon(
                            Icons.repeat,
                            color: AppColors.lightGreen,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  CustomText(
                    top: 20.h,
                    text: "Lebanese Muslim\nAssociation",
                    fontSize: 20.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black_06,
                    bottom: 20.h,
                  ),
                  CustomText(
                    top: 20.h,
                    text:
                        "You are already contributing a round up to an organisation on this bank account. Swap your contribution or select another bank account",
                    fontSize: 12.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                    maxLines: 5,
                    bottom: 60.h,
                  ),
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(AppRoutes.roundupAccountsScreen);
                    },
                    child: CustomText(
                      text: "Link another bank account",
                      fontSize: 16.w,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 40.h,),
                  CustomButton(onTap: (){
                    Get.toNamed(AppRoutes.donationSummaryScreen);
                  }, title: AppStrings.proceed,fillColor: AppColors.primary,),
                  SizedBox(height: 40.h,),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
