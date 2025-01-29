// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_nav_bar/navbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

// ignore: must_be_immutable
class ProfileDashBrodeScreen extends StatelessWidget {
   ProfileDashBrodeScreen({super.key});
  DateTime today = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width,
              // height: MediaQuery.sizeOf(context).height / 2.5,
              decoration: BoxDecoration(color: AppColors.primary),
              child: Padding(
                padding: const EdgeInsets.only(
                    top: 60, left: 20, right: 20, bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "Raiyan Ramadan",
                          fontSize: 24,
                          fontWeight: FontWeight.w400,
                        ),
                        GestureDetector(
                          onTap: (){
                            Get.toNamed(AppRoutes.settingsScreen);
                          },
                          child: Icon(
                            Icons.settings,
                            size: 30,
                            color: AppColors.white,
                          ),
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "\$200",
                          fontSize: 70,
                          fontWeight: FontWeight.w400,
                          color: AppColors.white,
                        ),
                        Container(
                          height: 35,
                          width: 170,
                          decoration: BoxDecoration(
                              color: AppColors.lightBlue2,
                              borderRadius: BorderRadius.circular(25)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                  text: "Date Period",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black,
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: AppColors.white,
                                  size: 20,
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    CustomText(
                      top: 8.h,
                      text: "Your overall contribution",
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.white,
                    ),

                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(AppRoutes.totalRoundContributedPage);
                    },
                    child: Container(
                      padding: EdgeInsets.all(15),
                      width: MediaQuery.sizeOf(context).width/2.4,
                      decoration: BoxDecoration(
                        color: AppColors.lightGreen2,
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: AppStrings.roundUpsThisMonth,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primary,
                            bottom: 8.h,
                          ),
                          CustomText(
                            text: "\$0.30",
                            fontSize: 32,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primary,
                          ),
                          SizedBox(
                            width: 150.w,
                            child: CustomText(
                              text: "To Lebanese Muslim Association",
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primary,
                              maxLines: 2,
                              textAlign: TextAlign.start,
                              bottom: 8.h,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 6.w,
                  ),
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(AppRoutes.totalReoccuringPage);
                    },
                    child: Container(
                      padding: EdgeInsets.all(15),
                      width: MediaQuery.sizeOf(context).width/2.4,
                      decoration: BoxDecoration(
                          color: AppColors.lightGreen2,
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: AppStrings.roundUpsThisMonth,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primary3,
                            bottom: 8.h,
                          ),
                          CustomText(
                            text: "\$0.30",
                            fontSize: 32,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primary3,
                          ),
                          SizedBox(
                            width: 150.w,
                            child: CustomText(
                              text: "To Lebanese Muslim Association",
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: AppColors.primary3,
                              maxLines: 2,
                              textAlign: TextAlign.start,
                              bottom: 8.h,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomButton(onTap: (){
                    Get.toNamed(AppRoutes.allTransactionsPage);
                  }, title: AppStrings.transactions,width: 220,height: 40,fillColor: AppColors.primary,),
                  CustomButton(onTap: (){
                    Get.toNamed(AppRoutes.rewardsScreen);
                  }, title: AppStrings.rewards,width: 100,height: 40,fillColor: AppColors.lightGreen,),
                ],
              ),
            ),
            SizedBox(height: 10.h,),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TableCalendar(
                  focusedDay: today,
                  firstDay: DateTime.utc(2010, 10, 16),
                  lastDay: DateTime.utc(2030, 3, 14)
              ),
            ),
            SizedBox(height: 40.h,),
          ],
        ),
      ), 
      bottomNavigationBar: NavBar(currentIndex: 1),
    );
  } 
}
