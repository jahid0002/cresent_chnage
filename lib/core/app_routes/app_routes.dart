// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/view/screens/home_screen/calender_setting_screen/calender_setting_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/custom_amount_screen/custom_amount_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/donation_summary_screen/donation_summary_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/donation_type_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/duplicate_screen/duplicate_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/envelop_type_screen/envelop_type_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/round_up_threshhold/round_up_threshhold_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/donation_type_screen/thank_you_screen/thank_you_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/home_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/organisation_screen/organisation_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/rewards_screen/business_rewards_screen/business_rewards_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/rewards_screen/rewards_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/settings_screen/notification_screen/notification_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/settings_screen/personal_screen/personal_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/settings_screen/security_screen/security_screen.dart';
import 'package:crescent_changes/view/screens/home_screen/settings_screen/settings_screen.dart';
import 'package:crescent_changes/view/screens/spalash_screen/spalash_screen.dart';
import 'package:get/get.dart';

import '../../view/screens/auth_screen/sign_up_about_screen.dart';
import '../../view/screens/auth_screen/sign_up_card_screen.dart';
import '../../view/screens/auth_screen/sign_up_consent_screen.dart';
import '../../view/screens/auth_screen/sign_up_screen.dart';
import '../../view/screens/auth_screen/social_screen.dart';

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
  static const String calenderSettingScreen = "/CalenderSettingScreen";
  static const String settingsScreen = "/SettingsScreen";
  static const String securityScreen = "/SecurityScreen";
  static const String notificationScreen = "/NotificationScreen";
  static const String personalScreen = "/PersonalScreen";
  static const String rewardsScreen = "/RewardsScreen";
  static const String businessRewardsScreen = "/BusinessRewardsScreen";
  static const String socialScreen = "/SocialScreen";
  static const String signUpScreen = "/SignUpScreen";
  static const String signUpAboutScreen = "/SignUpAboutScreen";
  static const String signUpCardScreen = "/SignUpCardScreen";
  static const String signUpConsentScreen = "/SignUpConsentScreen";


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
    GetPage(name: calenderSettingScreen, page: () => CalenderSettingScreen()),
    GetPage(name: settingsScreen, page: () => SettingsScreen()),
    GetPage(name: securityScreen, page: () => SecurityScreen()),
    GetPage(name: notificationScreen, page: () => NotificationScreen()),
    GetPage(name: personalScreen, page: () => PersonalScreen()),
    GetPage(name: rewardsScreen, page: () => RewardsScreen()),
    GetPage(name: businessRewardsScreen, page: () => BusinessRewardsScreen()),
    GetPage(name: socialScreen, page: () => SocialScreen()),
    GetPage(name: signUpScreen, page: () => SignUpScreen()),
    GetPage(name: signUpAboutScreen, page: () => SignUpAboutScreen()),
    GetPage(name: signUpCardScreen, page: () => SignUpCardScreen()),
    GetPage(name: signUpCardScreen, page: () => SignUpCardScreen()),
    GetPage(name: signUpConsentScreen, page: () => SignUpConsentScreen()),






  ];
}
