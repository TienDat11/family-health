import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/generated/l10n.dart';

extension AppTexts on BuildContext {
  String get login => S.of(this).login;
  String get register => S.of(this).register;
  String get registration => S.of(this).registration;
  String get whoAreYou => S.of(this).whoAreYou;
  String get client => S.of(this).client;
  String get technician => S.of(this).technician;
  String get collaborator => S.of(this).collaborator;
  String get continuation => S.of(this).continuation;
  String get fullName => S.of(this).fullName;
  String get phoneNumber => S.of(this).phoneNumber;
  String get email => S.of(this).email;
  String get password => S.of(this).password;
  String get confirmPassword => S.of(this).confirmPassword;
  String get referralCode => S.of(this).referralCode;
  String get pleaseEntering => S.of(this).pleaseEntering;
  String errorEmpty(String fieldName) => S.of(this).errorEmpty(fieldName);
  String get invalidPassword => S.of(this).invalidPassword;
  String get invalidEmail => S.of(this).invalidEmail;
  String get invalidPhone => S.of(this).invalidPhone;
  String get usedPhone => S.of(this).usedPhone;
  String get passwordNotMatching => S.of(this).passwordNotMatching;
  String get invalidCredentials => S.of(this).invalidCredentials;
  String get alreadyHaveAnAccount => S.of(this).alreadyHaveAnAccount;
  String get signInNow => S.of(this).signInNow;
  String get currentAddress => S.of(this).currentAddress;
  String get expertise => S.of(this).expertise;
  String get description => S.of(this).description;
  String get citizenIdImage => S.of(this).citizenIdImage;
  String get citizenIdHint => S.of(this).citizenIdHint;
  String get personalImages => S.of(this).personalImages;
  String get note => S.of(this).note;
  String get noteOne => S.of(this).noteOne;
  String get noteTwo => S.of(this).noteTwo;
  String get personalImageWarning => S.of(this).personalImageWarning;
  String get gender => S.of(this).gender;
  String get birthday => S.of(this).birthday;
  String get cityOfWork => S.of(this).cityOfWork;
  String get districtOfWork => S.of(this).districtOfWork;
  String get yourselfDescription => S.of(this).yourselfDescription;
  String get signIn => S.of(this).signIn;
  String get username => S.of(this).username;
  String get forgotPassword => S.of(this).forgotPassword;
  String get dontHaveAnAccount => S.of(this).dontHaveAnAccount;
  String get signUpNow => S.of(this).signUpNow;
  String get or => S.of(this).or;
  String get confirmOTPCode => S.of(this).confirmOTPCode;
  String get enterTheCorrectOTPCode => S.of(this).enterTheCorrectOTPCode;
  String enterTheOTPCode(String tel03) => S.of(this).enterTheOTPCode(tel03);
  String get didNotReceiveTheOTPCode => S.of(this).didNotReceiveTheOTPCode;
  String get resendCodeNow => S.of(this).resendCodeNow;
  String get confirm => S.of(this).confirm;
  String get succeed => S.of(this).succeed;
  String get yourApplicationHasBeenSubmitted =>
      S.of(this).yourApplicationHasBeenSubmitted;
  String get forgotYourPassword => S.of(this).forgotYourPassword;
  String get enterYourPhoneNumberToReceiveCode =>
      S.of(this).enterYourPhoneNumberToReceiveCode;
  String get sendYourInformation => S.of(this).sendYourInformation;
  String get wrongOTPCode => S.of(this).wrongOTPCode;
  String get wrongOTPCodePleaseCheckAgain =>
      S.of(this).wrongOTPCodePleaseCheckAgain;
  String get resetPassword => S.of(this).resetPassword;
  String get pleaseReEnterTheNewPassword =>
      S.of(this).pleaseReEnterTheNewPassword;
  String get newPassword => S.of(this).newPassword;
  String get changedPasswordSucceed => S.of(this).changedPasswordSucceed;
  String get loginNow => S.of(this).loginNow;
  String get service => S.of(this).service;
  String get viewAll => S.of(this).viewAll;
  String used(int numOfItems) => S.of(this).numOfItemsUsed(numOfItems);
  String get onlyFrom => S.of(this).onlyFrom;
  String vnd(String numOfMoney) => S.of(this).vnd(numOfMoney);
  String get home => S.of(this).home;
  String get services => S.of(this).services;
  String get orders => S.of(this).orders;
  String get chat => S.of(this).chat;
  String get profile => S.of(this).profile;
  String get monday => S.of(this).monday;
  String get tuesday => S.of(this).tuesday;
  String get wednesday => S.of(this).wednesday;
  String get thursday => S.of(this).thursday;
  String get friday => S.of(this).friday;
  String get saturday => S.of(this).saturday;
  String get sunday => S.of(this).sunday;
  String get priceList => S.of(this).priceList;
  String numOfMinutes(int times) => S.of(this).numOfMinutes(times);
  String get promotion => S.of(this).promotion;
  String get savingTitle => S.of(this).savingTitle;
  String get luckyDrawTitle => S.of(this).luckyDrawTitle;
  String get customerReview => S.of(this).customerReview;
  String numOfReviews(int times) => S.of(this).numOfReviews(times);
  String get seeMoreComments => S.of(this).seeMoreComments;
  String get selected => S.of(this).selected;
  String numOfSelectedServices(String times) =>
      S.of(this).numOfSelectedServices(times);
  String get serveTime => S.of(this).serveTime;
  String get orderManagement => S.of(this).orderManagement;
  String get filter => S.of(this).filter;
  String get clearAllFilter => S.of(this).clearAllFilter;
  String get apply => S.of(this).apply;
  String get time => S.of(this).time;
  String get staff => S.of(this).staff;
  String get cancelOrder => S.of(this).cancelOrder;
  String get reOrder => S.of(this).reOrder;
  String get takeReview => S.of(this).takeReview;
  String get status => S.of(this).status;
  String get all => S.of(this).all;
  String get received => S.of(this).received;
  String get inProgress => S.of(this).inProgress;
  String get completed => S.of(this).completed;
  String get cancelled => S.of(this).cancelled;
  String get prepare => S.of(this).prepare;
  String get reviewed => S.of(this).reviewed;
  String get ordered => S.of(this).ordered;
  String get orderDetail => S.of(this).orderDetail;
  String get orderInfo => S.of(this).orderInfo;
  String get orderCode => S.of(this).orderCode;
  String get orderTime => S.of(this).orderTime;
  String get viewOrderJourney => S.of(this).viewOrderJourney;
  String get orderJourney => S.of(this).orderJourney;
  String get address => S.of(this).address;
  String get paymentMethod => S.of(this).paymentMethod;
  String get paymentDetail => S.of(this).paymentDetail;
  String get servicePrice => S.of(this).servicePrice;
  String get promotionPrice => S.of(this).promotionPrice;
  String get surchargePrice => S.of(this).surchargePrice;
  String get totalPrice => S.of(this).totalPrice;
  String get chatWithKTV => S.of(this).chatWithKTV;
  String get complainAboutOrder => S.of(this).complainAboutOrder;
  String get orderConfirm => S.of(this).orderConfirm;
  String get technicianReceived => S.of(this).technicianReceived;
  String get technicianInProgressed => S.of(this).technicianInProgressed;
  String get areUSureCancelOrder => S.of(this).areUSureCancelOrder;
  String get continueCancelOrder => S.of(this).continueCancelOrder;
  String get comeBack => S.of(this).back;
  String get completedOrder => S.of(this).completedOrder;
  String get backToHome => S.of(this).backToHome;
  String get viewOrder => S.of(this).viewOrder;
  String get cancelOrderForm => S.of(this).cancelOrderForm;
  String get cancelOrderReason => S.of(this).cancelOrderReason;
  String get urgent => S.of(this).urgent;
  String get dontWannaUseService => S.of(this).dontWannaUseService;
  String get changeCoupon => S.of(this).changeCoupon;
  String get other => S.of(this).other;
  String get male => S.of(this).male;
  String get female => S.of(this).female;
  String get reasonDetail => S.of(this).reasonDetail;
  String get cancelOrderSucceed => S.of(this).cancelOrderSucceed;
  String get pay => S.of(this).pay;
  String get totalAmount => S.of(this).totalAmount;
  String get cart => S.of(this).cart;
  String get selectPromotion => S.of(this).selectPromotion;
  String get changePaymentMethod => S.of(this).changePaymentMethod;
  String depositForPreOrder(String percent) {
    return S.of(this).depositForPreOrder(percent);
  }

