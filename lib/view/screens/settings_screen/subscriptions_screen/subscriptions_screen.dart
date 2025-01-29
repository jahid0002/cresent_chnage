// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_strings/app_strings.dart';
import '../../../components/custom_royel_appbar/custom_royel_appbar.dart';
import '../../etc_scren/widget/custom_subscription.dart';
class SubscriptionsScreen extends StatelessWidget {
  const SubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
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
              titleName: AppStrings.subscriptions,
              textColor: AppColors.white,
            ),
          ),
          SizedBox(height: 40.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: List.generate(3, (index){return CustomSubscription(
              );}),
            ),
          )
        ],
      ),
    );
  }
}
