// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_const/app_const.dart';
import 'package:crescent_changes/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class CustomRewardContainer extends StatelessWidget {
  final String? rightText;
  final String? leftText;
  final String? location;
  final String? name;
  final String? image;
  const CustomRewardContainer({super.key, this.rightText, this.leftText, this.location, this.name, this.image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
      child: GestureDetector(
        onTap: (){
          Get.toNamed(AppRoutes.businessRewardsScreen);
        },
        child: Container(
          width: MediaQuery.sizeOf(context).width,
          height: MediaQuery.sizeOf(context).height / 3,
          decoration: BoxDecoration(
            color: AppColors.white02,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CustomNetworkImage(
                    imageUrl: image?? AppConstants.banner1,
                    height: 200.h,
                    width: MediaQuery.sizeOf(context).width,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                  ),
                  Positioned(
                    top: 10.h,
                    right: 10.w,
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
                            text: rightText?? "10% off your next purchase",
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.black,
                          )),
                    ),
                  ),
                  Positioned(
                    top: 180.h,
                    left: 20.w,
                    child: Container(
                      height: 40,
                      // width: 60,
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(25)),
                      child: Center(
                          child: CustomText(
                            text: leftText ??"10% off your next purchase",
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          )),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25.h,),
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.location_on_outlined),
                        CustomText(
                          text: location?? "Sydney Australia",
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black_05,
                        ),
                      ],
                    ),
                    CustomText(
                      text: name?? "Purple Parrot",
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black_05,
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
