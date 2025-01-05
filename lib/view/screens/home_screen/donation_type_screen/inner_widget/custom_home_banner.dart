// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_const/app_const.dart';
import 'package:crescent_changes/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class CustomHomeBanner extends StatelessWidget {
  final String? nameText;
  final String? userNameText;
  final String? titleNameText;
  final String? lasttitleNameText;
  final String? imageUrl;
  const CustomHomeBanner({super.key, this.nameText, this.userNameText, this.titleNameText, this.imageUrl, this.lasttitleNameText});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomNetworkImage(
          imageUrl: imageUrl?? AppConstants.banner1,
          height: MediaQuery.sizeOf(context).height / 3.5,
          width: MediaQuery.sizeOf(context).width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomRoyelAppbar(
                leftIcon: true,
              ),
              CustomText(
                left: 20.w,
                text: nameText ?? "Daar Ibn Abas",
                fontSize: 32.w,
                fontWeight: FontWeight.w500,
              ),
              CustomText(
                left: 20.w,
                text: userNameText??  "@DIA",
                fontSize: 16.w,
                fontWeight: FontWeight.w400,
              )
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 30.w),
          width: MediaQuery.sizeOf(context).width,
          decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20.r),
                bottomRight: Radius.circular(20.r),
              )),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                text: titleNameText?? "Envelop",
                fontSize: 32.w,
                fontWeight: FontWeight.w400,
                right: 4.w,
              ),
              CustomText(
                text: lasttitleNameText?? "Type",
                fontSize: 32.w,
                fontWeight: FontWeight.w400,
                color: AppColors.lightBlue2,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
