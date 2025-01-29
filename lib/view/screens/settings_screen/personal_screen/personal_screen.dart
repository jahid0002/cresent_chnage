// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_strings/app_strings.dart';
import 'package:crescent_changes/view/components/custom_button/custom_button.dart';
import 'package:crescent_changes/view/components/custom_from_card/custom_from_card.dart';
import 'package:crescent_changes/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PersonalScreen extends StatelessWidget {
  const PersonalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: MediaQuery.sizeOf(context).width,
            height: 130.h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20)),
                color: AppColors.primary),
            child: CustomRoyelAppbar(
              titleName: AppStrings.personal,
              textColor: AppColors.white,
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8.0),
              child: ListView(  
                padding: EdgeInsets.zero,
                shrinkWrap: true,
               // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //========= legal First NameT =========
                  CustomFormCard(
                      title: AppStrings.legalFirstNameT,
                      controller: TextEditingController()),
                  //========= legal Last NameT =========
                  CustomFormCard(
                      title: AppStrings.legalLasttNameT,
                      controller: TextEditingController()),
                  //========= phoneNumber =========
                  CustomFormCard(
                      title: AppStrings.phoneNumber,
                      controller: TextEditingController()),
                  //========= phoneNumber =========
                  CustomFormCard(
                      title: AppStrings.streetAddress,
                      controller: TextEditingController()),
                  CustomFormCard(
                      title: AppStrings.streetAddress,
                      controller: TextEditingController()),
                  Row(
                    children: [
                      Flexible(
                        child: CustomFormCard(
                            title: AppStrings.state,
                            controller: TextEditingController()),
                      ),
                      SizedBox(width: 10.w,),
                      Flexible(
                        child: CustomFormCard(
                            title: AppStrings.postCode,
                            controller: TextEditingController()),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h,),
                  CustomButton(onTap: (){}, title: AppStrings.confirmChanges,fillColor: AppColors.primary,)
                ],
              ),
            ),
          )
        ],
      ), 
     
    );
  }
}
