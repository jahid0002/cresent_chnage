// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/view/components/custom_from_card/custom_from_card.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../utils/app_icons/app_icons.dart';
import '../../../../utils/app_strings/app_strings.dart';
import '../../../components/custom_royel_appbar/custom_royel_appbar.dart';
import '../../home/inner_widget/custom_home_three_button.dart';

class RoundupSetupScreen extends StatelessWidget {
  const RoundupSetupScreen({super.key});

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
              titleName: AppStrings.roundUpSetUp,
              rightIcon: AppIcons.settings,
              textColor: AppColors.white,
              rightOnTap: (){
                Get.toNamed(AppRoutes.roundupAccountsScreen);
              },
            ),
          ),
         Padding(
           padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 80.w),
           child: Column(
             children: [
               CustomFormCard(
                   title: AppStrings.yourAutoRoundUps,
                   hintText: "Replace",
                   controller: TextEditingController()),
               SizedBox(
                 height: 60.h,
               ),
               CustomText(
                 text: AppStrings.yourRoundUp,
                 fontSize: 16.w,
                 fontWeight: FontWeight.w400,
                 color: AppColors.black,
                 bottom: 20.h,
               ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   CustomHomeThreeButton(
                     onTap: () {
                       // Get.toNamed(AppRoutes.duplicateScreen);
                     },
                     name: "\$10",
                     fontSize: 20.w,
                   ),
                   CustomHomeThreeButton(
                     onTap: () {
                       // Get.toNamed(AppRoutes.duplicateScreen);
                     },
                     name: "\$20",
                     fontSize: 20.w,
                   ),
                   CustomHomeThreeButton(
                     onTap: () {
                       // Get.toNamed(AppRoutes.duplicateScreen);
                     },
                     name: "\$30",
                     fontSize: 20.w,
                   ),
                   CustomHomeThreeButton(
                     onTap: () {
                       // Get.toNamed(AppRoutes.duplicateScreen);
                     },
                     name: "\$40",
                     fontSize: 20.w,
                   ),
                 ],
               ),

             ],
           ),
         )
        ],
      ),
    );
  }
}
