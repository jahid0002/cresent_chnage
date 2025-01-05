// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/custom_amount_screen/custom_amount_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/donation_summary_screen/donation_summary_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/donation_type_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/duplicate_screen/duplicate_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/envelop_type_screen/envelop_type_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/round_up_threshhold/round_up_threshhold_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/thank_you_screen/thank_you_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/home_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/organisation_screen/organisation_screen.dart';
import 'package:crescent_changes/view/screens/spalash_screen/spalash_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  ///===========================Authentication==========================
  static const String splashScreen = "/SplashScreen";
  static const String homeScreen = "/HomeScreen";
  static const String organisationScreen = "/OrganisationScreen";
  static const String donationTypeScreen = "/DonationTypeScreen";
  static const String envelopTypeScreen = "/EnvelopTypeScreen";
  static const String donationSummaryScreen = "/DonationSummaryScreen";
  static const String customAmountScreen = "/CustomAmountScreen";
  static const String thankYouScreen = "/ThankYouScreen";
  static const String roundUpThreshholdScreen = "/RoundUpThreshholdScreen";
  static const String duplicateScreen = "/DuplicateScreen";


  static List<GetPage> routes = [ 


    ///===========================Authentication==========================
    GetPage(name: splashScreen, page: () => SpalashScreen()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: organisationScreen, page: () => OrganisationScreen()),
    GetPage(name: donationTypeScreen, page: () => DonationTypeScreen()),
    GetPage(name: envelopTypeScreen, page: () => EnvelopTypeScreen()),
    GetPage(name: donationSummaryScreen, page: () => DonationSummaryScreen()),
    GetPage(name: customAmountScreen, page: () => CustomAmountScreen()),
    GetPage(name: thankYouScreen, page: () => ThankYouScreen()),
    GetPage(name: roundUpThreshholdScreen, page: () => RoundUpThreshholdScreen()),
    GetPage(name: duplicateScreen, page: () => DuplicateScreen()),






  ];
}
