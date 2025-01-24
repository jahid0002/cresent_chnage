// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_const/app_const.dart';
import 'package:crescent_changes/view/components/custom_netwrok_image/custom_network_image.dart';
import 'package:crescent_changes/view/components/custom_text/custom_text.dart';
import 'package:crescent_changes/view/screens/home/inner_widget/custom_home_three_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomHomeContainer extends StatelessWidget {
  final String? imageUrl;
  final String? location;
  final String? name;
  final String? titleName;
  final Function()? onTapLove;
  final Function()? onTap;
  const CustomHomeContainer(
      {super.key,
      this.imageUrl,
      this.location,
      this.name,
      this.onTapLove,
      this.titleName, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: MediaQuery.sizeOf(context).width,
          height: MediaQuery.sizeOf(context).height / 4,
          decoration: BoxDecoration(
            color: AppColors.white_50,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            children: [
              CustomNetworkImage(
                  imageUrl: imageUrl ?? AppConstants.banner1,
                  height: 150,
                  width: MediaQuery.sizeOf(context).width,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10, right: 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        CustomHomeThreeButton(
                          name: titleName ?? "Masque",
                          color: AppColors.lightBlue2,
                          textClr: AppColors.black,
                        )
                      ],
                    ),
                  )),
              SizedBox(
                height: 8.h,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined),
                            CustomText(
                              text: location ?? "Sydney Australia",
                              fontSize: 12.w,
                              fontWeight: FontWeight.w400,
                              color: AppColors.black_05,
                            )
                          ],
                        ),
                        CustomText(
                          text: name ?? "Lakemba Mosque",
                          fontSize: 15.w,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black_05,
                        )
                      ],
                    ),
                    IconButton(
                      color: AppColors.primary,
                      onPressed: onTapLove,
                      icon: Icon(
                        Icons.favorite_border,
                        color: AppColors.primary,
                      ),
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