  String get paymentInAdvanceRequired => S.of(this).paymentInAdvanceRequired;
  String get voucher => S.of(this).voucher;
  String get choose => S.of(this).choose;
  String get addNewPaymentMethod => S.of(this).addNewPaymentMethod;
  String get choosePaymentMethod => S.of(this).choosePaymentMethod;
  String get bank => S.of(this).bank;
  String get cardholderName => S.of(this).cardholderName;
  String get cardAccountNumber => S.of(this).cardAccountNumber;
  String get serviceUsedTime => S.of(this).serviceUsedTime;
  String get selectCalendar => S.of(this).selectCalendar;
  String additionalChargeFree(String distance, String feeForKm) =>
      S.of(this).additionalChargeFree(distance, feeForKm);
  String get cashPayment => S.of(this).cashPayment;
  String get payAfterUsingTheService => S.of(this).payAfterUsingTheService;
  String get confirmPayment => S.of(this).confirmPayment;
  String get messages => S.of(this).messages;
  String get account => S.of(this).account;
  String get transactionHistory => S.of(this).transactionHistory;
  String get delete => S.of(this).delete;
  String get search => S.of(this).search;
  String get goBack => S.of(this).goBack;
  String get confirmDeleteConversationTitle =>
      S.of(this).confirmDeleteConversationTitle;
  String get confirmDeleteConversationDescription =>
      S.of(this).confirmDeleteConversationDescription;
  String get enterMessage => S.of(this).enterMessage;
  String get active => S.of(this).active;
  String sentMinutesAgo(String value) => S.of(this).sentMinutesAgo(value);
  String sentHoursAgo(String value) => S.of(this).sentHoursAgo(value);
  String sentDate(String value) => S.of(this).sentDate(value);
  String get sent => S.of(this).sent;
  String get viewed => S.of(this).viewed;
  String get accountSettings => S.of(this).accountSettings;
  String get monthlyCombo => S.of(this).monthlyCombo;
  String get paymentManagement => S.of(this).paymentManagement;
  String get familyHealthWallet => S.of(this).familyHealthWallet;
  String get saved => S.of(this).saved;
  String get transactionHistories => S.of(this).transactionHistories;
  String get accumulatedPoints => S.of(this).accumulatedPoints;
  String get voucherManagement => S.of(this).voucherManagement;
  String get luckyNumberManagement => S.of(this).luckyNumberManagement;
  String get commissionPolicy => S.of(this).commissionPolicy;
  String get logout => S.of(this).logout;
  String get personalNSecurity => S.of(this).personalNSecurity;
  String get infoNContact => S.of(this).infoNContact;
  String get qrCode => S.of(this).qrCode;
  String get qrCodeManagement => S.of(this).qrCodeManagement;
  String get save => S.of(this).save;
  String get notHaveAddressNPleaseAddNewOne =>
      S.of(this).notHaveAddressNPleaseAddNewOne;
  String get addNewAddress => S.of(this).addNewAddress;
  String get addNewConfirm => S.of(this).addNewConfirm;
  String get deleteAddress => S.of(this).deleteAddress;
  String get saveEdit => S.of(this).saveEdit;
  String get setService => S.of(this).setService;
  String get setPayment => S.of(this).setPayment;
  String get customerUsedVoucher => S.of(this).customerUsedVoucher;
  String get guideIntroduction => S.of(this).guideIntroduction;
  String get guideRedeemPointsForVoucher =>
      S.of(this).guideRedeemPointsForVoucher;
  String get programDuration => S.of(this).programDuration;
  String get enterReferralCode => S.of(this).enterReferralCode;
  String get referralCodeCanOnlyBeEnteredOncePerAccount =>
      S.of(this).referralCodeCanOnlyBeEnteredOncePerAccount;
  String get noteReferredCustomerMustCompleteServiceWithoutVoucher =>
      S.of(this).noteReferredCustomerMustCompleteServiceWithoutVoucher;
  String get currentPoints => S.of(this).currentPoints;
  String get inviteSuccessful => S.of(this).inviteSuccessful;
  String get turn => S.of(this).turn;
  String get pending => S.of(this).pending;
  String get forty => S.of(this).forty;
  String get navigateToRedeemPointsForVoucherPage =>
      S.of(this).navigateToRedeemPointsForVoucherPage;
  String get pleaseEnterReferralCode => S.of(this).pleaseEnterReferralCode;
  String get pleaseEnterCorrectReferralCode =>
      S.of(this).pleaseEnterCorrectReferralCode;
  String get referralCodeAlreadyUsed => S.of(this).referralCodeAlreadyUsed;
  String get enterReferralCodeSuccessful =>
      S.of(this).enterReferralCodeSuccessful;
  String get referralCodeEnteredSuccessfully =>
      S.of(this).referralCodeEnteredSuccessfully;
  String get copySuccessful => S.of(this).copySuccessful;
  String get copy => S.of(this).copy;
  String get addToCartSuccessful => S.of(this).addToCartSuccessful;
  String get pleaseSelectService => S.of(this).pleaseSelectService;
  String get currentPassword => S.of(this).currentPassword;
  String get addToCart => S.of(this).addToCart;
  String get selectPackageInCombo => S.of(this).selectPackageInCombo;
  String get buyNow => S.of(this).buyNow;
  String get selectPackageNow => S.of(this).selectPackageNow;
  String get savedService => S.of(this).savedService;
  String get savedStaff => S.of(this).savedStaff;
  String get servicesInPackage => S.of(this).servicesInPackage;
  String get sorryNoMatchingDataAvailable =>
      S.of(this).sorryNoMatchingDataAvailable;
  String get address120NguyenVanLinhHaiChauDaNang =>
      S.of(this).address120NguyenVanLinhHaiChauDaNang;
  String get becomePartnerWithFamilyHealth =>
      S.of(this).becomePartnerWithFamilyHealth;
  String get leaveGroup => S.of(this).leaveGroup;
  String get upgradeAccount => S.of(this).upgradeAccount;
  String get helpCenter => S.of(this).helpCenter;
  String get techniciansNearYou => S.of(this).techniciansNearYou;
  String get setServiceSuccessful => S.of(this).setServiceSuccessful;
  String get raffleNumber => S.of(this).raffleNumber;
  String get serviceBookingSuccessfulNotification =>
      S.of(this).serviceBookingSuccessfulNotification;
  String get serviceBookingTime => S.of(this).serviceBookingTime;
  String get serviceFee => S.of(this).serviceFee;
  String get commissionReceived75LNR => S.of(this).commissionReceived75LNR;
  String get commissionRewardStatus => S.of(this).commissionRewardStatus;
  String get setAsDefaultPaymentAccount =>
      S.of(this).setAsDefaultPaymentAccount;
  String get orderType => S.of(this).orderType;
  String get ownerName => S.of(this).ownerName;
  String get citizenIDNumber => S.of(this).citizenIDNumber;
  String get promotionOrDiscountProgram =>
      S.of(this).promotionOrDiscountProgram;

