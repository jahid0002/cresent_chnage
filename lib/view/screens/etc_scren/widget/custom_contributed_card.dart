import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_const/app_const.dart';
import '../../../components/custom_netwrok_image/custom_network_image.dart';
import '../../../components/custom_text/custom_text.dart';
class CustomContributedCard extends StatelessWidget {
  final String? imageSrc;
  final String? price;
  final String? title;
  const CustomContributedCard({super.key, this.imageSrc, this.price, this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Container(
        padding: EdgeInsets.all(15),
        width: MediaQuery.sizeOf(context).width,
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey
                    .withOpacity(0.3), // Shadow color with opacity
                spreadRadius: 1, // Spread of the shadow
                blurRadius: 8, // Blur effect of the shadow
                offset: Offset(0, 3), // Shadow position (x, y)
              ),
            ]
        ),child: Row(
        children: [
          CustomNetworkImage(imageUrl: imageSrc?? AppConstants.profileImage2, height: 50, width: 50, boxShape: BoxShape.circle,),
          SizedBox(width: 10.w,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: price?? "\$0.5", fontSize: 16.w,fontWeight: FontWeight.w700,color: AppColors.black,),
              CustomText(text: title ??"\$3.95 Acia", fontSize: 14.w,fontWeight: FontWeight.w200,color: AppColors.black,)
            ],
          )
        ],
      ),
      ),
    );
  }
}
