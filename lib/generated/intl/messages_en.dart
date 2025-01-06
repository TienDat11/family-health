// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(distance, price) =>
      "For technicians more than ${distance} away, an additional charge of ${price} will be applied";

  static String m1(percent) =>
      "For pre-orders (more than 3 days ahead of the current date), a deposit of ${percent} on the total payment is required.";

  static String m2(tel03) =>
      "Enter the OTP Code sent to your phone number\n******${tel03} to register.";

  static String m3(field) => "Please enter ${field}.";

  static String m4(numOfItems) => "${numOfItems} used";

  static String m5(time) => "${time} minutes:";

  static String m6(numOfReviews) => "${numOfReviews} reviews";

  static String m7(numOfServices) => "${numOfServices} services";

  static String m8(field) => "Sent ${field}";

  static String m9(field) => "Sent ${field} hours ago";

  static String m10(field) => "Sent ${field} minutes ago";

  static String m11(numOfMoney) => "${numOfMoney} đ";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "account": MessageLookupByLibrary.simpleMessage("Account"),
        "accountSettings":
            MessageLookupByLibrary.simpleMessage("Account Settings"),
        "accumulatedPoints":
            MessageLookupByLibrary.simpleMessage("Accumulated Points"),
        "active": MessageLookupByLibrary.simpleMessage("Active"),
        "addNewAddress":
            MessageLookupByLibrary.simpleMessage("Add New Address"),
        "addNewConfirm":
            MessageLookupByLibrary.simpleMessage("Confirm Addition"),
        "addNewPaymentMethod":
            MessageLookupByLibrary.simpleMessage("Add Payment Method"),
        "additionalChargeFree": m0,
        "address": MessageLookupByLibrary.simpleMessage("Address"),
        "all": MessageLookupByLibrary.simpleMessage("All"),
        "alreadyHaveAnAccount":
            MessageLookupByLibrary.simpleMessage("Already have an account?"),
        "apply": MessageLookupByLibrary.simpleMessage("Apply"),
        "areUSureCancelOrder": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to cancel this order?"),
        "back": MessageLookupByLibrary.simpleMessage("Back"),
        "backToHome": MessageLookupByLibrary.simpleMessage("Back to Home"),
        "bank": MessageLookupByLibrary.simpleMessage("Bank"),
        "birthday": MessageLookupByLibrary.simpleMessage("Birthday"),
        "cancelOrder": MessageLookupByLibrary.simpleMessage("Cancel Order"),
        "cancelOrderForm": MessageLookupByLibrary.simpleMessage("Cancel Order"),
        "cancelOrderReason":
            MessageLookupByLibrary.simpleMessage("Reason for Cancellation"),
        "cancelOrderSucceed": MessageLookupByLibrary.simpleMessage(
            "You have successfully canceled this order!\nThe amount paid will be refunded to your Family Health wallet within 24 working hours!"),
        "cancelled": MessageLookupByLibrary.simpleMessage("Cancelled"),
        "cardAccountNumber":
            MessageLookupByLibrary.simpleMessage("Account Number"),
        "cardholderName":
            MessageLookupByLibrary.simpleMessage("Cardholder Name"),
        "cart": MessageLookupByLibrary.simpleMessage("Cart"),
        "cashPayment": MessageLookupByLibrary.simpleMessage("Cash Payment"),
        "changeCoupon": MessageLookupByLibrary.simpleMessage(
            "Need to Change Service/Coupon"),
        "changePaymentMethod":
            MessageLookupByLibrary.simpleMessage("Change Payment Method"),
        "changedPasswordSucceed": MessageLookupByLibrary.simpleMessage(
            "You have successfully changed your password!\nLog in to use the service."),
        "chat": MessageLookupByLibrary.simpleMessage("Chat"),
        "chatWithKTV":
            MessageLookupByLibrary.simpleMessage("Chat with Technician"),
        "choose": MessageLookupByLibrary.simpleMessage("Choose"),
        "choosePaymentMethod":
            MessageLookupByLibrary.simpleMessage("Choose Payment Method"),
        "citizenIdHint": MessageLookupByLibrary.simpleMessage(
            "Please upload 2 images of the front and back of your Citizen ID card."),
        "citizenIdImage":
            MessageLookupByLibrary.simpleMessage("Citizen ID Image"),
        "cityOfWork": MessageLookupByLibrary.simpleMessage("City of Work"),
        "clearAllFilter": MessageLookupByLibrary.simpleMessage("Clear All"),
        "client": MessageLookupByLibrary.simpleMessage("Client"),
        "collaborator": MessageLookupByLibrary.simpleMessage("Collaborator"),
        "commissionPolicy":
            MessageLookupByLibrary.simpleMessage("Commission Policy"),
        "complainAboutOrder":
            MessageLookupByLibrary.simpleMessage("Complain About This Order"),
        "completed": MessageLookupByLibrary.simpleMessage("Completed"),
        "completedOrder":
            MessageLookupByLibrary.simpleMessage("Order Completed"),
        "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
        "confirmCancelOrder":
            MessageLookupByLibrary.simpleMessage("Confirm Order Cancellation"),
        "confirmDeleteConversationDescription":
            MessageLookupByLibrary.simpleMessage(
                "Are you sure you want to delete this conversation?"),
        "confirmDeleteConversationTitle":
            MessageLookupByLibrary.simpleMessage("Delete conversation"),
        "confirmOTPCode":
            MessageLookupByLibrary.simpleMessage("Confirm OTP Code"),
        "confirmPassword":
            MessageLookupByLibrary.simpleMessage("Confirm Password"),
        "confirmPayment": MessageLookupByLibrary.simpleMessage("Confirm Order"),
        "continuation": MessageLookupByLibrary.simpleMessage("Continue"),
        "continueCancelOrder": MessageLookupByLibrary.simpleMessage("Continue"),
        "currentAddress":
            MessageLookupByLibrary.simpleMessage("Current Address"),
        "customerReview":
            MessageLookupByLibrary.simpleMessage("Customer Reviews"),
        "delete": MessageLookupByLibrary.simpleMessage("Delete"),
        "deleteAddress": MessageLookupByLibrary.simpleMessage("Delete Address"),
        "depositForPreOrder": m1,
        "description": MessageLookupByLibrary.simpleMessage("Description"),
        "didNotReceiveTheOTPCode": MessageLookupByLibrary.simpleMessage(
            "Didn\'t receive the OTP code?"),
        "districtOfWork":
            MessageLookupByLibrary.simpleMessage("District of Work"),
        "dontHaveAnAccount":
            MessageLookupByLibrary.simpleMessage("Don\'t have an account?"),
        "dontWannaUseService": MessageLookupByLibrary.simpleMessage(
            "Don\'t Want to Use This Service Anymore"),
        "email": MessageLookupByLibrary.simpleMessage("Email"),
        "enterMessage": MessageLookupByLibrary.simpleMessage("Enter message"),
        "enterTheCorrectOTPCode": MessageLookupByLibrary.simpleMessage(
            "You have successfully verified the OTP.\n Log in to use the service."),
        "enterTheOTPCode": m2,
        "enterYourPhoneNumberToReceiveCode": MessageLookupByLibrary.simpleMessage(
            "Enter your registered phone number below to receive the OTP for password reset."),
        "errorEmpty": m3,
        "expertise": MessageLookupByLibrary.simpleMessage("Expertise"),
        "familyHealthWallet":
            MessageLookupByLibrary.simpleMessage("Family Health Wallet"),
        "filter": MessageLookupByLibrary.simpleMessage("Filter"),
        "forgotPassword":
            MessageLookupByLibrary.simpleMessage("Forgot Password?"),
        "forgotYourPassword":
            MessageLookupByLibrary.simpleMessage("Forgot your password?"),
        "friday": MessageLookupByLibrary.simpleMessage("Friday"),
        "fullName": MessageLookupByLibrary.simpleMessage("Full Name"),
        "gender": MessageLookupByLibrary.simpleMessage("Gender"),
        "goBack": MessageLookupByLibrary.simpleMessage("Go back"),
        "helloWorld": MessageLookupByLibrary.simpleMessage("Hello World!"),
        "home": MessageLookupByLibrary.simpleMessage("Home"),
        "inProgress": MessageLookupByLibrary.simpleMessage("In Progress"),
        "infoNContact":
            MessageLookupByLibrary.simpleMessage("Information & Contact"),
        "invalidCredentials": MessageLookupByLibrary.simpleMessage(
            "Incorrect username or password."),
        "invalidEmail": MessageLookupByLibrary.simpleMessage(
            "Invalid email. Please re-enter."),
        "invalidPassword": MessageLookupByLibrary.simpleMessage(
            "Password must be at least 8 characters, including uppercase letters, numbers and special characters."),
        "invalidPhone": MessageLookupByLibrary.simpleMessage(
            "Invalid phone number. Please re-enter."),
        "login": MessageLookupByLibrary.simpleMessage("Login"),
        "loginNow": MessageLookupByLibrary.simpleMessage("Log in now"),
        "logout": MessageLookupByLibrary.simpleMessage("Logout"),
        "luckyDrawTitle": MessageLookupByLibrary.simpleMessage("Lucky Spin"),
        "luckyNumberManagement":
            MessageLookupByLibrary.simpleMessage("Lucky Number Management"),
        "messages": MessageLookupByLibrary.simpleMessage("Messages"),
        "monday": MessageLookupByLibrary.simpleMessage("Monday"),
        "monthlyCombo":
            MessageLookupByLibrary.simpleMessage("Your Monthly Combo"),
        "newPassword": MessageLookupByLibrary.simpleMessage("New Password"),
        "notHaveAddressNPleaseAddNewOne": MessageLookupByLibrary.simpleMessage(
            "You haven\'t added any addresses.\nPlease add a new one!"),
        "note": MessageLookupByLibrary.simpleMessage("Note:"),
        "noteOne": MessageLookupByLibrary.simpleMessage(
            "Do not upload revealing images. The images should be clear, well-lit, and professional."),
        "noteTwo": MessageLookupByLibrary.simpleMessage(
            "Do not upload revealing images. The images should be clear, well-lit, and professional."),
        "numOfItemsUsed": m4,
        "numOfMinutes": m5,
        "numOfReviews": m6,
        "numOfSelectedServices": m7,
        "onlyFrom": MessageLookupByLibrary.simpleMessage("Only from"),
        "or": MessageLookupByLibrary.simpleMessage("Or sign in with"),
        "orderCode": MessageLookupByLibrary.simpleMessage("Order Code"),
        "orderConfirm":
            MessageLookupByLibrary.simpleMessage("Order Confirmation"),
        "orderDetail": MessageLookupByLibrary.simpleMessage("Order Details"),
        "orderInfo": MessageLookupByLibrary.simpleMessage("Order Information"),
        "orderJourney": MessageLookupByLibrary.simpleMessage("Order Journey"),
        "orderManagement":
            MessageLookupByLibrary.simpleMessage("Order Management"),
        "orderTime": MessageLookupByLibrary.simpleMessage("Order Time"),
        "ordered": MessageLookupByLibrary.simpleMessage("Ordered"),
        "orders": MessageLookupByLibrary.simpleMessage("Orders"),
        "other": MessageLookupByLibrary.simpleMessage("Other"),
        "password": MessageLookupByLibrary.simpleMessage("Password"),
        "passwordNotMatching": MessageLookupByLibrary.simpleMessage(
            "Password and confirm password do not match."),
        "pay": MessageLookupByLibrary.simpleMessage("Pay"),
        "payAfterUsingTheService":
            MessageLookupByLibrary.simpleMessage("Pay After Using the Service"),
        "paymentDetail":
            MessageLookupByLibrary.simpleMessage("Payment Details"),
        "paymentInAdvanceRequired":
            MessageLookupByLibrary.simpleMessage("Payment in advance required"),
        "paymentManagement":
            MessageLookupByLibrary.simpleMessage("Payment Management"),
        "paymentMethod": MessageLookupByLibrary.simpleMessage("Payment Method"),
        "personalImageWarning": MessageLookupByLibrary.simpleMessage(
            "Please add at least 2 images"),
        "personalImages":
            MessageLookupByLibrary.simpleMessage("Add Personal Images"),
        "personalNSecurity":
            MessageLookupByLibrary.simpleMessage("Personal & Security"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
        "pleaseEntering": MessageLookupByLibrary.simpleMessage("Please enter"),
        "pleaseReEnterTheNewPassword": MessageLookupByLibrary.simpleMessage(
            "Please re-enter the new password for your account!"),
        "prepare": MessageLookupByLibrary.simpleMessage("In prepare"),
        "priceList": MessageLookupByLibrary.simpleMessage("Price List"),
        "profile": MessageLookupByLibrary.simpleMessage("Profile"),
        "promotion": MessageLookupByLibrary.simpleMessage("Promotion"),
        "promotionPrice": MessageLookupByLibrary.simpleMessage("Promotion"),
        "qrCode": MessageLookupByLibrary.simpleMessage("QR Code"),
        "qrCodeManagement":
            MessageLookupByLibrary.simpleMessage("Personal QR Code Management"),
        "reOrder": MessageLookupByLibrary.simpleMessage("Reorder"),
        "reasonDetail":
            MessageLookupByLibrary.simpleMessage("Details of the Issue"),
        "received": MessageLookupByLibrary.simpleMessage("Received"),
        "referralCode":
            MessageLookupByLibrary.simpleMessage("Referral Code (if any)"),
        "register": MessageLookupByLibrary.simpleMessage("Register"),
        "registration": MessageLookupByLibrary.simpleMessage("REGISTRATION"),
        "resendCodeNow":
            MessageLookupByLibrary.simpleMessage("Resend code now!"),
        "resetPassword": MessageLookupByLibrary.simpleMessage("Reset Password"),
        "reviewed": MessageLookupByLibrary.simpleMessage("Reviewed"),
        "saturday": MessageLookupByLibrary.simpleMessage("Saturday"),
        "save": MessageLookupByLibrary.simpleMessage("Save"),
        "saveEdit": MessageLookupByLibrary.simpleMessage("Save Edit"),
        "saved": MessageLookupByLibrary.simpleMessage("Saved"),
        "savingTitle":
            MessageLookupByLibrary.simpleMessage("Small Savings Add Up"),
        "search": MessageLookupByLibrary.simpleMessage("Search"),
        "seeMoreComments":
            MessageLookupByLibrary.simpleMessage("See More Comments"),
        "selectCalendar":
            MessageLookupByLibrary.simpleMessage("Select Calendar"),
        "selectPromotion":
            MessageLookupByLibrary.simpleMessage("Select Promotion"),
        "selected": MessageLookupByLibrary.simpleMessage("Selected"),
        "sendYourInformation":
            MessageLookupByLibrary.simpleMessage("Submit information"),
        "sent": MessageLookupByLibrary.simpleMessage("Sent"),
        "sentDate": m8,
        "sentHoursAgo": m9,
        "sentMinutesAgo": m10,
        "serveTime": MessageLookupByLibrary.simpleMessage("Service Hours"),
        "service": MessageLookupByLibrary.simpleMessage("Services"),
        "servicePrice":
            MessageLookupByLibrary.simpleMessage("Total Service Fees"),
        "serviceUsedTime":
            MessageLookupByLibrary.simpleMessage("Service Used Time"),
        "services": MessageLookupByLibrary.simpleMessage("Services"),
        "signIn": MessageLookupByLibrary.simpleMessage("SIGN IN"),
        "signInNow": MessageLookupByLibrary.simpleMessage("Sign in now!"),
        "signUpNow": MessageLookupByLibrary.simpleMessage("Sign up now!"),
        "staff": MessageLookupByLibrary.simpleMessage("Staff"),
        "status": MessageLookupByLibrary.simpleMessage("Status"),
        "succeed": MessageLookupByLibrary.simpleMessage("Success"),
        "sunday": MessageLookupByLibrary.simpleMessage("Sunday"),
        "surchargePrice": MessageLookupByLibrary.simpleMessage("Surcharge"),
        "takeReview": MessageLookupByLibrary.simpleMessage("Leave a Review"),
        "technician": MessageLookupByLibrary.simpleMessage("Technician"),
        "technicianInProgressed":
            MessageLookupByLibrary.simpleMessage("Technician In Progress"),
        "technicianReceived": MessageLookupByLibrary.simpleMessage(
            "Technician Received the Order"),
        "thursday": MessageLookupByLibrary.simpleMessage("Thursday"),
        "time": MessageLookupByLibrary.simpleMessage("Time"),
        "totalAmount": MessageLookupByLibrary.simpleMessage("Total Amount"),
        "totalPrice": MessageLookupByLibrary.simpleMessage("Total Payment"),
        "transactionHistories":
            MessageLookupByLibrary.simpleMessage("Transaction Histories"),
        "transactionHistory":
            MessageLookupByLibrary.simpleMessage("Transaction history"),
        "tuesday": MessageLookupByLibrary.simpleMessage("Tuesday"),
        "urgent": MessageLookupByLibrary.simpleMessage("Urgent"),
        "usedPhone": MessageLookupByLibrary.simpleMessage(
            "This phone number is already in use. Please re-enter."),
        "username": MessageLookupByLibrary.simpleMessage("Username"),
        "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
        "viewOrder": MessageLookupByLibrary.simpleMessage("View Order"),
        "viewOrderJourney":
            MessageLookupByLibrary.simpleMessage("View Order Journey"),
        "viewed": MessageLookupByLibrary.simpleMessage("Viewed"),
        "vnd": m11,
        "voucher": MessageLookupByLibrary.simpleMessage("Voucher"),
        "voucherManagement": MessageLookupByLibrary.simpleMessage("Voucher"),
        "wednesday": MessageLookupByLibrary.simpleMessage("Wednesday"),
        "whoAreYou": MessageLookupByLibrary.simpleMessage("Who are you?"),
        "wrongOTPCode": MessageLookupByLibrary.simpleMessage("Wrong OTP Code"),
        "wrongOTPCodePleaseCheckAgain": MessageLookupByLibrary.simpleMessage(
            "You entered the wrong OTP code. Please check again!"),
        "yourApplicationHasBeenSubmitted": MessageLookupByLibrary.simpleMessage(
            "Your application to become a technician has been submitted. We will notify you once your application is approved."),
        "yourselfDescription":
            MessageLookupByLibrary.simpleMessage("Describe Yourself")
      };
}