  String get usageHistory => S.of(this).usageHistory;

  String get notAvailable => S.of(this).notAvailable;

  String get expectedDrawDate => S.of(this).expectedDrawDate;

  String get liveStreamingPlatform => S.of(this).liveStreamingPlatform;

  String get viewManagementWallet => S.of(this).viewManagementWallet;

  String get depositPaymentSuccessful => S.of(this).depositPaymentSuccessful;

  String get youHaveSuccessfullyPaidTheDepositForTheOrder =>
      S.of(this).youHaveSuccessfullyPaidTheDepositForTheOrder;

  String get continueWithdrawal => S.of(this).continueWithdrawal;

  String get orderConfirmedCompletedFundsWillBeTransferredToYourWallet =>
      S.of(this).orderConfirmedCompletedFundsWillBeTransferredToYourWallet;

  String get statusL => S.of(this).statusL;

  String get serviceL => S.of(this).serviceL;

  String get oilMassage30Minutes => S.of(this).oilMassage30Minutes;

  String get customerReferralList => S.of(this).customerReferralList;

  String get expertiseL => S.of(this).expertiseL;

  String get fullBodyMassage => S.of(this).fullBodyMassage;

  String get technicianReferralDetails => S.of(this).technicianReferralDetails;

  String get orderCompleted => S.of(this).orderCompleted;

  String get orderInProgress => S.of(this).orderInProgress;

  String get orderBeingPrepared => S.of(this).orderBeingPrepared;

  String get withdrawMoney => S.of(this).withdrawMoney;

  String get withdrawalAmount => S.of(this).withdrawalAmount;

  String get commissionWallet => S.of(this).commissionWallet;

  String get commissionWalletBalance => S.of(this).commissionWalletBalance;

  String get customerReferralCommissionRate =>
      S.of(this).customerReferralCommissionRate;

  String get selectTechnician => S.of(this).selectTechnician;

  String get pleaseSelectOneTechnician => S.of(this).pleaseSelectOneTechnician;
  String pleaseSelectEnoughTechnicians(int count) =>
      S.of(this).pleaseSelectEnoughTechnicians(count);
  String get pleaseSelectEnoughTechniciansForServices =>
      S.of(this).pleaseSelectEnoughTechniciansForServices;

  String get pleaseSelectAllFields => S.of(this).pleaseSelectAllFields;

  String get address35ThaiPhienPhuocNinhHaiChauDaNang =>
      S.of(this).address35ThaiPhienPhuocNinhHaiChauDaNang;

  String
      get systemWillAutomaticallyAssignTechnicianIfNoneIsSelectedForService => S
          .of(this)
          .systemWillAutomaticallyAssignTechnicianIfNoneIsSelectedForService;

