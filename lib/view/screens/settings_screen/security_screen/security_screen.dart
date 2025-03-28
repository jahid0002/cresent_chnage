// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_from_card/custom_from_card.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: MediaQuery.sizeOf(context).width,
            height: 130.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20)),
                color: AppColors.primary),
            child: CustomRoyelAppbar(
              titleName: AppStrings.security,
              textColor: AppColors.white,
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
         Expanded(
           child: Padding(
             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8.0),
             child: ListView(
               padding: EdgeInsets.zero,
                shrinkWrap: true,
               children: [
                 Align(
                   alignment: Alignment.centerLeft,
                   child: CustomText(
                     text: AppStrings.changePassword,
                     fontSize: 20.w,
                     fontWeight: FontWeight.w500,
                     color: AppColors.black,
                     bottom: 50.h,
                   ),
                 ),
                 CustomFormCard(
                     title: AppStrings.changePassword,
                     controller: TextEditingController()),
                 CustomFormCard(
                     title: AppStrings.newPassword,
                     controller: TextEditingController()),
                 CustomFormCard(
                     title: AppStrings.confirmNewPassword,
                     controller: TextEditingController()),
                 CustomText(
                  top: 20.h,
                   text: "Use 8 more characters with a mix of letters, capital letters & numbers",
                   fontSize: 12.w,
                   fontWeight: FontWeight.w400,
                   color: AppColors.black,
                   bottom: 80.h,
                   maxLines: 3,
                 ),
                 CustomButton(onTap: (){}, title: AppStrings.confirm,fillColor: AppColors.primary,)
               ],
             ),
           ),
         )
        ],
      ),
    );
  }
}
