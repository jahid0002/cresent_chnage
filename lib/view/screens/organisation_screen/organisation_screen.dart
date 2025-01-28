// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_const/app_const.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_image/custom_image.dart';
import 'package:crescent_changes/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/components/custom_textfield_with_popup/custom_textfield_with_popup.dart';
import 'package:crescent_changes/view/screens/organisation_screen/controller/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class OrganisationScreen extends StatelessWidget {
  OrganisationScreen({super.key});

  final OrganisationController controller = Get.find<OrganisationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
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
                      imageUrl: AppConstants.profileImage2,
                      height: 100,
                      width: 100,
                      boxShape: BoxShape.circle,
                    )),
                //================== favorite image ==========
                Positioned(
                    bottom: -20.h,
                    right: 20.w,
                    child: Container(
                      height: 40.h,
                      width: 40.w,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                      child: CustomImage(
                        imageSrc: AppIcons.favorite,
                      ),
                    ))
              ],
            ),
            SizedBox(
              height: 70.h,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "131 Eldridge Rd, Condell Park NSW 2200",
                    fontSize: 14.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black_04,
                    bottom: 8.h,
                  ),
                  CustomText(
                    text: "Daar Ibn Abas",
                    fontSize: 32.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                  CustomText(
                    text: "@DIA",
                    fontSize: 16.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black_04,
                    bottom: 10.h,
                  ),
                  CustomText(
                    text: "Mission statement",
                    fontSize: 20.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                    bottom: 10.h,
                  ),
                  CustomText(
                    text:
                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros elementum tristique. Duis cursus, mi quis viverra ornare, eros dolor interdum nulla, ut commodo diam libero vitae erat. Suspendisse varius enim in eros elementum tristique. Duis cursus, mi quis viverra ornare, eros dolor interdum nulla.",
                    fontSize: 14.w,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                    maxLines: 10,
                    textAlign: TextAlign.start,
                    bottom: 20.h,
                  ),
                  //================= giving ================
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CustomText(
                              text: "Our Giving",
                              fontSize: 20.w,
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                              right: 6.w,
                            ),
                            CustomText(
                              text: "Envelop",
                              fontSize: 20.w,
                              fontWeight: FontWeight.w400,
                              color: AppColors.lightBlue2,
                            ),
                          ],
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
                  SizedBox(
                    height: 20.h,
                  ),
                  //================= giving list ================
                  // CustomTextField(
                  //   hintText: "Youth",
                  //   fillColor: AppColors.white02,
                  //   suffixIcon: Icon(Icons.keyboard_arrow_down_rounded),
                  // ),
                  CustomTextfieldWithPopup( 
                     hintText: "Youth",
                    fillColor: AppColors.white02,
                    items: controller.items,
                    icons: Icons.arrow_drop_down, 
                    controller: controller.youthController.value,
                  ),

                  SizedBox(
                    height: 12.h,
                  ), 

                     CustomTextfieldWithPopup( 
                     hintText: "Utilities",
                    fillColor: AppColors.white02,
                    items: controller.items,
                    icons: Icons.arrow_drop_down, 
                    controller: controller.utilitiesController.value,
                  ),
                 
                  SizedBox(
                    height: 12.h,
                  ), 

                    CustomTextfieldWithPopup( 
                     hintText: "Imam",
                    fillColor: AppColors.white02,
                    items: controller.items,
                    icons: Icons.arrow_drop_down, 
                    controller: controller.imamController.value,
                  ),
                
                  SizedBox(
                    height: 12.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: AppStrings.taxDeductible,
                        fontSize: 12.w,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                      CustomImage(
                        imageSrc: AppIcons.favorite,
                        height: 15.h,
                        width: 15.w,
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  CustomButton(
                    onTap: () {
                      Get.toNamed(AppRoutes.donationTypeScreen);
                    },
                    title: AppStrings.donate,
                  ),
                  SizedBox(
                    height: 40.h,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
