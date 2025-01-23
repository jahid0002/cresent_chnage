import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_icons/app_icons.dart';
import '../../../../utils/app_strings/app_strings.dart';
import '../../../components/custom_image/custom_image.dart';
import '../../../components/custom_text/custom_text.dart';
class CustomSocialButton extends StatelessWidget {
  final Function()? onTap;
  final String? name;
  final String? imagePath;
  const CustomSocialButton({super.key, this.onTap, this.name, this.imagePath});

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
            color: AppColors.offWhite,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomImage(
                  imageSrc: imagePath?? AppIcons.google,
                  imageColor: AppColors.primary,
                  height: 25.h,
                  width: 25.w,
                ),
                CustomText(
                  left: 10.w,
                  text: name?? AppStrings.signUpwithGoogle,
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
