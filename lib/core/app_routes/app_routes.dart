// ignore_for_file: prefer_const_constructors
import 'package:crescent_changes/view/screens/profile/profile_dashbrod_screen.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/custom_amount_screen/custom_amount_screen.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/donation_summary_screen/donation_summary_screen.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/donation_type_screen.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/duplicate_screen/duplicate_screen.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/envelop_type_screen/envelop_type_screen.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/round_up_threshhold/round_up_threshhold_screen.dart';
import 'package:crescent_changes/view/screens/donation_type_screen/thank_you_screen/thank_you_screen.dart';
import 'package:crescent_changes/view/screens/home/home_screen/home_screen.dart';
import 'package:crescent_changes/view/screens/organisation_screen/organisation_screen.dart';
import 'package:crescent_changes/view/screens/rewards_screen/business_rewards_screen/business_rewards_screen.dart';
import 'package:crescent_changes/view/screens/rewards_screen/rewards_screen.dart';
import 'package:crescent_changes/view/screens/settings_screen/notification_screen/notification_screen.dart';
import 'package:crescent_changes/view/screens/settings_screen/personal_screen/personal_screen.dart';
import 'package:crescent_changes/view/screens/settings_screen/security_screen/security_screen.dart';
import 'package:crescent_changes/view/screens/settings_screen/settings_screen.dart';
import 'package:crescent_changes/view/screens/spalash_screen/spalash_screen.dart';
import 'package:get/get.dart';

import '../../view/screens/auth_screen/login_screen.dart';
import '../../view/screens/auth_screen/sign_up_about_screen.dart';
import '../../view/screens/auth_screen/sign_up_card_screen.dart';
import '../../view/screens/auth_screen/sign_up_consent_screen.dart';
import '../../view/screens/auth_screen/sign_up_screen.dart';
import '../../view/screens/auth_screen/social_screen.dart';
import '../../view/screens/donation_type_screen/one_time/one_time_screen.dart';
import '../../view/screens/donation_type_screen/re_occurring/re_occurring.dart';
import '../../view/screens/donation_type_screen/re_occurring_choose_period/re_occurring_choose_period.dart';
import '../../view/screens/donation_type_screen/roundup_accounts_screen/roundup_accounts_screen.dart';
import '../../view/screens/donation_type_screen/roundup_setup_screen/roundup_setup_screen.dart';
import '../../view/screens/donation_type_screen/set_daily_screen/set_daily_screen.dart';
import '../../view/screens/etc_scren/all_transactions_page.dart';
import '../../view/screens/etc_scren/per_organisation_page.dart';
import '../../view/screens/etc_scren/re_occurring_setup_page.dart';
import '../../view/screens/etc_scren/redeemed_page.dart';
import '../../view/screens/etc_scren/round_ups_page.dart';
import '../../view/screens/etc_scren/total_reoccuring_page.dart';
import '../../view/screens/etc_scren/total_round_Contributed_page.dart';
import '../../view/screens/settings_screen/subscriptions_screen/subscriptions_screen.dart';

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
  static const String profileDashBrodeScreen = "/profileDashBrodeScreen";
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
  static const String loginScreen = "/LoginScreen";
  static const String roundupSetupScreen = "/RoundupSetupScreen";
  static const String roundupAccountsScreen = "/RoundupAccountsScreen";




  static const String totalReoccuringPage = "/TotalReoccuringPage";
  static const String perOrganisationPage = "/PerOrganisationPage";
  static const String reOccurringSetupPage = "/ReOccurringSetupPage";
  static const String roundUpsPage = "/RoundUpsPage";
  static const String allTransactionsPage = "/AllTransactionsPage";
  static const String subscriptionsScreen = "/SubscriptionsScreen";
  static const String redeemedPage = "/RedeemedPage";
  static const String totalRoundContributedPage = "/TotalRoundContributedPage";
  static const String oneTimeScreen = "/OneTimeScreen";
  static const String reOccurring = "/ReOccurring";
  static const String reOccurringChoosePeriod = "/ReOccurringChoosePeriod";
  static const String setDailyScreen = "/SetDailyScreen";


  static List<GetPage> routes = [
    ///===========================Authentication==========================
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: organisationScreen, page: () => OrganisationScreen()),
    GetPage(name: donationTypeScreen, page: () => DonationTypeScreen()),
    GetPage(name: envelopTypeScreen, page: () => EnvelopTypeScreen()),
    GetPage(name: donationSummaryScreen, page: () => DonationSummaryScreen()),
    GetPage(name: customAmountScreen, page: () => CustomAmountScreen()),
    GetPage(name: thankYouScreen, page: () => ThankYouScreen()),
    GetPage(name: roundUpThreshholdScreen, page: () => RoundUpThreshholdScreen()),
    GetPage(name: duplicateScreen, page: () => DuplicateScreen()),
    GetPage(name: profileDashBrodeScreen, page: () => ProfileDashBrodeScreen()),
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
    GetPage(name: loginScreen, page: () => LoginScreen()),
    GetPage(name: roundupSetupScreen, page: () => RoundupSetupScreen()),
    GetPage(name: roundupAccountsScreen, page: () => RoundupAccountsScreen()),
    GetPage(name: totalReoccuringPage, page: () => TotalReoccuringPage()),
    GetPage(name: perOrganisationPage, page: () => PerOrganisationPage()),
    GetPage(name: reOccurringSetupPage, page: () => ReOccurringSetupPage()),
    GetPage(name: roundUpsPage, page: () => RoundUpsPage()),
    GetPage(name: allTransactionsPage, page: () => AllTransactionsPage()),
    GetPage(name: subscriptionsScreen, page: () => SubscriptionsScreen()),
    GetPage(name: redeemedPage, page: () => RedeemedPage()),
    GetPage(name: totalRoundContributedPage, page: () => TotalRoundContributedPage()),
    GetPage(name: oneTimeScreen, page: () => OneTimeScreen()),
    GetPage(name: reOccurring, page: () => ReOccurring()),
    GetPage(name: reOccurringChoosePeriod, page: () => ReOccurringChoosePeriod()),
    GetPage(name: setDailyScreen, page: () => SetDailyScreen()),






  ];
}
