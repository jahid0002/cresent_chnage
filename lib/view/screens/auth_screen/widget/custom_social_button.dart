import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_icons/app_icons.dart';
import '../../../../utils/app_strings/app_strings.dart';
import '../../../components/custom_image/custom_image.dart';
import '../../../components/custom_text/custom_text.dart';
class CustomSocialButton extends StatelessWidget {
  final Function()? onTap;
  final String name;
  final String? imagePath;
  final Color? color;
  const CustomSocialButton({super.key, this.onTap, required this.name, this.imagePath, this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: Container(
          height: 50.h,
          width: MediaQuery.sizeOf(context).width / 1.3,
          decoration: BoxDecoration(
            color: color?? AppColors.offWhite,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              if(imagePath != null)  CustomImage(
                  imageSrc: imagePath?? "",
                  imageColor: AppColors.primary,
                  height: 25.h,
                  width: 25.w,
                ),
                CustomText(
                  left: 10.w,
                  text: name,
                  fontSize: 16.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primary,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