  String get Q7km => S.of(this).q7km;

  String get Q100000VNDPerKm => S.of(this).q100000VNDPerKm;

  String get notPaid => S.of(this).notPaid;

  String get paid => S.of(this).paid;

  String get percentPackageDiscountCode10 =>
      S.of(this).percentPackageDiscountCode10;

  String get accumulatedEachTimeYouDoNotUseThisPromotion =>
      S.of(this).accumulatedEachTimeYouDoNotUseThisPromotion;

  String get luckySpinCount => S.of(this).luckySpinCount;

  String get onlyApplicableWithAdvanceBookingDiscount =>
      S.of(this).onlyApplicableWithAdvanceBookingDiscount;

  String get monthlyComboNormal60 => S.of(this).monthlyComboNormal60;

  String get useMonthlyComboNormal60ForThisService =>
      S.of(this).useMonthlyComboNormal60ForThisService;

  String get remainingUses07 => S.of(this).remainingUses07;

  String get useNow => S.of(this).useNow;

  String get expirationDate17122024 => S.of(this).expirationDate17122024;

  String get percentDiscountForAdvanceBooking10 =>
      S.of(this).percentDiscountForAdvanceBooking10;

  String get appliesToOrdersBookedMoreThan3DaysInAdvance =>
      S.of(this).appliesToOrdersBookedMoreThan3DaysInAdvance;

  String get addressNotSet => S.of(this).addressNotSet;

  String get viewOrderJourneyy => S.of(this).viewOrderJourneyy;

  String get provinceOrCity => S.of(this).provinceOrCity;

  String get districtOrCounty => S.of(this).districtOrCounty;

  String get wardOrCommune => S.of(this).wardOrCommune;

  String get specificAddress => S.of(this).specificAddress;

  String get setAsDefaultAddress => S.of(this).setAsDefaultAddress;

  String get changeCurrentAddress => S.of(this).changeCurrentAddress;

  String get balance => S.of(this).balance;

  String get success => S.of(this).success;

  String get pleaseConfirmEmail => S.of(this).pleaseConfirmEmail;

  String get phoneNumberAlreadyRegisteredPleaseEnterAnother =>
      S.of(this).phoneNumberAlreadyRegisteredPleaseEnterAnother;

  String get updateInformationFailed => S.of(this).updateInformationFailed;

  String get updateInformationSuccessful =>
      S.of(this).updateInformationSuccessful;

  String get cardNumber => S.of(this).cardNumber;

  String get expirationDate => S.of(this).expirationDate;

  String get cVVCode => S.of(this).cVVCode;

  String get cardHolderName => S.of(this).cardHolderName;

  String get addAddressFailed => S.of(this).addAddressFailed;

  String get addAddressSuccessful => S.of(this).addAddressSuccessful;

  String get pleaseSelectProvinceOrCity =>
      S.of(this).pleaseSelectProvinceOrCity;

  String get pleaseSelectDistrictOrCounty =>
      S.of(this).pleaseSelectDistrictOrCounty;

  String get becomeFamilyHealthTechnician =>
      S.of(this).becomeFamilyHealthTechnician;

  String get profilePicture => S.of(this).profilePicture;

  String get noSelfPhoto => S.of(this).noSelfPhoto;

  String get imageSizeLimit5MB => S.of(this).imageSizeLimit5MB;

  String get birthYear => S.of(this).birthYear;

  String get pleaseAddIDCardImage => S.of(this).pleaseAddIDCardImage;

  String get pleaseAddSelfImage => S.of(this).pleaseAddSelfImage;

  String get accountRegistrationFailed => S.of(this).accountRegistrationFailed;

  String get accountRegistrationSuccessful =>
      S.of(this).accountRegistrationSuccessful;

  String get registrationSuccessfulPleaseProceedToAccountVerification =>
      S.of(this).registrationSuccessfulPleaseProceedToAccountVerification;

  String get addNewCard => S.of(this).addNewCard;

  String get bankAccount => S.of(this).bankAccount;

  String get addBankAccount => S.of(this).addBankAccount;

  String get addWalletInformation => S.of(this).addWalletInformation;

  String get creditDebitCard => S.of(this).creditDebitCard;

  String get pendingConfirmation => S.of(this).pendingConfirmation;

  String get enterOTPCodeSentToYourEmailForRegistration =>
      S.of(this).enterOTPCodeSentToYourEmailForRegistration;

  String get pleaseLoginToUseTheService =>
      S.of(this).pleaseLoginToUseTheService;

  String get percent10DiscountForSelectedPackage =>
      S.of(this).percent10DiscountForSelectedPackage;

  String get cannotCombineWithOtherOffers =>
      S.of(this).cannotCombineWithOtherOffers;

  String get bookNow => S.of(this).bookNow;

  String get scanQRCode => S.of(this).scanQRCode;

  String get downloadQRCode => S.of(this).downloadQRCode;

  String get massageTechnician => S.of(this).massageTechnician;

  String get selectCreditCardType => S.of(this).selectCreditCardType;

  String get addCreditCard => S.of(this).addCreditCard;

  String get country => S.of(this).country;

  String get skip => S.of(this).skip;

  String get certifiedByFamilyHealth => S.of(this).certifiedByFamilyHealth;

  String get technicianDetails => S.of(this).technicianDetails;

  String get enterDiscountCodeVoucher => S.of(this).enterDiscountCodeVoucher;

  String get technicalExpertise => S.of(this).technicalExpertise;

  String get noteOnlyAddExpertiseYouProvide =>
      S.of(this).noteOnlyAddExpertiseYouProvide;

  String get amountToDeposit => S.of(this).amountToDeposit;

  String get depositMoneyIntoWallet => S.of(this).depositMoneyIntoWallet;

  String get depositMoney => S.of(this).depositMoney;

  String get completeRegistration => S.of(this).completeRegistration;

  String get serviceRegistrationFailedPleaseTryAgain =>
      S.of(this).serviceRegistrationFailedPleaseTryAgain;

  String get selectTime => S.of(this).selectTime;

