// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/view/components/custom_image/custom_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../custom_text/custom_text.dart';

class CustomRoyelAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String? titleName;
  final String? rightIcon;
  //final void Function()? leftOnTap;
  final void Function()? rightOnTap;
  final bool? leftIcon;
  final Color? textColor;
  final Color? arrowBackColor;
  final Color? surIconColor;

  const CustomRoyelAppbar({
    super.key,
    this.titleName,
    // this.leftOnTap,
    this.rightIcon,
    this.rightOnTap,
    this.leftIcon = false,
    this.textColor,
    this.arrowBackColor,
    this.surIconColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
        toolbarHeight: 80,
        elevation: 0,
        foregroundColor: Colors.transparent,
        centerTitle: true,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
              onPressed: () {
                rightOnTap!();
              },
              icon: rightIcon == null
                  ? SizedBox()
                  : CustomImage(
                      imageSrc: rightIcon!,
                      height: 25,
                      width: 25,
                      imageColor: surIconColor ?? AppColors.white,
                    )),
          SizedBox(width: 10.w,),
        ],
        backgroundColor: Colors.transparent,
        leading: leftIcon == true
            ? BackButton(color: arrowBackColor ?? AppColors.white)
            : null,
        title: CustomText(
          text: titleName ?? "",
          fontSize: 24.w,
          fontWeight: FontWeight.w400,
          color: textColor ?? AppColors.primary,
        ));
  }

  @override
  // TO DO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(60);
}
