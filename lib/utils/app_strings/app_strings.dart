class AppStrings {
  static RegExp passRegexp = RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.{8,}$)');
  static RegExp emailRegexp = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  static const String fieldCantBeEmpty = "Field can't be empty";
  static const String emailFieldCantBeEmpty = "Please enter your email";
  static const String passwordFieldCantBeEmpty = "Please enter your password";
  static const String checknetworkconnection = "Check network connection";
  static const String enterThe8Character = "Please Enter The 8 character";
  static const String passwordNotMatch = "Passwords do not match"; 
  static const String tabHere = "Tab Here"; 


  //================== Custom Controller String ===================//

  ///============================ Commom Auth =========================//

  static const String signUp = 'Sign Up';
  static const String signUpwithGoogle = 'Sign Up with Google';
  static const String createAccount = 'Create Account new Account';
  static const String createAccountT = 'Create Account';
  static const String signUpwithFacebook = 'Sign Up with Facebook';
  static const String signUpwithApple = 'Sign Up with Apple';
  static const String alreadyHaveAnAccount = 'Already have an account?';
  static const String logIn = 'Log In';
  static const String letsStart = 'Let’s Start';
  static const String enteryouremail = 'Enter your email *';
  static const String password = 'Password';

  static const String confirm = 'Confirm';
  static const String confirmChanges = 'Confirm Changes';
  static const String addApplePay = 'Add Apple Pay';
  static const String taxNumber = 'Tax Number';
  static const String cVV = 'CVV';
  static const String yourRewards = 'Your Rewards';
  static const String expiryDate = 'Expiry Date';
  static const String numberonCard = 'Number on Card';
  static const String cardTax = 'Card & Tax';
  static const String iaccept = 'I accept';
  static const String streetAddress = 'Street Address';
  static const String postCode = 'Post Code';
  static const String state = 'State';
  static const String phoneNumber = 'Phone Number';
  static const String legalLastName = 'Legal Last Name';
  static const String legalFirstName = 'Legal First Name';
  static const String aboutYou = 'About You';
  static const String proceed = 'Proceed';
  static const String iwanttohelp = 'I want to help';
  static const String donate = 'Donate';
  static const String search = 'Search';
  static const String searchTransactions = 'Search Transactions';
  static const String taxDeductible  = 'Tax Deductible ';
  static const String roundUp  = 'Round Up';
  static const String roundUpSetUp  = 'Round-Up Set Up';
  static const String roundUpAccounts  = 'Round-Up Accounts';
  static const String roundUpsThisMonth  = 'Round Ups this month ';
  static const String oneTime  = 'One Time';
  static const String reoccuring  = 'Re occuring';
  static const String youth  = 'Youth';
  static const String utilities  = 'Utilities';
  static const String imamAndSheikh  = 'Imam & Sheikhs';
  static const String transactions  = 'Transactions';
  static const String rewards  = 'Rewards';
  static const String setting  = 'Setting';
  static const String personal  = 'Personal';
  static const String security  = 'Security';
  static const String notifications  = 'Notifications';
  static const String finance  = 'Finance';
  static const String subscriptions  = 'Subscriptions';
  static const String support  = 'Support';
  static const String notification  = 'Notification';
  static const String logOut  = 'Log Out';
  static const String changePassword  = 'Change Password';
  static const String newPassword  = 'New Password';
  static const String confirmNewPassword  = 'Confirm new password';
  static const String legalFirstNameT  = 'Legal First Name';
  static const String legalLasttNameT  = 'Legal Last Name';
  static const String redeem  = 'Redeem';
  static const String nonProfits  = 'NonProfits';
  static const String mosque  = 'Mosque';
  static const String charities  = 'Charities';
  static const String forgetPassword  = 'Forget password?';
  static const String donthaveanyaccount  = 'Don’t have any account ? ';
  static const String signupnow  = 'Sign up now';
  static const String yourAutoRoundUps  = 'Your Auto Round-Ups to';
  static const String yourRoundUp  = 'Your round ups threshold per month';
  static const String totalreccurring  = 'Total reoccurring contribution ';
  static const String cancelDonations  = 'Cancel Donations';
  static const String downloadReceipt  = 'Download Receipt';

  static const String loremipsumdolor =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros.';
}
