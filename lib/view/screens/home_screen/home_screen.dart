// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_nav_bar/navbar.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/components/custom_text_field/custom_text_field.dart';
import 'package:crescent_changes/view/screens/home_screen/inner_widget/custom_home_three_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'inner_widget/custom_home_container.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: MediaQuery.sizeOf(context).height / 3.5,
              width: MediaQuery.sizeOf(context).width,
              decoration: BoxDecoration(
                  color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30.r),
                  bottomRight: Radius.circular(30.r),
                ),
              ),
        
              child: Padding(
                padding: EdgeInsets.only(top: 60.h, right: 20.w, left: 20.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CustomText(
                          text: "I want to",
                          fontSize: 32,
                          fontWeight: FontWeight.w400,
                          bottom: 8.h,
                          right: 4.w,
                        ),
                        CustomText(
                          text: "help",
                          fontSize: 32,
                          fontWeight: FontWeight.w400,
                          bottom: 8.h,
                          color: AppColors.lightBlue2,
                        ),
                      ],
                    ),
                    CustomTextField(
                      textEditingController: TextEditingController(),
                      fillColor: AppColors.white02,
                      prefixIcon: Icon(
                        Icons.search,
                        size: 30,
                      ),
                      hintText: AppStrings.search,
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    Row(
                      children: [
                        CustomHomeThreeButton(name: "NonProfits"),
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(AppRoutes.calenderSettingScreen);
                          },
                          child: CustomHomeThreeButton(
                            name: "Mosque",
                            color: AppColors.white02,
                            textClr: AppColors.primary,
                          ),
                        ),
                        CustomHomeThreeButton(
                          name: "Charities",
                          color: AppColors.white02,
                          textClr: AppColors.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            ///================ Container banner =================
            Column(
                children: List.generate(3, (index) {
              return CustomHomeContainer(
                onTapLove: (){
                  Get.toNamed(AppRoutes.organisationScreen);
                },
              );
            }))
          ],
        ),
      ),
      bottomNavigationBar: NavBar(currentIndex: 0,),
    );
  }
}
