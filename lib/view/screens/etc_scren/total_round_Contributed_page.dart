// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_const/app_const.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/etc_scren/widget/custom_contributed_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/app_routes/app_routes.dart';

class TotalRoundContributedPage extends StatelessWidget {
  const TotalRoundContributedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 300,
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    )),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomRoyelAppbar(
                      leftIcon: true,
                      rightIcon: AppIcons.settings,
                      rightOnTap: (){
                        Get.toNamed(AppRoutes.roundupSetupScreen);
                      },
                    ),
                    CustomText(
                      left: 20.w,
                      text: AppStrings.totalreccurring,
                      fontSize: 16.w,
                      fontWeight: FontWeight.w400,
                      color: AppColors.white,
                    ),
                    CustomText(
                      left: 20.w,
                      text: "\$50",
                      fontSize: 80.w,
                      fontWeight: FontWeight.w400,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
              Positioned(
                  bottom: -60.h,
                  left: 20.w,
                  right: 20.w,
                  child: Container(
                    width: MediaQuery.sizeOf(context).width,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.lightGreen3,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "\$3 until \$5",
                          fontSize: 20.w,
                          fontWeight: FontWeight.w400,
                          color: AppColors.primary,
                          bottom: 8.h,
                        ),
                        Container(
                          height: 6,
                          width: MediaQuery.sizeOf(context).width / 1.2,
                          color: AppColors.primary,
                        ),
                        CustomText(
                          top: 8.h,
                          text: "\$0.5 Recently rounded up",
                          fontSize: 12.w,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black,
                        ),
                      ],
                    ),
                  ))
            ],
          ),
          SizedBox(
            height: 90.h,
          ),
         Padding(
           padding: const EdgeInsets.symmetric(horizontal: 20.0),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Row(
                 children: [
                   CustomNetworkImage(
                     imageUrl: AppConstants.profileImage2,
                     height: 50,
                     width: 50,
                     boxShape: BoxShape.circle,
                   ),
                   SizedBox(width: 10.w,),
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       CustomText(text: "@DIA", fontSize: 14.w,fontWeight: FontWeight.w400,color: AppColors.black,),
                       CustomText(text: "Daar Ibn Abas", fontSize: 24.w,fontWeight: FontWeight.w400,color: AppColors.black,)
                     ],
                   )
                 ],
               ),
               SizedBox(height: 20.h,),
               Container(
                 height: 35,
                 width: 100.w,
                 decoration: BoxDecoration(
                   color: AppColors.purpal,
                   borderRadius: BorderRadius.circular(20),
                 ),child: Center(child: CustomText(text: 'Dec 12 2025',fontSize: 12.w,fontWeight: FontWeight.w400,color: AppColors.black,)),
               ),
               SizedBox(height: 20.h,),
              Column(
                children: List.generate(3, (index){return CustomContributedCard();}),
              )
             ],
           ),
         )
        ],
      ),
    );
  }
}
