// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../../../utils/app_const/app_const.dart';
import '../../components/custom_netwrok_image/custom_network_image.dart';
import '../../components/custom_royel_appbar/custom_royel_appbar.dart';
import '../../components/custom_text/custom_text.dart';

class RedeemedPage extends StatelessWidget {
  const RedeemedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CustomNetworkImage(
                imageUrl: AppConstants.banner1,
                height: MediaQuery.sizeOf(context).height / 3.5,
                width: MediaQuery.sizeOf(context).width,
                child: CustomRoyelAppbar(
                  leftIcon: true,
                ),
              ),
              //================== profile image =========
              Positioned(
                  bottom: -50.h,
                  left: 20.w,
                  child: CustomNetworkImage(
                    imageUrl: AppConstants.profileImage,
                    height: 100,
                    width: 100,
                    boxShape: BoxShape.circle,
                  )),
              //================== favorite image ==========
              Positioned(
                bottom: -20.h,
                right: 20.w,
                child: Container(
                  height: 30,
                  // width: 60,
                  padding: EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  decoration: BoxDecoration(
                      color: AppColors.lightBlue2,
                      borderRadius: BorderRadius.circular(25)),
                  child: Center(
                      child: CustomText(
                    text: "10% off your next purchase",
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  )),
                ),
              )
            ],
          ),
          SizedBox(
            height: 70.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: "131 Eldridge Rd, Condell Park NSW 2200",
                  fontSize: 14.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  bottom: 8.h,
                ),
                CustomText(
                  text: "Purple Parrot",
                  fontSize: 32.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  bottom: 10.h,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 50),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomText(
                        text: "Show this page at\n check out",
                        fontSize: 20.w,
                        maxLines: 2,
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                        bottom: 20.h,
                      ),
                      CustomText(
                        text: "23:02:05",
                        fontSize: 36.w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                        bottom: 20.h,
                      ),
                      CustomButton(
                        onTap: () {},
                        title: "Redeemed",
                        width: 200,
                        height: 35,
                        fillColor: AppColors.lightGreen,
                      ),
                      CustomText(
                        top: 20.h,
                        text: "Get 10% off your next purchase",
                        fontSize: 20.w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                      ),
                      CustomText(
                        top: 6.h,
                        text:
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros.",
                        fontSize: 12.w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                        maxLines: 3,
                        textAlign: TextAlign.start,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
