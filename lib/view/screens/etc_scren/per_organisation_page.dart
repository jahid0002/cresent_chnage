// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_const/app_const.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../../components/custom_royel_appbar/custom_royel_appbar.dart';
import '../../components/custom_text/custom_text.dart';
import 'widget/custom_previous_card.dart';

class PerOrganisationPage extends StatelessWidget {
  const PerOrganisationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(
        leftIcon: true,
        arrowBackColor: AppColors.black,
        rightIcon: AppIcons.settings,
        surIconColor: AppColors.black,
        rightOnTap: (){
          Get.toNamed(AppRoutes.reOccurringSetupPage);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: "Reoccurring for",
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
            Row(
              children: [
                CustomText(
                  text: "\$50",
                  fontSize: 80.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  right: 8.w,
                ),
                CustomText(
                  text: "Per Week",
                  fontSize: 20.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primary,
                ),
              ],
            ),
            CustomText(
              text: 'Your next donation will be on the 23rd Nov',
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
              bottom: 20.h,
            ),
            Row(
              children: [
                CustomNetworkImage(
                  imageUrl: AppConstants.profileImage2,
                  height: 50,
                  width: 50,
                  boxShape: BoxShape.circle,
                ),
                SizedBox(
                  width: 12.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "@DIA",
                      fontSize: 12.w,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                    CustomText(
                      text: "Daar Ibn Abas",
                      fontSize: 24.w,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                  ],
                )
              ],
            ),
            SizedBox(
              height: 20.h,
            ),
            Container(
              height: 34.h,
              width: MediaQuery.sizeOf(context).width,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(17),
              ),
              child: Center(
                child: CustomText(
                  text: "Previous Transactions",
                  fontSize: 14.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
            ),
            SizedBox(height: 40.h,),
           Column(
             children: List.generate(3, (index){return CustomPreviousCard();}),
           )
          ],
        ),
      ),
    );
  }
}
