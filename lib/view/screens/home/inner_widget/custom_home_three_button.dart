import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHomeThreeButton extends StatelessWidget {
  final String name;
  final Color? color;
  final Color? textClr;
  final double fontSize; 
  final void Function()? onTap;
  const CustomHomeThreeButton(
      {super.key,
      required this.name,
      this.color,
      this.textClr,
      this.fontSize = 12, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: GestureDetector( 
        onTap: onTap,
        child: Container(
          // height: 35.h,
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.w),
          decoration: BoxDecoration(
            color: color ?? AppColors.primary,
            borderRadius: BorderRadius.circular(30),
          ),
          child: CustomText(
            color: textClr ?? AppColors.white02,
            text: name,
            fontSize: fontSize.w,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
