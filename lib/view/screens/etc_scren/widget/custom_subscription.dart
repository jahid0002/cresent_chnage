import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/view/components/custom_image/custom_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../components/custom_text/custom_text.dart';
class CustomSubscription extends StatelessWidget {
  final String? price;
  final String? title;
  final String? bankLogo;
  const CustomSubscription({super.key, this.price, this.title, this.bankLogo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: GestureDetector(
        onTap: (){
          Get.toNamed(AppRoutes.perOrganisationPage);
        },
        child: Container(
          padding: EdgeInsets.all(15),
          width: MediaQuery.sizeOf(context).width,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(13),
            boxShadow: [
              BoxShadow(
                color: Colors.grey
                    .withOpacity(0.3), // Shadow color with opacity
                spreadRadius: 1, // Spread of the shadow
                blurRadius: 8, // Blur effect of the shadow
                offset: Offset(0, 3), // Shadow position (x, y)
              ),
            ],
          ),child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: price?? "\$30 Monthly Plan", fontSize: 15.w,fontWeight: FontWeight.w400,color: AppColors.black,bottom: 8.h,),
                CustomText(text: title ??"Paid on 12121", fontSize: 14.w,fontWeight: FontWeight.w700,color: AppColors.black,)
              ],
            ),
           CustomImage(imageSrc:  AppIcons.arrowDown,)
          ],
        ),
        ),
      ),
    );
  }
}