  String get yourWalletBalance => S.of(this).yourWalletBalance;

  String get transactionSuccessful => S.of(this).transactionSuccessful;

  String get transactionCode => S.of(this).transactionCode;

  String get recipientAccount => S.of(this).recipientAccount;

  String get latest => S.of(this).latest;

  String get filterBy => S.of(this).filterBy;

  String get package => S.of(this).package;

  String get selectPackage => S.of(this).selectPackage;

  String get selectService => S.of(this).selectService;

  String get referralCodee => S.of(this).referralCodee;

  String get loginToUseService => S.of(this).loginToUseService;

  String get withdrawToWallet => S.of(this).withdrawToWallet;

  String get pleaseFillAllRequiredFields =>
      S.of(this).pleaseFillAllRequiredFields;

  String get technicianNotSelected => S.of(this).technicianNotSelected;

  String get packageNotSelected => S.of(this).packageNotSelected;

  String get timeNotSelected => S.of(this).timeNotSelected;

  String get continueDeposit => S.of(this).continueDeposit;

  String get customerInformation => S.of(this).customerInformation;

  String get depositMoneyIntoFamilyHealthWallet =>
      S.of(this).depositMoneyIntoFamilyHealthWallet;

  String get familyHealthPartner => S.of(this).familyHealthPartner;

  String get systemAllocation => S.of(this).systemAllocation;

  String get otherReason => S.of(this).otherReason;

  String get optOut => S.of(this).optOut;

  String get scheduleIssue => S.of(this).scheduleIssue;

  String get healthNotGuaranteed => S.of(this).healthNotGuaranteed;

  String get penaltyAmount => S.of(this).penaltyAmount;

  String get incorrectPassword => S.of(this).incorrectPassword;

  String get incorrectCurrentPasswordPleaseTryAgain =>
      S.of(this).incorrectCurrentPasswordPleaseTryAgain;

  String get close => S.of(this).close;

  String get yourPersonalInformationHasBeenSavedSuccessfully =>
      S.of(this).yourPersonalInformationHasBeenSavedSuccessfully;

  String get registerExpertise => S.of(this).registerExpertise;

  String get confirmationCompleted => S.of(this).confirmationCompleted;

  String get confirmExecution => S.of(this).confirmExecution;

  String get areYouSureYouWantToLeaveYourAccountGroup =>
      S.of(this).areYouSureYouWantToLeaveYourAccountGroup;

  String get confirmOrdered => S.of(this).confirmOrdered;

  String get areYouSureYouWantToPayForThisOrder =>
      S.of(this).areYouSureYouWantToPayForThisOrder;

  String get areYouSureYouWantToProceedWithThisTransaction =>
      S.of(this).areYouSureYouWantToProceedWithThisTransaction;

  String get moneyDepositedIntoFamilyHealthWallet =>
      S.of(this).moneyDepositedIntoFamilyHealthWallet;

  String get updateOrderJourney => S.of(this).updateOrderJourney;

  String get transactionOverview => S.of(this).transactionOverview;

  String get processing => S.of(this).processing;

  String get failed => S.of(this).failed;

  String get totalReferrals => S.of(this).totalReferrals;

  String get from100To249Customers => S.of(this).from100To249Customers;

  String get moreCustomers250Or => S.of(this).moreCustomers250Or;

  String get successfulCustomerReferrals =>
      S.of(this).successfulCustomerReferrals;

  String get successfulTechnicianReferrals =>
      S.of(this).successfulTechnicianReferrals;

  String get from1to99Customers => S.of(this).from1to99Customers;

  String get familyHealthWalletBalance => S.of(this).familyHealthWalletBalance;

  String get availableBalance => S.of(this).availableBalance;

  String get topUpNow => S.of(this).topUpNow;

  String get orderCompletionFailedPleaseCheckAgain =>
      S.of(this).orderCompletionFailedPleaseCheckAgain;

  String get emailNotFound => S.of(this).emailNotFound;

  String get totalNetReceived => S.of(this).totalNetReceived;

  String get appCost => S.of(this).appCost;

  String get technicianReferralList => S.of(this).technicianReferralList;

  String get customerReferralDetails => S.of(this).customerReferralDetails;

  String get contactInformation => S.of(this).contactInformation;

  String get defaultKey => S.of(this).defaultKey;

  String get discountCode => S.of(this).discountCode;

  String get redeemPoints => S.of(this).redeemPoints;

  String get oilMassage60mX1 => S.of(this).oilMassage60mX1;

  String get goToLoginPage => S.of(this).goToLoginPage;

  String get systemRecorded => S.of(this).systemRecorded;

  String get details => S.of(this).details;

  String get massage => S.of(this).massage;

  String get confirmDeleteAddress => S.of(this).confirmDeleteAddress;

  String get free => S.of(this).free;

  String get cancel => S.of(this).cancel;

  String get selectSpecificServiceTime => S.of(this).selectSpecificServiceTime;

  String get walletManagement => S.of(this).walletManagement;

  String get complaintManagement => S.of(this).complaintManagement;

  String get executionHistory => S.of(this).executionHistory;

  String get reviewManagement => S.of(this).reviewManagement;

  String get statistics => S.of(this).statistics;

  String get confirmLogoutMessage => S.of(this).confirmLogoutMessage;

  String get selectMinute => S.of(this).selectMinute;

  String get sameTime => S.of(this).sameTime;

  String get addBank => S.of(this).addBank;

  String get fundsTransferAfterOrderCompletion =>
      S.of(this).fundsTransferAfterOrderCompletion;

  String get confirmDiscardSave => S.of(this).confirmDiscardSave;

  String get confirmRemoveSavedService => S.of(this).confirmRemoveSavedService;

  String get depositPayment => S.of(this).depositPayment;

  String get pleaseMakePartialDepositForPreorder =>
      S.of(this).pleaseMakePartialDepositForPreorder;

  String get amountToBePaid => S.of(this).amountToBePaid;

  String get selectPaymentMethod => S.of(this).selectPaymentMethod;

  String get passwordChangedSuccessfully =>
      S.of(this).passwordChangedSuccessfully;

