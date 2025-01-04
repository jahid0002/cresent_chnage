// ignore_for_file: prefer_const_constructors

import 'package:crescent_changes/view/screens/spalash_screen/spalash_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  ///===========================Authentication==========================
  static const String splashScreen = "/SplashScreen";
  static const String loginScreen = "/LoginScreen";
  static const String forgotPassword = "/ForgotPassword";
  static const String verificationScreen = "/VerificationScreen";
  static const String setNewPasswordScreen = "/SetNewPasswordScreen";
  static const String createAccountScreen = "/CreateAccountScreen";
 // static const String createTherapistScreen = "/CreateTherapistScreen";
  ///===========================Home Screen==========================
  static const String homeScreen = "/HomeScreen";
  static const String searchBarScreen = "/SearchBarScreen";
  static const String categoryScreen = "/CategoryScreen";
  static const String popularDoctorScreen = "/PopularDoctorScreen";
  static const String therapistProfileScreen = "/TherapistProfileScreen";
  static const String reviewScreen = "/ReviewScreen";
  static const String notificationScreen = "/NotificationScreen";
  static const String cardiologyScreen = "/CardiologyScreen";
  ///===========================Profile Screen==========================
  static const String profileScreen = "/ProfileScreen";
  static const String editProfileScreen = "/EditProfileScreen";
  static const String paymentHistoryScreen = "/PaymentHistoryScreen";
  static const String invoiceListSceen = "/InvoiceListSceen";
  static const String invoiceViewScreen = "/InvoiceViewScreen";
  static const String aboutUsScreen = "/AboutUsScreen";
  static const String privacyPolicyScreen = "/PrivacyPolicyScreen";
  static const String termsConditionScreen = "/TermsConditionScreen";
  static const String contactUsScreen = "/ContactUsScreen";
  ///========================== MyBookingsScreen ====================
  static const String myBookingsScreen = "/MyBookingsScreen";
  static const String cancelationRequestScreen = "/CancelationRequestScreen";
  static const String requestAppointmentScreen = "/RequestAppointmentScreen";
  static const String yourWalletScreen = "/YourWalletScreen";
  static const String uploadLogoScreen = "/UploadLogoScreen";
  static const String appointmentScreen = "/AppointmentScreen";






  ///====================== User Home Screen ========================
  static const String userHomeScreen = "/UserHomeScreen";
  static const String appointmentHistoryScreen = "/AppointmentHistoryScreen";
  static const String userBookingsScreen = "/UserBookingsScreen";
  static const String patientDetailsScreen = "/PatientDetailsScreen";
  static const String patientsCompleteScreen = "/PatientsCompleteScreen";
  static const String patientsCancelationReson = "/PatientsCancelationReson";
  static const String userProfileScreen = "/UserProfileScreen";
  static const String profileViewScreen = "/ProfileViewScreen";
  static const String userEditProfileScreen = "/UserEditProfileScreen";
  static const String specializationScreen = "/SpecializationScreen";
  static const String experianceScreen = "/ExperianceScreen";
  static const String uploadDocumentsScreen = "/UploadDocumentsScreen";
  static const String uploadProfileLogoScreen = "/UploadProfileLogoScreen";
  static const String availabilityScreen = "/AvailabilityScreen";
  static const String drPaymentHistoryScreen = "/DrPaymentHistoryScreen";
  ///====================== Inbox Screen ========================
  static const String inboxScreen = "/InboxScreen";
  static const String chatScreen = "/ChatScreen";
  static const String messageScreen = "/MessageScreen";





  static List<GetPage> routes = [ 


    ///===========================Authentication==========================
    GetPage(name: splashScreen, page: () => SpalashScreen()),






  ];
}
