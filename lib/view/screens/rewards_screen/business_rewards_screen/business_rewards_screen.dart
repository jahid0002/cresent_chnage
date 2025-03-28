// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_const/app_const.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/components/custom_text_field/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BusinessRewardsScreen extends StatelessWidget {
  const BusinessRewardsScreen({super.key});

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
                 padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                 decoration: BoxDecoration(
                   color: AppColors.primary,
                   borderRadius: BorderRadius.circular(20.r),
                 ),
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     CustomText(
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
               SizedBox(height: 20.h,),
               CustomTextField(
                 hintText: "How it works",
                 fillColor: AppColors.white02,
                 suffixIcon: Icon(Icons.keyboard_arrow_down_rounded),
               ),
               SizedBox(
                 height: 12.h,
               ),
               CustomTextField(
                 hintText: "About the Brand",
                 fillColor: AppColors.white02,
                 suffixIcon: Icon(Icons.keyboard_arrow_down_rounded),
               ),
               SizedBox(height: 20.h,),
               CustomText(
                 top: 6.h,
                 text:
                 "Once you use this reward you have 24 hours to redeem",
                 fontSize: 14.w,
                 fontWeight: FontWeight.w400,
                 color: AppColors.black,
                 maxLines: 2,
                 textAlign: TextAlign.center,
                 bottom: 20.h,
               ),
               CustomButton(onTap: (){
                 Get.toNamed(AppRoutes.redeemedPage);
               }, title: AppStrings.redeem,fillColor: AppColors.primary,)
             ],
           ),
         )
        ],
      ),
    );
  }
}