  String get confirmCancelOrder => S.of(this).confirmCancelOrder;

  String get orderCancellationLimitWarning =>
      S.of(this).orderCancellationLimitWarning;

  String get confirmOrderCancellationWithPenalty =>
      S.of(this).confirmOrderCancellationWithPenalty;

  String get confirmOrder => S.of(this).confirmOrder;

  String get afterConfirmation => S.of(this).afterConfirmation;

  String get voucherDetails => S.of(this).voucherDetails;

  String get youGot10PercentDiscount => S.of(this).youGot10PercentDiscount;

  String get accumulate4DiscountsGet5thFree =>
      S.of(this).accumulate4DiscountsGet5thFree;

  String get exampleProgressiveDiscounts =>
      S.of(this).exampleProgressiveDiscounts;

  String get pleaseLoginForBetterService =>
      S.of(this).pleaseLoginForBetterService;

  String entityRating(double rating, int countRating) => S.of(this).entityRating(rating, countRating);
  String serveTimed(String file) => S.of(this).serveTimed(file);
  String packageTitle(String file) => S.of(this).packageTitle(file);
  String numOfOption(int file) => S.of(this).numOfOption(file);
  String mondayToFriday(String monday, String friday) =>
      S.of(this).mondayToFriday(monday, friday);
  String weekend(String saturday, String sunday) =>
      S.of(this).weekend(saturday, sunday);
  String percent(int file) => S.of(this).percent(file);
  String get technicianNumber => S.of(this).technicianNumber;
  String numOfItems(int file) => S.of(this).numOfItems(file);
  String usageTime(int file) => S.of(this).usageTime(file);
  String promotionCode(String file) => S.of(this).promotionCode(file);
  String quantity(int file) => S.of(this).quantity(file);
  String serveTimeFormatted(String file1, String file2) =>
      S.of(this).serveTimeFormatted(file1, file2);
  String rating(double file) => S.of(this).rating(file);
  String extraProfileImages(int file) => S.of(this).extraProfileImages(file);
  String numOfTimes(int file) => S.of(this).numOfTimes(file);
  String percentage(String file) => S.of(this).percentage(file);
  String selectedText(String file) => S.of(this).selectedText(file);
  String selectedCount(int file1, int file2) =>
      S.of(this).selectedCount(file1, file2);
  String usageTimeFormatted(int file) => S.of(this).usageTimeFormatted(file);
  String numOfOptionFormatted(int file) =>
      S.of(this).numOfOptionFormatted(file);
  String quantityFormatted(int file) => S.of(this).quantityFormatted(file);
  String greeting(String file) => S.of(this).greeting(file);
  String statusText(String file) => S.of(this).statusText(file);
  String voucherText(String file) => S.of(this).voucherText(file);
  String entitiesLength(int file) => S.of(this).entitiesLength(file);
  String provinceName(String file) => S.of(this).provinceName(file);
  String statusValue(String file) => S.of(this).statusValue(file);
  String provinceNamed(String file) => S.of(this).provinceNamed(file);
  String addToCartMessage(String file) => S.of(this).addToCartMessage(file);
  String updateCartMessage(String file) => S.of(this).updateCartMessage(file);
  String get scanQRCodeToPay => S.of(this).scanQRCodeToPay;
  String get availableTime => S.of(this).availableTime;
  String get accountNumber => S.of(this).accountNumber;
  String get bankTitle => S.of(this).bankTitle;
  String get accountOwner => S.of(this).accountOwner;
  String get orderAmount => S.of(this).orderAmount;
  String get payContent => S.of(this).payContent;
  String get scanQRCodeMessage => S.of(this).scanQRCodeMessage;
  String get scanQRCodeToPayMessage => S.of(this).scanQRCodeToPayMessage;
  String get confirmScanQRToPay => S.of(this).confirmScanQRToPay;
  String get saveQRCode => S.of(this).saveQRCode;
  String get nearby => S.of(this).nearby;
  String get allHistoryTransactions => S.of(this).allHistoryTransactions;
  String get depositHistoryTransactions =>
      S.of(this).depositHistoryTransactions;
  String get depositPaymentHistoryTransactions =>
      S.of(this).depositPaymentHistoryTransactions;
  String get withdrawHistoryTransactions =>
      S.of(this).withdrawHistoryTransactions;
  String get receiveHistoryTransactions =>
      S.of(this).receiveHistoryTransactions;
  String get paidHistoryTransactions => S.of(this).paidHistoryTransactions;
  String get fhWalletDepositHistoryTransactions =>
      S.of(this).fhWalletDepositHistoryTransactions;
  String get fhWalletWithdrawHistoryTransactions =>
      S.of(this).fhWalletWithdrawHistoryTransactions;
  String get fhWalletReceiveHistoryTransactions =>
      S.of(this).fhWalletReceiveHistoryTransactions;
  String get commissionWalletDepositHistoryTransactions =>
      S.of(this).commissionWalletDepositHistoryTransactions;
  String get commissionWalletWithdrawHistoryTransactions =>
      S.of(this).commissionWalletWithdrawHistoryTransactions;
  String get commissionWalletReceiveHistoryTransactions =>
      S.of(this).commissionWalletReceiveHistoryTransactions;
  String get withdraw => S.of(this).withdraw;
  String get deposit => S.of(this).deposit;
  String get receive => S.of(this).receive;
  String get successTransaction => S.of(this).successTransaction;
  String get failureTransaction => S.of(this).failureTransaction;
  String get pendingTransaction => S.of(this).pendingTransaction;
  String get successfullyTransaction => S.of(this).successfullyTransaction;
  String get tradingType => S.of(this).tradingType;
  String get unprofessional => S.of(this).unprofessional;
  String get productNotOfGuaranteedQuality =>
      S.of(this).productNotOfGuaranteedQuality;
  String get serviceTimeNotCorrect => S.of(this).serviceTimeNotCorrect;
  String get notPerformAsAgreed => S.of(this).notPerformAsAgreed;
  String get qualityOfService => S.of(this).qualityOfService;
  String get detailOfIssues => S.of(this).detailOfIssues;
  String get issuesImage => S.of(this).issuesImage;
  String get reason => S.of(this).reason;
  String get starEvaluation => S.of(this).starEvaluation;
  String get hide => S.of(this).hide;
  String get helpCenterTitle => S.of(this).helpCenter_title;
  String get depositWithdrawAction =>
      S.of(this).helpCenter_quickActions_depositWithdraw;
  String get commissionAction => S.of(this).helpCenter_quickActions_commission;
  String get suggestionsTab => S.of(this).helpCenter_tabs_suggestions;
  String get paymentTab => S.of(this).helpCenter_tabs_payment;
  String get promotionsTab => S.of(this).helpCenter_tabs_promotions;
  String get ordersTab => S.of(this).helpCenter_tabs_orders;
  String get faqQ1 => S.of(this).helpCenter_faqs_q1;
  String get faqQ2 => S.of(this).helpCenter_faqs_q2;
  String get faqQ3 => S.of(this).helpCenter_faqs_q3;
  String get faqQ4 => S.of(this).helpCenter_faqs_q4;
  String get faqQ5 => S.of(this).helpCenter_faqs_q5;
  String get faqA1 => S.of(this).helpCenter_faqs_a1;

