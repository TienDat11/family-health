// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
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

  /// `Sử dụng`
  String get use {
    return Intl.message(
      'Sử dụng',
      name: 'use',
      desc: '',
      args: [],
    );
  }

  /// `Đang kiểm tra`
  String get checking {
    return Intl.message(
      'Đang kiểm tra',
      name: 'checking',
      desc: '',
      args: [],
    );
  }

  /// `Còn lại`
  String get remainingLabel {
    return Intl.message(
      'Còn lại',
      name: 'remainingLabel',
      desc: '',
      args: [],
    );
  }

  /// `Thời hạn`
  String get expiryLabel {
    return Intl.message(
      'Thời hạn',
      name: 'expiryLabel',
      desc: '',
      args: [],
    );
  }

  /// `Còn lại: *{remaining}/{total}* lần   Thời hạn: *{date}*`
  String remainingAndExpiry(int remaining, int total, String date) {
    return Intl.message(
      'Còn lại: *$remaining/$total* lần   Thời hạn: *$date*',
      name: 'remainingAndExpiry',
      desc: '',
      args: [remaining, total, date],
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

  /// `Khiếu nại`
  String get complain {
    return Intl.message(
      'Khiếu nại',
      name: 'complain',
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
  String get confirmOrdered {
    return Intl.message(
      'Confirm Order',
      name: 'confirmOrdered',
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

  /// `Set service`
  String get setService {
    return Intl.message(
      'Set service',
      name: 'setService',
      desc: '',
      args: [],
    );
  }

  /// `Make payment`
  String get setPayment {
    return Intl.message(
      'Make payment',
      name: 'setPayment',
      desc: '',
      args: [],
    );
  }

  /// `Customer has used a voucher`
  String get customerUsedVoucher {
    return Intl.message(
      'Customer has used a voucher',
      name: 'customerUsedVoucher',
      desc: '',
      args: [],
    );
  }

  /// `Introduction guide`
  String get guideIntroduction {
    return Intl.message(
      'Introduction guide',
      name: 'guideIntroduction',
      desc: '',
      args: [],
    );
  }

  /// `Guide to redeem points for vouchers`
  String get guideRedeemPointsForVoucher {
    return Intl.message(
      'Guide to redeem points for vouchers',
      name: 'guideRedeemPointsForVoucher',
      desc: '',
      args: [],
    );
  }

  /// `Program duration`
  String get programDuration {
    return Intl.message(
      'Program duration',
      name: 'programDuration',
      desc: '',
      args: [],
    );
  }

  /// `Enter referral code`
  String get enterReferralCode {
    return Intl.message(
      'Enter referral code',
      name: 'enterReferralCode',
      desc: '',
      args: [],
    );
  }

  /// `The referral code can only be entered once per account!`
  String get referralCodeCanOnlyBeEnteredOncePerAccount {
    return Intl.message(
      'The referral code can only be entered once per account!',
      name: 'referralCodeCanOnlyBeEnteredOncePerAccount',
      desc: '',
      args: [],
    );
  }

  /// `*Note:* Only referred customers who successfully use the service without using any voucher will be considered a successful referral!`
  String get noteReferredCustomerMustCompleteServiceWithoutVoucher {
    return Intl.message(
      '*Note:* Only referred customers who successfully use the service without using any voucher will be considered a successful referral!',
      name: 'noteReferredCustomerMustCompleteServiceWithoutVoucher',
      desc: '',
      args: [],
    );
  }

  /// `Current points`
  String get currentPoints {
    return Intl.message(
      'Current points',
      name: 'currentPoints',
      desc: '',
      args: [],
    );
  }

  /// `Invitation successful`
  String get inviteSuccessful {
    return Intl.message(
      'Invitation successful',
      name: 'inviteSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `turn`
  String get turn {
    return Intl.message(
      'turn',
      name: 'turn',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get pending {
    return Intl.message(
      'Pending',
      name: 'pending',
      desc: '',
      args: [],
    );
  }

  /// `40`
  String get forty {
    return Intl.message(
      '40',
      name: 'forty',
      desc: '',
      args: [],
    );
  }

  /// `Go to the redeem points for voucher page`
  String get navigateToRedeemPointsForVoucherPage {
    return Intl.message(
      'Go to the redeem points for voucher page',
      name: 'navigateToRedeemPointsForVoucherPage',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a referral code`
  String get pleaseEnterReferralCode {
    return Intl.message(
      'Please enter a referral code',
      name: 'pleaseEnterReferralCode',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the correct referral code`
  String get pleaseEnterCorrectReferralCode {
    return Intl.message(
      'Please enter the correct referral code',
      name: 'pleaseEnterCorrectReferralCode',
      desc: '',
      args: [],
    );
  }

  /// `Referral code has already been used.`
  String get referralCodeAlreadyUsed {
    return Intl.message(
      'Referral code has already been used.',
      name: 'referralCodeAlreadyUsed',
      desc: '',
      args: [],
    );
  }

  /// `Referral code entered successfully`
  String get enterReferralCodeSuccessful {
    return Intl.message(
      'Referral code entered successfully',
      name: 'enterReferralCodeSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Referral code has been successfully entered`
  String get referralCodeEnteredSuccessfully {
    return Intl.message(
      'Referral code has been successfully entered',
      name: 'referralCodeEnteredSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Copied successfully`
  String get copySuccessful {
    return Intl.message(
      'Copied successfully',
      name: 'copySuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get copy {
    return Intl.message(
      'Copy',
      name: 'copy',
      desc: '',
      args: [],
    );
  }

  /// `Added to cart successfully!`
  String get addToCartSuccessful {
    return Intl.message(
      'Added to cart successfully!',
      name: 'addToCartSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Please select a service.`
  String get pleaseSelectService {
    return Intl.message(
      'Please select a service.',
      name: 'pleaseSelectService',
      desc: '',
      args: [],
    );
  }

  /// `Current password`
  String get currentPassword {
    return Intl.message(
      'Current password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  /// `Add to cart`
  String get addToCart {
    return Intl.message(
      'Add to cart',
      name: 'addToCart',
      desc: '',
      args: [],
    );
  }

  /// `Select a package in the combo`
  String get selectPackageInCombo {
    return Intl.message(
      'Select a package in the combo',
      name: 'selectPackageInCombo',
      desc: '',
      args: [],
    );
  }

  /// `Buy now`
  String get buyNow {
    return Intl.message(
      'Buy now',
      name: 'buyNow',
      desc: '',
      args: [],
    );
  }

  /// `Select package now`
  String get selectPackageNow {
    return Intl.message(
      'Select package now',
      name: 'selectPackageNow',
      desc: '',
      args: [],
    );
  }

  /// `Saved service`
  String get savedService {
    return Intl.message(
      'Saved service',
      name: 'savedService',
      desc: '',
      args: [],
    );
  }

  /// `Saved staff`
  String get savedStaff {
    return Intl.message(
      'Saved staff',
      name: 'savedStaff',
      desc: '',
      args: [],
    );
  }

  /// `Services in package`
  String get servicesInPackage {
    return Intl.message(
      'Services in package',
      name: 'servicesInPackage',
      desc: '',
      args: [],
    );
  }

  /// `Sorry, no matching data available.`
  String get sorryNoMatchingDataAvailable {
    return Intl.message(
      'Sorry, no matching data available.',
      name: 'sorryNoMatchingDataAvailable',
      desc: '',
      args: [],
    );
  }

  /// `120 Nguyen Van Linh, Hai Chau, Da Nang`
  String get address120NguyenVanLinhHaiChauDaNang {
    return Intl.message(
      '120 Nguyen Van Linh, Hai Chau, Da Nang',
      name: 'address120NguyenVanLinhHaiChauDaNang',
      desc: '',
      args: [],
    );
  }

  /// `Become a partner with Family Health!`
  String get becomePartnerWithFamilyHealth {
    return Intl.message(
      'Become a partner with Family Health!',
      name: 'becomePartnerWithFamilyHealth',
      desc: '',
      args: [],
    );
  }

  /// `Leave group`
  String get leaveGroup {
    return Intl.message(
      'Leave group',
      name: 'leaveGroup',
      desc: '',
      args: [],
    );
  }

  /// `Upgrade account`
  String get upgradeAccount {
    return Intl.message(
      'Upgrade account',
      name: 'upgradeAccount',
      desc: '',
      args: [],
    );
  }

  /// `Help center`
  String get helpCenter {
    return Intl.message(
      'Help center',
      name: 'helpCenter',
      desc: '',
      args: [],
    );
  }

  /// `Technicians near you`
  String get techniciansNearYou {
    return Intl.message(
      'Technicians near you',
      name: 'techniciansNearYou',
      desc: '',
      args: [],
    );
  }

  /// `Service set successfully`
  String get setServiceSuccessful {
    return Intl.message(
      'Service set successfully',
      name: 'setServiceSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Raffle number:`
  String get raffleNumber {
    return Intl.message(
      'Raffle number:',
      name: 'raffleNumber',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully booked the service!\nWe will notify you when the technician is ready.`
  String get serviceBookingSuccessfulNotification {
    return Intl.message(
      'You have successfully booked the service!\nWe will notify you when the technician is ready.',
      name: 'serviceBookingSuccessfulNotification',
      desc: '',
      args: [],
    );
  }

  /// `Service booking time`
  String get serviceBookingTime {
    return Intl.message(
      'Service booking time',
      name: 'serviceBookingTime',
      desc: '',
      args: [],
    );
  }

  /// `Service fee`
  String get serviceFee {
    return Intl.message(
      'Service fee',
      name: 'serviceFee',
      desc: '',
      args: [],
    );
  }

  /// `Commission received (75% LNR)`
  String get commissionReceived75LNR {
    return Intl.message(
      'Commission received (75% LNR)',
      name: 'commissionReceived75LNR',
      desc: '',
      args: [],
    );
  }

  /// `Commission reward status`
  String get commissionRewardStatus {
    return Intl.message(
      'Commission reward status',
      name: 'commissionRewardStatus',
      desc: '',
      args: [],
    );
  }

  /// `Set as default payment account`
  String get setAsDefaultPaymentAccount {
    return Intl.message(
      'Set as default payment account',
      name: 'setAsDefaultPaymentAccount',
      desc: '',
      args: [],
    );
  }

  /// `Order type`
  String get orderType {
    return Intl.message(
      'Order type',
      name: 'orderType',
      desc: '',
      args: [],
    );
  }

  /// `Owner's name`
  String get ownerName {
    return Intl.message(
      'Owner\'s name',
      name: 'ownerName',
      desc: '',
      args: [],
    );
  }

  /// `Citizen ID number`
  String get citizenIDNumber {
    return Intl.message(
      'Citizen ID number',
      name: 'citizenIDNumber',
      desc: '',
      args: [],
    );
  }

  /// `Promotion/Discount program`
  String get promotionOrDiscountProgram {
    return Intl.message(
      'Promotion/Discount program',
      name: 'promotionOrDiscountProgram',
      desc: '',
      args: [],
    );
  }

  /// `Not available...`
  String get notAvailable {
    return Intl.message(
      'Not available...',
      name: 'notAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Expected draw date:`
  String get expectedDrawDate {
    return Intl.message(
      'Expected draw date:',
      name: 'expectedDrawDate',
      desc: '',
      args: [],
    );
  }

  /// `Live streaming platform`
  String get liveStreamingPlatform {
    return Intl.message(
      'Live streaming platform',
      name: 'liveStreamingPlatform',
      desc: '',
      args: [],
    );
  }

  /// `View management wallet`
  String get viewManagementWallet {
    return Intl.message(
      'View management wallet',
      name: 'viewManagementWallet',
      desc: '',
      args: [],
    );
  }

  /// `Deposit payment successful!`
  String get depositPaymentSuccessful {
    return Intl.message(
      'Deposit payment successful!',
      name: 'depositPaymentSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully paid the deposit for the order.`
  String get youHaveSuccessfullyPaidTheDepositForTheOrder {
    return Intl.message(
      'You have successfully paid the deposit for the order.',
      name: 'youHaveSuccessfullyPaidTheDepositForTheOrder',
      desc: '',
      args: [],
    );
  }

  /// `Continue withdrawal`
  String get continueWithdrawal {
    return Intl.message(
      'Continue withdrawal',
      name: 'continueWithdrawal',
      desc: '',
      args: [],
    );
  }

  /// `Order has been confirmed as completed. Funds will be transferred to your wallet.`
  String get orderConfirmedCompletedFundsWillBeTransferredToYourWallet {
    return Intl.message(
      'Order has been confirmed as completed. Funds will be transferred to your wallet.',
      name: 'orderConfirmedCompletedFundsWillBeTransferredToYourWallet',
      desc: '',
      args: [],
    );
  }

  /// `Status:`
  String get statusL {
    return Intl.message(
      'Status:',
      name: 'statusL',
      desc: '',
      args: [],
    );
  }

  /// `Service:`
  String get serviceL {
    return Intl.message(
      'Service:',
      name: 'serviceL',
      desc: '',
      args: [],
    );
  }

  /// `Oil massage 30 minutes`
  String get oilMassage30Minutes {
    return Intl.message(
      'Oil massage 30 minutes',
      name: 'oilMassage30Minutes',
      desc: '',
      args: [],
    );
  }

  /// `Customer referral list`
  String get customerReferralList {
    return Intl.message(
      'Customer referral list',
      name: 'customerReferralList',
      desc: '',
      args: [],
    );
  }

  /// `Expertise:`
  String get expertiseL {
    return Intl.message(
      'Expertise:',
      name: 'expertiseL',
      desc: '',
      args: [],
    );
  }

  /// `Full-body massage`
  String get fullBodyMassage {
    return Intl.message(
      'Full-body massage',
      name: 'fullBodyMassage',
      desc: '',
      args: [],
    );
  }

  /// `Technician referral details`
  String get technicianReferralDetails {
    return Intl.message(
      'Technician referral details',
      name: 'technicianReferralDetails',
      desc: '',
      args: [],
    );
  }

  /// `Order completed`
  String get orderCompleted {
    return Intl.message(
      'Order completed',
      name: 'orderCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Order in progress`
  String get orderInProgress {
    return Intl.message(
      'Order in progress',
      name: 'orderInProgress',
      desc: '',
      args: [],
    );
  }

  /// `Order being prepared`
  String get orderBeingPrepared {
    return Intl.message(
      'Order being prepared',
      name: 'orderBeingPrepared',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw money`
  String get withdrawMoney {
    return Intl.message(
      'Withdraw money',
      name: 'withdrawMoney',
      desc: '',
      args: [],
    );
  }

  /// `Withdrawal amount`
  String get withdrawalAmount {
    return Intl.message(
      'Withdrawal amount',
      name: 'withdrawalAmount',
      desc: '',
      args: [],
    );
  }

  /// `Commission wallet`
  String get commissionWallet {
    return Intl.message(
      'Commission wallet',
      name: 'commissionWallet',
      desc: '',
      args: [],
    );
  }

  /// `Commission wallet balance`
  String get commissionWalletBalance {
    return Intl.message(
      'Commission wallet balance',
      name: 'commissionWalletBalance',
      desc: '',
      args: [],
    );
  }

  /// `Customer referral commission rate`
  String get customerReferralCommissionRate {
    return Intl.message(
      'Customer referral commission rate',
      name: 'customerReferralCommissionRate',
      desc: '',
      args: [],
    );
  }

  /// `Select technician`
  String get selectTechnician {
    return Intl.message(
      'Select technician',
      name: 'selectTechnician',
      desc: '',
      args: [],
    );
  }

  /// `Please select 1 technician.`
  String get pleaseSelectOneTechnician {
    return Intl.message(
      'Please select 1 technician.',
      name: 'pleaseSelectOneTechnician',
      desc: '',
      args: [],
    );
  }

  /// `Please select enough {count} technicians.`
  String pleaseSelectEnoughTechnicians(int count) {
    return Intl.message(
      'Please select enough $count technicians.',
      name: 'pleaseSelectEnoughTechnicians',
      desc: '',
      args: [count],
    );
  }

  /// `Please select enough technicians for each service.`
  String get pleaseSelectEnoughTechniciansForServices {
    return Intl.message(
      'Please select enough technicians for each service.',
      name: 'pleaseSelectEnoughTechniciansForServices',
      desc: '',
      args: [],
    );
  }

  /// `Please select all required fields!`
  String get pleaseSelectAllFields {
    return Intl.message(
      'Please select all required fields!',
      name: 'pleaseSelectAllFields',
      desc: '',
      args: [],
    );
  }

  /// `35 Thai Phien, Phuoc Ninh, Hai Chau, Da Nang`
  String get address35ThaiPhienPhuocNinhHaiChauDaNang {
    return Intl.message(
      '35 Thai Phien, Phuoc Ninh, Hai Chau, Da Nang',
      name: 'address35ThaiPhienPhuocNinhHaiChauDaNang',
      desc: '',
      args: [],
    );
  }

  /// `The system will automatically assign a technician if none is selected for the service.`
  String get systemWillAutomaticallyAssignTechnicianIfNoneIsSelectedForService {
    return Intl.message(
      'The system will automatically assign a technician if none is selected for the service.',
      name: 'systemWillAutomaticallyAssignTechnicianIfNoneIsSelectedForService',
      desc: '',
      args: [],
    );
  }

  /// `*7km*`
  String get q7km {
    return Intl.message(
      '*7km*',
      name: 'q7km',
      desc: '',
      args: [],
    );
  }

  /// `*100,000 VND/km*`
  String get q100000VNDPerKm {
    return Intl.message(
      '*100,000 VND/km*',
      name: 'q100000VNDPerKm',
      desc: '',
      args: [],
    );
  }

  /// `Not paid`
  String get notPaid {
    return Intl.message(
      'Not paid',
      name: 'notPaid',
      desc: '',
      args: [],
    );
  }

  /// `Paid`
  String get paid {
    return Intl.message(
      'Paid',
      name: 'paid',
      desc: '',
      args: [],
    );
  }

  /// `10% discount package code`
  String get percentPackageDiscountCode10 {
    return Intl.message(
      '10% discount package code',
      name: 'percentPackageDiscountCode10',
      desc: '',
      args: [],
    );
  }

  /// `Accumulated each time you do not use this promotion.`
  String get accumulatedEachTimeYouDoNotUseThisPromotion {
    return Intl.message(
      'Accumulated each time you do not use this promotion.',
      name: 'accumulatedEachTimeYouDoNotUseThisPromotion',
      desc: '',
      args: [],
    );
  }

  /// `Lucky spin count`
  String get luckySpinCount {
    return Intl.message(
      'Lucky spin count',
      name: 'luckySpinCount',
      desc: '',
      args: [],
    );
  }

  /// `Only applicable with advance booking discount.`
  String get onlyApplicableWithAdvanceBookingDiscount {
    return Intl.message(
      'Only applicable with advance booking discount.',
      name: 'onlyApplicableWithAdvanceBookingDiscount',
      desc: '',
      args: [],
    );
  }

  /// `Monthly Combo Normal 60`
  String get monthlyComboNormal60 {
    return Intl.message(
      'Monthly Combo Normal 60',
      name: 'monthlyComboNormal60',
      desc: '',
      args: [],
    );
  }

  /// `Use Monthly Combo Normal 60 for this service.`
  String get useMonthlyComboNormal60ForThisService {
    return Intl.message(
      'Use Monthly Combo Normal 60 for this service.',
      name: 'useMonthlyComboNormal60ForThisService',
      desc: '',
      args: [],
    );
  }

  /// `Remaining: 07 uses`
  String get remainingUses07 {
    return Intl.message(
      'Remaining: 07 uses',
      name: 'remainingUses07',
      desc: '',
      args: [],
    );
  }

  /// `Use now`
  String get useNow {
    return Intl.message(
      'Use now',
      name: 'useNow',
      desc: '',
      args: [],
    );
  }

  /// `Expiration date: 17/12/2024`
  String get expirationDate17122024 {
    return Intl.message(
      'Expiration date: 17/12/2024',
      name: 'expirationDate17122024',
      desc: '',
      args: [],
    );
  }

  /// `10% discount for advance booking`
  String get percentDiscountForAdvanceBooking10 {
    return Intl.message(
      '10% discount for advance booking',
      name: 'percentDiscountForAdvanceBooking10',
      desc: '',
      args: [],
    );
  }

  /// `Applies to orders booked more than 3 days in advance.`
  String get appliesToOrdersBookedMoreThan3DaysInAdvance {
    return Intl.message(
      'Applies to orders booked more than 3 days in advance.',
      name: 'appliesToOrdersBookedMoreThan3DaysInAdvance',
      desc: '',
      args: [],
    );
  }

  /// `Address not set`
  String get addressNotSet {
    return Intl.message(
      'Address not set',
      name: 'addressNotSet',
      desc: '',
      args: [],
    );
  }

  /// `View order journey`
  String get viewOrderJourneyy {
    return Intl.message(
      'View order journey',
      name: 'viewOrderJourneyy',
      desc: '',
      args: [],
    );
  }

  /// `Province/City`
  String get provinceOrCity {
    return Intl.message(
      'Province/City',
      name: 'provinceOrCity',
      desc: '',
      args: [],
    );
  }

  /// `District/County`
  String get districtOrCounty {
    return Intl.message(
      'District/County',
      name: 'districtOrCounty',
      desc: '',
      args: [],
    );
  }

  /// `Ward/Commune`
  String get wardOrCommune {
    return Intl.message(
      'Ward/Commune',
      name: 'wardOrCommune',
      desc: '',
      args: [],
    );
  }

  /// `Specific address`
  String get specificAddress {
    return Intl.message(
      'Specific address',
      name: 'specificAddress',
      desc: '',
      args: [],
    );
  }

  /// `Set as default address`
  String get setAsDefaultAddress {
    return Intl.message(
      'Set as default address',
      name: 'setAsDefaultAddress',
      desc: '',
      args: [],
    );
  }

  /// `Change current address`
  String get changeCurrentAddress {
    return Intl.message(
      'Change current address',
      name: 'changeCurrentAddress',
      desc: '',
      args: [],
    );
  }

  /// `Balance: `
  String get balance {
    return Intl.message(
      'Balance: ',
      name: 'balance',
      desc: '',
      args: [],
    );
  }

  /// `Success!`
  String get success {
    return Intl.message(
      'Success!',
      name: 'success',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your email!`
  String get pleaseConfirmEmail {
    return Intl.message(
      'Please confirm your email!',
      name: 'pleaseConfirmEmail',
      desc: '',
      args: [],
    );
  }

  /// `This phone number has already been registered.\nPlease enter another number!`
  String get phoneNumberAlreadyRegisteredPleaseEnterAnother {
    return Intl.message(
      'This phone number has already been registered.\nPlease enter another number!',
      name: 'phoneNumberAlreadyRegisteredPleaseEnterAnother',
      desc: '',
      args: [],
    );
  }

  /// `Update information failed`
  String get updateInformationFailed {
    return Intl.message(
      'Update information failed',
      name: 'updateInformationFailed',
      desc: '',
      args: [],
    );
  }

  /// `Update information successful`
  String get updateInformationSuccessful {
    return Intl.message(
      'Update information successful',
      name: 'updateInformationSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Card Number`
  String get cardNumber {
    return Intl.message(
      'Card Number',
      name: 'cardNumber',
      desc: '',
      args: [],
    );
  }

  /// `Expiration date`
  String get expirationDate {
    return Intl.message(
      'Expiration date',
      name: 'expirationDate',
      desc: '',
      args: [],
    );
  }

  /// `CVV code`
  String get cVVCode {
    return Intl.message(
      'CVV code',
      name: 'cVVCode',
      desc: '',
      args: [],
    );
  }

  /// `Cardholder name`
  String get cardHolderName {
    return Intl.message(
      'Cardholder name',
      name: 'cardHolderName',
      desc: '',
      args: [],
    );
  }

  /// `Adding address failed!`
  String get addAddressFailed {
    return Intl.message(
      'Adding address failed!',
      name: 'addAddressFailed',
      desc: '',
      args: [],
    );
  }

  /// `Address added successfully!`
  String get addAddressSuccessful {
    return Intl.message(
      'Address added successfully!',
      name: 'addAddressSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Please select a province/city.`
  String get pleaseSelectProvinceOrCity {
    return Intl.message(
      'Please select a province/city.',
      name: 'pleaseSelectProvinceOrCity',
      desc: '',
      args: [],
    );
  }

  /// `Please select a district/county.`
  String get pleaseSelectDistrictOrCounty {
    return Intl.message(
      'Please select a district/county.',
      name: 'pleaseSelectDistrictOrCounty',
      desc: '',
      args: [],
    );
  }

  /// `BECOME A FAMILY HEALTH TECHNICIAN`
  String get becomeFamilyHealthTechnician {
    return Intl.message(
      'BECOME A FAMILY HEALTH TECHNICIAN',
      name: 'becomeFamilyHealthTechnician',
      desc: '',
      args: [],
    );
  }

  /// `Profile picture`
  String get profilePicture {
    return Intl.message(
      'Profile picture',
      name: 'profilePicture',
      desc: '',
      args: [],
    );
  }

  /// `- Do not upload virtual, inappropriate photos. The photo should clearly show your face, be sharp, and look professional.`
  String get noSelfPhoto {
    return Intl.message(
      '- Do not upload virtual, inappropriate photos. The photo should clearly show your face, be sharp, and look professional.',
      name: 'noSelfPhoto',
      desc: '',
      args: [],
    );
  }

  /// `- Image size must not exceed 5MB`
  String get imageSizeLimit5MB {
    return Intl.message(
      '- Image size must not exceed 5MB',
      name: 'imageSizeLimit5MB',
      desc: '',
      args: [],
    );
  }

  /// `Birth year`
  String get birthYear {
    return Intl.message(
      'Birth year',
      name: 'birthYear',
      desc: '',
      args: [],
    );
  }

  /// `Please add an ID card image.`
  String get pleaseAddIDCardImage {
    return Intl.message(
      'Please add an ID card image.',
      name: 'pleaseAddIDCardImage',
      desc: '',
      args: [],
    );
  }

  /// `Please add a personal image.`
  String get pleaseAddSelfImage {
    return Intl.message(
      'Please add a personal image.',
      name: 'pleaseAddSelfImage',
      desc: '',
      args: [],
    );
  }

  /// `Account registration failed`
  String get accountRegistrationFailed {
    return Intl.message(
      'Account registration failed',
      name: 'accountRegistrationFailed',
      desc: '',
      args: [],
    );
  }

  /// `Account registration successful`
  String get accountRegistrationSuccessful {
    return Intl.message(
      'Account registration successful',
      name: 'accountRegistrationSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Registration successful, please proceed with account verification.`
  String get registrationSuccessfulPleaseProceedToAccountVerification {
    return Intl.message(
      'Registration successful, please proceed with account verification.',
      name: 'registrationSuccessfulPleaseProceedToAccountVerification',
      desc: '',
      args: [],
    );
  }

  /// `Add new card`
  String get addNewCard {
    return Intl.message(
      'Add new card',
      name: 'addNewCard',
      desc: '',
      args: [],
    );
  }

  /// `Bank account`
  String get bankAccount {
    return Intl.message(
      'Bank account',
      name: 'bankAccount',
      desc: '',
      args: [],
    );
  }

  /// `Add bank account`
  String get addBankAccount {
    return Intl.message(
      'Add bank account',
      name: 'addBankAccount',
      desc: '',
      args: [],
    );
  }

  /// `Add wallet information`
  String get addWalletInformation {
    return Intl.message(
      'Add wallet information',
      name: 'addWalletInformation',
      desc: '',
      args: [],
    );
  }

  /// `Credit/Debit Card`
  String get creditDebitCard {
    return Intl.message(
      'Credit/Debit Card',
      name: 'creditDebitCard',
      desc: '',
      args: [],
    );
  }

  /// `Pending confirmation`
  String get pendingConfirmation {
    return Intl.message(
      'Pending confirmation',
      name: 'pendingConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Enter the OTP code sent to your email for registration.`
  String get enterOTPCodeSentToYourEmailForRegistration {
    return Intl.message(
      'Enter the OTP code sent to your email for registration.',
      name: 'enterOTPCodeSentToYourEmailForRegistration',
      desc: '',
      args: [],
    );
  }

  /// `Please log in to use the service!`
  String get pleaseLoginToUseTheService {
    return Intl.message(
      'Please log in to use the service!',
      name: 'pleaseLoginToUseTheService',
      desc: '',
      args: [],
    );
  }

  /// `10% discount for the selected package`
  String get percent10DiscountForSelectedPackage {
    return Intl.message(
      '10% discount for the selected package',
      name: 'percent10DiscountForSelectedPackage',
      desc: '',
      args: [],
    );
  }

  /// `Cannot be combined with other offers`
  String get cannotCombineWithOtherOffers {
    return Intl.message(
      'Cannot be combined with other offers',
      name: 'cannotCombineWithOtherOffers',
      desc: '',
      args: [],
    );
  }

  /// `Book now`
  String get bookNow {
    return Intl.message(
      'Book now',
      name: 'bookNow',
      desc: '',
      args: [],
    );
  }

  /// `Scan QR code`
  String get scanQRCode {
    return Intl.message(
      'Scan QR code',
      name: 'scanQRCode',
      desc: '',
      args: [],
    );
  }

  /// `Download QR code`
  String get downloadQRCode {
    return Intl.message(
      'Download QR code',
      name: 'downloadQRCode',
      desc: '',
      args: [],
    );
  }

  /// `Massage technician`
  String get massageTechnician {
    return Intl.message(
      'Massage technician',
      name: 'massageTechnician',
      desc: '',
      args: [],
    );
  }

  /// `Select credit card type`
  String get selectCreditCardType {
    return Intl.message(
      'Select credit card type',
      name: 'selectCreditCardType',
      desc: '',
      args: [],
    );
  }

  /// `Add credit card`
  String get addCreditCard {
    return Intl.message(
      'Add credit card',
      name: 'addCreditCard',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message(
      'Country',
      name: 'country',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message(
      'Skip',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Certified by Family Health`
  String get certifiedByFamilyHealth {
    return Intl.message(
      'Certified by Family Health',
      name: 'certifiedByFamilyHealth',
      desc: '',
      args: [],
    );
  }

  /// `Technician details`
  String get technicianDetails {
    return Intl.message(
      'Technician details',
      name: 'technicianDetails',
      desc: '',
      args: [],
    );
  }

  /// `Enter discount code (voucher)`
  String get enterDiscountCodeVoucher {
    return Intl.message(
      'Enter discount code (voucher)',
      name: 'enterDiscountCodeVoucher',
      desc: '',
      args: [],
    );
  }

  /// `Technical expertise`
  String get technicalExpertise {
    return Intl.message(
      'Technical expertise',
      name: 'technicalExpertise',
      desc: '',
      args: [],
    );
  }

  /// `Note: Only add expertise that you provide`
  String get noteOnlyAddExpertiseYouProvide {
    return Intl.message(
      'Note: Only add expertise that you provide',
      name: 'noteOnlyAddExpertiseYouProvide',
      desc: '',
      args: [],
    );
  }

  /// `Amount to deposit`
  String get amountToDeposit {
    return Intl.message(
      'Amount to deposit',
      name: 'amountToDeposit',
      desc: '',
      args: [],
    );
  }

  /// `Deposit money into wallet`
  String get depositMoneyIntoWallet {
    return Intl.message(
      'Deposit money into wallet',
      name: 'depositMoneyIntoWallet',
      desc: '',
      args: [],
    );
  }

  /// `Deposit money`
  String get depositMoney {
    return Intl.message(
      'Deposit money',
      name: 'depositMoney',
      desc: '',
      args: [],
    );
  }

  /// `Complete registration`
  String get completeRegistration {
    return Intl.message(
      'Complete registration',
      name: 'completeRegistration',
      desc: '',
      args: [],
    );
  }

  /// `Service registration failed. Please try again!`
  String get serviceRegistrationFailedPleaseTryAgain {
    return Intl.message(
      'Service registration failed. Please try again!',
      name: 'serviceRegistrationFailedPleaseTryAgain',
      desc: '',
      args: [],
    );
  }

  /// `Select time`
  String get selectTime {
    return Intl.message(
      'Select time',
      name: 'selectTime',
      desc: '',
      args: [],
    );
  }

  /// `Your wallet balance`
  String get yourWalletBalance {
    return Intl.message(
      'Your wallet balance',
      name: 'yourWalletBalance',
      desc: '',
      args: [],
    );
  }

  /// `Transaction successful`
  String get transactionSuccessful {
    return Intl.message(
      'Transaction successful',
      name: 'transactionSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Transaction code:`
  String get transactionCode {
    return Intl.message(
      'Transaction code:',
      name: 'transactionCode',
      desc: '',
      args: [],
    );
  }

  /// `Recipient account:`
  String get recipientAccount {
    return Intl.message(
      'Recipient account:',
      name: 'recipientAccount',
      desc: '',
      args: [],
    );
  }

  /// `Latest`
  String get latest {
    return Intl.message(
      'Latest',
      name: 'latest',
      desc: '',
      args: [],
    );
  }

  /// `Filter by`
  String get filterBy {
    return Intl.message(
      'Filter by',
      name: 'filterBy',
      desc: '',
      args: [],
    );
  }

  /// `Package`
  String get package {
    return Intl.message(
      'Package',
      name: 'package',
      desc: '',
      args: [],
    );
  }

  /// `Select package`
  String get selectPackage {
    return Intl.message(
      'Select package',
      name: 'selectPackage',
      desc: '',
      args: [],
    );
  }

  /// `Select service`
  String get selectService {
    return Intl.message(
      'Select service',
      name: 'selectService',
      desc: '',
      args: [],
    );
  }

  /// `Referral code: `
  String get referralCodee {
    return Intl.message(
      'Referral code: ',
      name: 'referralCodee',
      desc: '',
      args: [],
    );
  }

  /// `Log in to use the service`
  String get loginToUseService {
    return Intl.message(
      'Log in to use the service',
      name: 'loginToUseService',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw to wallet`
  String get withdrawToWallet {
    return Intl.message(
      'Withdraw to wallet',
      name: 'withdrawToWallet',
      desc: '',
      args: [],
    );
  }

  /// `Please fill in all required fields!`
  String get pleaseFillAllRequiredFields {
    return Intl.message(
      'Please fill in all required fields!',
      name: 'pleaseFillAllRequiredFields',
      desc: '',
      args: [],
    );
  }

  /// `Technician not selected`
  String get technicianNotSelected {
    return Intl.message(
      'Technician not selected',
      name: 'technicianNotSelected',
      desc: '',
      args: [],
    );
  }

  /// `Package not selected`
  String get packageNotSelected {
    return Intl.message(
      'Package not selected',
      name: 'packageNotSelected',
      desc: '',
      args: [],
    );
  }

  /// `Time not selected`
  String get timeNotSelected {
    return Intl.message(
      'Time not selected',
      name: 'timeNotSelected',
      desc: '',
      args: [],
    );
  }

  /// `Continue deposit`
  String get continueDeposit {
    return Intl.message(
      'Continue deposit',
      name: 'continueDeposit',
      desc: '',
      args: [],
    );
  }

  /// `Customer information`
  String get customerInformation {
    return Intl.message(
      'Customer information',
      name: 'customerInformation',
      desc: '',
      args: [],
    );
  }

  /// `Deposit money into Family Health wallet`
  String get depositMoneyIntoFamilyHealthWallet {
    return Intl.message(
      'Deposit money into Family Health wallet',
      name: 'depositMoneyIntoFamilyHealthWallet',
      desc: '',
      args: [],
    );
  }

  /// `Family Health partner`
  String get familyHealthPartner {
    return Intl.message(
      'Family Health partner',
      name: 'familyHealthPartner',
      desc: '',
      args: [],
    );
  }

  /// `System allocation`
  String get systemAllocation {
    return Intl.message(
      'System allocation',
      name: 'systemAllocation',
      desc: '',
      args: [],
    );
  }

  /// `Other reason`
  String get otherReason {
    return Intl.message(
      'Other reason',
      name: 'otherReason',
      desc: '',
      args: [],
    );
  }

  /// `Opt-out`
  String get optOut {
    return Intl.message(
      'Opt-out',
      name: 'optOut',
      desc: '',
      args: [],
    );
  }

  /// `Schedule issue`
  String get scheduleIssue {
    return Intl.message(
      'Schedule issue',
      name: 'scheduleIssue',
      desc: '',
      args: [],
    );
  }

  /// `Health not guaranteed`
  String get healthNotGuaranteed {
    return Intl.message(
      'Health not guaranteed',
      name: 'healthNotGuaranteed',
      desc: '',
      args: [],
    );
  }

  /// `Penalty amount: `
  String get penaltyAmount {
    return Intl.message(
      'Penalty amount: ',
      name: 'penaltyAmount',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect password`
  String get incorrectPassword {
    return Intl.message(
      'Incorrect password',
      name: 'incorrectPassword',
      desc: '',
      args: [],
    );
  }

  /// `You have entered the wrong current password.\nPlease try again!`
  String get incorrectCurrentPasswordPleaseTryAgain {
    return Intl.message(
      'You have entered the wrong current password.\nPlease try again!',
      name: 'incorrectCurrentPasswordPleaseTryAgain',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message(
      'Close',
      name: 'close',
      desc: '',
      args: [],
    );
  }

  /// `Your personal information has been saved successfully!`
  String get yourPersonalInformationHasBeenSavedSuccessfully {
    return Intl.message(
      'Your personal information has been saved successfully!',
      name: 'yourPersonalInformationHasBeenSavedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Register expertise`
  String get registerExpertise {
    return Intl.message(
      'Register expertise',
      name: 'registerExpertise',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation completed!`
  String get confirmationCompleted {
    return Intl.message(
      'Confirmation completed!',
      name: 'confirmationCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Confirm execution`
  String get confirmExecution {
    return Intl.message(
      'Confirm execution',
      name: 'confirmExecution',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to leave your account group?`
  String get areYouSureYouWantToLeaveYourAccountGroup {
    return Intl.message(
      'Are you sure you want to leave your account group?',
      name: 'areYouSureYouWantToLeaveYourAccountGroup',
      desc: '',
      args: [],
    );
  }

  /// `Confirm payment`
  String get confirmPayment {
    return Intl.message(
      'Confirm payment',
      name: 'confirmPayment',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to pay for this order?`
  String get areYouSureYouWantToPayForThisOrder {
    return Intl.message(
      'Are you sure you want to pay for this order?',
      name: 'areYouSureYouWantToPayForThisOrder',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to proceed with this transaction?`
  String get areYouSureYouWantToProceedWithThisTransaction {
    return Intl.message(
      'Are you sure you want to proceed with this transaction?',
      name: 'areYouSureYouWantToProceedWithThisTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Money deposited into Family Health wallet`
  String get moneyDepositedIntoFamilyHealthWallet {
    return Intl.message(
      'Money deposited into Family Health wallet',
      name: 'moneyDepositedIntoFamilyHealthWallet',
      desc: '',
      args: [],
    );
  }

  /// `Update order journey`
  String get updateOrderJourney {
    return Intl.message(
      'Update order journey',
      name: 'updateOrderJourney',
      desc: '',
      args: [],
    );
  }

  /// `Transaction overview`
  String get transactionOverview {
    return Intl.message(
      'Transaction overview',
      name: 'transactionOverview',
      desc: '',
      args: [],
    );
  }

  /// `Processing`
  String get processing {
    return Intl.message(
      'Processing',
      name: 'processing',
      desc: '',
      args: [],
    );
  }

  /// `Failed`
  String get failed {
    return Intl.message(
      'Failed',
      name: 'failed',
      desc: '',
      args: [],
    );
  }

  /// `Total referrals`
  String get totalReferrals {
    return Intl.message(
      'Total referrals',
      name: 'totalReferrals',
      desc: '',
      args: [],
    );
  }

  /// `From 100 - 249 customers`
  String get from100To249Customers {
    return Intl.message(
      'From 100 - 249 customers',
      name: 'from100To249Customers',
      desc: '',
      args: [],
    );
  }

  /// `From 250 customers and above`
  String get moreCustomers250Or {
    return Intl.message(
      'From 250 customers and above',
      name: 'moreCustomers250Or',
      desc: '',
      args: [],
    );
  }

  /// `Successful customer referrals.`
  String get successfulCustomerReferrals {
    return Intl.message(
      'Successful customer referrals.',
      name: 'successfulCustomerReferrals',
      desc: '',
      args: [],
    );
  }

  /// `Successful technician referrals.`
  String get successfulTechnicianReferrals {
    return Intl.message(
      'Successful technician referrals.',
      name: 'successfulTechnicianReferrals',
      desc: '',
      args: [],
    );
  }

  /// `From 1 - 99 customers`
  String get from1to99Customers {
    return Intl.message(
      'From 1 - 99 customers',
      name: 'from1to99Customers',
      desc: '',
      args: [],
    );
  }

  /// `Family Health wallet balance`
  String get familyHealthWalletBalance {
    return Intl.message(
      'Family Health wallet balance',
      name: 'familyHealthWalletBalance',
      desc: '',
      args: [],
    );
  }

  /// `Available balance`
  String get availableBalance {
    return Intl.message(
      'Available balance',
      name: 'availableBalance',
      desc: '',
      args: [],
    );
  }

  /// `Top up now!`
  String get topUpNow {
    return Intl.message(
      'Top up now!',
      name: 'topUpNow',
      desc: '',
      args: [],
    );
  }

  /// `Order completion failed. Please check again!`
  String get orderCompletionFailedPleaseCheckAgain {
    return Intl.message(
      'Order completion failed. Please check again!',
      name: 'orderCompletionFailedPleaseCheckAgain',
      desc: '',
      args: [],
    );
  }

  /// `Email not found`
  String get emailNotFound {
    return Intl.message(
      'Email not found',
      name: 'emailNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Total net received`
  String get totalNetReceived {
    return Intl.message(
      'Total net received',
      name: 'totalNetReceived',
      desc: '',
      args: [],
    );
  }

  /// `App cost`
  String get appCost {
    return Intl.message(
      'App cost',
      name: 'appCost',
      desc: '',
      args: [],
    );
  }

  /// `Technician referral list`
  String get technicianReferralList {
    return Intl.message(
      'Technician referral list',
      name: 'technicianReferralList',
      desc: '',
      args: [],
    );
  }

  /// `Customer referral details`
  String get customerReferralDetails {
    return Intl.message(
      'Customer referral details',
      name: 'customerReferralDetails',
      desc: '',
      args: [],
    );
  }

  /// `Contact information`
  String get contactInformation {
    return Intl.message(
      'Contact information',
      name: 'contactInformation',
      desc: '',
      args: [],
    );
  }

  /// `Default`
  String get defaultKey {
    return Intl.message(
      'Default',
      name: 'defaultKey',
      desc: '',
      args: [],
    );
  }

  /// `Discount code`
  String get discountCode {
    return Intl.message(
      'Discount code',
      name: 'discountCode',
      desc: '',
      args: [],
    );
  }

  /// `Redeem points`
  String get redeemPoints {
    return Intl.message(
      'Redeem points',
      name: 'redeemPoints',
      desc: '',
      args: [],
    );
  }

  /// `Oil massage 60m x1`
  String get oilMassage60mX1 {
    return Intl.message(
      'Oil massage 60m x1',
      name: 'oilMassage60mX1',
      desc: '',
      args: [],
    );
  }

  /// `Go to login page`
  String get goToLoginPage {
    return Intl.message(
      'Go to login page',
      name: 'goToLoginPage',
      desc: '',
      args: [],
    );
  }

  /// `The system has recorded your technician registration. We will review it and respond as soon as possible!\nFor more details, please contact the hotline:\n*0989 898709*`
  String get systemRecorded {
    return Intl.message(
      'The system has recorded your technician registration. We will review it and respond as soon as possible!\nFor more details, please contact the hotline:\n*0989 898709*',
      name: 'systemRecorded',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get details {
    return Intl.message(
      'Details',
      name: 'details',
      desc: '',
      args: [],
    );
  }

  /// `Massage`
  String get massage {
    return Intl.message(
      'Massage',
      name: 'massage',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this address?`
  String get confirmDeleteAddress {
    return Intl.message(
      'Are you sure you want to delete this address?',
      name: 'confirmDeleteAddress',
      desc: '',
      args: [],
    );
  }

  /// `FREE`
  String get free {
    return Intl.message(
      'FREE',
      name: 'free',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Select a specific service time`
  String get selectSpecificServiceTime {
    return Intl.message(
      'Select a specific service time',
      name: 'selectSpecificServiceTime',
      desc: '',
      args: [],
    );
  }

  /// `Wallet management`
  String get walletManagement {
    return Intl.message(
      'Wallet management',
      name: 'walletManagement',
      desc: '',
      args: [],
    );
  }

  /// `Complaint management`
  String get complaintManagement {
    return Intl.message(
      'Complaint management',
      name: 'complaintManagement',
      desc: '',
      args: [],
    );
  }

  /// `Execution history`
  String get executionHistory {
    return Intl.message(
      'Execution history',
      name: 'executionHistory',
      desc: '',
      args: [],
    );
  }

  /// `Review management`
  String get reviewManagement {
    return Intl.message(
      'Review management',
      name: 'reviewManagement',
      desc: '',
      args: [],
    );
  }

  /// `Statistics`
  String get statistics {
    return Intl.message(
      'Statistics',
      name: 'statistics',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out of your account?`
  String get confirmLogoutMessage {
    return Intl.message(
      'Are you sure you want to log out of your account?',
      name: 'confirmLogoutMessage',
      desc: '',
      args: [],
    );
  }

  /// `Select minute`
  String get selectMinute {
    return Intl.message(
      'Select minute',
      name: 'selectMinute',
      desc: '',
      args: [],
    );
  }

  /// `Same time`
  String get sameTime {
    return Intl.message(
      'Same time',
      name: 'sameTime',
      desc: '',
      args: [],
    );
  }

  /// `Add bank`
  String get addBank {
    return Intl.message(
      'Add bank',
      name: 'addBank',
      desc: '',
      args: [],
    );
  }

  /// `Funds will be transferred to the wallet after order completion.`
  String get fundsTransferAfterOrderCompletion {
    return Intl.message(
      'Funds will be transferred to the wallet after order completion.',
      name: 'fundsTransferAfterOrderCompletion',
      desc: '',
      args: [],
    );
  }

  /// `Confirm discard save`
  String get confirmDiscardSave {
    return Intl.message(
      'Confirm discard save',
      name: 'confirmDiscardSave',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to remove this service from your saved list?`
  String get confirmRemoveSavedService {
    return Intl.message(
      'Are you sure you want to remove this service from your saved list?',
      name: 'confirmRemoveSavedService',
      desc: '',
      args: [],
    );
  }

  /// `Deposit payment`
  String get depositPayment {
    return Intl.message(
      'Deposit payment',
      name: 'depositPayment',
      desc: '',
      args: [],
    );
  }

  /// `Please make a partial deposit for the pre-order!`
  String get pleaseMakePartialDepositForPreorder {
    return Intl.message(
      'Please make a partial deposit for the pre-order!',
      name: 'pleaseMakePartialDepositForPreorder',
      desc: '',
      args: [],
    );
  }

  /// `Amount to be paid:`
  String get amountToBePaid {
    return Intl.message(
      'Amount to be paid:',
      name: 'amountToBePaid',
      desc: '',
      args: [],
    );
  }

  /// `Select payment method`
  String get selectPaymentMethod {
    return Intl.message(
      'Select payment method',
      name: 'selectPaymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Your password has been changed successfully!`
  String get passwordChangedSuccessfully {
    return Intl.message(
      'Your password has been changed successfully!',
      name: 'passwordChangedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Canceling an order more than *3 times per month* will result in account suspension!`
  String get orderCancellationLimitWarning {
    return Intl.message(
      'Canceling an order more than *3 times per month* will result in account suspension!',
      name: 'orderCancellationLimitWarning',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to cancel this order? A cancellation fee will apply!`
  String get confirmOrderCancellationWithPenalty {
    return Intl.message(
      'Are you sure you want to cancel this order? A cancellation fee will apply!',
      name: 'confirmOrderCancellationWithPenalty',
      desc: '',
      args: [],
    );
  }

  /// `Confirm order`
  String get confirmOrder {
    return Intl.message(
      'Confirm order',
      name: 'confirmOrder',
      desc: '',
      args: [],
    );
  }

  /// `After confirming this order, all pending orders at the same time will be canceled. Are you sure you want to accept this order?`
  String get afterConfirmation {
    return Intl.message(
      'After confirming this order, all pending orders at the same time will be canceled. Are you sure you want to accept this order?',
      name: 'afterConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Voucher details`
  String get voucherDetails {
    return Intl.message(
      'Voucher details',
      name: 'voucherDetails',
      desc: '',
      args: [],
    );
  }

  /// `You get a 10% service discount for each use. If you don't use the discount this time, it will be accumulated for the next service use.`
  String get youGot10PercentDiscount {
    return Intl.message(
      'You get a 10% service discount for each use. If you don\'t use the discount this time, it will be accumulated for the next service use.',
      name: 'youGot10PercentDiscount',
      desc: '',
      args: [],
    );
  }

  /// `Accumulate 4 discounts to get the 5th service for FREE.`
  String get accumulate4DiscountsGet5thFree {
    return Intl.message(
      'Accumulate 4 discounts to get the 5th service for FREE.',
      name: 'accumulate4DiscountsGet5thFree',
      desc: '',
      args: [],
    );
  }

  /// `Example: If you don't use the 10% discount on the first time, you will get a 20% discount the next time, then 30%, 40%, and finally the 5th time will be free.`
  String get exampleProgressiveDiscounts {
    return Intl.message(
      'Example: If you don\'t use the 10% discount on the first time, you will get a 20% discount the next time, then 30%, 40%, and finally the 5th time will be free.',
      name: 'exampleProgressiveDiscounts',
      desc: '',
      args: [],
    );
  }

  /// `Please log in for better service`
  String get pleaseLoginForBetterService {
    return Intl.message(
      'Please log in for better service',
      name: 'pleaseLoginForBetterService',
      desc: '',
      args: [],
    );
  }

  /// `{rating} ({count})`
  String entityRating(Object rating, Object count) {
    return Intl.message(
      '$rating ($count)',
      name: 'entityRating',
      desc: '',
      args: [rating, count],
    );
  }

  /// `{file}:`
  String serveTimed(Object file) {
    return Intl.message(
      '$file:',
      name: 'serveTimed',
      desc: '',
      args: [file],
    );
  }

  /// `{file}:`
  String packageTitle(Object file) {
    return Intl.message(
      '$file:',
      name: 'packageTitle',
      desc: '',
      args: [file],
    );
  }

  /// `x{field}`
  String numOfOption(int field) {
    return Intl.message(
      'x$field',
      name: 'numOfOption',
      desc: '',
      args: [field],
    );
  }

  /// `{monday} - {friday}`
  String mondayToFriday(Object monday, Object friday) {
    return Intl.message(
      '$monday - $friday',
      name: 'mondayToFriday',
      desc: '',
      args: [monday, friday],
    );
  }

  /// `{saturday}, {sunday}`
  String weekend(Object saturday, Object sunday) {
    return Intl.message(
      '$saturday, $sunday',
      name: 'weekend',
      desc: '',
      args: [saturday, sunday],
    );
  }

  /// `{file}%`
  String percent(Object file) {
    return Intl.message(
      '$file%',
      name: 'percent',
      desc: '',
      args: [file],
    );
  }

  /// `Technician`
  String get technicianNumber {
    return Intl.message(
      'Technician',
      name: 'technicianNumber',
      desc: '',
      args: [],
    );
  }

  /// `{file}`
  String numOfItems(Object file) {
    return Intl.message(
      '$file',
      name: 'numOfItems',
      desc: '',
      args: [file],
    );
  }

  /// `{file} min/time`
  String usageTime(Object file) {
    return Intl.message(
      '$file min/time',
      name: 'usageTime',
      desc: '',
      args: [file],
    );
  }

  /// `#{file}`
  String promotionCode(Object file) {
    return Intl.message(
      '#$file',
      name: 'promotionCode',
      desc: '',
      args: [file],
    );
  }

  /// `x{file}`
  String quantity(Object file) {
    return Intl.message(
      'x$file',
      name: 'quantity',
      desc: '',
      args: [file],
    );
  }

  /// `{file1} {file2}`
  String serveTimeFormatted(Object file1, Object file2) {
    return Intl.message(
      '$file1 $file2',
      name: 'serveTimeFormatted',
      desc: '',
      args: [file1, file2],
    );
  }

  /// `{file}`
  String rating(Object file) {
    return Intl.message(
      '$file',
      name: 'rating',
      desc: '',
      args: [file],
    );
  }

  /// `+{file}`
  String extraProfileImages(Object file) {
    return Intl.message(
      '+$file',
      name: 'extraProfileImages',
      desc: '',
      args: [file],
    );
  }

  /// `{file} times`
  String numOfTimes(Object file) {
    return Intl.message(
      '$file times',
      name: 'numOfTimes',
      desc: '',
      args: [file],
    );
  }

  /// `{file}%`
  String percentage(Object file) {
    return Intl.message(
      '$file%',
      name: 'percentage',
      desc: '',
      args: [file],
    );
  }

  /// `{file}:`
  String selectedText(Object file) {
    return Intl.message(
      '$file:',
      name: 'selectedText',
      desc: '',
      args: [file],
    );
  }

  /// `{file1}/{file2}`
  String selectedCount(Object file1, Object file2) {
    return Intl.message(
      '$file1/$file2',
      name: 'selectedCount',
      desc: '',
      args: [file1, file2],
    );
  }

  /// `{file} minutes/time`
  String usageTimeFormatted(Object file) {
    return Intl.message(
      '$file minutes/time',
      name: 'usageTimeFormatted',
      desc: '',
      args: [file],
    );
  }

  /// `Qty: {file}`
  String numOfOptionFormatted(Object file) {
    return Intl.message(
      'Qty: $file',
      name: 'numOfOptionFormatted',
      desc: '',
      args: [file],
    );
  }

  /// `x{file}`
  String quantityFormatted(Object file) {
    return Intl.message(
      'x$file',
      name: 'quantityFormatted',
      desc: '',
      args: [file],
    );
  }

  /// `Hi, {file}`
  String greeting(Object file) {
    return Intl.message(
      'Hi, $file',
      name: 'greeting',
      desc: '',
      args: [file],
    );
  }

  /// `{file}:`
  String statusText(Object file) {
    return Intl.message(
      '$file:',
      name: 'statusText',
      desc: '',
      args: [file],
    );
  }

  /// `{file} - Affordable Package`
  String voucherText(Object file) {
    return Intl.message(
      '$file - Affordable Package',
      name: 'voucherText',
      desc: '',
      args: [file],
    );
  }

  /// `_entities.length: {file}`
  String entitiesLength(Object file) {
    return Intl.message(
      '_entities.length: $file',
      name: 'entitiesLength',
      desc: '',
      args: [file],
    );
  }

  /// `{file}`
  String provinceName(Object file) {
    return Intl.message(
      '$file',
      name: 'provinceName',
      desc: '',
      args: [file],
    );
  }

  /// `Status::: {file}`
  String statusValue(Object file) {
    return Intl.message(
      'Status::: $file',
      name: 'statusValue',
      desc: '',
      args: [file],
    );
  }

  /// `{file}`
  String provinceNamed(Object file) {
    return Intl.message(
      '$file',
      name: 'provinceNamed',
      desc: '',
      args: [file],
    );
  }

  /// `{file} has been added to the cart.`
  String addToCartMessage(Object file) {
    return Intl.message(
      '$file has been added to the cart.',
      name: 'addToCartMessage',
      desc: '',
      args: [file],
    );
  }

  /// `{file} has been updated in the cart.`
  String updateCartMessage(Object file) {
    return Intl.message(
      '$file has been updated in the cart.',
      name: 'updateCartMessage',
      desc: '',
      args: [file],
    );
  }

  /// `Scan QR Code to Pay`
  String get scanQRCodeToPay {
    return Intl.message(
      'Scan QR Code to Pay',
      name: 'scanQRCodeToPay',
      desc: '',
      args: [],
    );
  }

  /// `Remaining Valid Time`
  String get availableTime {
    return Intl.message(
      'Remaining Valid Time',
      name: 'availableTime',
      desc: '',
      args: [],
    );
  }

  /// `Account Number`
  String get accountNumber {
    return Intl.message(
      'Account Number',
      name: 'accountNumber',
      desc: '',
      args: [],
    );
  }

  /// `Bank`
  String get bankTitle {
    return Intl.message(
      'Bank',
      name: 'bankTitle',
      desc: '',
      args: [],
    );
  }

  /// `Account Holder`
  String get accountOwner {
    return Intl.message(
      'Account Holder',
      name: 'accountOwner',
      desc: '',
      args: [],
    );
  }

  /// `Order Amount`
  String get orderAmount {
    return Intl.message(
      'Order Amount',
      name: 'orderAmount',
      desc: '',
      args: [],
    );
  }

  /// `Transfer Content`
  String get payContent {
    return Intl.message(
      'Transfer Content',
      name: 'payContent',
      desc: '',
      args: [],
    );
  }

  /// `Scan the QR code to pay for the order`
  String get scanQRCodeMessage {
    return Intl.message(
      'Scan the QR code to pay for the order',
      name: 'scanQRCodeMessage',
      desc: '',
      args: [],
    );
  }

  /// `After successfully transferring the amount, please click Confirm Transfer. The system will verify and confirm your transaction!`
  String get scanQRCodeToPayMessage {
    return Intl.message(
      'After successfully transferring the amount, please click Confirm Transfer. The system will verify and confirm your transaction!',
      name: 'scanQRCodeToPayMessage',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Transfer`
  String get confirmScanQRToPay {
    return Intl.message(
      'Confirm Transfer',
      name: 'confirmScanQRToPay',
      desc: '',
      args: [],
    );
  }

  /// `Save QR Code`
  String get saveQRCode {
    return Intl.message(
      'Save QR Code',
      name: 'saveQRCode',
      desc: '',
      args: [],
    );
  }

  /// `Gần bạn`
  String get nearby {
    return Intl.message(
      'Gần bạn',
      name: 'nearby',
      desc: '',
      args: [],
    );
  }

  /// `Tất cả`
  String get allHistoryTransactions {
    return Intl.message(
      'Tất cả',
      name: 'allHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Nạp tiền`
  String get depositHistoryTransactions {
    return Intl.message(
      'Nạp tiền',
      name: 'depositHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Rút tiền`
  String get withdrawHistoryTransactions {
    return Intl.message(
      'Rút tiền',
      name: 'withdrawHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Nhận tiền`
  String get receiveHistoryTransactions {
    return Intl.message(
      'Nhận tiền',
      name: 'receiveHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Đặt cọc đơn hàng`
  String get depositPaymentHistoryTransactions {
    return Intl.message(
      'Đặt cọc đơn hàng',
      name: 'depositPaymentHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Nạp tiền ví Family Health`
  String get fhWalletDepositHistoryTransactions {
    return Intl.message(
      'Nạp tiền ví Family Health',
      name: 'fhWalletDepositHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Rút tiền ví Family Health`
  String get fhWalletWithdrawHistoryTransactions {
    return Intl.message(
      'Rút tiền ví Family Health',
      name: 'fhWalletWithdrawHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Nhận tiền ví Family Health`
  String get fhWalletReceiveHistoryTransactions {
    return Intl.message(
      'Nhận tiền ví Family Health',
      name: 'fhWalletReceiveHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Nạp tiền Hoa Hồng`
  String get commissionWalletDepositHistoryTransactions {
    return Intl.message(
      'Nạp tiền Hoa Hồng',
      name: 'commissionWalletDepositHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Rút tiền Hoa Hồng`
  String get commissionWalletWithdrawHistoryTransactions {
    return Intl.message(
      'Rút tiền Hoa Hồng',
      name: 'commissionWalletWithdrawHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Nhận tiền Hoa Hồng`
  String get commissionWalletReceiveHistoryTransactions {
    return Intl.message(
      'Nhận tiền Hoa Hồng',
      name: 'commissionWalletReceiveHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Thanh toán`
  String get paidHistoryTransactions {
    return Intl.message(
      'Thanh toán',
      name: 'paidHistoryTransactions',
      desc: '',
      args: [],
    );
  }

  /// `Thanh toán dịch vụ`
  String get withdraw {
    return Intl.message(
      'Thanh toán dịch vụ',
      name: 'withdraw',
      desc: '',
      args: [],
    );
  }

  /// `Nạp tiền vào ví`
  String get deposit {
    return Intl.message(
      'Nạp tiền vào ví',
      name: 'deposit',
      desc: '',
      args: [],
    );
  }

  /// `Nhận tiền hoa hồng`
  String get receive {
    return Intl.message(
      'Nhận tiền hoa hồng',
      name: 'receive',
      desc: '',
      args: [],
    );
  }

  /// `Hoàn thành`
  String get successTransaction {
    return Intl.message(
      'Hoàn thành',
      name: 'successTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Thất bại`
  String get failureTransaction {
    return Intl.message(
      'Thất bại',
      name: 'failureTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Đang xử lý`
  String get pendingTransaction {
    return Intl.message(
      'Đang xử lý',
      name: 'pendingTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Giao dịch thành công`
  String get successfullyTransaction {
    return Intl.message(
      'Giao dịch thành công',
      name: 'successfullyTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Loại giao dịch`
  String get tradingType {
    return Intl.message(
      'Loại giao dịch',
      name: 'tradingType',
      desc: '',
      args: [],
    );
  }

  /// `Kỹ thuật massage không chuyên nghiệp`
  String get unprofessional {
    return Intl.message(
      'Kỹ thuật massage không chuyên nghiệp',
      name: 'unprofessional',
      desc: '',
      args: [],
    );
  }

  /// `Sản phẩm sử dụng không đảm bảo chất lượng`
  String get productNotOfGuaranteedQuality {
    return Intl.message(
      'Sản phẩm sử dụng không đảm bảo chất lượng',
      name: 'productNotOfGuaranteedQuality',
      desc: '',
      args: [],
    );
  }

  /// `Thời gian thực hiện dịch vụ không đúng`
  String get serviceTimeNotCorrect {
    return Intl.message(
      'Thời gian thực hiện dịch vụ không đúng',
      name: 'serviceTimeNotCorrect',
      desc: '',
      args: [],
    );
  }

  /// `Không thực hiện theo gói đã chọn`
  String get notPerformAsAgreed {
    return Intl.message(
      'Không thực hiện theo gói đã chọn',
      name: 'notPerformAsAgreed',
      desc: '',
      args: [],
    );
  }

  /// `Chất lượng dịch vụ`
  String get qualityOfService {
    return Intl.message(
      'Chất lượng dịch vụ',
      name: 'qualityOfService',
      desc: '',
      args: [],
    );
  }

  /// `Chi tiết vấn đề gặp phải`
  String get detailOfIssues {
    return Intl.message(
      'Chi tiết vấn đề gặp phải',
      name: 'detailOfIssues',
      desc: '',
      args: [],
    );
  }

  /// `Hình ảnh vấn đề`
  String get issuesImage {
    return Intl.message(
      'Hình ảnh vấn đề',
      name: 'issuesImage',
      desc: '',
      args: [],
    );
  }

  /// `Vấn đề gặp phải`
  String get reason {
    return Intl.message(
      'Vấn đề gặp phải',
      name: 'reason',
      desc: '',
      args: [],
    );
  }

  /// `Sao đánh giá`
  String get starEvaluation {
    return Intl.message(
      'Sao đánh giá',
      name: 'starEvaluation',
      desc: '',
      args: [],
    );
  }

  /// `Ẩn bớt`
  String get hide {
    return Intl.message(
      'Ẩn bớt',
      name: 'hide',
      desc: '',
      args: [],
    );
  }

  /// `Nam giới`
  String get male {
    return Intl.message(
      'Nam giới',
      name: 'male',
      desc: '',
      args: [],
    );
  }

  /// `Nữ giới`
  String get female {
    return Intl.message(
      'Nữ giới',
      name: 'female',
      desc: '',
      args: [],
    );
  }

  /// `Trung tâm trợ giúp`
  String get helpCenter_title {
    return Intl.message(
      'Trung tâm trợ giúp',
      name: 'helpCenter_title',
      desc: '',
      args: [],
    );
  }

  /// `Thông tin hướng dẫn`
  String get introductionInformation {
    return Intl.message(
      'Thông tin hướng dẫn',
      name: 'introductionInformation',
      desc: '',
      args: [],
    );
  }

  /// `Câu hỏi thường gặp`
  String get frequently_asked_questions {
    return Intl.message(
      'Câu hỏi thường gặp',
      name: 'frequently_asked_questions',
      desc: '',
      args: [],
    );
  }

  /// `Danh mục`
  String get category {
    return Intl.message(
      'Danh mục',
      name: 'category',
      desc: '',
      args: [],
    );
  }

  /// `Nạp/rút tiền`
  String get helpCenter_quickActions_depositWithdraw {
    return Intl.message(
      'Nạp/rút tiền',
      name: 'helpCenter_quickActions_depositWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `Hoa hồng`
  String get helpCenter_quickActions_commission {
    return Intl.message(
      'Hoa hồng',
      name: 'helpCenter_quickActions_commission',
      desc: '',
      args: [],
    );
  }

  /// `Gợi ý`
  String get helpCenter_tabs_suggestions {
    return Intl.message(
      'Gợi ý',
      name: 'helpCenter_tabs_suggestions',
      desc: '',
      args: [],
    );
  }

  /// `Thanh toán`
  String get helpCenter_tabs_payment {
    return Intl.message(
      'Thanh toán',
      name: 'helpCenter_tabs_payment',
      desc: '',
      args: [],
    );
  }

  /// `Khuyến mãi`
  String get helpCenter_tabs_promotions {
    return Intl.message(
      'Khuyến mãi',
      name: 'helpCenter_tabs_promotions',
      desc: '',
      args: [],
    );
  }

  /// `Đơn hàng`
  String get helpCenter_tabs_orders {
    return Intl.message(
      'Đơn hàng',
      name: 'helpCenter_tabs_orders',
      desc: '',
      args: [],
    );
  }

  /// `Làm thế nào để đặt lịch massage?`
  String get helpCenter_faqs_q1 {
    return Intl.message(
      'Làm thế nào để đặt lịch massage?',
      name: 'helpCenter_faqs_q1',
      desc: '',
      args: [],
    );
  }

  /// `Có thể hủy hoặc thay đổi lịch đã đặt không??`
  String get helpCenter_faqs_q2 {
    return Intl.message(
      'Có thể hủy hoặc thay đổi lịch đã đặt không??',
      name: 'helpCenter_faqs_q2',
      desc: '',
      args: [],
    );
  }

  /// `Làm thế nào để thanh toán cho dịch vụ?`
  String get helpCenter_faqs_q3 {
    return Intl.message(
      'Làm thế nào để thanh toán cho dịch vụ?',
      name: 'helpCenter_faqs_q3',
      desc: '',
      args: [],
    );
  }

  /// `Có thể xem đánh giá của các nhân viên massage không?`
  String get helpCenter_faqs_q4 {
    return Intl.message(
      'Có thể xem đánh giá của các nhân viên massage không?',
      name: 'helpCenter_faqs_q4',
      desc: '',
      args: [],
    );
  }

  /// `Ứng dụng có hỗ trợ dịch vụ tại nhà không?`
  String get helpCenter_faqs_q5 {
    return Intl.message(
      'Ứng dụng có hỗ trợ dịch vụ tại nhà không?',
      name: 'helpCenter_faqs_q5',
      desc: '',
      args: [],
    );
  }

  /// `Sau khi đăng nhập, bạn chỉ cần chọn dịch vụ massage, chọn thời gian và địa điểm, và xác nhận đặt lịch.`
  String get helpCenter_faqs_a1 {
    return Intl.message(
      'Sau khi đăng nhập, bạn chỉ cần chọn dịch vụ massage, chọn thời gian và địa điểm, và xác nhận đặt lịch.',
      name: 'helpCenter_faqs_a1',
      desc: '',
      args: [],
    );
  }

  /// `Hướng dẫn nạp/rút tiền`
  String get depositWithdrawGuide_title {
    return Intl.message(
      'Hướng dẫn nạp/rút tiền',
      name: 'depositWithdrawGuide_title',
      desc: '',
      args: [],
    );
  }

  /// `Hướng dẫn nạp tiền`
  String get depositWithdrawGuide_deposit_title {
    return Intl.message(
      'Hướng dẫn nạp tiền',
      name: 'depositWithdrawGuide_deposit_title',
      desc: '',
      args: [],
    );
  }

  /// `Bước 1: Đăng nhập vào tài khoản trên ứng dụng Family Health`
  String get step1LoginToFamilyHealthApp {
    return Intl.message(
      'Bước 1: Đăng nhập vào tài khoản trên ứng dụng Family Health',
      name: 'step1LoginToFamilyHealthApp',
      desc: '',
      args: [],
    );
  }

  /// `Bước 2: Truy cập vào Ví Tiền trong mục cá nhân.`
  String get step2AccessWalletInPersonalSection {
    return Intl.message(
      'Bước 2: Truy cập vào Ví Tiền trong mục cá nhân.',
      name: 'step2AccessWalletInPersonalSection',
      desc: '',
      args: [],
    );
  }

  /// `Bước 3: Chọn Nạp Tiền.`
  String get step3SelectDepositMoney {
    return Intl.message(
      'Bước 3: Chọn Nạp Tiền.',
      name: 'step3SelectDepositMoney',
      desc: '',
      args: [],
    );
  }

  /// `Bước 4: Chọn phương thức nạp tiền (Chuyển khoản ngân hàng, Momo, ZaloPay...).`
  String get step4ChooseDepositMethod {
    return Intl.message(
      'Bước 4: Chọn phương thức nạp tiền (Chuyển khoản ngân hàng, Momo, ZaloPay...).',
      name: 'step4ChooseDepositMethod',
      desc: '',
      args: [],
    );
  }

  /// `Bước 5: Nhập số tiền muốn nạp và xác nhận thông tin.`
  String get step5EnterAmountAndConfirm {
    return Intl.message(
      'Bước 5: Nhập số tiền muốn nạp và xác nhận thông tin.',
      name: 'step5EnterAmountAndConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Bước 6: Hoàn tất nạp tiền theo hướng dẫn và chờ hệ thống xác nhận giao dịch thành công.`
  String get step6CompleteDepositAndWaitForConfirmation {
    return Intl.message(
      'Bước 6: Hoàn tất nạp tiền theo hướng dẫn và chờ hệ thống xác nhận giao dịch thành công.',
      name: 'step6CompleteDepositAndWaitForConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Hướng dẫn rút tiền`
  String get depositWithdrawGuide_withdraw_title {
    return Intl.message(
      'Hướng dẫn rút tiền',
      name: 'depositWithdrawGuide_withdraw_title',
      desc: '',
      args: [],
    );
  }

  /// `Bước 1: Đăng nhập vào tài khoản trong ứng dụng Family Health.`
  String get depositWithdrawGuide_withdraw_step1 {
    return Intl.message(
      'Bước 1: Đăng nhập vào tài khoản trong ứng dụng Family Health.',
      name: 'depositWithdrawGuide_withdraw_step1',
      desc: '',
      args: [],
    );
  }

  /// `Bước 2: Truy cập vào Ví Tiền trong mục cá nhân.`
  String get depositWithdrawGuide_withdraw_step2 {
    return Intl.message(
      'Bước 2: Truy cập vào Ví Tiền trong mục cá nhân.',
      name: 'depositWithdrawGuide_withdraw_step2',
      desc: '',
      args: [],
    );
  }

  /// `Bước 3: Chọn Rút Tiền.`
  String get depositWithdrawGuide_withdraw_step3 {
    return Intl.message(
      'Bước 3: Chọn Rút Tiền.',
      name: 'depositWithdrawGuide_withdraw_step3',
      desc: '',
      args: [],
    );
  }

  /// `Bước 4: Kiểm tra số dư hiện tại và nhập số tiền muốn rút.`
  String get depositWithdrawGuide_withdraw_step4 {
    return Intl.message(
      'Bước 4: Kiểm tra số dư hiện tại và nhập số tiền muốn rút.',
      name: 'depositWithdrawGuide_withdraw_step4',
      desc: '',
      args: [],
    );
  }

  /// `Bước 5: Chọn phương thức nhận tiền (Chuyển khoản ngân hàng).`
  String get depositWithdrawGuide_withdraw_step5 {
    return Intl.message(
      'Bước 5: Chọn phương thức nhận tiền (Chuyển khoản ngân hàng).',
      name: 'depositWithdrawGuide_withdraw_step5',
      desc: '',
      args: [],
    );
  }

  /// `Bước 6: Xác nhận thông tin và gửi yêu cầu.`
  String get depositWithdrawGuide_withdraw_step6 {
    return Intl.message(
      'Bước 6: Xác nhận thông tin và gửi yêu cầu.',
      name: 'depositWithdrawGuide_withdraw_step6',
      desc: '',
      args: [],
    );
  }

  /// `Bước 7: Chờ hệ thống xử lý và xác nhận rút tiền.`
  String get depositWithdrawGuide_withdraw_step7 {
    return Intl.message(
      'Bước 7: Chờ hệ thống xử lý và xác nhận rút tiền.',
      name: 'depositWithdrawGuide_withdraw_step7',
      desc: '',
      args: [],
    );
  }

  /// `Hướng dẫn khiếu nại`
  String get complaintGuide_title {
    return Intl.message(
      'Hướng dẫn khiếu nại',
      name: 'complaintGuide_title',
      desc: '',
      args: [],
    );
  }

  /// `Khiếu nại đơn hàng`
  String get complaintGuide_order_title {
    return Intl.message(
      'Khiếu nại đơn hàng',
      name: 'complaintGuide_order_title',
      desc: '',
      args: [],
    );
  }

  /// `Bước 1: Khách hàng đăng nhập vào ứng dụng và truy cập mục *Lịch sử đơn hàng*.`
  String get orderComplaintStep1 {
    return Intl.message(
      'Bước 1: Khách hàng đăng nhập vào ứng dụng và truy cập mục *Lịch sử đơn hàng*.',
      name: 'orderComplaintStep1',
      desc: '',
      args: [],
    );
  }

  /// `Bước 2: Tìm và chọn đơn hàng đã hoàn thành mà khách hàng muốn khiếu nại.`
  String get orderComplaintStep2 {
    return Intl.message(
      'Bước 2: Tìm và chọn đơn hàng đã hoàn thành mà khách hàng muốn khiếu nại.',
      name: 'orderComplaintStep2',
      desc: '',
      args: [],
    );
  }

  /// `Bước 3: Nhấn vào tùy chọn *Khiếu nại* trong chi tiết đơn hàng.`
  String get orderComplaintStep3 {
    return Intl.message(
      'Bước 3: Nhấn vào tùy chọn *Khiếu nại* trong chi tiết đơn hàng.',
      name: 'orderComplaintStep3',
      desc: '',
      args: [],
    );
  }

  /// `Bước 4: Chọn lý do khiếu nại.`
  String get orderComplaintStep4 {
    return Intl.message(
      'Bước 4: Chọn lý do khiếu nại.',
      name: 'orderComplaintStep4',
      desc: '',
      args: [],
    );
  }

  /// `Bước 5: Mô tả chi tiết khiếu nại và đính kèm hình ảnh (nếu có) để hỗ trợ giải quyết.`
  String get orderComplaintStep5 {
    return Intl.message(
      'Bước 5: Mô tả chi tiết khiếu nại và đính kèm hình ảnh (nếu có) để hỗ trợ giải quyết.',
      name: 'orderComplaintStep5',
      desc: '',
      args: [],
    );
  }

  /// `Bước 6: Gửi *khiếu nại* và theo dõi trong thời gian xử lý trong mục *Khiếu nại* (quản lý đơn hàng).`
  String get orderComplaintStep6 {
    return Intl.message(
      'Bước 6: Gửi *khiếu nại* và theo dõi trong thời gian xử lý trong mục *Khiếu nại* (quản lý đơn hàng).',
      name: 'orderComplaintStep6',
      desc: '',
      args: [],
    );
  }

  /// `Khiếu nại giao dịch`
  String get complaintGuide_transaction_title {
    return Intl.message(
      'Khiếu nại giao dịch',
      name: 'complaintGuide_transaction_title',
      desc: '',
      args: [],
    );
  }

  /// `Bước 1: Truy cập vào phân *Lịch sử giao dịch* trong mục *Ví Tiến*.`
  String get complaintGuide_transaction_step1 {
    return Intl.message(
      'Bước 1: Truy cập vào phân *Lịch sử giao dịch* trong mục *Ví Tiến*.',
      name: 'complaintGuide_transaction_step1',
      desc: '',
      args: [],
    );
  }

  /// `Bước 2: Tìm giao dịch mà khách hàng gặp vấn đề.`
  String get complaintGuide_transaction_step2 {
    return Intl.message(
      'Bước 2: Tìm giao dịch mà khách hàng gặp vấn đề.',
      name: 'complaintGuide_transaction_step2',
      desc: '',
      args: [],
    );
  }

  /// `Bước 3: Chọn giao dịch và nhấn vào *Khiếu nại*.`
  String get complaintGuide_transaction_step3 {
    return Intl.message(
      'Bước 3: Chọn giao dịch và nhấn vào *Khiếu nại*.',
      name: 'complaintGuide_transaction_step3',
      desc: '',
      args: [],
    );
  }

  /// `Bước 4: Điền lý do khiếu nại.`
  String get complaintGuide_transaction_step4 {
    return Intl.message(
      'Bước 4: Điền lý do khiếu nại.',
      name: 'complaintGuide_transaction_step4',
      desc: '',
      args: [],
    );
  }

  /// `Bước 5: Đính kèm bằng chứng (hình ảnh).`
  String get complaintGuide_transaction_step5 {
    return Intl.message(
      'Bước 5: Đính kèm bằng chứng (hình ảnh).',
      name: 'complaintGuide_transaction_step5',
      desc: '',
      args: [],
    );
  }

  /// `Bước 6: Gửi khiếu nại và theo dõi quá trình xử lý trong mục *Lịch sử khiếu nại*.`
  String get complaintGuide_transaction_step6 {
    return Intl.message(
      'Bước 6: Gửi khiếu nại và theo dõi quá trình xử lý trong mục *Lịch sử khiếu nại*.',
      name: 'complaintGuide_transaction_step6',
      desc: '',
      args: [],
    );
  }

  /// `Hướng dẫn quản lý ví hoa hồng`
  String get invoiceManagementGuide_title {
    return Intl.message(
      'Hướng dẫn quản lý ví hoa hồng',
      name: 'invoiceManagementGuide_title',
      desc: '',
      args: [],
    );
  }

  /// `Bước 1: Vào mục *Ví Hoa Hồng* trên tài khoản.`
  String get invoiceManagementGuide_step1 {
    return Intl.message(
      'Bước 1: Vào mục *Ví Hoa Hồng* trên tài khoản.',
      name: 'invoiceManagementGuide_step1',
      desc: '',
      args: [],
    );
  }

  /// `Bước 2: Xem số dư hoa hồng đã tích lũy.`
  String get invoiceManagementGuide_step2 {
    return Intl.message(
      'Bước 2: Xem số dư hoa hồng đã tích lũy.',
      name: 'invoiceManagementGuide_step2',
      desc: '',
      args: [],
    );
  }

  /// `Bước 3: Nếu muốn rút hoa hồng, chọn Rút Tiền, nhập số tiền muốn rút và xác nhận nhu cầu rút tiền thông thường.`
  String get invoiceManagementGuide_step3 {
    return Intl.message(
      'Bước 3: Nếu muốn rút hoa hồng, chọn Rút Tiền, nhập số tiền muốn rút và xác nhận nhu cầu rút tiền thông thường.',
      name: 'invoiceManagementGuide_step3',
      desc: '',
      args: [],
    );
  }

  /// `Bước 4: Kiểm tra và theo dõi đơn trạng thái giao dịch rút, hoặc trong mục Lịch Sử Rút Tiền ví hoa hồng.`
  String get invoiceManagementGuide_step4 {
    return Intl.message(
      'Bước 4: Kiểm tra và theo dõi đơn trạng thái giao dịch rút, hoặc trong mục Lịch Sử Rút Tiền ví hoa hồng.',
      name: 'invoiceManagementGuide_step4',
      desc: '',
      args: [],
    );
  }

  /// `Notification`
  String get notificationTitle {
    return Intl.message(
      'Notification',
      name: 'notificationTitle',
      desc: '',
      args: [],
    );
  }

  /// `new notification`
  String get newNotification {
    return Intl.message(
      'new notification',
      name: 'newNotification',
      desc: '',
      args: [],
    );
  }

  /// `Mark as read`
  String get markIsRead {
    return Intl.message(
      'Mark as read',
      name: 'markIsRead',
      desc: '',
      args: [],
    );
  }

  /// `Payment issue`
  String get paymentIssue {
    return Intl.message(
      'Payment issue',
      name: 'paymentIssue',
      desc: '',
      args: [],
    );
  }

  /// `Transfer failed`
  String get transferFailed {
    return Intl.message(
      'Transfer failed',
      name: 'transferFailed',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect amount`
  String get incorrectAmount {
    return Intl.message(
      'Incorrect amount',
      name: 'incorrectAmount',
      desc: '',
      args: [],
    );
  }

  /// `Duplicate transaction`
  String get duplicateTransaction {
    return Intl.message(
      'Duplicate transaction',
      name: 'duplicateTransaction',
      desc: '',
      args: [],
    );
  }

  /// `Technical issue`
  String get technicalIssue {
    return Intl.message(
      'Technical issue',
      name: 'technicalIssue',
      desc: '',
      args: [],
    );
  }

  /// `Staff issue`
  String get staffIssue {
    return Intl.message(
      'Staff issue',
      name: 'staffIssue',
      desc: '',
      args: [],
    );
  }

  /// `Service quality`
  String get serviceQuality {
    return Intl.message(
      'Service quality',
      name: 'serviceQuality',
      desc: '',
      args: [],
    );
  }

  /// `Payment problem`
  String get paymentProblem {
    return Intl.message(
      'Payment problem',
      name: 'paymentProblem',
      desc: '',
      args: [],
    );
  }

  /// `Technical problem`
  String get technicalProblem {
    return Intl.message(
      'Technical problem',
      name: 'technicalProblem',
      desc: '',
      args: [],
    );
  }

  /// `Vòng quay may mắn`
  String get luckyRotation {
    return Intl.message(
      'Vòng quay may mắn',
      name: 'luckyRotation',
      desc: '',
      args: [],
    );
  }

  /// `Chính sách hoa hồng`
  String get comissionPolicy {
    return Intl.message(
      'Chính sách hoa hồng',
      name: 'comissionPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Số điện thoại/Email`
  String get phoneNumberEmail {
    return Intl.message(
      'Số điện thoại/Email',
      name: 'phoneNumberEmail',
      desc: '',
      args: [],
    );
  }

  /// `Số điện thoại hoặc Email không hợp lệ. Vui lòng nhập lại`
  String get invalidUsername {
    return Intl.message(
      'Số điện thoại hoặc Email không hợp lệ. Vui lòng nhập lại',
      name: 'invalidUsername',
      desc: '',
      args: [],
    );
  }

  /// `Số sao`
  String get starCount {
    return Intl.message(
      'Số sao',
      name: 'starCount',
      desc: '',
      args: [],
    );
  }

  /// `Phản hồi`
  String get responseStatus {
    return Intl.message(
      'Phản hồi',
      name: 'responseStatus',
      desc: '',
      args: [],
    );
  }

  /// `Đã phản hồi`
  String get alreadyResponded {
    return Intl.message(
      'Đã phản hồi',
      name: 'alreadyResponded',
      desc: '',
      args: [],
    );
  }

  /// `Chưa phản hồi`
  String get notYetResponded {
    return Intl.message(
      'Chưa phản hồi',
      name: 'notYetResponded',
      desc: '',
      args: [],
    );
  }

  /// `Chọn thời gian`
  String get chooseTime {
    return Intl.message(
      'Chọn thời gian',
      name: 'chooseTime',
      desc: '',
      args: [],
    );
  }

  /// `Sử dụng vị trí hiện tại`
  String get useCurrentLocation {
    return Intl.message(
      'Sử dụng vị trí hiện tại',
      name: 'useCurrentLocation',
      desc: '',
      args: [],
    );
  }

  /// `Bạn chưa bật định vị`
  String get cannotGetCurrentLocation {
    return Intl.message(
      'Bạn chưa bật định vị',
      name: 'cannotGetCurrentLocation',
      desc: '',
      args: [],
    );
  }

  /// `Cho phép dùng vị trí của bạn`
  String get locationPermissionTitle {
    return Intl.message(
      'Cho phép dùng vị trí của bạn',
      name: 'locationPermissionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Ứng dụng cần vị trí của bạn để tính khoảng cách. Chỉ KTV trong bán kính {radius} mới được hiển thị đơn hàng.`
  String locationPermissionDescription(String radius) {
    return Intl.message(
      'Ứng dụng cần vị trí của bạn để tính khoảng cách. Chỉ KTV trong bán kính $radius mới được hiển thị đơn hàng.',
      name: 'locationPermissionDescription',
      desc: 'Mô tả vì sao cần vị trí, có tham số bán kính',
      args: [radius],
    );
  }

  /// `Cho phép truy cập vị trí`
  String get allowLocationAccess {
    return Intl.message(
      'Cho phép truy cập vị trí',
      name: 'allowLocationAccess',
      desc: '',
      args: [],
    );
  }

  /// `Bạn đang BẬT chế độ nhận tour`
  String get receiveTourOnStatus {
    return Intl.message(
      'Bạn đang BẬT chế độ nhận tour',
      name: 'receiveTourOnStatus',
      desc: '',
      args: [],
    );
  }

  /// `Bạn đang TẮT chế độ nhận tour`
  String get receiveTourOffStatus {
    return Intl.message(
      'Bạn đang TẮT chế độ nhận tour',
      name: 'receiveTourOffStatus',
      desc: '',
      args: [],
    );
  }

  /// `Đang bật...`
  String get turningOn {
    return Intl.message(
      'Đang bật...',
      name: 'turningOn',
      desc: '',
      args: [],
    );
  }

  /// `Bật Nhận tour`
  String get turnOnReceiveTour {
    return Intl.message(
      'Bật Nhận tour',
      name: 'turnOnReceiveTour',
      desc: '',
      args: [],
    );
  }

  /// `Đang tắt...`
  String get turningOff {
    return Intl.message(
      'Đang tắt...',
      name: 'turningOff',
      desc: '',
      args: [],
    );
  }

  /// `Tắt Nhận tour`
  String get turnOffReceiveTour {
    return Intl.message(
      'Tắt Nhận tour',
      name: 'turnOffReceiveTour',
      desc: '',
      args: [],
    );
  }

  /// `Hoa hồng giới thiệu kỹ thuật viên theo cấp`
  String get referralBonusTechnicianByLevel {
    return Intl.message(
      'Hoa hồng giới thiệu kỹ thuật viên theo cấp',
      name: 'referralBonusTechnicianByLevel',
      desc: '',
      args: [],
    );
  }

  /// `Sử dụng ngay`
  String get now {
    return Intl.message(
      'Sử dụng ngay',
      name: 'now',
      desc: '',
      args: [],
    );
  }

  /// `Chỉnh sửa`
  String get edit {
    return Intl.message(
      'Chỉnh sửa',
      name: 'edit',
      desc: '',
      args: [],
    );
  }

  /// `Kỹ thuật viên thực hiện`
  String get technicianImplemented {
    return Intl.message(
      'Kỹ thuật viên thực hiện',
      name: 'technicianImplemented',
      desc: '',
      args: [],
    );
  }

  /// `Vui lòng nhập Kỹ Thuật Viên`
  String get pleaseEnterTheTechnician {
    return Intl.message(
      'Vui lòng nhập Kỹ Thuật Viên',
      name: 'pleaseEnterTheTechnician',
      desc: '',
      args: [],
    );
  }

  /// `KTV bạn chọn hiện đang ở xa vị trí của bạn. Vui lòng chọn lại KTV.`
  String get technicianTooFarMessage {
    return Intl.message(
      'KTV bạn chọn hiện đang ở xa vị trí của bạn. Vui lòng chọn lại KTV.',
      name: 'technicianTooFarMessage',
      desc: '',
      args: [],
    );
  }

  /// `KTV bạn chọn hiện đang bận. Vui lòng chọn lại KTV.`
  String get technicianBusyMessage {
    return Intl.message(
      'KTV bạn chọn hiện đang bận. Vui lòng chọn lại KTV.',
      name: 'technicianBusyMessage',
      desc: '',
      args: [],
    );
  }

  /// `Chọn lại KTV`
  String get selectTechnicianAgain {
    return Intl.message(
      'Chọn lại KTV',
      name: 'selectTechnicianAgain',
      desc: '',
      args: [],
    );
  }

  /// `Thêm địa chỉ`
  String get addAddress {
    return Intl.message(
      'Thêm địa chỉ',
      name: 'addAddress',
      desc: '',
      args: [],
    );
  }

  /// `Nhập địa chỉ nơi bạn muốn KTV đến chăm sóc.\nSau khi lưu, bạn có thể tiếp tục đặt ngay.`
  String get enterAddressInstruction {
    return Intl.message(
      'Nhập địa chỉ nơi bạn muốn KTV đến chăm sóc.\nSau khi lưu, bạn có thể tiếp tục đặt ngay.',
      name: 'enterAddressInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Bạn đang có *{count} đơn hàng* đang chờ!`
  String technicianPendingOrdersBanner(int count) {
    return Intl.message(
      'Bạn đang có *$count đơn hàng* đang chờ!',
      name: 'technicianPendingOrdersBanner',
      desc:
          'Banner nổi báo KTV có bao nhiêu đơn đang chờ (UIRichText có markdown *)',
      args: [count],
    );
  }

  /// `Xem ngay!`
  String get viewNow {
    return Intl.message(
      'Xem ngay!',
      name: 'viewNow',
      desc: '',
      args: [],
    );
  }

  /// `Có đơn mới!`
  String get newOrdersTitle {
    return Intl.message(
      'Có đơn mới!',
      name: 'newOrdersTitle',
      desc: '',
      args: [],
    );
  }

  /// `Bạn có *{count} đơn hàng mới*!`
  String newOrdersCountBanner(int count) {
    return Intl.message(
      'Bạn có *$count đơn hàng mới*!',
      name: 'newOrdersCountBanner',
      desc: 'Dòng rich text hiển thị số đơn mới',
      args: [count],
    );
  }

  /// `Không thể tải đơn mới. Vui lòng thử lại.`
  String get newOrdersError {
    return Intl.message(
      'Không thể tải đơn mới. Vui lòng thử lại.',
      name: 'newOrdersError',
      desc: '',
      args: [],
    );
  }

  /// `Thử lại`
  String get retry {
    return Intl.message(
      'Thử lại',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `Để sau`
  String get seeLater {
    return Intl.message(
      'Để sau',
      name: 'seeLater',
      desc: '',
      args: [],
    );
  }

  /// `Xem đơn hàng`
  String get viewOrders {
    return Intl.message(
      'Xem đơn hàng',
      name: 'viewOrders',
      desc: '',
      args: [],
    );
  }

  /// `Thời gian bạn chọn hiện đang ở quá khứ. Vui lòng chọn thời gian từ tương lai.`
  String get timeTooFarMessage {
    return Intl.message(
      'Thời gian bạn chọn hiện đang ở quá khứ. Vui lòng chọn thời gian từ tương lai.',
      name: 'timeTooFarMessage',
      desc: '',
      args: [],
    );
  }

  /// `Chọn lại thời gian`
  String get selectTimeAgain {
    return Intl.message(
      'Chọn lại thời gian',
      name: 'selectTimeAgain',
      desc: '',
      args: [],
    );
  }

  /// `Thêm vào giỏ hàng`
  String get addToCartItem {
    return Intl.message(
      'Thêm vào giỏ hàng',
      name: 'addToCartItem',
      desc: '',
      args: [],
    );
  }

  /// `Chưa có thông báo nào!`
  String get notificationEmptyTitle {
    return Intl.message(
      'Chưa có thông báo nào!',
      name: 'notificationEmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Hiện tại chưa có thông báo nào!`
  String get notificationEmptySubtitle {
    return Intl.message(
      'Hiện tại chưa có thông báo nào!',
      name: 'notificationEmptySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Thời gian còn lại`
  String get remainingTime {
    return Intl.message(
      'Thời gian còn lại',
      name: 'remainingTime',
      desc: '',
      args: [],
    );
  }

  /// `Vui lòng chọn gói trong combo trước`
  String get pleaseChooseThePackageInTheCombo {
    return Intl.message(
      'Vui lòng chọn gói trong combo trước',
      name: 'pleaseChooseThePackageInTheCombo',
      desc: '',
      args: [],
    );
  }

  /// `Chờ thanh toán`
  String get pendingPayment {
    return Intl.message(
      'Chờ thanh toán',
      name: 'pendingPayment',
      desc: '',
      args: [],
    );
  }

  /// `Chi tiết khiếu nại`
  String get complainDetailTitle {
    return Intl.message(
      'Chi tiết khiếu nại',
      name: 'complainDetailTitle',
      desc: '',
      args: [],
    );
  }

  /// `Không tìm thấy thông tin khiếu nại`
  String get complainNotFound {
    return Intl.message(
      'Không tìm thấy thông tin khiếu nại',
      name: 'complainNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Khiếu nại đã được xử lý`
  String get complainProcessedMessage {
    return Intl.message(
      'Khiếu nại đã được xử lý',
      name: 'complainProcessedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Khởi tạo yêu cầu`
  String get complainRequestInitialized {
    return Intl.message(
      'Khởi tạo yêu cầu',
      name: 'complainRequestInitialized',
      desc: '',
      args: [],
    );
  }

  /// `Hoàn tiền thành công`
  String get complainRefundCompleted {
    return Intl.message(
      'Hoàn tiền thành công',
      name: 'complainRefundCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Chưa hoàn tiền`
  String get complainRefundNotCompleted {
    return Intl.message(
      'Chưa hoàn tiền',
      name: 'complainRefundNotCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Tổng tiền hoàn`
  String get complainTotalRefundAmount {
    return Intl.message(
      'Tổng tiền hoàn',
      name: 'complainTotalRefundAmount',
      desc: '',
      args: [],
    );
  }

  /// `Lý do`
  String get complainReason {
    return Intl.message(
      'Lý do',
      name: 'complainReason',
      desc: '',
      args: [],
    );
  }

  /// `Mô tả`
  String get complainDescription {
    return Intl.message(
      'Mô tả',
      name: 'complainDescription',
      desc: '',
      args: [],
    );
  }

  /// `Hình thức trả`
  String get complainReturnMethod {
    return Intl.message(
      'Hình thức trả',
      name: 'complainReturnMethod',
      desc: '',
      args: [],
    );
  }

  /// `Chi tiết yêu cầu`
  String get complainRequestDetails {
    return Intl.message(
      'Chi tiết yêu cầu',
      name: 'complainRequestDetails',
      desc: '',
      args: [],
    );
  }

  /// `Phương thức hoàn tiền`
  String get complainRefundMethod {
    return Intl.message(
      'Phương thức hoàn tiền',
      name: 'complainRefundMethod',
      desc: '',
      args: [],
    );
  }

  /// `Ngày xử lý`
  String get complainProcessingDate {
    return Intl.message(
      'Ngày xử lý',
      name: 'complainProcessingDate',
      desc: '',
      args: [],
    );
  }

  /// `Mã đơn hàng`
  String get complainOrderCode {
    return Intl.message(
      'Mã đơn hàng',
      name: 'complainOrderCode',
      desc: '',
      args: [],
    );
  }

  /// `Mã giao dịch`
  String get complainTransactionCode {
    return Intl.message(
      'Mã giao dịch',
      name: 'complainTransactionCode',
      desc: '',
      args: [],
    );
  }

  /// `Đã sao chép mã khiếu nại`
  String get complainCopiedCode {
    return Intl.message(
      'Đã sao chép mã khiếu nại',
      name: 'complainCopiedCode',
      desc: '',
      args: [],
    );
  }

  /// `-`
  String get complainPlaceholderDash {
    return Intl.message(
      '-',
      name: 'complainPlaceholderDash',
      desc: '',
      args: [],
    );
  }

  /// `Trải nghiệm của bạn`
  String get yourExperience {
    return Intl.message(
      'Trải nghiệm của bạn',
      name: 'yourExperience',
      desc: '',
      args: [],
    );
  }

  /// `Nhận xét`
  String get comment {
    return Intl.message(
      'Nhận xét',
      name: 'comment',
      desc: '',
      args: [],
    );
  }

  /// `Đánh giá`
  String get submitReview {
    return Intl.message(
      'Đánh giá',
      name: 'submitReview',
      desc: '',
      args: [],
    );
  }

  /// `Vui lòng đánh giá ít nhất 1 mục`
  String get pleaseRateAtLeastOne {
    return Intl.message(
      'Vui lòng đánh giá ít nhất 1 mục',
      name: 'pleaseRateAtLeastOne',
      desc: '',
      args: [],
    );
  }

  /// `Lịch sử sử dụng`
  String get usageHistory {
    return Intl.message(
      'Lịch sử sử dụng',
      name: 'usageHistory',
      desc: '',
      args: [],
    );
  }

  /// `Chưa có lịch sử sử dụng`
  String get noUsageHistory {
    return Intl.message(
      'Chưa có lịch sử sử dụng',
      name: 'noUsageHistory',
      desc: '',
      args: [],
    );
  }

  /// `Ngày sử dụng`
  String get usageDate {
    return Intl.message(
      'Ngày sử dụng',
      name: 'usageDate',
      desc: '',
      args: [],
    );
  }

  /// `Lần sử dụng`
  String get timesUsed {
    return Intl.message(
      'Lần sử dụng',
      name: 'timesUsed',
      desc: '',
      args: [],
    );
  }

  /// `Dịch vụ sử dụng`
  String get serviceUsed {
    return Intl.message(
      'Dịch vụ sử dụng',
      name: 'serviceUsed',
      desc: '',
      args: [],
    );
  }

  /// `Expiry: Not Available`
  String get expireDate {
    return Intl.message(
      'Expiry: Not Available',
      name: 'expireDate',
      desc: '',
      args: [],
    );
  }

  /// `Usage validity: {days} days`
  String expireDateUsage(int days) {
    return Intl.message(
      'Usage validity: $days days',
      name: 'expireDateUsage',
      desc: 'Expire date usage duration in days',
      args: [days],
    );
  }

  /// `Expiry: Not Available`
  String get expireDateNone {
    return Intl.message(
      'Expiry: Not Available',
      name: 'expireDateNone',
      desc: '',
      args: [],
    );
  }

  /// `Activated`
  String get comboStatusActivated {
    return Intl.message(
      'Activated',
      name: 'comboStatusActivated',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get comboStatusPending {
    return Intl.message(
      'Pending',
      name: 'comboStatusPending',
      desc: '',
      args: [],
    );
  }

  /// `Declined`
  String get comboStatusDeclined {
    return Intl.message(
      'Declined',
      name: 'comboStatusDeclined',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get comboStatusCompleted {
    return Intl.message(
      'Completed',
      name: 'comboStatusCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Cancelled`
  String get comboStatusCancelled {
    return Intl.message(
      'Cancelled',
      name: 'comboStatusCancelled',
      desc: '',
      args: [],
    );
  }

  /// `{time}p x {times} times used`
  String usageTimesFormat(int time, int times) {
    return Intl.message(
      '${time}p x $times times used',
      name: 'usageTimesFormat',
      desc: 'Format for usage time and number of times',
      args: [time, times],
    );
  }

  /// `times`
  String get timesLabel {
    return Intl.message(
      'times',
      name: 'timesLabel',
      desc: '',
      args: [],
    );
  }

  /// `Gift {count} times`
  String bonusGiftFormat(int count) {
    return Intl.message(
      'Gift $count times',
      name: 'bonusGiftFormat',
      desc: 'Format for bonus gift times',
      args: [count],
    );
  }

  /// `{title} x {count} times`
  String comboTitleFormat(String title, int count) {
    return Intl.message(
      '$title x $count times',
      name: 'comboTitleFormat',
      desc: 'Format for combo title with count',
      args: [title, count],
    );
  }

  /// `{service} – {title} x {count} times`
  String comboServiceTitleFormat(String service, String title, int count) {
    return Intl.message(
      '$service – $title x $count times',
      name: 'comboServiceTitleFormat',
      desc: 'Format for combo title with service and count',
      args: [service, title, count],
    );
  }

  /// `Đã lưu mã QR vào thư viện ảnh!`
  String get saveQRImageSuccess {
    return Intl.message(
      'Đã lưu mã QR vào thư viện ảnh!',
      name: 'saveQRImageSuccess',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'vi'),
      Locale.fromSubtags(languageCode: 'zh'),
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
