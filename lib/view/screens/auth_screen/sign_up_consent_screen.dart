import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_image/custom_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../../components/custom_text/custom_text.dart';

class SignUpConsentScreen extends StatelessWidget {
  const SignUpConsentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 80),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomImage(imageSrc: AppIcons.logoIcon),
                  Column(
                    children: [
                      SizedBox(
                        height: 25.h,
                      ),
                      const CustomImage(imageSrc: AppIcons.four),
                      SizedBox(
                        height: 25.h,
                      ),
                      CustomText(
                        text: "Consent",
                        fontSize: 48.w,
                        fontWeight: FontWeight.w400,
                        bottom: 20.h,
                      ),
                      CustomText(
                        text:
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros.Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros.",
                        fontSize: 12.w,
                        fontWeight: FontWeight.w400,
                        bottom: 80.h,
                        maxLines: 10,
                      ),
                    ],
                  ),
                  CustomButton(
                    onTap: () { 
                      Get.toNamed(AppRoutes.homeScreen);
                    },
                    title: AppStrings.iaccept,
                    fillColor: AppColors.offWhite,
                    textColor: AppColors.primary,
                  )
                ]),
          ),
        ));
  }
}