  // DepositWithdrawGuide
  String get depositWithdrawTitle => S.of(this).depositWithdrawGuide_title;
  String get depositTitle => S.of(this).depositWithdrawGuide_deposit_title;
  String get step1LoginToFamilyHealthApp =>
      S.of(this).step1LoginToFamilyHealthApp;
  String get step2AccessWalletInPersonalSection =>
      S.of(this).step2AccessWalletInPersonalSection;
  String get step3SelectDepositMoney => S.of(this).step3SelectDepositMoney;
  String get step4ChooseDepositMethod => S.of(this).step4ChooseDepositMethod;
  String get step5EnterAmountAndConfirm =>
      S.of(this).step5EnterAmountAndConfirm;
  String get step6CompleteDepositAndWaitForConfirmation =>
      S.of(this).step6CompleteDepositAndWaitForConfirmation;
  String get withdrawStep1LoginToFamilyHealthApp =>
      S.of(this).depositWithdrawGuide_withdraw_step1;
  String get withdrawStep2AccessWalletInPersonalSection =>
      S.of(this).depositWithdrawGuide_withdraw_step2;
  String get withdrawStep3SelectWithdrawMoney =>
      S.of(this).depositWithdrawGuide_withdraw_step3;
  String get withdrawStep4CheckBalanceAndEnterAmount =>
      S.of(this).depositWithdrawGuide_withdraw_step4;
  String get withdrawStep5ChooseReceivingMethod =>
      S.of(this).depositWithdrawGuide_withdraw_step5;
  String get withdrawStep6ConfirmInfoAndSendRequest =>
      S.of(this).depositWithdrawGuide_withdraw_step6;
  String get withdrawStep7WaitForSystemToProcess =>
      S.of(this).depositWithdrawGuide_withdraw_step7;
  String get withdrawTitle => S.of(this).depositWithdrawGuide_withdraw_title;

  // ComplaintGuide
  String get complaintTitle => S.of(this).complaintGuide_title;
  String get orderComplaintTitle => S.of(this).complaintGuide_order_title;
  String get orderComplaintStep1 => S.of(this).orderComplaintStep1;
  String get orderComplaintStep2 => S.of(this).orderComplaintStep2;
  String get orderComplaintStep3 => S.of(this).orderComplaintStep3;
  String get orderComplaintStep4 => S.of(this).orderComplaintStep4;
  String get orderComplaintStep5 => S.of(this).orderComplaintStep5;
  String get orderComplaintStep6 => S.of(this).orderComplaintStep6;
  String get transactionComplaintTitle =>
      S.of(this).complaintGuide_transaction_title;
  String get transactionComplaintStep1 =>
      S.of(this).complaintGuide_transaction_step1;
  String get transactionComplaintStep2 =>
      S.of(this).complaintGuide_transaction_step2;
  String get transactionComplaintStep3 =>
      S.of(this).complaintGuide_transaction_step3;
  String get transactionComplaintStep4 =>
      S.of(this).complaintGuide_transaction_step4;
  String get transactionComplaintStep5 =>
      S.of(this).complaintGuide_transaction_step5;
  String get transactionComplaintStep6 =>
      S.of(this).complaintGuide_transaction_step6;

