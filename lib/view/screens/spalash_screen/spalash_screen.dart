import 'package:crescent_changes/utils/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SpalashScreen extends StatelessWidget {
  const SpalashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
            body:  SvgPicture.asset(
          AppImages.splashScreenImage,
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          fit: BoxFit.cover,
            ),
    );
  }
}
 