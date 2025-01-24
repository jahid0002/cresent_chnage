// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/utils/app_colors/app_colors.dart';
import 'package:crescent_changes/utils/app_icons/app_icons.dart';
import 'package:crescent_changes/view/screens/profile/profile_dashbrod_screen.dart';
import 'package:crescent_changes/view/screens/home/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class NavBar extends StatefulWidget {
  final int currentIndex;

  const NavBar({required this.currentIndex, super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  var bottomNavIndex = 0;

  List<String> unselectedIcon = [
    AppIcons.iconGlobe,
    AppIcons.person,
  ];

  List<IconData> icons = [Icons.language, Icons.person];
  List<IconData> icons2 = [Icons.language_outlined, Icons.person_outline];

  List<String> selectedIcon = [
    AppIcons.iconGlobe,
    AppIcons.person,
  ];
  /* final List<String> userNavText = [
    AppStrings.home,
    AppStrings.schedule,
    AppStrings.calls,
    AppStrings.notification,
    AppStrings.profile
  ];
*/

  @override
  void initState() {
    bottomNavIndex = widget.currentIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90.h,
      decoration: BoxDecoration(
        color: AppColors.white02,
        // borderRadius: BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15))
      ),
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 22.h),
      // alignment: Alignment.center,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
          unselectedIcon.length,
          (index) => InkWell(
            onTap: () => onTap(index),
            child: Icon(
              index == bottomNavIndex ? icons[index] : icons2[index],
              color: index == bottomNavIndex
                  ? AppColors.primary
                  : Colors.grey.shade500,
              size: 32.h,
            ),
            //  CustomImage(
            //   imageSrc: index == bottomNavIndex
            //       ? selectedIcon[index]
            //       : unselectedIcon[index],
            //   height: 30.h,
            //   width: 30.w,
            //   imageColor:
            //       index == bottomNavIndex ? AppColors.primary : AppColors.black,
            // ),
          ),
        ),
      ),
    );
  }

  void onTap(int index) {
    if (index == 0 && widget.currentIndex != 0) {
      Get.offAll(() => HomeScreen());
    } else if (index == 1 && widget.currentIndex != 1) {
      Get.offAll(() => ProfileDashBrodeScreen());
    }
  }
}