  // InvoiceManagementGuide
  String get invoiceManagementTitle => S.of(this).invoiceManagementGuide_title;
  String get invoiceManagementStep1 => S.of(this).invoiceManagementGuide_step1;
  String get invoiceManagementStep2 => S.of(this).invoiceManagementGuide_step2;
  String get invoiceManagementStep3 => S.of(this).invoiceManagementGuide_step3;
  String get invoiceManagementStep4 => S.of(this).invoiceManagementGuide_step4;
  String get introductionInformation => S.of(this).introductionInformation;
  String get complain => S.of(this).complain;
  String get frequentlyAskedQuestions => S.of(this).frequently_asked_questions;
  String get category => S.of(this).category;
  //notification screen
  String notificationWithCount(int count) =>
      '$count ${S.of(this).newNotification}';
  String get markIsRead => S.of(this).markIsRead;
  String get notificationTitle => S.of(this).notificationTitle;
  String get paymentIssue => S.of(this).paymentIssue;
  String get transferFailed => S.of(this).transferFailed;
  String get incorrectAmount => S.of(this).incorrectAmount;
  String get duplicateTransaction => S.of(this).duplicateTransaction;
  String get technicalIssue => S.of(this).technicalIssue;
  String get staffIssue => S.of(this).staffIssue;
  String get serviceQuality => S.of(this).serviceQuality;
  String get paymentProblem => S.of(this).paymentProblem;
  String get technicalProblem => S.of(this).technicalProblem;
  String get luckyRotation => S.of(this).luckyRotation;
  String get comissionPolicy => S.of(this).commissionPolicy;
  String get phoneNumberEmail => S.of(this).phoneNumberEmail;
  String get invalidUsername => S.of(this).invalidUsername;
  String get starCount => S.of(this).starCount;
  String get responseStatus => S.of(this).responseStatus;
  String get alreadyResponded => S.of(this).alreadyResponded;
  String get notYetResponded => S.of(this).notYetResponded;
  String get chooseTime => S.of(this).chooseTime;
  String get useCurrentLocation => S.of(this).useCurrentLocation;
  String get cannotGetCurrentLocation => S.of(this).cannotGetCurrentLocation;
  String get locationPermissionTitle => S.of(this).locationPermissionTitle;
  String locationPermissionDescription(String radius) =>
      S.of(this).locationPermissionDescription(radius);
  String get allowLocationAccess => S.of(this).allowLocationAccess;
  String get receiveTourOnStatus => S.of(this).receiveTourOnStatus;
  String get receiveTourOffStatus => S.of(this).receiveTourOffStatus;
  String get turningOn => S.of(this).turningOn;
  String get turnOnReceiveTour => S.of(this).turnOnReceiveTour;
  String get turningOff => S.of(this).turningOff;
  String get turnOffReceiveTour => S.of(this).turnOffReceiveTour;
  String get referralBonusTechnicianByLevel =>
      S.of(this).referralBonusTechnicianByLevel;
  String get now => S.of(this).now;
  String get edit => S.of(this).edit;
  String get technicianImplemented => S.of(this).technicianImplemented;
  String get pleaseEnterTheTechnician => S.of(this).pleaseEnterTheTechnician;
  String get technicianTooFarMessage => S.of(this).technicianTooFarMessage;
  String get technicianBusyMessage => S.of(this).technicianBusyMessage;
  String get selectTechnicianAgain => S.of(this).selectTechnicianAgain;
  String get addAddress => S.of(this).addAddress;
  String get enterAddressInstruction => S.of(this).enterAddressInstruction;
  String technicianPendingOrdersBanner(int count) =>
      S.of(this).technicianPendingOrdersBanner(count);
  String get viewNow => S.of(this).viewNow;
  String get newOrdersTitle => S.of(this).newOrdersTitle;
  String newOrdersCountBanner(int count) =>
      S.of(this).newOrdersCountBanner(count);
  String get newOrdersError => S.of(this).newOrdersError;
  String get retry => S.of(this).retry;
  String get seeLater => S.of(this).seeLater;
  String get viewOrders => S.of(this).viewOrders;
  String get timeTooFarMessage => S.of(this).timeTooFarMessage;
  String get selectTimeAgain => S.of(this).selectTimeAgain;
  String get addToCartItem => S.of(this).addToCartItem;
  String get notificationEmptyTitle => S.of(this).notificationEmptyTitle;
  String get notificationEmptySubtitle => S.of(this).notificationEmptySubtitle;
  String get remainingTime => S.of(this).remainingTime;
  String get yourExperience => S.of(this).yourExperience;
  String get comment => S.of(this).comment;
  String get submitReview => S.of(this).submitReview;
  String get pleaseRateAtLeastOne => S.of(this).pleaseRateAtLeastOne;
  String get use => S.of(this).use;
  String get checking => S.of(this).checking;
  String get remainingLabel => S.of(this).remainingLabel;
  String get expiryLabel => S.of(this).expiryLabel;
  String remainingAndExpiryLine(int remaining, int total, String date) =>
      S.of(this).remainingAndExpiry(remaining, total, date);
  String get expireDate => S.of(this).expireDate;
  String expireDateUsage(int days) => S.of(this).expireDateUsage(days);
  String get expireDateNone => S.of(this).expireDateNone;
  String get comboStatusActivated => S.of(this).comboStatusActivated;
  String get comboStatusPending => S.of(this).comboStatusPending;
  String get comboStatusDeclined => S.of(this).comboStatusDeclined;
  String get comboStatusCompleted => S.of(this).comboStatusCompleted;
  String get comboStatusCancelled => S.of(this).comboStatusCancelled;
  String usageTimesFormat(int time, int times) =>
      S.of(this).usageTimesFormat(time, times);
  String get timesLabel => S.of(this).timesLabel;
  String bonusGiftFormat(int count) => S.of(this).bonusGiftFormat(count);
  String comboTitleFormat(String title, int count) =>
      S.of(this).comboTitleFormat(title, count);
  String comboServiceTitleFormat(String service, String title, int count) =>
      S.of(this).comboServiceTitleFormat(service, title, count);
  String get pleaseChooseThePackageInTheCombo =>
      S.of(this).pleaseChooseThePackageInTheCombo;
  String get pendingPayment => S.of(this).pendingPayment;
  String get complainDetailTitle => S.of(this).complainDetailTitle;
  String get complainNotFound => S.of(this).complainNotFound;
  String get complainProcessedMessage => S.of(this).complainProcessedMessage;
  String get complainRequestInitialized =>
      S.of(this).complainRequestInitialized;
  String get complainRefundCompleted => S.of(this).complainRefundCompleted;
  String get complainRefundNotCompleted =>
      S.of(this).complainRefundNotCompleted;
  String get complainTotalRefundAmount => S.of(this).complainTotalRefundAmount;
  String get complainReason => S.of(this).complainReason;
  String get complainDescription => S.of(this).complainDescription;
  String get complainReturnMethod => S.of(this).complainReturnMethod;
  String get complainRequestDetails => S.of(this).complainRequestDetails;
  String get complainRefundMethod => S.of(this).complainRefundMethod;
  String get complainProcessingDate => S.of(this).complainProcessingDate;
  String get complainOrderCode => S.of(this).complainOrderCode;
  String get complainTransactionCode => S.of(this).complainTransactionCode;
  String get complainCopiedCode => S.of(this).complainCopiedCode;
  String get complainPlaceholderDash => S.of(this).complainPlaceholderDash;
  String get noUsageHistory => S.of(this).noUsageHistory;
  String get usageDate => S.of(this).usageDate;
  String get timesUsed => S.of(this).timesUsed;
  String get serviceUsed => S.of(this).serviceUsed;
  String get saveQRImageSuccess => S.of(this).saveQRImageSuccess;
}
