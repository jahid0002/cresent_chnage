// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/components/custom_text_field/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'widget/custom_previous_card.dart';

class AllTransactionsPage extends StatelessWidget {
  const AllTransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 230.h,
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(20),
                      bottomLeft: Radius.circular(20)),
                ),
                child: Column(
                  children: [
                    CustomRoyelAppbar(
                      leftIcon: true,
                      titleName: AppStrings.searchTransactions,
                      textColor: AppColors.white,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                      ),
                      child: CustomTextField(
                        isDens: true,
                        hintText: AppStrings.search,
                        prefixIcon: Icon(
                          Icons.search,
                          size: 28,
                        ),
                        fillColor: AppColors.white,
                      ),
                    )
                  ],
                ),
              ),
              Positioned(
                  left: 20,
                  bottom: -20,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 25.h,vertical: 8.h),
                    decoration: BoxDecoration(
                        color: AppColors.primary,
                        border: Border.all(color: AppColors.white, width: 1),
                        borderRadius: BorderRadius.circular(17)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomText(
                          text: "Filter",
                          fontSize: 14.w,
                          fontWeight: FontWeight.w400,
                          color: AppColors.white,
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: AppColors.white,
                        )
                      ],
                    ),
                  )),
              Positioned(
                  right: 20,
                  bottom: -20,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 25.h,vertical: 12.h),
                    //width: 200,
                    decoration: BoxDecoration(
                        color: AppColors.lightGreen,
                       // border: Border.all(color: AppColors.white, width: 1),
                        borderRadius: BorderRadius.circular(17)),
                    child:  Center(
                      child: CustomText(
                        text: "Download Tax Summary",
                        fontSize: 14.w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                      ),
                    ),
                  )
              )
            ],
          ),
          SizedBox(height: 50.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                Container(
                 width: MediaQuery.sizeOf(context).width,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(17),
                  ),child: Align(
                  alignment: Alignment.centerLeft,
                    child: CustomText(text: "DEC 3RD 2025", fontSize: 16.w,fontWeight: FontWeight.w400,left: 10.w,)),
                ),
                Column(
                  children: List.generate(3, (index){return CustomPreviousCard();}),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
