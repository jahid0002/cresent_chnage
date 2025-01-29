import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../../../utils/app_icons/app_icons.dart';
import '../../../utils/app_strings/app_strings.dart';
import '../../components/custom_from_card/custom_from_card.dart';
import '../../components/custom_royel_appbar/custom_royel_appbar.dart';
import '../../components/custom_text/custom_text.dart';
import '../home/inner_widget/custom_home_three_button.dart';
class ReOccurringSetupPage extends StatelessWidget {
  const ReOccurringSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      body: Column(
        children: [
          Container(
            height: 120.h,
            width: MediaQuery.sizeOf(context).width,
            decoration: BoxDecoration(color: AppColors.primary),
            child: CustomRoyelAppbar(
              titleName: "Re Occurring Set Up",
              textColor: AppColors.white,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 80.w),
            child: Column(
              children: [
                CustomFormCard(
                    title: "Re occurring payments to",
                    hintText: "Change",
                    controller: TextEditingController()),
                CustomFormCard(
                    title: "Bank Account Link",
                    hintText: "Change",
                    controller: TextEditingController()),
                SizedBox(
                  height: 60.h,
                ),
                CustomText(
                  text: "Change amount contribution",
                  fontSize: 16.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  bottom: 20.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomHomeThreeButton(
                      onTap: () {
                        // Get.toNamed(AppRoutes.duplicateScreen);
                      },
                      name: "\$10",
                      fontSize: 20.w,
                    ),
                    CustomHomeThreeButton(
                      onTap: () {
                        // Get.toNamed(AppRoutes.duplicateScreen);
                      },
                      name: "\$20",
                      fontSize: 20.w,
                    ),
                    CustomHomeThreeButton(
                      onTap: () {
                        // Get.toNamed(AppRoutes.duplicateScreen);
                      },
                      name: "\$30",
                      fontSize: 20.w,
                    ),
                    CustomHomeThreeButton(
                      onTap: () {
                        // Get.toNamed(AppRoutes.duplicateScreen);
                      },
                      name: "\$40",
                      fontSize: 20.w,
                    ),
                  ],
                ),
                CustomText(
                  top: 20.h,
                  text: "Change contribution date",
                  fontSize: 16.w,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                  bottom: 20.h,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomHomeThreeButton(
                        onTap: () {
                          // Get.toNamed(AppRoutes.duplicateScreen);
                        },
                        name: "Daily",
                        fontSize: 20.w,
                      ),
                      CustomHomeThreeButton(
                        onTap: () {
                          // Get.toNamed(AppRoutes.duplicateScreen);
                        },
                        name: "Weekly",
                        fontSize: 20.w,
                      ),
                      CustomHomeThreeButton(
                        onTap: () {
                          // Get.toNamed(AppRoutes.duplicateScreen);
                        },
                        name: "Bi Weekly",
                        fontSize: 20.w,
                      ),
                      CustomHomeThreeButton(
                        onTap: () {
                          // Get.toNamed(AppRoutes.duplicateScreen);
                        },
                        name: "Monthly",
                        fontSize: 20.w,
                      ),
                      CustomHomeThreeButton(
                        onTap: () {
                          // Get.toNamed(AppRoutes.duplicateScreen);
                        },
                        name: "yearly",
                        fontSize: 20.w,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
       bottomNavigationBar: Padding(
         padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
         child: CustomButton(onTap: (){
           Get.toNamed(AppRoutes.totalReoccuringPage);
         },title: AppStrings.cancelDonations,fillColor: AppColors.primary,),
       ),
    );
  }
}
