import 'package:crescent_changes/core/app_routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_const/app_const.dart';
import '../../../components/custom_netwrok_image/custom_network_image.dart';
import '../../../components/custom_text/custom_text.dart';
class CustomReoccuringCard extends StatelessWidget {
  final String? price;
  final String? title;
  final String? bankLogo;
  const CustomReoccuringCard({super.key, this.price, this.title, this.bankLogo});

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
                CustomText(text: price?? "\$30 Per Week", fontSize: 15.w,fontWeight: FontWeight.w400,color: AppColors.black,bottom: 8.h,),
                CustomText(text: title ??"Lebanese Muslim Association", fontSize: 12.w,fontWeight: FontWeight.w400,color: AppColors.black,)
              ],
            ),
            CustomNetworkImage(imageUrl: bankLogo?? AppConstants.profileImage2, height: 40, width: 40, boxShape: BoxShape.circle,)
          ],
        ),
        ),
      ),
    );
  }
}
