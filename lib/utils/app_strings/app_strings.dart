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

  //================== Custom Controller String ===================//

  ///============================ Commom Auth =========================//

  static const String signUp = 'Sign Up';
  static const String signUpwithGoogle = 'Sign Up with Google';
  static const String signUpwithFacebook = 'Sign Up with Facebook';
  static const String signUpwithApple = 'Sign Up with Apple';
  static const String alreadyHaveAnAccount = 'Already have an account?';
  static const String logIn = 'Log In';
  static const String letsStart = 'Let’s Start';
  static const String enteryouremail = 'Enter your email *';
  static const String password = 'Password';

  static const String confirm = 'Confirm';
  static const String addApplePay = 'Add Apple Pay';
  static const String taxNumber = 'Tax Number';
  static const String cVV = 'CVV';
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
  static const String taxDeductible  = 'Tax Deductible ';
  static const String roundUp  = 'Round Up';
  static const String oneTime  = 'One Time';
  static const String reoccuring  = 'Re occuring';
  static const String youth  = 'Youth';
  static const String utilities  = 'Utilities';
  static const String imamAndSheikh  = 'Imam & Sheikhs';
  static const String loremipsumdolor =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros.';
}
