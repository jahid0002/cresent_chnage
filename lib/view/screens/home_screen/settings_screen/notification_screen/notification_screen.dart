// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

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
              titleName: AppStrings.notification,
              textColor: AppColors.white,
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 CustomText(text: "Use this screens to modify your push notifications from Crescent Change",
                 fontSize: 12.w,
                   fontWeight: FontWeight.w400,
                   color: AppColors.black,
                   maxLines: 3,
                   bottom: 20.h,
                 ),
                CustomText(text: "General",
                  fontSize: 20.w,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                  bottom: 10.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(text: "Referrals ",
                      fontSize: 16.w,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary2,
                    ),
                    Switch(value: true,
                        activeColor: AppColors.primary,
                        onChanged: (value){})
                  ],
                ),
                SizedBox(height: 10.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(text: "Account Updates ",
                      fontSize: 16.w,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary2,
                    ),
                    Switch(value: true,
                        activeColor: AppColors.primary,
                        onChanged: (value){})
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
