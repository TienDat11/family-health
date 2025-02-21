// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Hello World!`
  String get helloWorld {
    return Intl.message(
      'Hello World!',
      name: 'helloWorld',
      desc: 'The conventional newborn programmer greeting',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message(
      'Register',
      name: 'register',
      desc: '',
      args: [],
    );
  }

  /// `Who are you?`
  String get whoAreYou {
    return Intl.message(
      'Who are you?',
      name: 'whoAreYou',
      desc: '',
      args: [],
    );
  }

  /// `Client`
  String get client {
    return Intl.message(
      'Client',
      name: 'client',
      desc: '',
      args: [],
    );
  }

  /// `Technician`
  String get technician {
    return Intl.message(
      'Technician',
      name: 'technician',
      desc: '',
      args: [],
    );
  }

  /// `Collaborator`
  String get collaborator {
    return Intl.message(
      'Collaborator',
      name: 'collaborator',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continuation {
    return Intl.message(
      'Continue',
      name: 'continuation',
      desc: '',
      args: [],
    );
  }

  /// `REGISTRATION`
  String get registration {
    return Intl.message(
      'REGISTRATION',
      name: 'registration',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get fullName {
    return Intl.message(
      'Full Name',
      name: 'fullName',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Referral Code (if any)`
  String get referralCode {
    return Intl.message(
      'Referral Code (if any)',
      name: 'referralCode',
      desc: '',
      args: [],
    );
  }

  /// `Please enter`
  String get pleaseEntering {
    return Intl.message(
      'Please enter',
      name: 'pleaseEntering',
      desc: '',
      args: [],
    );
  }

  /// `Please enter {field}.`
  String errorEmpty(String field) {
    return Intl.message(
      'Please enter $field.',
      name: 'errorEmpty',
      desc: 'Please enter',
      args: [field],
    );
  }

  /// `Invalid phone number. Please re-enter.`
  String get invalidPhone {
    return Intl.message(
      'Invalid phone number. Please re-enter.',
      name: 'invalidPhone',
      desc: '',
      args: [],
    );
  }

  /// `This phone number is already in use. Please re-enter.`
  String get usedPhone {
    return Intl.message(
      'This phone number is already in use. Please re-enter.',
      name: 'usedPhone',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email. Please re-enter.`
  String get invalidEmail {
    return Intl.message(
      'Invalid email. Please re-enter.',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters, including uppercase letters, numbers and special characters.`
  String get invalidPassword {
    return Intl.message(
      'Password must be at least 8 characters, including uppercase letters, numbers and special characters.',
      name: 'invalidPassword',
      desc: '',
      args: [],
    );
  }

  /// `Password and confirm password do not match.`
  String get passwordNotMatching {
    return Intl.message(
      'Password and confirm password do not match.',
      name: 'passwordNotMatching',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect username or password.`
  String get invalidCredentials {
    return Intl.message(
      'Incorrect username or password.',
      name: 'invalidCredentials',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get alreadyHaveAnAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign in now!`
  String get signInNow {
    return Intl.message(
      'Sign in now!',
      name: 'signInNow',
      desc: '',
      args: [],
    );
  }

  /// `Current Address`
  String get currentAddress {
    return Intl.message(
      'Current Address',
      name: 'currentAddress',
      desc: '',
      args: [],
    );
  }

  /// `Expertise`
  String get expertise {
    return Intl.message(
      'Expertise',
      name: 'expertise',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message(
      'Description',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `Citizen ID Image`
  String get citizenIdImage {
    return Intl.message(
      'Citizen ID Image',
      name: 'citizenIdImage',
      desc: '',
      args: [],
    );
  }

  /// `Please upload 2 images of the front and back of your Citizen ID card.`
  String get citizenIdHint {
    return Intl.message(
      'Please upload 2 images of the front and back of your Citizen ID card.',
      name: 'citizenIdHint',
      desc: '',
      args: [],
    );
  }

  /// `Add Personal Images`
  String get personalImages {
    return Intl.message(
      'Add Personal Images',
      name: 'personalImages',
      desc: '',
      args: [],
    );
  }

  /// `Note:`
  String get note {
    return Intl.message(
      'Note:',
      name: 'note',
      desc: '',
      args: [],
    );
  }

  /// `Do not upload revealing images. The images should be clear, well-lit, and professional.`
  String get noteOne {
    return Intl.message(
      'Do not upload revealing images. The images should be clear, well-lit, and professional.',
      name: 'noteOne',
      desc: '',
      args: [],
    );
  }

  /// `Do not upload revealing images. The images should be clear, well-lit, and professional.`
  String get noteTwo {
    return Intl.message(
      'Do not upload revealing images. The images should be clear, well-lit, and professional.',
      name: 'noteTwo',
      desc: '',
      args: [],
    );
  }

  /// `Please add at least 2 images`
  String get personalImageWarning {
    return Intl.message(
      'Please add at least 2 images',
      name: 'personalImageWarning',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get gender {
    return Intl.message(
      'Gender',
      name: 'gender',
      desc: '',
      args: [],
    );
  }

  /// `Birthday`
  String get birthday {
    return Intl.message(
      'Birthday',
      name: 'birthday',
      desc: '',
      args: [],
    );
  }

  /// `City of Work`
  String get cityOfWork {
    return Intl.message(
      'City of Work',
      name: 'cityOfWork',
      desc: '',
      args: [],
    );
  }

  /// `District of Work`
  String get districtOfWork {
    return Intl.message(
      'District of Work',
      name: 'districtOfWork',
      desc: '',
      args: [],
    );
  }

  /// `Describe Yourself`
  String get yourselfDescription {
    return Intl.message(
      'Describe Yourself',
      name: 'yourselfDescription',
      desc: '',
      args: [],
    );
  }

  /// `SIGN IN`
  String get signIn {
    return Intl.message(
      'SIGN IN',
      name: 'signIn',
      desc: '',
      args: [],
    );
  }

  /// `Username`
  String get username {
    return Intl.message(
      'Username',
      name: 'username',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get dontHaveAnAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign up now!`
  String get signUpNow {
    return Intl.message(
      'Sign up now!',
      name: 'signUpNow',
      desc: '',
      args: [],
    );
  }

  /// `Or sign in with`
  String get or {
    return Intl.message(
      'Or sign in with',
      name: 'or',
      desc: '',
      args: [],
    );
  }

  /// `Confirm OTP Code`
  String get confirmOTPCode {
    return Intl.message(
      'Confirm OTP Code',
      name: 'confirmOTPCode',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully verified the OTP.\n Log in to use the service.`
  String get enterTheCorrectOTPCode {
    return Intl.message(
      'You have successfully verified the OTP.\n Log in to use the service.',
      name: 'enterTheCorrectOTPCode',
      desc: '',
      args: [],
    );
  }

  /// `Enter the OTP Code sent to your phone number\n******{tel03} to register.`
  String enterTheOTPCode(String tel03) {
    return Intl.message(
      'Enter the OTP Code sent to your phone number\n******$tel03 to register.',
      name: 'enterTheOTPCode',
      desc: '入力してください',
      args: [tel03],
    );
  }

  /// `Didn't receive the OTP code?`
  String get didNotReceiveTheOTPCode {
    return Intl.message(
      'Didn\'t receive the OTP code?',
      name: 'didNotReceiveTheOTPCode',
      desc: '',
      args: [],
    );
  }

  /// `Resend code now!`
  String get resendCodeNow {
    return Intl.message(
      'Resend code now!',
      name: 'resendCodeNow',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get succeed {
    return Intl.message(
      'Success',
      name: 'succeed',
      desc: '',
      args: [],
    );
  }

  /// `Your application to become a technician has been submitted. We will notify you once your application is approved.`
  String get yourApplicationHasBeenSubmitted {
    return Intl.message(
      'Your application to become a technician has been submitted. We will notify you once your application is approved.',
      name: 'yourApplicationHasBeenSubmitted',
      desc: '',
      args: [],
    );
  }

  /// `Forgot your password?`
  String get forgotYourPassword {
    return Intl.message(
      'Forgot your password?',
      name: 'forgotYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter your registered phone number below to receive the OTP for password reset.`
  String get enterYourPhoneNumberToReceiveCode {
    return Intl.message(
      'Enter your registered phone number below to receive the OTP for password reset.',
      name: 'enterYourPhoneNumberToReceiveCode',
      desc: '',
      args: [],
    );
  }

  /// `Submit information`
  String get sendYourInformation {
    return Intl.message(
      'Submit information',
      name: 'sendYourInformation',
      desc: '',
      args: [],
    );
  }

  /// `Wrong OTP Code`
  String get wrongOTPCode {
    return Intl.message(
      'Wrong OTP Code',
      name: 'wrongOTPCode',
      desc: '',
      args: [],
    );
  }

  /// `You entered the wrong OTP code. Please check again!`
  String get wrongOTPCodePleaseCheckAgain {
    return Intl.message(
      'You entered the wrong OTP code. Please check again!',
      name: 'wrongOTPCodePleaseCheckAgain',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get resetPassword {
    return Intl.message(
      'Reset Password',
      name: 'resetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Please re-enter the new password for your account!`
  String get pleaseReEnterTheNewPassword {
    return Intl.message(
      'Please re-enter the new password for your account!',
      name: 'pleaseReEnterTheNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully changed your password!\nLog in to use the service.`
  String get changedPasswordSucceed {
    return Intl.message(
      'You have successfully changed your password!\nLog in to use the service.',
      name: 'changedPasswordSucceed',
      desc: '',
      args: [],
    );
  }

  /// `Log in now`
  String get loginNow {
    return Intl.message(
      'Log in now',
      name: 'loginNow',
      desc: '',
      args: [],
    );
  }

  /// `{numOfItems} used`
  String numOfItemsUsed(int numOfItems) {
    return Intl.message(
      '$numOfItems used',
      name: 'numOfItemsUsed',
      desc: 'numOfItems',
      args: [numOfItems],
    );
  }

  /// `Only from`
  String get onlyFrom {
    return Intl.message(
      'Only from',
      name: 'onlyFrom',
      desc: '',
      args: [],
    );
  }

  /// `{numOfMoney} đ`
  String vnd(String numOfMoney) {
    return Intl.message(
      '$numOfMoney đ',
      name: 'vnd',
      desc: 'numOfMoney',
      args: [numOfMoney],
    );
  }

  /// `Services`
  String get service {
    return Intl.message(
      'Services',
      name: 'service',
      desc: '',
      args: [],
    );
  }

  /// `View all`
  String get viewAll {
    return Intl.message(
      'View all',
      name: 'viewAll',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get services {
    return Intl.message(
      'Services',
      name: 'services',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get orders {
    return Intl.message(
      'Orders',
      name: 'orders',
      desc: '',
      args: [],
    );
  }

  /// `Chat`
  String get chat {
    return Intl.message(
      'Chat',
      name: 'chat',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `Monday`
  String get monday {
    return Intl.message(
      'Monday',
      name: 'monday',
      desc: '',
      args: [],
    );
  }

  /// `Tuesday`
  String get tuesday {
    return Intl.message(
      'Tuesday',
      name: 'tuesday',
      desc: '',
      args: [],
    );
  }

  /// `Wednesday`
  String get wednesday {
    return Intl.message(
      'Wednesday',
      name: 'wednesday',
      desc: '',
      args: [],
    );
  }

  /// `Thursday`
  String get thursday {
    return Intl.message(
      'Thursday',
      name: 'thursday',
      desc: '',
      args: [],
    );
  }

  /// `Friday`
  String get friday {
    return Intl.message(
      'Friday',
      name: 'friday',
      desc: '',
      args: [],
    );
  }

  /// `Saturday`
  String get saturday {
    return Intl.message(
      'Saturday',
      name: 'saturday',
      desc: '',
      args: [],
    );
  }

  /// `Sunday`
  String get sunday {
    return Intl.message(
      'Sunday',
      name: 'sunday',
      desc: '',
      args: [],
    );
  }

  /// `Price List`
  String get priceList {
    return Intl.message(
      'Price List',
      name: 'priceList',
      desc: '',
      args: [],
    );
  }

  /// `{time} minutes:`
  String numOfMinutes(int time) {
    return Intl.message(
      '$time minutes:',
      name: 'numOfMinutes',
      desc: 'time',
      args: [time],
    );
  }

  /// `Promotion`
  String get promotion {
    return Intl.message(
      'Promotion',
      name: 'promotion',
      desc: '',
      args: [],
    );
  }

  /// `Small Savings Add Up`
  String get savingTitle {
    return Intl.message(
      'Small Savings Add Up',
      name: 'savingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Lucky Spin`
  String get luckyDrawTitle {
    return Intl.message(
      'Lucky Spin',
      name: 'luckyDrawTitle',
      desc: '',
      args: [],
    );
  }

  /// `Customer Reviews`
  String get customerReview {
    return Intl.message(
      'Customer Reviews',
      name: 'customerReview',
      desc: '',
      args: [],
    );
  }

  /// `{numOfReviews} reviews`
  String numOfReviews(int numOfReviews) {
    return Intl.message(
      '$numOfReviews reviews',
      name: 'numOfReviews',
      desc: 'numOfReviews',
      args: [numOfReviews],
    );
  }

  /// `See More Comments`
  String get seeMoreComments {
    return Intl.message(
      'See More Comments',
      name: 'seeMoreComments',
      desc: '',
      args: [],
    );
  }

  /// `Selected`
  String get selected {
    return Intl.message(
      'Selected',
      name: 'selected',
      desc: '',
      args: [],
    );
  }

  /// `{numOfServices} services`
  String numOfSelectedServices(String numOfServices) {
    return Intl.message(
      '$numOfServices services',
      name: 'numOfSelectedServices',
      desc: 'numOfServices',
      args: [numOfServices],
    );
  }

  /// `Service Hours`
  String get serveTime {
    return Intl.message(
      'Service Hours',
      name: 'serveTime',
      desc: '',
      args: [],
    );
  }

  /// `Order Management`
  String get orderManagement {
    return Intl.message(
      'Order Management',
      name: 'orderManagement',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message(
      'Filter',
      name: 'filter',
      desc: '',
      args: [],
    );
  }

  /// `Clear All`
  String get clearAllFilter {
    return Intl.message(
      'Clear All',
      name: 'clearAllFilter',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get apply {
    return Intl.message(
      'Apply',
      name: 'apply',
      desc: '',
      args: [],
    );
  }

  /// `Time`
  String get time {
    return Intl.message(
      'Time',
      name: 'time',
      desc: '',
      args: [],
    );
  }

  /// `Staff`
  String get staff {
    return Intl.message(
      'Staff',
      name: 'staff',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Order`
  String get cancelOrder {
    return Intl.message(
      'Cancel Order',
      name: 'cancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `Reorder`
  String get reOrder {
    return Intl.message(
      'Reorder',
      name: 'reOrder',
      desc: '',
      args: [],
    );
  }

  /// `Leave a Review`
  String get takeReview {
    return Intl.message(
      'Leave a Review',
      name: 'takeReview',
      desc: '',
      args: [],
    );
  }

  /// `Status`
  String get status {
    return Intl.message(
      'Status',
      name: 'status',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message(
      'All',
      name: 'all',
      desc: '',
      args: [],
    );
  }

  /// `Received`
  String get received {
    return Intl.message(
      'Received',
      name: 'received',
      desc: '',
      args: [],
    );
  }

  /// `In prepare`
  String get prepare {
    return Intl.message(
      'In prepare',
      name: 'prepare',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get inProgress {
    return Intl.message(
      'In Progress',
      name: 'inProgress',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get completed {
    return Intl.message(
      'Completed',
      name: 'completed',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get cancelled {
    return Intl.message(
      'Cancelled',
      name: 'cancelled',
      desc: '',
      args: [],
    );
  }

  /// `Reviewed`
  String get reviewed {
    return Intl.message(
      'Reviewed',
      name: 'reviewed',
      desc: '',
      args: [],
    );
  }

  /// `Ordered`
  String get ordered {
    return Intl.message(
      'Ordered',
      name: 'ordered',
      desc: '',
      args: [],
    );
  }

  /// `Order Details`
  String get orderDetail {
    return Intl.message(
      'Order Details',
      name: 'orderDetail',
      desc: '',
      args: [],
    );
  }

  /// `Order Information`
  String get orderInfo {
    return Intl.message(
      'Order Information',
      name: 'orderInfo',
      desc: '',
      args: [],
    );
  }

  /// `Order Code`
  String get orderCode {
    return Intl.message(
      'Order Code',
      name: 'orderCode',
      desc: '',
      args: [],
    );
  }

  /// `Order Time`
  String get orderTime {
    return Intl.message(
      'Order Time',
      name: 'orderTime',
      desc: '',
      args: [],
    );
  }

  /// `View Order Journey`
  String get viewOrderJourney {
    return Intl.message(
      'View Order Journey',
      name: 'viewOrderJourney',
      desc: '',
      args: [],
    );
  }

  /// `Order Journey`
  String get orderJourney {
    return Intl.message(
      'Order Journey',
      name: 'orderJourney',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message(
      'Address',
      name: 'address',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get paymentMethod {
    return Intl.message(
      'Payment Method',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Payment Details`
  String get paymentDetail {
    return Intl.message(
      'Payment Details',
      name: 'paymentDetail',
      desc: '',
      args: [],
    );
  }

  /// `Total Service Fees`
  String get servicePrice {
    return Intl.message(
      'Total Service Fees',
      name: 'servicePrice',
      desc: '',
      args: [],
    );
  }

  /// `Promotion`
  String get promotionPrice {
    return Intl.message(
      'Promotion',
      name: 'promotionPrice',
      desc: '',
      args: [],
    );
  }

  /// `Surcharge`
  String get surchargePrice {
    return Intl.message(
      'Surcharge',
      name: 'surchargePrice',
      desc: '',
      args: [],
    );
  }

  /// `Total Payment`
  String get totalPrice {
    return Intl.message(
      'Total Payment',
      name: 'totalPrice',
      desc: '',
      args: [],
    );
  }

  /// `Chat with Technician`
  String get chatWithKTV {
    return Intl.message(
      'Chat with Technician',
      name: 'chatWithKTV',
      desc: '',
      args: [],
    );
  }

  /// `Complain About This Order`
  String get complainAboutOrder {
    return Intl.message(
      'Complain About This Order',
      name: 'complainAboutOrder',
      desc: '',
      args: [],
    );
  }

  /// `Order Confirmation`
  String get orderConfirm {
    return Intl.message(
      'Order Confirmation',
      name: 'orderConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Technician Received the Order`
  String get technicianReceived {
    return Intl.message(
      'Technician Received the Order',
      name: 'technicianReceived',
      desc: '',
      args: [],
    );
  }

  /// `Technician In Progress`
  String get technicianInProgressed {
    return Intl.message(
      'Technician In Progress',
      name: 'technicianInProgressed',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to cancel this order?`
  String get areUSureCancelOrder {
    return Intl.message(
      'Are you sure you want to cancel this order?',
      name: 'areUSureCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueCancelOrder {
    return Intl.message(
      'Continue',
      name: 'continueCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get back {
    return Intl.message(
      'Back',
      name: 'back',
      desc: '',
      args: [],
    );
  }

  /// `Back to Home`
  String get backToHome {
    return Intl.message(
      'Back to Home',
      name: 'backToHome',
      desc: '',
      args: [],
    );
  }

  /// `View Order`
  String get viewOrder {
    return Intl.message(
      'View Order',
      name: 'viewOrder',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Order`
  String get cancelOrderForm {
    return Intl.message(
      'Cancel Order',
      name: 'cancelOrderForm',
      desc: '',
      args: [],
    );
  }

  /// `Reason for Cancellation`
  String get cancelOrderReason {
    return Intl.message(
      'Reason for Cancellation',
      name: 'cancelOrderReason',
      desc: '',
      args: [],
    );
  }

  /// `Urgent`
  String get urgent {
    return Intl.message(
      'Urgent',
      name: 'urgent',
      desc: '',
      args: [],
    );
  }

  /// `Don't Want to Use This Service Anymore`
  String get dontWannaUseService {
    return Intl.message(
      'Don\'t Want to Use This Service Anymore',
      name: 'dontWannaUseService',
      desc: '',
      args: [],
    );
  }

  /// `Need to Change Service/Coupon`
  String get changeCoupon {
    return Intl.message(
      'Need to Change Service/Coupon',
      name: 'changeCoupon',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get other {
    return Intl.message(
      'Other',
      name: 'other',
      desc: '',
      args: [],
    );
  }

  /// `Details of the Issue`
  String get reasonDetail {
    return Intl.message(
      'Details of the Issue',
      name: 'reasonDetail',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Order Cancellation`
  String get confirmCancelOrder {
    return Intl.message(
      'Confirm Order Cancellation',
      name: 'confirmCancelOrder',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully canceled this order!\nThe amount paid will be refunded to your Family Health wallet within 24 working hours!`
  String get cancelOrderSucceed {
    return Intl.message(
      'You have successfully canceled this order!\nThe amount paid will be refunded to your Family Health wallet within 24 working hours!',
      name: 'cancelOrderSucceed',
      desc: '',
      args: [],
    );
  }

  /// `Order Completed`
  String get completedOrder {
    return Intl.message(
      'Order Completed',
      name: 'completedOrder',
      desc: '',
      args: [],
    );
  }

  /// `Total Amount`
  String get totalAmount {
    return Intl.message(
      'Total Amount',
      name: 'totalAmount',
      desc: '',
      args: [],
    );
  }

  /// `Pay`
  String get pay {
    return Intl.message(
      'Pay',
      name: 'pay',
      desc: '',
      args: [],
    );
  }

  /// `Select Promotion`
  String get selectPromotion {
    return Intl.message(
      'Select Promotion',
      name: 'selectPromotion',
      desc: '',
      args: [],
    );
  }

  /// `Change Payment Method`
  String get changePaymentMethod {
    return Intl.message(
      'Change Payment Method',
      name: 'changePaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `For pre-orders (more than 3 days ahead of the current date), a deposit of {percent} on the total payment is required.`
  String depositForPreOrder(String percent) {
    return Intl.message(
      'For pre-orders (more than 3 days ahead of the current date), a deposit of $percent on the total payment is required.',
      name: 'depositForPreOrder',
      desc: '% deposit',
      args: [percent],
    );
  }

  /// `Payment in advance required`
  String get paymentInAdvanceRequired {
    return Intl.message(
      'Payment in advance required',
      name: 'paymentInAdvanceRequired',
      desc: '',
      args: [],
    );
  }

  /// `Voucher`
  String get voucher {
    return Intl.message(
      'Voucher',
      name: 'voucher',
      desc: '',
      args: [],
    );
  }

  /// `Choose`
  String get choose {
    return Intl.message(
      'Choose',
      name: 'choose',
      desc: '',
      args: [],
    );
  }

  /// `Add Payment Method`
  String get addNewPaymentMethod {
    return Intl.message(
      'Add Payment Method',
      name: 'addNewPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Choose Payment Method`
  String get choosePaymentMethod {
    return Intl.message(
      'Choose Payment Method',
      name: 'choosePaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Bank`
  String get bank {
    return Intl.message(
      'Bank',
      name: 'bank',
      desc: '',
      args: [],
    );
  }

  /// `Cardholder Name`
  String get cardholderName {
    return Intl.message(
      'Cardholder Name',
      name: 'cardholderName',
      desc: '',
      args: [],
    );
  }

  /// `Account Number`
  String get cardAccountNumber {
    return Intl.message(
      'Account Number',
      name: 'cardAccountNumber',
      desc: '',
      args: [],
    );
  }

  /// `Service Used Time`
  String get serviceUsedTime {
    return Intl.message(
      'Service Used Time',
      name: 'serviceUsedTime',
      desc: '',
      args: [],
    );
  }

  /// `Select Calendar`
  String get selectCalendar {
    return Intl.message(
      'Select Calendar',
      name: 'selectCalendar',
      desc: '',
      args: [],
    );
  }

  /// `For technicians more than {distance} away, an additional charge of {price} will be applied`
  String additionalChargeFree(String distance, String price) {
    return Intl.message(
      'For technicians more than $distance away, an additional charge of $price will be applied',
      name: 'additionalChargeFree',
      desc: '% deposit',
      args: [distance, price],
    );
  }

  /// `Cash Payment`
  String get cashPayment {
    return Intl.message(
      'Cash Payment',
      name: 'cashPayment',
      desc: '',
      args: [],
    );
  }

  /// `Pay After Using the Service`
  String get payAfterUsingTheService {
    return Intl.message(
      'Pay After Using the Service',
      name: 'payAfterUsingTheService',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Order`
  String get confirmPayment {
    return Intl.message(
      'Confirm Order',
      name: 'confirmPayment',
      desc: '',
      args: [],
    );
  }

  /// `Cart`
  String get cart {
    return Intl.message(
      'Cart',
      name: 'cart',
      desc: '',
      args: [],
    );
  }

  /// `Messages`
  String get messages {
    return Intl.message(
      'Messages',
      name: 'messages',
      desc: '',
      args: [],
    );
  }

  /// `Transaction history`
  String get transactionHistory {
    return Intl.message(
      'Transaction history',
      name: 'transactionHistory',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete {
    return Intl.message(
      'Delete',
      name: 'delete',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message(
      'Search',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `Go back`
  String get goBack {
    return Intl.message(
      'Go back',
      name: 'goBack',
      desc: '',
      args: [],
    );
  }

  /// `Delete conversation`
  String get confirmDeleteConversationTitle {
    return Intl.message(
      'Delete conversation',
      name: 'confirmDeleteConversationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this conversation?`
  String get confirmDeleteConversationDescription {
    return Intl.message(
      'Are you sure you want to delete this conversation?',
      name: 'confirmDeleteConversationDescription',
      desc: '',
      args: [],
    );
  }

  /// `Enter message`
  String get enterMessage {
    return Intl.message(
      'Enter message',
      name: 'enterMessage',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get active {
    return Intl.message(
      'Active',
      name: 'active',
      desc: '',
      args: [],
    );
  }

  /// `Sent {field} minutes ago`
  String sentMinutesAgo(String field) {
    return Intl.message(
      'Sent $field minutes ago',
      name: 'sentMinutesAgo',
      desc: '',
      args: [field],
    );
  }

  /// `Sent {field} hours ago`
  String sentHoursAgo(String field) {
    return Intl.message(
      'Sent $field hours ago',
      name: 'sentHoursAgo',
      desc: '',
      args: [field],
    );
  }

  /// `Sent {field}`
  String sentDate(String field) {
    return Intl.message(
      'Sent $field',
      name: 'sentDate',
      desc: '',
      args: [field],
    );
  }

  /// `Sent`
  String get sent {
    return Intl.message(
      'Sent',
      name: 'sent',
      desc: '',
      args: [],
    );
  }

  /// `Viewed`
  String get viewed {
    return Intl.message(
      'Viewed',
      name: 'viewed',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get accountSettings {
    return Intl.message(
      'Account Settings',
      name: 'accountSettings',
      desc: '',
      args: [],
    );
  }

  /// `Your Monthly Combo`
  String get monthlyCombo {
    return Intl.message(
      'Your Monthly Combo',
      name: 'monthlyCombo',
      desc: '',
      args: [],
    );
  }

  /// `Payment Management`
  String get paymentManagement {
    return Intl.message(
      'Payment Management',
      name: 'paymentManagement',
      desc: '',
      args: [],
    );
  }

  /// `Family Health Wallet`
  String get familyHealthWallet {
    return Intl.message(
      'Family Health Wallet',
      name: 'familyHealthWallet',
      desc: '',
      args: [],
    );
  }

  /// `Saved`
  String get saved {
    return Intl.message(
      'Saved',
      name: 'saved',
      desc: '',
      args: [],
    );
  }

  /// `Transaction Histories`
  String get transactionHistories {
    return Intl.message(
      'Transaction Histories',
      name: 'transactionHistories',
      desc: '',
      args: [],
    );
  }

  /// `Accumulated Points`
  String get accumulatedPoints {
    return Intl.message(
      'Accumulated Points',
      name: 'accumulatedPoints',
      desc: '',
      args: [],
    );
  }

  /// `Voucher`
  String get voucherManagement {
    return Intl.message(
      'Voucher',
      name: 'voucherManagement',
      desc: '',
      args: [],
    );
  }

  /// `Lucky Number Management`
  String get luckyNumberManagement {
    return Intl.message(
      'Lucky Number Management',
      name: 'luckyNumberManagement',
      desc: '',
      args: [],
    );
  }

  /// `Commission Policy`
  String get commissionPolicy {
    return Intl.message(
      'Commission Policy',
      name: 'commissionPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `Personal & Security`
  String get personalNSecurity {
    return Intl.message(
      'Personal & Security',
      name: 'personalNSecurity',
      desc: '',
      args: [],
    );
  }

  /// `Information & Contact`
  String get infoNContact {
    return Intl.message(
      'Information & Contact',
      name: 'infoNContact',
      desc: '',
      args: [],
    );
  }

  /// `QR Code`
  String get qrCode {
    return Intl.message(
      'QR Code',
      name: 'qrCode',
      desc: '',
      args: [],
    );
  }

  /// `Personal QR Code Management`
  String get qrCodeManagement {
    return Intl.message(
      'Personal QR Code Management',
      name: 'qrCodeManagement',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `You haven't added any addresses.\nPlease add a new one!`
  String get notHaveAddressNPleaseAddNewOne {
    return Intl.message(
      'You haven\'t added any addresses.\nPlease add a new one!',
      name: 'notHaveAddressNPleaseAddNewOne',
      desc: '',
      args: [],
    );
  }

  /// `Add New Address`
  String get addNewAddress {
    return Intl.message(
      'Add New Address',
      name: 'addNewAddress',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Addition`
  String get addNewConfirm {
    return Intl.message(
      'Confirm Addition',
      name: 'addNewConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Delete Address`
  String get deleteAddress {
    return Intl.message(
      'Delete Address',
      name: 'deleteAddress',
      desc: '',
      args: [],
    );
  }

  /// `Save Edit`
  String get saveEdit {
    return Intl.message(
      'Save Edit',
      name: 'saveEdit',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get account {
    return Intl.message(
      'Account',
      name: 'account',
      desc: '',
      args: [],
    );
  }

//Hoàng Flutter

  String get setService {
    return Intl.message(
      'Set Service',
      name: 'setService',
      desc: '',
      args: [],
    );
  }

  String get setPayment {
    return Intl.message(
      'Set Payment',
      name: 'setPayment ',
      desc: '',
      args: [],
    );
  }

  String get guideIntroduction {
    return Intl.message(
      'Guide Introduction',
      name: 'guideIntroduction',
      desc: '',
      args: [],
    );
  }

  String get customerUsedVoucher {
    return Intl.message(
      'Customer UsedVoucher',
      name: 'customerUsedVoucher',
      desc: '',
      args: [],
    );
  }

  String get guideRedeemPointsForVoucher {
    return Intl.message(
      'Guide Redeem Points For Voucher',
      name: 'guideRedeemPointsForVoucher',
      desc: '',
      args: [],
    );
  }

  String get programDuration {
    return Intl.message(
      'Program Duration',
      name: 'programDuration',
      desc: '',
      args: [],
    );
  }

  String get enterReferralCode {
    return Intl.message(
      'Enter ReferralCode',
      name: 'enterReferralCode',
      desc: '',
      args: [],
    );
  }

  String get referralCodeCanOnlyBeEnteredOncePerAccount {
    return Intl.message(
      'Eeferral Code Can Only Be Entered Once Per Account',
      name: 'referralCodeCanOnlyBeEnteredOncePerAccount',
      desc: '',
      args: [],
    );
  }

  String get noteReferredCustomerMustCompleteServiceWithoutVoucher {
    return Intl.message(
      'Note: Referred Customer Must Complete Service Without Voucher',
      name: 'noteReferredCustomerMustCompleteServiceWithoutVoucher',
      desc: '',
      args: [],
    );
  }

  String get currentPoints {
    return Intl.message(
      'Current Points',
      name: 'currentPoints',
      desc: '',
      args: [],
    );
  }

  String get inviteSuccessful {
    return Intl.message(
      'Invite Successful',
      name: 'inviteSuccessful',
      desc: '',
      args: [],
    );
  }

  String get turn {
    return Intl.message(
      'Turn ',
      name: 'turn ',
      desc: '',
      args: [],
    );
  }

  String get pending {
    return Intl.message(
      'Pending',
      name: 'pending',
      desc: '',
      args: [],
    );
  }

  String get forty {
    return Intl.message(
      'Forty',
      name: 'forty',
      desc: '',
      args: [],
    );
  }

  String get navigateToRedeemPointsForVoucherPage {
    return Intl.message(
      'Navigate ToRedeem Points For Voucher Page',
      name: 'navigateToRedeemPointsForVoucherPage',
      desc: '',
      args: [],
    );
  }

  String get pleaseEnterReferralCode {
    return Intl.message(
      'Please Enter Referral Code',
      name: 'pleaseEnterReferralCode',
      desc: '',
      args: [],
    );
  }

  //lười
  String get pleaseEnterCorrectReferralCode {
    return Intl.message(
      'Please Enter Correct Referral Code',
      name: 'pleaseEnterCorrectReferralCode',
      desc: '',
      args: [],
    );
  }

  String get referralCodeAlreadyUsed {
    return Intl.message(
      'Referral Code Already Used',
      name: 'referralCodeAlreadyUsed',
      desc: '',
      args: [],
    );
  }

  String get enterReferralCodeSuccessful {
    return Intl.message(
      'Enter Referral Code Successful',
      name: 'enterReferralCodeSuccessful',
      desc: '',
      args: [],
    );
  }

  String get referralCodeEnteredSuccessfully {
    return Intl.message(
      'Referral Code Entered Successfully',
      name: 'referralCodeEnteredSuccessfully',
      desc: '',
      args: [],
    );
  }

  String get copySuccessful {
    return Intl.message(
      'Copy Successful',
      name: 'copySuccessful',
      desc: '',
      args: [],
    );
  }

  String get copy {
    return Intl.message(
      'Copy',
      name: 'copy',
      desc: '',
      args: [],
    );
  }

  String get addToCartSuccessful {
    return Intl.message(
      'Add to Cart Successful',
      name: 'addToCartSuccessful',
      desc: '',
      args: [],
    );
  }

  String get pleaseSelectService {
    return Intl.message(
      'Please Select Service',
      name: 'pleaseSelectService',
      desc: '',
      args: [],
    );
  }

  String get currentPassword {
    return Intl.message(
      'Current Password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  String get addToCart {
    return Intl.message(
      'Add to Cart',
      name: 'addToCart',
      desc: '',
      args: [],
    );
  }

  String get selectPackageInCombo {
    return Intl.message(
      'Select Package in Combo',
      name: 'selectPackageInCombo',
      desc: '',
      args: [],
    );
  }

  String get buyNow {
    return Intl.message(
      'Buy Now',
      name: 'buyNow',
      desc: '',
      args: [],
    );
  }

  String get selectPackageNow {
    return Intl.message(
      'Select Package Now',
      name: 'selectPackageNow',
      desc: '',
      args: [],
    );
  }

  String get savedService {
    return Intl.message(
      'Saved Service',
      name: 'savedService',
      desc: '',
      args: [],
    );
  }

  String get savedStaff {
    return Intl.message(
      'Saved Staff',
      name: 'savedStaff',
      desc: '',
      args: [],
    );
  }

  String get servicesInPackage {
    return Intl.message(
      'Services in Package',
      name: 'servicesInPackage',
      desc: '',
      args: [],
    );
  }

  String get sorryNoMatchingDataAvailable {
    return Intl.message(
      'Sorry, No Matching Data Available',
      name: 'sorryNoMatchingDataAvailable',
      desc: '',
      args: [],
    );
  }

  String get address120NguyenVanLinhHaiChauDaNang {
    return Intl.message(
      '120 Nguyen Van Linh, Hai Chau, Da Nang',
      name: 'address120NguyenVanLinhHaiChauDaNang',
      desc: '',
      args: [],
    );
  }

  String get becomePartnerWithFamilyHealth {
    return Intl.message(
      'Become a Partner with Family Health',
      name: 'becomePartnerWithFamilyHealth',
      desc: '',
      args: [],
    );
  }

  String get leaveGroup {
    return Intl.message(
      'Leave Group',
      name: 'leaveGroup',
      desc: '',
      args: [],
    );
  }

  String get upgradeAccount {
    return Intl.message(
      'Upgrade Account',
      name: 'upgradeAccount',
      desc: '',
      args: [],
    );
  }

  String get helpCenter {
    return Intl.message(
      'Help Center',
      name: 'helpCenter',
      desc: '',
      args: [],
    );
  }

  String get techniciansNearYou {
    return Intl.message(
      'Technicians Near You',
      name: 'techniciansNearYou',
      desc: '',
      args: [],
    );
  }

  String get setServiceSuccessful {
    return Intl.message(
      'Set Service Successful',
      name: 'setServiceSuccessful',
      desc: '',
      args: [],
    );
  }

  String get raffleNumber {
    return Intl.message(
      'Raffle Number',
      name: 'raffleNumber',
      desc: '',
      args: [],
    );
  }

  String get serviceBookingSuccessfulNotification {
    return Intl.message(
      'Service Booking Successful Notification',
      name: 'serviceBookingSuccessfulNotification',
      desc: '',
      args: [],
    );
  }

  String get serviceBookingTime {
    return Intl.message(
      'Service Booking Time',
      name: 'serviceBookingTime',
      desc: '',
      args: [],
    );
  }

  String get serviceFee {
    return Intl.message(
      'Service Fee',
      name: 'serviceFee',
      desc: '',
      args: [],
    );
  }

  String get commissionReceived75LNR {
    return Intl.message(
      'Commission Received: 75 LNR',
      name: 'commissionReceived75LNR',
      desc: '',
      args: [],
    );
  }

  String get commissionRewardStatus {
    return Intl.message(
      'Commission Reward Status',
      name: 'commissionRewardStatus',
      desc: '',
      args: [],
    );
  }

  String get setAsDefaultPaymentAccount {
    return Intl.message(
      'Set as Default Payment Account',
      name: 'setAsDefaultPaymentAccount',
      desc: '',
      args: [],
    );
  }

  String get orderType {
    return Intl.message(
      'Order Type',
      name: 'orderType',
      desc: '',
      args: [],
    );
  }

  String get ownerName {
    return Intl.message(
      'Owner Name',
      name: 'ownerName',
      desc: '',
      args: [],
    );
  }

  String get citizenIDNumber {
    return Intl.message(
      'Citizen ID Number',
      name: 'citizenIDNumber',
      desc: '',
      args: [],
    );
  }

  String get promotionOrDiscountProgram {
    return Intl.message(
      'Promotion or Discount Program',
      name: 'promotionOrDiscountProgram',
      desc: '',
      args: [],
    );
  }

  String get notAvailable {
    return Intl.message(
      'Not Available',
      name: 'notAvailable',
      desc: '',
      args: [],
    );
  }

  String get expectedDrawDate {
    return Intl.message(
      'Expected Draw Date',
      name: 'expectedDrawDate',
      desc: '',
      args: [],
    );
  }

  String get liveStreamingPlatform {
    return Intl.message(
      'Live Streaming Platform',
      name: 'liveStreamingPlatform',
      desc: '',
      args: [],
    );
  }

  String get viewManagementWallet {
    return Intl.message(
      'View Management Wallet',
      name: 'viewManagementWallet',
      desc: '',
      args: [],
    );
  }

  String get depositPaymentSuccessful {
    return Intl.message(
      'Deposit Payment Successful',
      name: 'depositPaymentSuccessful',
      desc: '',
      args: [],
    );
  }

  String get youHaveSuccessfullyPaidTheDepositForTheOrder {
    return Intl.message(
      'You Have Successfully Paid the Deposit for the Order',
      name: 'youHaveSuccessfullyPaidTheDepositForTheOrder',
      desc: '',
      args: [],
    );
  }

  String get continueWithdrawal {
    return Intl.message(
      'Continue Withdrawal',
      name: 'continueWithdrawal',
      desc: '',
      args: [],
    );
  }

  String get orderConfirmedCompletedFundsWillBeTransferredToYourWallet {
    return Intl.message(
      'Order Confirmed Completed. Funds Will Be Transferred to Your Wallet',
      name: 'orderConfirmedCompletedFundsWillBeTransferredToYourWallet',
      desc: '',
      args: [],
    );
  }

  String get statusL {
    return Intl.message(
      'Status',
      name: 'statusL',
      desc: '',
      args: [],
    );
  }

  String get serviceL {
    return Intl.message(
      'Service',
      name: 'serviceL',
      desc: '',
      args: [],
    );
  }

  String get oilMassage30Minutes {
    return Intl.message(
      'Oil Massage - 30 Minutes',
      name: 'oilMassage30Minutes',
      desc: '',
      args: [],
    );
  }

  String get customerReferralList {
    return Intl.message(
      'Customer Referral List',
      name: 'customerReferralList',
      desc: '',
      args: [],
    );
  }

  String get expertiseL {
    return Intl.message(
      'Expertise',
      name: 'expertiseL',
      desc: '',
      args: [],
    );
  }

  String get fullBodyMassage {
    return Intl.message(
      'Full Body Massage',
      name: 'fullBodyMassage',
      desc: '',
      args: [],
    );
  }

  String get technicianReferralDetails {
    return Intl.message(
      'Technician Referral Details',
      name: 'technicianReferralDetails',
      desc: '',
      args: [],
    );
  }

  String get orderCompleted {
    return Intl.message(
      'Order Completed',
      name: 'orderCompleted',
      desc: '',
      args: [],
    );
  }

  String get orderInProgress {
    return Intl.message(
      'Order in Progress',
      name: 'orderInProgress',
      desc: '',
      args: [],
    );
  }

  String get orderBeingPrepared {
    return Intl.message(
      'Order is being prepared',
      name: 'orderBeingPrepared',
      desc: '',
      args: [],
    );
  }

  String get withdrawMoney {
    return Intl.message(
      'Withdraw Money',
      name: 'withdrawMoney',
      desc: '',
      args: [],
    );
  }

  String get withdrawalAmount {
    return Intl.message(
      'Withdrawal Amount',
      name: 'withdrawalAmount',
      desc: '',
      args: [],
    );
  }

  String get commissionWallet {
    return Intl.message(
      'Commission Wallet',
      name: 'commissionWallet',
      desc: '',
      args: [],
    );
  }

  String get commissionWalletBalance {
    return Intl.message(
      'Commission Wallet Balance',
      name: 'commissionWalletBalance',
      desc: '',
      args: [],
    );
  }

  String get customerReferralCommissionRate {
    return Intl.message(
      'Customer Referral Commission Rate',
      name: 'customerReferralCommissionRate',
      desc: '',
      args: [],
    );
  }

  String get selectTechnician {
    return Intl.message(
      'Select Technician',
      name: 'selectTechnician',
      desc: '',
      args: [],
    );
  }

  String get pleaseSelectAllFields {
    return Intl.message(
      'Please select all required fields',
      name: 'pleaseSelectAllFields',
      desc: '',
      args: [],
    );
  }

  String get address35ThaiPhienPhuocNinhHaiChauDaNang {
    return Intl.message(
      '35 Thai Phien, Phuoc Ninh, Hai Chau, Da Nang',
      name: 'address35ThaiPhienPhuocNinhHaiChauDaNang',
      desc: '',
      args: [],
    );
  }

  String get systemWillAutomaticallyAssignTechnicianIfNoneIsSelectedForService {
    return Intl.message(
      'The system will automatically assign a technician if none is selected for the service',
      name: 'systemWillAutomaticallyAssignTechnicianIfNoneIsSelectedForService',
      desc: '',
      args: [],
    );
  }

  String get Q7km {
    return Intl.message(
      '7 km',
      name: 'Q7km',
      desc: '',
      args: [],
    );
  }

  String get Q100000VNDPerKm {
    return Intl.message(
      '100,000 VND per km',
      name: 'Q100000VNDPerKm',
      desc: '',
      args: [],
    );
  }

  String get notPaid {
    return Intl.message(
      'Not Paid',
      name: 'notPaid',
      desc: '',
      args: [],
    );
  }

  String get paid {
    return Intl.message(
      'Paid',
      name: 'paid',
      desc: '',
      args: [],
    );
  }

  String get percentPackageDiscountCode10 {
    return Intl.message(
      '10% Discount Package Code',
      name: 'percentPackageDiscountCode10',
      desc: '',
      args: [],
    );
  }

  String get accumulatedEachTimeYouDoNotUseThisPromotion {
    return Intl.message(
      'Accumulated each time you do not use this promotion',
      name: 'accumulatedEachTimeYouDoNotUseThisPromotion',
      desc: '',
      args: [],
    );
  }

  String get luckySpinCount {
    return Intl.message(
      'Lucky Spin Count',
      name: 'luckySpinCount',
      desc: '',
      args: [],
    );
  }

  String get onlyApplicableWithAdvanceBookingDiscount {
    return Intl.message(
      'Only applicable with advance booking discount',
      name: 'onlyApplicableWithAdvanceBookingDiscount',
      desc: '',
      args: [],
    );
  }

  String get monthlyComboNormal60 {
    return Intl.message(
      'Monthly Combo Normal - 60 minutes',
      name: 'monthlyComboNormal60',
      desc: '',
      args: [],
    );
  }

  String get useMonthlyComboNormal60ForThisService {
    return Intl.message(
      'Use Monthly Combo Normal 60 for this service',
      name: 'useMonthlyComboNormal60ForThisService',
      desc: '',
      args: [],
    );
  }

  String get remainingUses07 {
    return Intl.message(
      'Remaining Uses: 07',
      name: 'remainingUses07',
      desc: '',
      args: [],
    );
  }

  String get useNow {
    return Intl.message(
      'Use Now',
      name: 'useNow',
      desc: '',
      args: [],
    );
  }

  String get expirationDate17122024 {
    return Intl.message(
      'Expiration Date: 17/12/2024',
      name: 'expirationDate17122024',
      desc: '',
      args: [],
    );
  }

  String get percentDiscountForAdvanceBooking10 {
    return Intl.message(
      '10% Discount for Advance Booking',
      name: 'percentDiscountForAdvanceBooking10',
      desc: '',
      args: [],
    );
  }

  String get appliesToOrdersBookedMoreThan3DaysInAdvance {
    return Intl.message(
      'Applies to orders booked more than 3 days in advance',
      name: 'appliesToOrdersBookedMoreThan3DaysInAdvance',
      desc: '',
      args: [],
    );
  }

  String get addressNotSet {
    return Intl.message(
      'Address Not Set',
      name: 'addressNotSet',
      desc: '',
      args: [],
    );
  }

  String get viewOrderJourneyy {
    return Intl.message(
      'View Order Journey',
      name: 'viewOrderJourneyy',
      desc: '',
      args: [],
    );
  }

  String get provinceOrCity {
    return Intl.message(
      'Province or City',
      name: 'provinceOrCity',
      desc: '',
      args: [],
    );
  }

  String get districtOrCounty {
    return Intl.message(
      'District or County',
      name: 'districtOrCounty',
      desc: '',
      args: [],
    );
  }

  String get wardOrCommune {
    return Intl.message(
      'Ward or Commune',
      name: 'wardOrCommune',
      desc: '',
      args: [],
    );
  }

  String get specificAddress {
    return Intl.message(
      'Specific Address',
      name: 'specificAddress',
      desc: '',
      args: [],
    );
  }

  String get setAsDefaultAddress {
    return Intl.message(
      'Set as Default Address',
      name: 'setAsDefaultAddress',
      desc: '',
      args: [],
    );
  }

  String get changeCurrentAddress {
    return Intl.message(
      'Change Current Address',
      name: 'changeCurrentAddress',
      desc: '',
      args: [],
    );
  }

  String get balance {
    return Intl.message(
      'Balance',
      name: 'balance',
      desc: 'User account balance',
      args: [],
    );
  }

  String get success {
    return Intl.message(
      'Success',
      name: 'success',
      desc: 'Message for successful operation',
      args: [],
    );
  }

  String get pleaseConfirmEmail {
    return Intl.message(
      'Please confirm your email',
      name: 'pleaseConfirmEmail',
      desc: 'Message asking user to confirm their email',
      args: [],
    );
  }

  String get phoneNumberAlreadyRegisteredPleaseEnterAnother {
    return Intl.message(
      'Phone number already registered, please enter another',
      name: 'phoneNumberAlreadyRegisteredPleaseEnterAnother',
      desc: 'Error message when phone number is already registered',
      args: [],
    );
  }

  String get updateInformationFailed {
    return Intl.message(
      'Update information failed',
      name: 'updateInformationFailed',
      desc: 'Error message when updating user information fails',
      args: [],
    );
  }

  String get updateInformationSuccessful {
    return Intl.message(
      'Update information successful',
      name: 'updateInformationSuccessful',
      desc: 'Success message when updating user information',
      args: [],
    );
  }

  String get cardNumber {
    return Intl.message(
      'Card Number',
      name: 'cardNumber',
      desc: 'Label for card number input field',
      args: [],
    );
  }

  String get expirationDate {
    return Intl.message(
      'Expiration Date',
      name: 'expirationDate',
      desc: 'Label for credit card expiration date field',
      args: [],
    );
  }

  String get cVVCode {
    return Intl.message(
      'CVV Code',
      name: 'cVVCode',
      desc: 'Label for CVV security code field on a credit card',
      args: [],
    );
  }

  String get cardHolderName {
    return Intl.message(
      'Cardholder Name',
      name: 'cardHolderName',
      desc: 'Label for credit card holder name field',
      args: [],
    );
  }

  String get addAddressFailed {
    return Intl.message(
      'Adding address failed',
      name: 'addAddressFailed',
      desc: 'Error message when adding an address fails',
      args: [],
    );
  }

  String get addAddressSuccessful {
    return Intl.message(
      'Address added successfully',
      name: 'addAddressSuccessful',
      desc: 'Success message when adding an address is successful',
      args: [],
    );
  }

  String get pleaseSelectProvinceOrCity {
    return Intl.message(
      'Please select a province or city',
      name: 'pleaseSelectProvinceOrCity',
      desc: 'Prompt asking the user to select a province or city',
      args: [],
    );
  }

  String get pleaseSelectDistrictOrCounty {
    return Intl.message(
      'Please select a district or county',
      name: 'pleaseSelectDistrictOrCounty',
      desc: 'Prompt asking the user to select a district or county',
      args: [],
    );
  }

  String get becomeFamilyHealthTechnician {
    return Intl.message(
      'Become a Family Health Technician',
      name: 'becomeFamilyHealthTechnician',
      desc: 'Message inviting the user to become a family health technician',
      args: [],
    );
  }

  String get profilePicture {
    return Intl.message(
      'Profile Picture',
      name: 'profilePicture',
      desc: 'Label for profile picture upload',
      args: [],
    );
  }

  String get noSelfPhoto {
    return Intl.message(
      'No self-photo provided',
      name: 'noSelfPhoto',
      desc: 'Error message when the user has not uploaded a self-photo',
      args: [],
    );
  }

  String get imageSizeLimit5MB {
    return Intl.message(
      'Image size limit: 5MB',
      name: 'imageSizeLimit5MB',
      desc: 'Warning message about image size limit',
      args: [],
    );
  }
 
 String get birthYear {
    return Intl.message(
      'Birth Year',
      name: 'birthYear',
      desc: 'Prompt asking the user to upload an ID card image',
      args: [],
    );
  }


  String get pleaseAddIDCardImage {
    return Intl.message(
      'Please add an ID card image',
      name: 'pleaseAddIDCardImage',
      desc: 'Prompt asking the user to upload an ID card image',
      args: [],
    );
  }

  String get pleaseAddSelfImage {
    return Intl.message(
      'Please add a self-image',
      name: 'pleaseAddSelfImage',
      desc: 'Prompt asking the user to upload a self-image',
      args: [],
    );
  }

  String get accountRegistrationFailed {
    return Intl.message(
      'Account registration failed',
      name: 'accountRegistrationFailed',
      desc: 'Error message when account registration fails',
      args: [],
    );
  }

  String get accountRegistrationSuccessful {
    return Intl.message(
      'Account registration successful',
      name: 'accountRegistrationSuccessful',
      desc: 'Success message when account registration is successful',
      args: [],
    );
  }

  String get registrationSuccessfulPleaseProceedToAccountVerification {
    return Intl.message(
      'Registration successful, please proceed to account verification',
      name: 'registrationSuccessfulPleaseProceedToAccountVerification',
      desc:
          'Message asking the user to verify their account after successful registration',
      args: [],
    );
  }

  String get addNewCard {
    return Intl.message(
      'Add New Card',
      name: 'addNewCard',
      desc: 'Button label for adding a new card',
      args: [],
    );
  }

  String get bankAccount {
    return Intl.message(
      'Bank Account',
      name: 'bankAccount',
      desc: 'Label for bank account section',
      args: [],
    );
  }

  String get addBankAccount {
    return Intl.message(
      'Add Bank Account',
      name: 'addBankAccount',
      desc: 'Button label for adding a new bank account',
      args: [],
    );
  }

  String get addWalletInformation {
    return Intl.message(
      'Add Wallet Information',
      name: 'addWalletInformation',
      desc: 'Label for adding wallet details',
      args: [],
    );
  }

  String get creditDebitCard {
    return Intl.message(
      'Credit/Debit Card',
      name: 'creditDebitCard',
      desc: 'Label for selecting a credit or debit card',
      args: [],
    );
  }

  String get pendingConfirmation {
    return Intl.message(
      'Pending Confirmation',
      name: 'pendingConfirmation',
      desc: 'Status message indicating confirmation is pending',
      args: [],
    );
  }

  String get enterOTPCodeSentToYourEmailForRegistration {
    return Intl.message(
      'Enter the OTP code sent to your email for registration',
      name: 'enterOTPCodeSentToYourEmailForRegistration',
      desc: 'Instruction to enter OTP for email verification',
      args: [],
    );
  }

  String get pleaseLoginToUseTheService {
    return Intl.message(
      'Please log in to use the service',
      name: 'pleaseLoginToUseTheService',
      desc: 'Prompt asking users to log in before accessing the service',
      args: [],
    );
  }

  String get percent10DiscountForSelectedPackage {
    return Intl.message(
      '10% discount for selected package',
      name: 'percent10DiscountForSelectedPackage',
      desc: 'Promotional message for a 10% discount',
      args: [],
    );
  }

  String get cannotCombineWithOtherOffers {
    return Intl.message(
      'Cannot be combined with other offers',
      name: 'cannotCombineWithOtherOffers',
      desc:
          'Message stating that the offer cannot be used with other promotions',
      args: [],
    );
  }

  String get bookNow {
    return Intl.message(
      'Book Now',
      name: 'bookNow',
      desc: 'Button label for booking a service',
      args: [],
    );
  }

  String get scanQRCode {
    return Intl.message(
      'Scan QR Code',
      name: 'scanQRCode',
      desc: 'Label for scanning a QR code',
      args: [],
    );
  }

  String get downloadQRCode {
    return Intl.message(
      'Download QR Code',
      name: 'downloadQRCode',
      desc: 'Button label for downloading a QR code',
      args: [],
    );
  }

  String get massageTechnician {
    return Intl.message(
      'Massage Technician',
      name: 'massageTechnician',
      desc: 'Label referring to a massage technician',
      args: [],
    );
  }

  String get selectCreditCardType {
    return Intl.message(
      'Select Credit Card Type',
      name: 'selectCreditCardType',
      desc: 'Dropdown label for selecting a credit card type',
      args: [],
    );
  }

  String get addCreditCard {
    return Intl.message(
      'Add Credit Card',
      name: 'addCreditCard',
      desc: 'Button label for adding a credit card',
      args: [],
    );
  }

  String get country {
    return Intl.message(
      'Country',
      name: 'country',
      desc: 'Label for country selection',
      args: [],
    );
  }

  String get skip {
    return Intl.message(
      'Skip',
      name: 'skip',
      desc: 'Button label to skip a step',
      args: [],
    );
  }

  String get certifiedByFamilyHealth {
    return Intl.message(
      'Certified by Family Health',
      name: 'certifiedByFamilyHealth',
      desc: 'Label indicating certification by Family Health',
      args: [],
    );
  }

  String get technicianDetails {
    return Intl.message(
      'Technician Details',
      name: 'technicianDetails',
      desc: 'Section title for technician details',
      args: [],
    );
  }

  String get enterDiscountCodeVoucher {
    return Intl.message(
      'Enter Discount Code or Voucher',
      name: 'enterDiscountCodeVoucher',
      desc: 'Prompt asking user to enter a discount code or voucher',
      args: [],
    );
  }

  String get technicalExpertise {
    return Intl.message(
      'Technical Expertise',
      name: 'technicalExpertise',
      desc: 'Label for technical expertise section',
      args: [],
    );
  }

  String get noteOnlyAddExpertiseYouProvide {
    return Intl.message(
      'Note: Only add expertise you provide',
      name: 'noteOnlyAddExpertiseYouProvide',
      desc: 'Instruction for users adding expertise information',
      args: [],
    );
  }

  String get amountToDeposit {
    return Intl.message(
      'Amount to Deposit',
      name: 'amountToDeposit',
      desc: 'Label for inputting the deposit amount',
      args: [],
    );
  }

  String get depositMoneyIntoWallet {
    return Intl.message(
      'Deposit Money into Wallet',
      name: 'depositMoneyIntoWallet',
      desc: 'Button label for depositing money into the wallet',
      args: [],
    );
  }

  String get depositMoney {
    return Intl.message(
      'Deposit Money',
      name: 'depositMoney',
      desc: 'General label for depositing money',
      args: [],
    );
  }

  String get completeRegistration {
    return Intl.message(
      'Complete Registration',
      name: 'completeRegistration',
      desc: 'Button label for completing registration',
      args: [],
    );
  }

  String get serviceRegistrationFailedPleaseTryAgain {
    return Intl.message(
      'Service registration failed. Please try again.',
      name: 'serviceRegistrationFailedPleaseTryAgain',
      desc: 'Error message for failed service registration',
      args: [],
    );
  }

  String get selectTime {
    return Intl.message(
      'Select Time',
      name: 'selectTime',
      desc: 'Label for selecting a time',
      args: [],
    );
  }

  String get yourWalletBalance {
    return Intl.message(
      'Your Wallet Balance',
      name: 'yourWalletBalance',
      desc: 'Label showing the user\'s wallet balance',
      args: [],
    );
  }

  String get transactionSuccessful {
    return Intl.message(
      'Transaction Successful',
      name: 'transactionSuccessful',
      desc: 'Message displayed when a transaction is successful',
      args: [],
    );
  }

  String get transactionCode {
    return Intl.message(
      'Transaction Code',
      name: 'transactionCode',
      desc: 'Label for transaction code',
      args: [],
    );
  }

  String get recipientAccount {
    return Intl.message(
      'Recipient Account',
      name: 'recipientAccount',
      desc: 'Label for the recipient\'s account details',
      args: [],
    );
  }

  String get latest {
    return Intl.message(
      'Latest',
      name: 'latest',
      desc: 'Label for the latest items or updates',
      args: [],
    );
  }

  String get filterBy {
    return Intl.message(
      'Filter By',
      name: 'filterBy',
      desc: 'Label for filter options',
      args: [],
    );
  }

  String get package {
    return Intl.message(
      'Package',
      name: 'package',
      desc: 'Label for a package selection',
      args: [],
    );
  }

  String get selectPackage {
    return Intl.message(
      'Select Package',
      name: 'selectPackage',
      desc: 'Button label for selecting a package',
      args: [],
    );
  }

  String get selectService {
    return Intl.message(
      'Select Service',
      name: 'selectService',
      desc: 'Button label for selecting a service',
      args: [],
    );
  }

  String get referralCodee {
    return Intl.message(
      'Referral Code',
      name: 'referralCode',
      desc: 'Label for referral code input',
      args: [],
    );
  }

  String get loginToUseService {
    return Intl.message(
      'Please log in to use the service',
      name: 'loginToUseService',
      desc: 'Prompt asking the user to log in before using the service',
      args: [],
    );
  }

  String get withdrawToWallet {
    return Intl.message(
      'Withdraw to Wallet',
      name: 'withdrawToWallet',
      desc: 'Label for withdrawing money to wallet',
      args: [],
    );
  }

  String get pleaseFillAllRequiredFields {
    return Intl.message(
      'Please fill in all required fields',
      name: 'pleaseFillAllRequiredFields',
      desc: 'Error message for missing required fields',
      args: [],
    );
  }

  String get technicianNotSelected {
    return Intl.message(
      'Technician not selected',
      name: 'technicianNotSelected',
      desc: 'Error message when no technician is selected',
      args: [],
    );
  }

  String get packageNotSelected {
    return Intl.message(
      'Package not selected',
      name: 'packageNotSelected',
      desc: 'Error message when no package is selected',
      args: [],
    );
  }

  String get timeNotSelected {
    return Intl.message(
      'Time not selected',
      name: 'timeNotSelected',
      desc: 'Error message when no time is selected',
      args: [],
    );
  }

  String get continueDeposit {
    return Intl.message(
      'Continue Deposit',
      name: 'continueDeposit',
      desc: 'Button label for continuing the deposit process',
      args: [],
    );
  }

  String get customerInformation {
    return Intl.message(
      'Customer Information',
      name: 'customerInformation',
      desc: 'Label for the customer information section',
      args: [],
    );
  }

  String get depositMoneyIntoFamilyHealthWallet {
    return Intl.message(
      'Deposit money into Family Health Wallet',
      name: 'depositMoneyIntoFamilyHealthWallet',
      desc: 'Label for depositing money into Family Health Wallet',
      args: [],
    );
  }

  String get familyHealthPartner {
    return Intl.message(
      'Family Health Partner',
      name: 'familyHealthPartner',
      desc: 'Label indicating partnership with Family Health',
      args: [],
    );
  }

  String get systemAllocation {
    return Intl.message(
      'System Allocation',
      name: 'systemAllocation',
      desc: 'Label for system-allocated resources or tasks',
      args: [],
    );
  }

  String get otherReason {
    return Intl.message(
      'Other Reason',
      name: 'otherReason',
      desc: 'Label for selecting an unspecified reason',
      args: [],
    );
  }

  String get optOut {
    return Intl.message(
      'Opt Out',
      name: 'optOut',
      desc: 'Button label for opting out of a service or feature',
      args: [],
    );
  }

  String get scheduleIssue {
    return Intl.message(
      'Schedule Issue',
      name: 'scheduleIssue',
      desc: 'Label for reporting a scheduling issue',
      args: [],
    );
  }

  String get healthNotGuaranteed {
    return Intl.message(
      'Health Not Guaranteed',
      name: 'healthNotGuaranteed',
      desc: 'Message indicating health services are not guaranteed',
      args: [],
    );
  }

  String get penaltyAmount {
    return Intl.message(
      'Penalty Amount',
      name: 'penaltyAmount',
      desc: 'Label for the penalty amount due to cancellation or violation',
      args: [],
    );
  }

  String get incorrectPassword {
    return Intl.message(
      'Incorrect Password',
      name: 'incorrectPassword',
      desc: 'Error message for incorrect password',
      args: [],
    );
  }

  String get incorrectCurrentPasswordPleaseTryAgain {
    return Intl.message(
      'Incorrect current password. Please try again.',
      name: 'incorrectCurrentPasswordPleaseTryAgain',
      desc: 'Error message for incorrect current password',
      args: [],
    );
  }

  String get close {
    return Intl.message(
      'Close',
      name: 'close',
      desc: 'Button label for closing a dialog or screen',
      args: [],
    );
  }

  String get yourPersonalInformationHasBeenSavedSuccessfully {
    return Intl.message(
      'Your personal information has been saved successfully',
      name: 'yourPersonalInformationHasBeenSavedSuccessfully',
      desc: 'Confirmation message after saving personal information',
      args: [],
    );
  }

  String get registerExpertise {
    return Intl.message(
      'Register Expertise',
      name: 'registerExpertise',
      desc: 'Button label for registering expertise',
      args: [],
    );
  }

  String get confirmationCompleted {
    return Intl.message(
      'Confirmation Completed',
      name: 'confirmationCompleted',
      desc: 'Message displayed when a confirmation process is completed',
      args: [],
    );
  }

  String get confirmExecution {
    return Intl.message(
      'Confirm Execution',
      name: 'confirmExecution',
      desc: 'Button label for confirming execution of an action',
      args: [],
    );
  }

  String get areYouSureYouWantToLeaveYourAccountGroup {
    return Intl.message(
      'Are you sure you want to leave your account group?',
      name: 'areYouSureYouWantToLeaveYourAccountGroup',
      desc: 'Confirmation message for leaving an account group',
      args: [],
    );
  }

  String get confirmPaymentt {
    return Intl.message(
      'Confirm Payment',
      name: 'confirmPayment',
      desc: 'Button label for confirming a payment',
      args: [],
    );
  }

  String get areYouSureYouWantToPayForThisOrder {
    return Intl.message(
      'Are you sure you want to pay for this order?',
      name: 'areYouSureYouWantToPayForThisOrder',
      desc: 'Confirmation message before proceeding with payment',
      args: [],
    );
  }

  String get areYouSureYouWantToProceedWithThisTransaction {
    return Intl.message(
      'Are you sure you want to proceed with this transaction?',
      name: 'areYouSureYouWantToProceedWithThisTransaction',
      desc: 'Confirmation message before proceeding with a transaction',
      args: [],
    );
  }

  String get moneyDepositedIntoFamilyHealthWallet {
    return Intl.message(
      'Money deposited into Family Health Wallet',
      name: 'moneyDepositedIntoFamilyHealthWallet',
      desc: 'Notification when money is deposited into the wallet',
      args: [],
    );
  }

  String get updateOrderJourney {
    return Intl.message(
      'Update Order Journey',
      name: 'updateOrderJourney',
      desc: 'Label for updating the order journey',
      args: [],
    );
  }

  String get transactionOverview {
    return Intl.message(
      'Transaction Overview',
      name: 'transactionOverview',
      desc: 'Label for transaction overview section',
      args: [],
    );
  }

  String get processing {
    return Intl.message(
      'Processing',
      name: 'processing',
      desc: 'Label for processing status',
      args: [],
    );
  }

  String get failed {
    return Intl.message(
      'Failed',
      name: 'failed',
      desc: 'Label for failed transactions or actions',
      args: [],
    );
  }

  String get totalReferrals {
    return Intl.message(
      'Total Referrals',
      name: 'totalReferrals',
      desc: 'Label for displaying the total number of referrals',
      args: [],
    );
  }

  String get from100To249Customers {
    return Intl.message(
      'From 100 to 249 Customers',
      name: 'from100To249Customers',
      desc: 'Label for the referral tier of 100-249 customers',
      args: [],
    );
  }

  String get moreCustomers250Or {
    return Intl.message(
      'More than 250 Customers',
      name: 'moreCustomers250Or',
      desc: 'Label for the referral tier of more than 250 customers',
      args: [],
    );
  }

  String get successfulCustomerReferrals {
    return Intl.message(
      'Successful Customer Referrals',
      name: 'successfulCustomerReferrals',
      desc: 'Label for the number of successful customer referrals',
      args: [],
    );
  }

  String get successfulTechnicianReferrals {
    return Intl.message(
      'Successful Technician Referrals',
      name: 'successfulTechnicianReferrals',
      desc: 'Label for the number of successful technician referrals',
      args: [],
    );
  }

  String get from1to99Customers {
    return Intl.message(
      'From 1 to 99 Customers',
      name: 'from1to99Customers',
      desc: 'Label for the referral tier of 1-99 customers',
      args: [],
    );
  }

  String get familyHealthWalletBalance {
    return Intl.message(
      'Family Health Wallet Balance',
      name: 'familyHealthWalletBalance',
      desc: 'Label for the balance of the Family Health Wallet',
      args: [],
    );
  }

  String get availableBalance {
    return Intl.message(
      'Available Balance',
      name: 'availableBalance',
      desc: 'Label for available balance in the wallet',
      args: [],
    );
  }

  String get topUpNow {
    return Intl.message(
      'Top Up Now',
      name: 'topUpNow',
      desc: 'Button label for topping up the wallet',
      args: [],
    );
  }

  String get orderCompletionFailedPleaseCheckAgain {
    return Intl.message(
      'Order completion failed. Please check again.',
      name: 'orderCompletionFailedPleaseCheckAgain',
      desc: 'Error message when an order fails to complete',
      args: [],
    );
  }

  String get emailNotFound {
    return Intl.message(
      'Email not found',
      name: 'emailNotFound',
      desc: 'Error message when an email is not found in the system',
      args: [],
    );
  }

  String get totalNetReceived {
    return Intl.message(
      'Total Net Received',
      name: 'totalNetReceived',
      desc: 'Label for displaying total net amount received',
      args: [],
    );
  }

  String get appCost {
    return Intl.message(
      'App Cost',
      name: 'appCost',
      desc: 'Label for displaying the cost of the app or service',
      args: [],
    );
  }

  String get technicianReferralList {
    return Intl.message(
      'Technician Referral List',
      name: 'technicianReferralList',
      desc: 'Label for the list of referred technicians',
      args: [],
    );
  }

  String get customerReferralDetails {
    return Intl.message(
      'Customer Referral Details',
      name: 'customerReferralDetails',
      desc: 'Label for customer referral details',
      args: [],
    );
  }

  String get contactInformation {
    return Intl.message(
      'Contact Information',
      name: 'contactInformation',
      desc: 'Label for contact information section',
      args: [],
    );
  }

  String get defaultt {
    return Intl.message(
      'Default',
      name: 'defaultt',
      desc: 'Label for a default setting or option',
      args: [],
    );
  }

  String get discountCode {
    return Intl.message(
      'Discount Code',
      name: 'discountCode',
      desc: 'Label for entering a discount code',
      args: [],
    );
  }

  String get redeemPoints {
    return Intl.message(
      'Redeem Points',
      name: 'redeemPoints',
      desc: 'Button label for redeeming loyalty points',
      args: [],
    );
  }

  String get oilMassage60mX1 {
    return Intl.message(
      'Oil Massage (60 min) x1',
      name: 'oilMassage60mX1',
      desc: 'Description for a single 60-minute oil massage session',
      args: [],
    );
  }

  String get goToLoginPage {
    return Intl.message(
      'Go to Login Page',
      name: 'goToLoginPage',
      desc: 'Button label for navigating to the login page',
      args: [],
    );
  }

  String get systemRecorded {
    return Intl.message(
      'System Recorded',
      name: 'systemRecorded',
      desc: 'Message indicating that a system action has been recorded',
      args: [],
    );
  }

  String get details {
    return Intl.message(
      'Details',
      name: 'details',
      desc: 'Label for viewing more details about an item or action',
      args: [],
    );
  }

  String get massage {
    return Intl.message(
      'Massage',
      name: 'massage',
      desc: 'Label for massage services',
      args: [],
    );
  }

  String get confirmDeleteAddress {
    return Intl.message(
      'Are you sure you want to delete this address?',
      name: 'confirmDeleteAddress',
      desc: 'Confirmation message for deleting an address',
      args: [],
    );
  }

  String get free {
    return Intl.message(
      'Free',
      name: 'free',
      desc: 'Label indicating no cost',
      args: [],
    );
  }

  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: 'Button label for canceling an action',
      args: [],
    );
  }

  String get selectSpecificServiceTime {
    return Intl.message(
      'Select Specific Service Time',
      name: 'selectSpecificServiceTime',
      desc: 'Prompt to select a specific time for service',
      args: [],
    );
  }

  String get walletManagement {
    return Intl.message(
      'Wallet Management',
      name: 'walletManagement',
      desc: 'Label for wallet management section',
      args: [],
    );
  }

  String get complaintManagement {
    return Intl.message(
      'Complaint Management',
      name: 'complaintManagement',
      desc: 'Label for managing complaints',
      args: [],
    );
  }

  String get executionHistory {
    return Intl.message(
      'Execution History',
      name: 'executionHistory',
      desc: 'Label for viewing execution history',
      args: [],
    );
  }

  String get reviewManagement {
    return Intl.message(
      'Review Management',
      name: 'reviewManagement',
      desc: 'Label for managing reviews',
      args: [],
    );
  }

  String get statistics {
    return Intl.message(
      'Statistics',
      name: 'statistics',
      desc: 'Label for viewing statistics',
      args: [],
    );
  }

  String get confirmLogoutMessage {
    return Intl.message(
      'Are you sure you want to log out?',
      name: 'confirmLogoutMessage',
      desc: 'Confirmation message for logging out',
      args: [],
    );
  }

  String get selectMinute {
    return Intl.message(
      'Select Minute',
      name: 'selectMinute',
      desc: 'Label for selecting minutes in a time picker',
      args: [],
    );
  }

  String get addBank {
    return Intl.message(
      'Add Bank',
      name: 'addBank',
      desc: 'Button label for adding a bank account',
      args: [],
    );
  }

  String get fundsTransferAfterOrderCompletion {
    return Intl.message(
      'Funds transfer will be processed after order completion',
      name: 'fundsTransferAfterOrderCompletion',
      desc: 'Message explaining when funds will be transferred',
      args: [],
    );
  }

  String get confirmDiscardSave {
    return Intl.message(
      'Are you sure you want to discard this saved item?',
      name: 'confirmDiscardSave',
      desc: 'Confirmation message for discarding saved data',
      args: [],
    );
  }

  String get depositPayment {
    return Intl.message(
      'Deposit Payment',
      name: 'depositPayment',
      desc: 'Label for deposit payment option',
      args: [],
    );
  }

  String get pleaseMakePartialDepositForPreorder {
    return Intl.message(
      'Please make a partial deposit for preorder',
      name: 'pleaseMakePartialDepositForPreorder',
      desc: 'Message prompting user to make a deposit',
      args: [],
    );
  }

  String get amountToBePaid {
    return Intl.message(
      'Amount to Be Paid',
      name: 'amountToBePaid',
      desc: 'Label for the total amount due',
      args: [],
    );
  }

  String get selectPaymentMethod {
    return Intl.message(
      'Select Payment Method',
      name: 'selectPaymentMethod',
      desc: 'Label for selecting a payment method',
      args: [],
    );
  }

  String get passwordChangedSuccessfully {
    return Intl.message(
      'Password changed successfully',
      name: 'passwordChangedSuccessfully',
      desc: 'Message indicating password has been changed',
      args: [],
    );
  }

  String get orderCancellationLimitWarning {
    return Intl.message(
      'Order cancellation limit reached. Further cancellations may incur penalties.',
      name: 'orderCancellationLimitWarning',
      desc: 'Warning message for reaching order cancellation limit',
      args: [],
    );
  }

  String get confirmOrderCancellationWithPenalty {
    return Intl.message(
      'Cancelling this order may result in a penalty. Do you want to proceed?',
      name: 'confirmOrderCancellationWithPenalty',
      desc: 'Confirmation message for cancelling an order with penalty',
      args: [],
    );
  }

  String get confirmOrder {
    return Intl.message(
      'Confirm Order',
      name: 'confirmOrder',
      desc: 'Button label for confirming an order',
      args: [],
    );
  }

  String get afterConfirmation {
    return Intl.message(
      'After confirmation, the order will be processed.',
      name: 'afterConfirmation',
      desc: 'Message explaining what happens after order confirmation',
      args: [],
    );
  }

  String get voucherDetails {
    return Intl.message(
      'Voucher Details',
      name: 'voucherDetails',
      desc: 'Label for viewing voucher details',
      args: [],
    );
  }

  String get youGot10PercentDiscount {
    return Intl.message(
      'You got a 10% discount!',
      name: 'youGot10PercentDiscount',
      desc: 'Message informing user of a discount',
      args: [],
    );
  }

  String get accumulate4DiscountsGet5thFree {
    return Intl.message(
      'Accumulate 4 discounts and get the 5th free!',
      name: 'accumulate4DiscountsGet5thFree',
      desc: 'Message explaining a progressive discount offer',
      args: [],
    );
  }

  String get exampleProgressiveDiscounts {
    return Intl.message(
      'Example Progressive Discounts',
      name: 'exampleProgressiveDiscounts',
      desc: 'Message explaining a progressive discount offer',
      args: [],
    );
  }

  String get pleaseLoginForBetterService {
    return Intl.message(
      'Please log in for a better service experience',
      name: 'pleaseLoginForBetterService',
      desc: 'Prompt encouraging user to log in',
      args: [],
    );
  }

  String get pencilAssetEditor {
    return Intl.message(
      'Pencil Asset Editor',
      name: 'pencilAssetEditor',
      desc: '',
      args: [],
    );
  }
  String get sameTime {
    return Intl.message(
      'Same Time',
      name: 'sameTime',
      desc: '',
      args: [],
    );
  }
  String get confirmRemoveSavedService {
    return Intl.message(
      'Confirm Remove Saved Service',
      name: 'confirmRemoveSavedService',
      desc: '',
      args: [],
    );
  }
 
 // ghép
 String serveTimed(String file) { 
  return Intl.message(
    '$file:',
    name: 'serveTime',
    desc: '',
    args: [file],
  );
}


  String entityRating(ComboEntity file) {
    return Intl.message(
      '$file (320)',
      name: 'entityRating',
      desc: '',
      args: [file],
    );
  }
 
 String packageTitlee(String file) { 
  return Intl.message(
    '$file:',
    name: 'packageTitle',
    desc: '',
    args: [file],
  );
}
 
String numOfOption(int file) { 
  return Intl.message(
    'x$file',
    name: 'numOfOption',
    desc: '',
    args: [file],
  );
}

String mondayToFriday(String monday, String friday) { 
  return Intl.message(
    '$monday - $friday',
    name: 'mondayToFriday',
    desc: '',
    args: [monday, friday],
  );
}

String weekend(String saturday, String sunday) { 
  return Intl.message(
    '$saturday, $sunday',
    name: 'weekend',
    desc: '',
    args: [saturday, sunday],
  );
}

String percent(int file) { 
  return Intl.message(
    '$file%',
    name: 'percent',
    desc: '',
    args: [file],
  );
}
String percentt(int file) { 
  return Intl.message(
    '$file%',
    name: 'percent',
    desc: '',
    args: [file],
  );
}

String technicianNumber(int file) { 
  return Intl.message(
    // ignore: unnecessary_null_comparison
    'Kỹ thuật viên ${(file == null) ? "" : (file + 1)}',
    name: 'technicianNumber',
    desc: '',
    args: [file],
  );
}
String numOfItems(int file) { 
  return Intl.message(
    '$file',
    name: 'numOfItems',
    desc: '',
    args: [file],
  );
}
String usageTime(int file) { 
  return Intl.message(
    '$file/lần',
    name: 'usageTime',
    desc: '',
    args: [file],
  );
}

String promotionCode(String file) { 
  return Intl.message(
    '#$file',
    name: 'promotionCode',
    desc: '',
    args: [file],
  );
}
String quantityy(int file) { 
  return Intl.message(
    'x$file',
    name: 'quantity',
    desc: '',
    args: [file],
  );
}

String serveTimeFormatted(String file1, String file2) { 
  return Intl.message(
    '$file1 $file2',
    name: 'serveTimeFormatted',
    desc: '',
    args: [file1, file2],
  );
}
String ratingg(double file) { 
  return Intl.message(
    '$file',
    name: 'rating',
    desc: '',
    args: [file],
  );
}
String extraProfileImages(int file) { 
  return Intl.message(
    '+$file',
    name: 'extraProfileImages',
    desc: '',
    args: [file],
  );
}
String numOfTimes(int file) { 
  return Intl.message(
    '$file lượt',
    name: 'numOfTimes',
    desc: '',
    args: [file],
  );
}
String percentage(int file) { 
  return Intl.message(
    '$file%',
    name: 'percentage',
    desc: '',
    args: [file],
  );
}

String selectedText(String file) { 
  return Intl.message(
    '$file:',
    name: 'selectedText',
    desc: '',
    args: [file],
  );
}
String selectedCount(int file1, int file2) { 
  return Intl.message(
    '$file1/$file2',
    name: 'selectedCount',
    desc: '',
    args: [file1, file2],
  );
}
String usageTimeFormatted(List<int>  file) { 
  return Intl.message(
    '$file phút/lần',
    name: 'usageTimeFormatted',
    desc: '',
    args: [file],
  );
}

String numOfOptionFormatted(int file) { 
  return Intl.message(
    'SL: $file',
    name: 'numOfOptionFormatted',
    desc: '',
    args: [file],
  );
}
String quantityFormatted(int file) { 
  return Intl.message(
    'x$file',
    name: 'quantityFormatted',
    desc: '',
    args: [file],
  );
}
String greeting(String file) { 
  return Intl.message(
    'Hi, $file',
    name: 'greeting',
    desc: '',
    args: [file],
  );
}

String statusText(String file) { 
  return Intl.message(
    '$file:',
    name: 'statusText',
    desc: '',
    args: [file],
  );
}
String voucherText(String file) { 
  return Intl.message(
    '$file - Gói Affordable',
    name: 'voucherText',
    desc: '',
    args: [file],
  );
}
String entitiesLength(int file) { 
  return Intl.message(
    '_entities.length: $file',
    name: 'entitiesLength',
    desc: '',
    args: [file],
  );
}
String provinceName(String file) { 
  return Intl.message(
    '$file',
    name: 'provinceName',
    desc: '',
    args: [file],
  );
}
String statusValue(String file) { 
  return Intl.message(
    'Status::: $file',
    name: 'statusValue',
    desc: '',
    args: [file],
  );
}
String provinceNamed(String file) { 
  return Intl.message(
    '$file',
    name: 'provinceName',
    desc: '',
    args: [file],
  );
}
String addToCartMessage(String file) { 
  return Intl.message(
    '$file đã được thêm vào giỏ hàng.',
    name: 'addToCartMessage',
    desc: '',
    args: [file],
  );
}
String updateCartMessage(String file) { 
  return Intl.message(
    '$file đã được cập nhật trong giỏ hàng.',
    name: 'updateCartMessage',
    desc: '',
    args: [file],
  );
}











}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'vi'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
