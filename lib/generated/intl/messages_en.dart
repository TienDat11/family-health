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

  static String m0(file) => "${file} has been added to the cart.";

  static String m1(distance, price) =>
      "For technicians more than ${distance} away, an additional charge of ${price} will be applied";

  static String m2(count) => "Gift ${count} times";

  static String m3(service, title, count) =>
      "${service} – ${title} x ${count} times";

  static String m4(title, count) => "${title} x ${count} times";

  static String m5(percent) =>
      "For pre-orders (more than 3 days ahead of the current date), a deposit of ${percent} on the total payment is required.";

  static String m6(tel03) =>
      "Enter the OTP Code sent to your phone number\n******${tel03} to register.";

  static String m7(file) => "_entities.length: ${file}";

  static String m8(rating, count) => "${rating} (${count})";

  static String m9(field) => "Please enter ${field}.";

  static String m10(days) => "Usage validity: ${days} days";

  static String m11(file) => "+${file}";

  static String m12(file) => "Hi, ${file}";

  static String m13(radius) =>
      "Ứng dụng cần vị trí của bạn để tính khoảng cách. Chỉ KTV trong bán kính ${radius} mới được hiển thị đơn hàng.";

  static String m14(monday, friday) => "${monday} - ${friday}";

  static String m15(count) => "Bạn có *${count} đơn hàng mới*!";

  static String m16(file) => "${file}";

  static String m17(numOfItems) => "${numOfItems} used";

  static String m18(time) => "${time} minutes:";

  static String m19(field) => "x${field}";

  static String m20(file) => "Qty: ${file}";

  static String m21(numOfReviews) => "${numOfReviews} reviews";

  static String m22(numOfServices) => "${numOfServices} services";

  static String m23(file) => "${file} times";

  static String m24(file) => "${file}:";

  static String m25(file) => "${file}%";

  static String m26(file) => "${file}%";

  static String m27(count) => "Please select enough ${count} technicians.";

  static String m28(file) => "#${file}";

  static String m29(file) => "${file}";

  static String m30(file) => "${file}";

  static String m31(file) => "x${file}";

  static String m32(file) => "x${file}";

  static String m33(file) => "${file}";

  static String m34(remaining, total, date) =>
      "Còn lại: *${remaining}/${total}* lần   Thời hạn: *${date}*";

  static String m35(file1, file2) => "${file1}/${file2}";

  static String m36(file) => "${file}:";

  static String m37(field) => "Sent ${field}";

  static String m38(field) => "Sent ${field} hours ago";

  static String m39(field) => "Sent ${field} minutes ago";

  static String m40(file1, file2) => "${file1} ${file2}";

  static String m41(file) => "${file}:";

  static String m42(file) => "${file}:";

  static String m43(file) => "Status::: ${file}";

  static String m44(count) => "Bạn đang có *${count} đơn hàng* đang chờ!";

  static String m45(file) => "${file} has been updated in the cart.";

  static String m46(file) => "${file} min/time";

  static String m47(file) => "${file} minutes/time";

  static String m48(time, times) => "${time}p x ${times} times used";

  static String m49(numOfMoney) => "${numOfMoney} đ";

  static String m50(file) => "${file} - Affordable Package";

  static String m51(saturday, sunday) => "${saturday}, ${sunday}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "account": MessageLookupByLibrary.simpleMessage("Account"),
        "accountNumber": MessageLookupByLibrary.simpleMessage("Account Number"),
        "accountOwner": MessageLookupByLibrary.simpleMessage("Account Holder"),
        "accountRegistrationFailed":
            MessageLookupByLibrary.simpleMessage("Account registration failed"),
        "accountRegistrationSuccessful": MessageLookupByLibrary.simpleMessage(
            "Account registration successful"),
        "accountSettings":
            MessageLookupByLibrary.simpleMessage("Account Settings"),
        "accumulate4DiscountsGet5thFree": MessageLookupByLibrary.simpleMessage(
            "Accumulate 4 discounts to get the 5th service for FREE."),
        "accumulatedEachTimeYouDoNotUseThisPromotion":
            MessageLookupByLibrary.simpleMessage(
                "Accumulated each time you do not use this promotion."),
        "accumulatedPoints":
            MessageLookupByLibrary.simpleMessage("Accumulated Points"),
        "active": MessageLookupByLibrary.simpleMessage("Active"),
        "addAddress": MessageLookupByLibrary.simpleMessage("Thêm địa chỉ"),
        "addAddressFailed":
            MessageLookupByLibrary.simpleMessage("Adding address failed!"),
        "addAddressSuccessful":
            MessageLookupByLibrary.simpleMessage("Address added successfully!"),
        "addBank": MessageLookupByLibrary.simpleMessage("Add bank"),
        "addBankAccount":
            MessageLookupByLibrary.simpleMessage("Add bank account"),
        "addCreditCard":
            MessageLookupByLibrary.simpleMessage("Add credit card"),
        "addNewAddress":
            MessageLookupByLibrary.simpleMessage("Add New Address"),
        "addNewCard": MessageLookupByLibrary.simpleMessage("Add new card"),
        "addNewConfirm":
            MessageLookupByLibrary.simpleMessage("Confirm Addition"),
        "addNewPaymentMethod":
            MessageLookupByLibrary.simpleMessage("Add Payment Method"),
        "addToCart": MessageLookupByLibrary.simpleMessage("Add to cart"),
        "addToCartItem":
            MessageLookupByLibrary.simpleMessage("Thêm vào giỏ hàng"),
        "addToCartMessage": m0,
        "addToCartSuccessful":
            MessageLookupByLibrary.simpleMessage("Added to cart successfully!"),
        "addWalletInformation":
            MessageLookupByLibrary.simpleMessage("Add wallet information"),
        "additionalChargeFree": m1,
        "address": MessageLookupByLibrary.simpleMessage("Address"),
        "address120NguyenVanLinhHaiChauDaNang":
            MessageLookupByLibrary.simpleMessage(
                "120 Nguyen Van Linh, Hai Chau, Da Nang"),
        "address35ThaiPhienPhuocNinhHaiChauDaNang":
            MessageLookupByLibrary.simpleMessage(
                "35 Thai Phien, Phuoc Ninh, Hai Chau, Da Nang"),
        "addressNotSet":
            MessageLookupByLibrary.simpleMessage("Address not set"),
        "afterConfirmation": MessageLookupByLibrary.simpleMessage(
            "After confirming this order, all pending orders at the same time will be canceled. Are you sure you want to accept this order?"),
        "all": MessageLookupByLibrary.simpleMessage("All"),
        "allHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Tất cả"),
        "allowLocationAccess":
            MessageLookupByLibrary.simpleMessage("Cho phép truy cập vị trí"),
        "alreadyHaveAnAccount":
            MessageLookupByLibrary.simpleMessage("Already have an account?"),
        "alreadyResponded": MessageLookupByLibrary.simpleMessage("Đã phản hồi"),
        "amountToBePaid":
            MessageLookupByLibrary.simpleMessage("Amount to be paid:"),
        "amountToDeposit":
            MessageLookupByLibrary.simpleMessage("Amount to deposit"),
        "appCost": MessageLookupByLibrary.simpleMessage("App cost"),
        "appliesToOrdersBookedMoreThan3DaysInAdvance":
            MessageLookupByLibrary.simpleMessage(
                "Applies to orders booked more than 3 days in advance."),
        "apply": MessageLookupByLibrary.simpleMessage("Apply"),
        "areUSureCancelOrder": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to cancel this order?"),
        "areYouSureYouWantToLeaveYourAccountGroup":
            MessageLookupByLibrary.simpleMessage(
                "Are you sure you want to leave your account group?"),
        "areYouSureYouWantToPayForThisOrder":
            MessageLookupByLibrary.simpleMessage(
                "Are you sure you want to pay for this order?"),
        "areYouSureYouWantToProceedWithThisTransaction":
            MessageLookupByLibrary.simpleMessage(
                "Are you sure you want to proceed with this transaction?"),
        "availableBalance":
            MessageLookupByLibrary.simpleMessage("Available balance"),
        "availableTime":
            MessageLookupByLibrary.simpleMessage("Remaining Valid Time"),
        "back": MessageLookupByLibrary.simpleMessage("Back"),
        "backToHome": MessageLookupByLibrary.simpleMessage("Back to Home"),
        "balance": MessageLookupByLibrary.simpleMessage("Balance: "),
        "bank": MessageLookupByLibrary.simpleMessage("Bank"),
        "bankAccount": MessageLookupByLibrary.simpleMessage("Bank account"),
        "bankTitle": MessageLookupByLibrary.simpleMessage("Bank"),
        "becomeFamilyHealthTechnician": MessageLookupByLibrary.simpleMessage(
            "BECOME A FAMILY HEALTH TECHNICIAN"),
        "becomePartnerWithFamilyHealth": MessageLookupByLibrary.simpleMessage(
            "Become a partner with Family Health!"),
        "birthYear": MessageLookupByLibrary.simpleMessage("Birth year"),
        "birthday": MessageLookupByLibrary.simpleMessage("Birthday"),
        "bonusGiftFormat": m2,
        "bookNow": MessageLookupByLibrary.simpleMessage("Book now"),
        "buyNow": MessageLookupByLibrary.simpleMessage("Buy now"),
        "cVVCode": MessageLookupByLibrary.simpleMessage("CVV code"),
        "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "cancelOrder": MessageLookupByLibrary.simpleMessage("Cancel Order"),
        "cancelOrderForm": MessageLookupByLibrary.simpleMessage("Cancel Order"),
        "cancelOrderReason":
            MessageLookupByLibrary.simpleMessage("Reason for Cancellation"),
        "cancelOrderSucceed": MessageLookupByLibrary.simpleMessage(
            "You have successfully canceled this order!\nThe amount paid will be refunded to your Family Health wallet within 24 working hours!"),
        "cancelled": MessageLookupByLibrary.simpleMessage("Cancelled"),
        "cannotCombineWithOtherOffers": MessageLookupByLibrary.simpleMessage(
            "Cannot be combined with other offers"),
        "cannotGetCurrentLocation":
            MessageLookupByLibrary.simpleMessage("Bạn chưa bật định vị"),
        "cardAccountNumber":
            MessageLookupByLibrary.simpleMessage("Account Number"),
        "cardHolderName":
            MessageLookupByLibrary.simpleMessage("Cardholder name"),
        "cardNumber": MessageLookupByLibrary.simpleMessage("Card Number"),
        "cardholderName":
            MessageLookupByLibrary.simpleMessage("Cardholder Name"),
        "cart": MessageLookupByLibrary.simpleMessage("Cart"),
        "cashPayment": MessageLookupByLibrary.simpleMessage("Cash Payment"),
        "category": MessageLookupByLibrary.simpleMessage("Danh mục"),
        "certifiedByFamilyHealth":
            MessageLookupByLibrary.simpleMessage("Certified by Family Health"),
        "changeCoupon": MessageLookupByLibrary.simpleMessage(
            "Need to Change Service/Coupon"),
        "changeCurrentAddress":
            MessageLookupByLibrary.simpleMessage("Change current address"),
        "changePaymentMethod":
            MessageLookupByLibrary.simpleMessage("Change Payment Method"),
        "changedPasswordSucceed": MessageLookupByLibrary.simpleMessage(
            "You have successfully changed your password!\nLog in to use the service."),
        "chat": MessageLookupByLibrary.simpleMessage("Chat"),
        "chatWithKTV":
            MessageLookupByLibrary.simpleMessage("Chat with Technician"),
        "checking": MessageLookupByLibrary.simpleMessage("Đang kiểm tra"),
        "choose": MessageLookupByLibrary.simpleMessage("Choose"),
        "choosePaymentMethod":
            MessageLookupByLibrary.simpleMessage("Choose Payment Method"),
        "chooseTime": MessageLookupByLibrary.simpleMessage("Chọn thời gian"),
        "citizenIDNumber":
            MessageLookupByLibrary.simpleMessage("Citizen ID number"),
        "citizenIdHint": MessageLookupByLibrary.simpleMessage(
            "Please upload 2 images of the front and back of your Citizen ID card."),
        "citizenIdImage":
            MessageLookupByLibrary.simpleMessage("Citizen ID Image"),
        "cityOfWork": MessageLookupByLibrary.simpleMessage("City of Work"),
        "clearAllFilter": MessageLookupByLibrary.simpleMessage("Clear All"),
        "client": MessageLookupByLibrary.simpleMessage("Client"),
        "close": MessageLookupByLibrary.simpleMessage("Close"),
        "collaborator": MessageLookupByLibrary.simpleMessage("Collaborator"),
        "comboServiceTitleFormat": m3,
        "comboStatusActivated":
            MessageLookupByLibrary.simpleMessage("Activated"),
        "comboStatusCancelled":
            MessageLookupByLibrary.simpleMessage("Cancelled"),
        "comboStatusCompleted":
            MessageLookupByLibrary.simpleMessage("Completed"),
        "comboStatusDeclined": MessageLookupByLibrary.simpleMessage("Declined"),
        "comboStatusPending": MessageLookupByLibrary.simpleMessage("Pending"),
        "comboTitleFormat": m4,
        "comissionPolicy":
            MessageLookupByLibrary.simpleMessage("Chính sách hoa hồng"),
        "comment": MessageLookupByLibrary.simpleMessage("Nhận xét"),
        "commissionPolicy":
            MessageLookupByLibrary.simpleMessage("Commission Policy"),
        "commissionReceived75LNR": MessageLookupByLibrary.simpleMessage(
            "Commission received (75% LNR)"),
        "commissionRewardStatus":
            MessageLookupByLibrary.simpleMessage("Commission reward status"),
        "commissionWallet":
            MessageLookupByLibrary.simpleMessage("Commission wallet"),
        "commissionWalletBalance":
            MessageLookupByLibrary.simpleMessage("Commission wallet balance"),
        "commissionWalletDepositHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Nạp tiền Hoa Hồng"),
        "commissionWalletReceiveHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Nhận tiền Hoa Hồng"),
        "commissionWalletWithdrawHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Rút tiền Hoa Hồng"),
        "complain": MessageLookupByLibrary.simpleMessage("Khiếu nại"),
        "complainAboutOrder":
            MessageLookupByLibrary.simpleMessage("Complain About This Order"),
        "complainCopiedCode":
            MessageLookupByLibrary.simpleMessage("Đã sao chép mã khiếu nại"),
        "complainDescription": MessageLookupByLibrary.simpleMessage("Mô tả"),
        "complainDetailTitle":
            MessageLookupByLibrary.simpleMessage("Chi tiết khiếu nại"),
        "complainNotFound": MessageLookupByLibrary.simpleMessage(
            "Không tìm thấy thông tin khiếu nại"),
        "complainOrderCode":
            MessageLookupByLibrary.simpleMessage("Mã đơn hàng"),
        "complainPlaceholderDash": MessageLookupByLibrary.simpleMessage("-"),
        "complainProcessedMessage":
            MessageLookupByLibrary.simpleMessage("Khiếu nại đã được xử lý"),
        "complainProcessingDate":
            MessageLookupByLibrary.simpleMessage("Ngày xử lý"),
        "complainReason": MessageLookupByLibrary.simpleMessage("Lý do"),
        "complainRefundCompleted":
            MessageLookupByLibrary.simpleMessage("Hoàn tiền thành công"),
        "complainRefundMethod":
            MessageLookupByLibrary.simpleMessage("Phương thức hoàn tiền"),
        "complainRefundNotCompleted":
            MessageLookupByLibrary.simpleMessage("Chưa hoàn tiền"),
        "complainRequestDetails":
            MessageLookupByLibrary.simpleMessage("Chi tiết yêu cầu"),
        "complainRequestInitialized":
            MessageLookupByLibrary.simpleMessage("Khởi tạo yêu cầu"),
        "complainReturnMethod":
            MessageLookupByLibrary.simpleMessage("Hình thức trả"),
        "complainTotalRefundAmount":
            MessageLookupByLibrary.simpleMessage("Tổng tiền hoàn"),
        "complainTransactionCode":
            MessageLookupByLibrary.simpleMessage("Mã giao dịch"),
        "complaintGuide_order_title":
            MessageLookupByLibrary.simpleMessage("Khiếu nại đơn hàng"),
        "complaintGuide_title":
            MessageLookupByLibrary.simpleMessage("Hướng dẫn khiếu nại"),
        "complaintGuide_transaction_step1": MessageLookupByLibrary.simpleMessage(
            "Bước 1: Truy cập vào phân *Lịch sử giao dịch* trong mục *Ví Tiến*."),
        "complaintGuide_transaction_step2":
            MessageLookupByLibrary.simpleMessage(
                "Bước 2: Tìm giao dịch mà khách hàng gặp vấn đề."),
        "complaintGuide_transaction_step3":
            MessageLookupByLibrary.simpleMessage(
                "Bước 3: Chọn giao dịch và nhấn vào *Khiếu nại*."),
        "complaintGuide_transaction_step4":
            MessageLookupByLibrary.simpleMessage(
                "Bước 4: Điền lý do khiếu nại."),
        "complaintGuide_transaction_step5":
            MessageLookupByLibrary.simpleMessage(
                "Bước 5: Đính kèm bằng chứng (hình ảnh)."),
        "complaintGuide_transaction_step6": MessageLookupByLibrary.simpleMessage(
            "Bước 6: Gửi khiếu nại và theo dõi quá trình xử lý trong mục *Lịch sử khiếu nại*."),
        "complaintGuide_transaction_title":
            MessageLookupByLibrary.simpleMessage("Khiếu nại giao dịch"),
        "complaintManagement":
            MessageLookupByLibrary.simpleMessage("Complaint management"),
        "completeRegistration":
            MessageLookupByLibrary.simpleMessage("Complete registration"),
        "completed": MessageLookupByLibrary.simpleMessage("Completed"),
        "completedOrder":
            MessageLookupByLibrary.simpleMessage("Order Completed"),
        "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
        "confirmCancelOrder":
            MessageLookupByLibrary.simpleMessage("Confirm Order Cancellation"),
        "confirmDeleteAddress": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to delete this address?"),
        "confirmDeleteConversationDescription":
            MessageLookupByLibrary.simpleMessage(
                "Are you sure you want to delete this conversation?"),
        "confirmDeleteConversationTitle":
            MessageLookupByLibrary.simpleMessage("Delete conversation"),
        "confirmDiscardSave":
            MessageLookupByLibrary.simpleMessage("Confirm discard save"),
        "confirmExecution":
            MessageLookupByLibrary.simpleMessage("Confirm execution"),
        "confirmLogoutMessage": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to log out of your account?"),
        "confirmOTPCode":
            MessageLookupByLibrary.simpleMessage("Confirm OTP Code"),
        "confirmOrder": MessageLookupByLibrary.simpleMessage("Confirm order"),
        "confirmOrderCancellationWithPenalty": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to cancel this order? A cancellation fee will apply!"),
        "confirmOrdered": MessageLookupByLibrary.simpleMessage("Confirm Order"),
        "confirmPassword":
            MessageLookupByLibrary.simpleMessage("Confirm Password"),
        "confirmPayment":
            MessageLookupByLibrary.simpleMessage("Confirm payment"),
        "confirmRemoveSavedService": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to remove this service from your saved list?"),
        "confirmScanQRToPay":
            MessageLookupByLibrary.simpleMessage("Confirm Transfer"),
        "confirmationCompleted":
            MessageLookupByLibrary.simpleMessage("Confirmation completed!"),
        "contactInformation":
            MessageLookupByLibrary.simpleMessage("Contact information"),
        "continuation": MessageLookupByLibrary.simpleMessage("Continue"),
        "continueCancelOrder": MessageLookupByLibrary.simpleMessage("Continue"),
        "continueDeposit":
            MessageLookupByLibrary.simpleMessage("Continue deposit"),
        "continueWithdrawal":
            MessageLookupByLibrary.simpleMessage("Continue withdrawal"),
        "copy": MessageLookupByLibrary.simpleMessage("Copy"),
        "copySuccessful":
            MessageLookupByLibrary.simpleMessage("Copied successfully"),
        "country": MessageLookupByLibrary.simpleMessage("Country"),
        "creditDebitCard":
            MessageLookupByLibrary.simpleMessage("Credit/Debit Card"),
        "currentAddress":
            MessageLookupByLibrary.simpleMessage("Current Address"),
        "currentPassword":
            MessageLookupByLibrary.simpleMessage("Current password"),
        "currentPoints": MessageLookupByLibrary.simpleMessage("Current points"),
        "customerInformation":
            MessageLookupByLibrary.simpleMessage("Customer information"),
        "customerReferralCommissionRate": MessageLookupByLibrary.simpleMessage(
            "Customer referral commission rate"),
        "customerReferralDetails":
            MessageLookupByLibrary.simpleMessage("Customer referral details"),
        "customerReferralList":
            MessageLookupByLibrary.simpleMessage("Customer referral list"),
        "customerReview":
            MessageLookupByLibrary.simpleMessage("Customer Reviews"),
        "customerUsedVoucher":
            MessageLookupByLibrary.simpleMessage("Customer has used a voucher"),
        "defaultKey": MessageLookupByLibrary.simpleMessage("Default"),
        "delete": MessageLookupByLibrary.simpleMessage("Delete"),
        "deleteAddress": MessageLookupByLibrary.simpleMessage("Delete Address"),
        "deposit": MessageLookupByLibrary.simpleMessage("Nạp tiền vào ví"),
        "depositForPreOrder": m5,
        "depositHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Nạp tiền"),
        "depositMoney": MessageLookupByLibrary.simpleMessage("Deposit money"),
        "depositMoneyIntoFamilyHealthWallet":
            MessageLookupByLibrary.simpleMessage(
                "Deposit money into Family Health wallet"),
        "depositMoneyIntoWallet":
            MessageLookupByLibrary.simpleMessage("Deposit money into wallet"),
        "depositPayment":
            MessageLookupByLibrary.simpleMessage("Deposit payment"),
        "depositPaymentHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Đặt cọc đơn hàng"),
        "depositPaymentSuccessful":
            MessageLookupByLibrary.simpleMessage("Deposit payment successful!"),
        "depositWithdrawGuide_deposit_title":
            MessageLookupByLibrary.simpleMessage("Hướng dẫn nạp tiền"),
        "depositWithdrawGuide_title":
            MessageLookupByLibrary.simpleMessage("Hướng dẫn nạp/rút tiền"),
        "depositWithdrawGuide_withdraw_step1":
            MessageLookupByLibrary.simpleMessage(
                "Bước 1: Đăng nhập vào tài khoản trong ứng dụng Family Health."),
        "depositWithdrawGuide_withdraw_step2":
            MessageLookupByLibrary.simpleMessage(
                "Bước 2: Truy cập vào Ví Tiền trong mục cá nhân."),
        "depositWithdrawGuide_withdraw_step3":
            MessageLookupByLibrary.simpleMessage("Bước 3: Chọn Rút Tiền."),
        "depositWithdrawGuide_withdraw_step4":
            MessageLookupByLibrary.simpleMessage(
                "Bước 4: Kiểm tra số dư hiện tại và nhập số tiền muốn rút."),
        "depositWithdrawGuide_withdraw_step5":
            MessageLookupByLibrary.simpleMessage(
                "Bước 5: Chọn phương thức nhận tiền (Chuyển khoản ngân hàng)."),
        "depositWithdrawGuide_withdraw_step6":
            MessageLookupByLibrary.simpleMessage(
                "Bước 6: Xác nhận thông tin và gửi yêu cầu."),
        "depositWithdrawGuide_withdraw_step7":
            MessageLookupByLibrary.simpleMessage(
                "Bước 7: Chờ hệ thống xử lý và xác nhận rút tiền."),
        "depositWithdrawGuide_withdraw_title":
            MessageLookupByLibrary.simpleMessage("Hướng dẫn rút tiền"),
        "description": MessageLookupByLibrary.simpleMessage("Description"),
        "detailOfIssues":
            MessageLookupByLibrary.simpleMessage("Chi tiết vấn đề gặp phải"),
        "details": MessageLookupByLibrary.simpleMessage("Details"),
        "didNotReceiveTheOTPCode": MessageLookupByLibrary.simpleMessage(
            "Didn\'t receive the OTP code?"),
        "discountCode": MessageLookupByLibrary.simpleMessage("Discount code"),
        "districtOfWork":
            MessageLookupByLibrary.simpleMessage("District of Work"),
        "districtOrCounty":
            MessageLookupByLibrary.simpleMessage("District/County"),
        "dontHaveAnAccount":
            MessageLookupByLibrary.simpleMessage("Don\'t have an account?"),
        "dontWannaUseService": MessageLookupByLibrary.simpleMessage(
            "Don\'t Want to Use This Service Anymore"),
        "downloadQRCode":
            MessageLookupByLibrary.simpleMessage("Download QR code"),
        "duplicateTransaction":
            MessageLookupByLibrary.simpleMessage("Duplicate transaction"),
        "edit": MessageLookupByLibrary.simpleMessage("Chỉnh sửa"),
        "email": MessageLookupByLibrary.simpleMessage("Email"),
        "emailNotFound":
            MessageLookupByLibrary.simpleMessage("Email not found"),
        "enterAddressInstruction": MessageLookupByLibrary.simpleMessage(
            "Nhập địa chỉ nơi bạn muốn KTV đến chăm sóc.\nSau khi lưu, bạn có thể tiếp tục đặt ngay."),
        "enterDiscountCodeVoucher": MessageLookupByLibrary.simpleMessage(
            "Enter discount code (voucher)"),
        "enterMessage": MessageLookupByLibrary.simpleMessage("Enter message"),
        "enterOTPCodeSentToYourEmailForRegistration":
            MessageLookupByLibrary.simpleMessage(
                "Enter the OTP code sent to your email for registration."),
        "enterReferralCode":
            MessageLookupByLibrary.simpleMessage("Enter referral code"),
        "enterReferralCodeSuccessful": MessageLookupByLibrary.simpleMessage(
            "Referral code entered successfully"),
        "enterTheCorrectOTPCode": MessageLookupByLibrary.simpleMessage(
            "You have successfully verified the OTP.\n Log in to use the service."),
        "enterTheOTPCode": m6,
        "enterYourPhoneNumberToReceiveCode": MessageLookupByLibrary.simpleMessage(
            "Enter your registered phone number below to receive the OTP for password reset."),
        "entitiesLength": m7,
        "entityRating": m8,
        "errorEmpty": m9,
        "exampleProgressiveDiscounts": MessageLookupByLibrary.simpleMessage(
            "Example: If you don\'t use the 10% discount on the first time, you will get a 20% discount the next time, then 30%, 40%, and finally the 5th time will be free."),
        "executionHistory":
            MessageLookupByLibrary.simpleMessage("Execution history"),
        "expectedDrawDate":
            MessageLookupByLibrary.simpleMessage("Expected draw date:"),
        "expertise": MessageLookupByLibrary.simpleMessage("Expertise"),
        "expertiseL": MessageLookupByLibrary.simpleMessage("Expertise:"),
        "expirationDate":
            MessageLookupByLibrary.simpleMessage("Expiration date"),
        "expirationDate17122024":
            MessageLookupByLibrary.simpleMessage("Expiration date: 17/12/2024"),
        "expireDate":
            MessageLookupByLibrary.simpleMessage("Expiry: Not Available"),
        "expireDateNone":
            MessageLookupByLibrary.simpleMessage("Expiry: Not Available"),
        "expireDateUsage": m10,
        "expiryLabel": MessageLookupByLibrary.simpleMessage("Thời hạn"),
        "extraProfileImages": m11,
        "failed": MessageLookupByLibrary.simpleMessage("Failed"),
        "failureTransaction": MessageLookupByLibrary.simpleMessage("Thất bại"),
        "familyHealthPartner":
            MessageLookupByLibrary.simpleMessage("Family Health partner"),
        "familyHealthWallet":
            MessageLookupByLibrary.simpleMessage("Family Health Wallet"),
        "familyHealthWalletBalance": MessageLookupByLibrary.simpleMessage(
            "Family Health wallet balance"),
        "female": MessageLookupByLibrary.simpleMessage("Nữ giới"),
        "fhWalletDepositHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Nạp tiền ví Family Health"),
        "fhWalletReceiveHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Nhận tiền ví Family Health"),
        "fhWalletWithdrawHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Rút tiền ví Family Health"),
        "filter": MessageLookupByLibrary.simpleMessage("Filter"),
        "filterBy": MessageLookupByLibrary.simpleMessage("Filter by"),
        "forgotPassword":
            MessageLookupByLibrary.simpleMessage("Forgot Password?"),
        "forgotYourPassword":
            MessageLookupByLibrary.simpleMessage("Forgot your password?"),
        "forty": MessageLookupByLibrary.simpleMessage("40"),
        "free": MessageLookupByLibrary.simpleMessage("FREE"),
        "frequently_asked_questions":
            MessageLookupByLibrary.simpleMessage("Câu hỏi thường gặp"),
        "friday": MessageLookupByLibrary.simpleMessage("Friday"),
        "from100To249Customers":
            MessageLookupByLibrary.simpleMessage("From 100 - 249 customers"),
        "from1to99Customers":
            MessageLookupByLibrary.simpleMessage("From 1 - 99 customers"),
        "fullBodyMassage":
            MessageLookupByLibrary.simpleMessage("Full-body massage"),
        "fullName": MessageLookupByLibrary.simpleMessage("Full Name"),
        "fundsTransferAfterOrderCompletion": MessageLookupByLibrary.simpleMessage(
            "Funds will be transferred to the wallet after order completion."),
        "gender": MessageLookupByLibrary.simpleMessage("Gender"),
        "goBack": MessageLookupByLibrary.simpleMessage("Go back"),
        "goToLoginPage":
            MessageLookupByLibrary.simpleMessage("Go to login page"),
        "greeting": m12,
        "guideIntroduction":
            MessageLookupByLibrary.simpleMessage("Introduction guide"),
        "guideRedeemPointsForVoucher": MessageLookupByLibrary.simpleMessage(
            "Guide to redeem points for vouchers"),
        "healthNotGuaranteed":
            MessageLookupByLibrary.simpleMessage("Health not guaranteed"),
        "helpCenter": MessageLookupByLibrary.simpleMessage("Help center"),
        "helpCenter_faqs_a1": MessageLookupByLibrary.simpleMessage(
            "Sau khi đăng nhập, bạn chỉ cần chọn dịch vụ massage, chọn thời gian và địa điểm, và xác nhận đặt lịch."),
        "helpCenter_faqs_q1": MessageLookupByLibrary.simpleMessage(
            "Làm thế nào để đặt lịch massage?"),
        "helpCenter_faqs_q2": MessageLookupByLibrary.simpleMessage(
            "Có thể hủy hoặc thay đổi lịch đã đặt không??"),
        "helpCenter_faqs_q3": MessageLookupByLibrary.simpleMessage(
            "Làm thế nào để thanh toán cho dịch vụ?"),
        "helpCenter_faqs_q4": MessageLookupByLibrary.simpleMessage(
            "Có thể xem đánh giá của các nhân viên massage không?"),
        "helpCenter_faqs_q5": MessageLookupByLibrary.simpleMessage(
            "Ứng dụng có hỗ trợ dịch vụ tại nhà không?"),
        "helpCenter_quickActions_commission":
            MessageLookupByLibrary.simpleMessage("Hoa hồng"),
        "helpCenter_quickActions_depositWithdraw":
            MessageLookupByLibrary.simpleMessage("Nạp/rút tiền"),
        "helpCenter_tabs_orders":
            MessageLookupByLibrary.simpleMessage("Đơn hàng"),
        "helpCenter_tabs_payment":
            MessageLookupByLibrary.simpleMessage("Thanh toán"),
        "helpCenter_tabs_promotions":
            MessageLookupByLibrary.simpleMessage("Khuyến mãi"),
        "helpCenter_tabs_suggestions":
            MessageLookupByLibrary.simpleMessage("Gợi ý"),
        "helpCenter_title":
            MessageLookupByLibrary.simpleMessage("Trung tâm trợ giúp"),
        "hide": MessageLookupByLibrary.simpleMessage("Ẩn bớt"),
        "home": MessageLookupByLibrary.simpleMessage("Home"),
        "imageSizeLimit5MB": MessageLookupByLibrary.simpleMessage(
            "- Image size must not exceed 5MB"),
        "inProgress": MessageLookupByLibrary.simpleMessage("In Progress"),
        "incorrectAmount":
            MessageLookupByLibrary.simpleMessage("Incorrect amount"),
        "incorrectCurrentPasswordPleaseTryAgain":
            MessageLookupByLibrary.simpleMessage(
                "You have entered the wrong current password.\nPlease try again!"),
        "incorrectPassword":
            MessageLookupByLibrary.simpleMessage("Incorrect password"),
        "infoNContact":
            MessageLookupByLibrary.simpleMessage("Information & Contact"),
        "introductionInformation":
            MessageLookupByLibrary.simpleMessage("Thông tin hướng dẫn"),
        "invalidCredentials": MessageLookupByLibrary.simpleMessage(
            "Incorrect username or password."),
        "invalidEmail": MessageLookupByLibrary.simpleMessage(
            "Invalid email. Please re-enter."),
        "invalidPassword": MessageLookupByLibrary.simpleMessage(
            "Password must be at least 8 characters, including uppercase letters, numbers and special characters."),
        "invalidPhone": MessageLookupByLibrary.simpleMessage(
            "Invalid phone number. Please re-enter."),
        "invalidUsername": MessageLookupByLibrary.simpleMessage(
            "Số điện thoại hoặc Email không hợp lệ. Vui lòng nhập lại"),
        "inviteSuccessful":
            MessageLookupByLibrary.simpleMessage("Invitation successful"),
        "invoiceManagementGuide_step1": MessageLookupByLibrary.simpleMessage(
            "Bước 1: Vào mục *Ví Hoa Hồng* trên tài khoản."),
        "invoiceManagementGuide_step2": MessageLookupByLibrary.simpleMessage(
            "Bước 2: Xem số dư hoa hồng đã tích lũy."),
        "invoiceManagementGuide_step3": MessageLookupByLibrary.simpleMessage(
            "Bước 3: Nếu muốn rút hoa hồng, chọn Rút Tiền, nhập số tiền muốn rút và xác nhận nhu cầu rút tiền thông thường."),
        "invoiceManagementGuide_step4": MessageLookupByLibrary.simpleMessage(
            "Bước 4: Kiểm tra và theo dõi đơn trạng thái giao dịch rút, hoặc trong mục Lịch Sử Rút Tiền ví hoa hồng."),
        "invoiceManagementGuide_title": MessageLookupByLibrary.simpleMessage(
            "Hướng dẫn quản lý ví hoa hồng"),
        "issuesImage": MessageLookupByLibrary.simpleMessage("Hình ảnh vấn đề"),
        "latest": MessageLookupByLibrary.simpleMessage("Latest"),
        "leaveGroup": MessageLookupByLibrary.simpleMessage("Leave group"),
        "liveStreamingPlatform":
            MessageLookupByLibrary.simpleMessage("Live streaming platform"),
        "locationPermissionDescription": m13,
        "locationPermissionTitle": MessageLookupByLibrary.simpleMessage(
            "Cho phép dùng vị trí của bạn"),
        "login": MessageLookupByLibrary.simpleMessage("Login"),
        "loginNow": MessageLookupByLibrary.simpleMessage("Log in now"),
        "loginToUseService":
            MessageLookupByLibrary.simpleMessage("Log in to use the service"),
        "logout": MessageLookupByLibrary.simpleMessage("Logout"),
        "luckyDrawTitle": MessageLookupByLibrary.simpleMessage("Lucky Spin"),
        "luckyNumberManagement":
            MessageLookupByLibrary.simpleMessage("Lucky Number Management"),
        "luckyRotation":
            MessageLookupByLibrary.simpleMessage("Vòng quay may mắn"),
        "luckySpinCount":
            MessageLookupByLibrary.simpleMessage("Lucky spin count"),
        "male": MessageLookupByLibrary.simpleMessage("Nam giới"),
        "markIsRead": MessageLookupByLibrary.simpleMessage("Mark as read"),
        "massage": MessageLookupByLibrary.simpleMessage("Massage"),
        "massageTechnician":
            MessageLookupByLibrary.simpleMessage("Massage technician"),
        "messages": MessageLookupByLibrary.simpleMessage("Messages"),
        "monday": MessageLookupByLibrary.simpleMessage("Monday"),
        "mondayToFriday": m14,
        "moneyDepositedIntoFamilyHealthWallet":
            MessageLookupByLibrary.simpleMessage(
                "Money deposited into Family Health wallet"),
        "monthlyCombo":
            MessageLookupByLibrary.simpleMessage("Your Monthly Combo"),
        "monthlyComboNormal60":
            MessageLookupByLibrary.simpleMessage("Monthly Combo Normal 60"),
        "moreCustomers250Or": MessageLookupByLibrary.simpleMessage(
            "From 250 customers and above"),
        "navigateToRedeemPointsForVoucherPage":
            MessageLookupByLibrary.simpleMessage(
                "Go to the redeem points for voucher page"),
        "nearby": MessageLookupByLibrary.simpleMessage("Gần bạn"),
        "newNotification":
            MessageLookupByLibrary.simpleMessage("new notification"),
        "newOrdersCountBanner": m15,
        "newOrdersError": MessageLookupByLibrary.simpleMessage(
            "Không thể tải đơn mới. Vui lòng thử lại."),
        "newOrdersTitle": MessageLookupByLibrary.simpleMessage("Có đơn mới!"),
        "newPassword": MessageLookupByLibrary.simpleMessage("New Password"),
        "noSelfPhoto": MessageLookupByLibrary.simpleMessage(
            "- Do not upload virtual, inappropriate photos. The photo should clearly show your face, be sharp, and look professional."),
        "noUsageHistory":
            MessageLookupByLibrary.simpleMessage("Chưa có lịch sử sử dụng"),
        "notAvailable":
            MessageLookupByLibrary.simpleMessage("Not available..."),
        "notHaveAddressNPleaseAddNewOne": MessageLookupByLibrary.simpleMessage(
            "You haven\'t added any addresses.\nPlease add a new one!"),
        "notPaid": MessageLookupByLibrary.simpleMessage("Not paid"),
        "notPerformAsAgreed": MessageLookupByLibrary.simpleMessage(
            "Không thực hiện theo gói đã chọn"),
        "notYetResponded":
            MessageLookupByLibrary.simpleMessage("Chưa phản hồi"),
        "note": MessageLookupByLibrary.simpleMessage("Note:"),
        "noteOne": MessageLookupByLibrary.simpleMessage(
            "Do not upload revealing images. The images should be clear, well-lit, and professional."),
        "noteOnlyAddExpertiseYouProvide": MessageLookupByLibrary.simpleMessage(
            "Note: Only add expertise that you provide"),
        "noteReferredCustomerMustCompleteServiceWithoutVoucher":
            MessageLookupByLibrary.simpleMessage(
                "*Note:* Only referred customers who successfully use the service without using any voucher will be considered a successful referral!"),
        "noteTwo": MessageLookupByLibrary.simpleMessage(
            "Do not upload revealing images. The images should be clear, well-lit, and professional."),
        "notificationEmptySubtitle": MessageLookupByLibrary.simpleMessage(
            "Hiện tại chưa có thông báo nào!"),
        "notificationEmptyTitle":
            MessageLookupByLibrary.simpleMessage("Chưa có thông báo nào!"),
        "notificationTitle":
            MessageLookupByLibrary.simpleMessage("Notification"),
        "now": MessageLookupByLibrary.simpleMessage("Sử dụng ngay"),
        "numOfItems": m16,
        "numOfItemsUsed": m17,
        "numOfMinutes": m18,
        "numOfOption": m19,
        "numOfOptionFormatted": m20,
        "numOfReviews": m21,
        "numOfSelectedServices": m22,
        "numOfTimes": m23,
        "oilMassage30Minutes":
            MessageLookupByLibrary.simpleMessage("Oil massage 30 minutes"),
        "oilMassage60mX1":
            MessageLookupByLibrary.simpleMessage("Oil massage 60m x1"),
        "onlyApplicableWithAdvanceBookingDiscount":
            MessageLookupByLibrary.simpleMessage(
                "Only applicable with advance booking discount."),
        "onlyFrom": MessageLookupByLibrary.simpleMessage("Only from"),
        "optOut": MessageLookupByLibrary.simpleMessage("Opt-out"),
        "or": MessageLookupByLibrary.simpleMessage("Or sign in with"),
        "orderAmount": MessageLookupByLibrary.simpleMessage("Order Amount"),
        "orderBeingPrepared":
            MessageLookupByLibrary.simpleMessage("Order being prepared"),
        "orderCancellationLimitWarning": MessageLookupByLibrary.simpleMessage(
            "Canceling an order more than *3 times per month* will result in account suspension!"),
        "orderCode": MessageLookupByLibrary.simpleMessage("Order Code"),
        "orderComplaintStep1": MessageLookupByLibrary.simpleMessage(
            "Bước 1: Khách hàng đăng nhập vào ứng dụng và truy cập mục *Lịch sử đơn hàng*."),
        "orderComplaintStep2": MessageLookupByLibrary.simpleMessage(
            "Bước 2: Tìm và chọn đơn hàng đã hoàn thành mà khách hàng muốn khiếu nại."),
        "orderComplaintStep3": MessageLookupByLibrary.simpleMessage(
            "Bước 3: Nhấn vào tùy chọn *Khiếu nại* trong chi tiết đơn hàng."),
        "orderComplaintStep4": MessageLookupByLibrary.simpleMessage(
            "Bước 4: Chọn lý do khiếu nại."),
        "orderComplaintStep5": MessageLookupByLibrary.simpleMessage(
            "Bước 5: Mô tả chi tiết khiếu nại và đính kèm hình ảnh (nếu có) để hỗ trợ giải quyết."),
        "orderComplaintStep6": MessageLookupByLibrary.simpleMessage(
            "Bước 6: Gửi *khiếu nại* và theo dõi trong thời gian xử lý trong mục *Khiếu nại* (quản lý đơn hàng)."),
        "orderCompleted":
            MessageLookupByLibrary.simpleMessage("Order completed"),
        "orderCompletionFailedPleaseCheckAgain":
            MessageLookupByLibrary.simpleMessage(
                "Order completion failed. Please check again!"),
        "orderConfirm":
            MessageLookupByLibrary.simpleMessage("Order Confirmation"),
        "orderConfirmedCompletedFundsWillBeTransferredToYourWallet":
            MessageLookupByLibrary.simpleMessage(
                "Order has been confirmed as completed. Funds will be transferred to your wallet."),
        "orderDetail": MessageLookupByLibrary.simpleMessage("Order Details"),
        "orderInProgress":
            MessageLookupByLibrary.simpleMessage("Order in progress"),
        "orderInfo": MessageLookupByLibrary.simpleMessage("Order Information"),
        "orderJourney": MessageLookupByLibrary.simpleMessage("Order Journey"),
        "orderManagement":
            MessageLookupByLibrary.simpleMessage("Order Management"),
        "orderTime": MessageLookupByLibrary.simpleMessage("Order Time"),
        "orderType": MessageLookupByLibrary.simpleMessage("Order type"),
        "ordered": MessageLookupByLibrary.simpleMessage("Ordered"),
        "orders": MessageLookupByLibrary.simpleMessage("Orders"),
        "other": MessageLookupByLibrary.simpleMessage("Other"),
        "otherReason": MessageLookupByLibrary.simpleMessage("Other reason"),
        "ownerName": MessageLookupByLibrary.simpleMessage("Owner\'s name"),
        "package": MessageLookupByLibrary.simpleMessage("Package"),
        "packageNotSelected":
            MessageLookupByLibrary.simpleMessage("Package not selected"),
        "packageTitle": m24,
        "paid": MessageLookupByLibrary.simpleMessage("Paid"),
        "paidHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Thanh toán"),
        "password": MessageLookupByLibrary.simpleMessage("Password"),
        "passwordChangedSuccessfully": MessageLookupByLibrary.simpleMessage(
            "Your password has been changed successfully!"),
        "passwordNotMatching": MessageLookupByLibrary.simpleMessage(
            "Password and confirm password do not match."),
        "pay": MessageLookupByLibrary.simpleMessage("Pay"),
        "payAfterUsingTheService":
            MessageLookupByLibrary.simpleMessage("Pay After Using the Service"),
        "payContent": MessageLookupByLibrary.simpleMessage("Transfer Content"),
        "paymentDetail":
            MessageLookupByLibrary.simpleMessage("Payment Details"),
        "paymentInAdvanceRequired":
            MessageLookupByLibrary.simpleMessage("Payment in advance required"),
        "paymentIssue": MessageLookupByLibrary.simpleMessage("Payment issue"),
        "paymentManagement":
            MessageLookupByLibrary.simpleMessage("Payment Management"),
        "paymentMethod": MessageLookupByLibrary.simpleMessage("Payment Method"),
        "paymentProblem":
            MessageLookupByLibrary.simpleMessage("Payment problem"),
        "penaltyAmount":
            MessageLookupByLibrary.simpleMessage("Penalty amount: "),
        "pending": MessageLookupByLibrary.simpleMessage("Pending"),
        "pendingConfirmation":
            MessageLookupByLibrary.simpleMessage("Pending confirmation"),
        "pendingPayment":
            MessageLookupByLibrary.simpleMessage("Chờ thanh toán"),
        "pendingTransaction":
            MessageLookupByLibrary.simpleMessage("Đang xử lý"),
        "percent": m25,
        "percent10DiscountForSelectedPackage":
            MessageLookupByLibrary.simpleMessage(
                "10% discount for the selected package"),
        "percentDiscountForAdvanceBooking10":
            MessageLookupByLibrary.simpleMessage(
                "10% discount for advance booking"),
        "percentPackageDiscountCode10":
            MessageLookupByLibrary.simpleMessage("10% discount package code"),
        "percentage": m26,
        "personalImageWarning": MessageLookupByLibrary.simpleMessage(
            "Please add at least 2 images"),
        "personalImages":
            MessageLookupByLibrary.simpleMessage("Add Personal Images"),
        "personalNSecurity":
            MessageLookupByLibrary.simpleMessage("Personal & Security"),
        "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
        "phoneNumberAlreadyRegisteredPleaseEnterAnother":
            MessageLookupByLibrary.simpleMessage(
                "This phone number has already been registered.\nPlease enter another number!"),
        "phoneNumberEmail":
            MessageLookupByLibrary.simpleMessage("Số điện thoại/Email"),
        "pleaseAddIDCardImage": MessageLookupByLibrary.simpleMessage(
            "Please add an ID card image."),
        "pleaseAddSelfImage": MessageLookupByLibrary.simpleMessage(
            "Please add a personal image."),
        "pleaseChooseThePackageInTheCombo":
            MessageLookupByLibrary.simpleMessage(
                "Vui lòng chọn gói trong combo trước"),
        "pleaseConfirmEmail":
            MessageLookupByLibrary.simpleMessage("Please confirm your email!"),
        "pleaseEnterCorrectReferralCode": MessageLookupByLibrary.simpleMessage(
            "Please enter the correct referral code"),
        "pleaseEnterReferralCode": MessageLookupByLibrary.simpleMessage(
            "Please enter a referral code"),
        "pleaseEnterTheTechnician":
            MessageLookupByLibrary.simpleMessage("Vui lòng nhập Kỹ Thuật Viên"),
        "pleaseEntering": MessageLookupByLibrary.simpleMessage("Please enter"),
        "pleaseFillAllRequiredFields": MessageLookupByLibrary.simpleMessage(
            "Please fill in all required fields!"),
        "pleaseLoginForBetterService": MessageLookupByLibrary.simpleMessage(
            "Please log in for better service"),
        "pleaseLoginToUseTheService": MessageLookupByLibrary.simpleMessage(
            "Please log in to use the service!"),
        "pleaseMakePartialDepositForPreorder":
            MessageLookupByLibrary.simpleMessage(
                "Please make a partial deposit for the pre-order!"),
        "pleaseRateAtLeastOne": MessageLookupByLibrary.simpleMessage(
            "Vui lòng đánh giá ít nhất 1 mục"),
        "pleaseReEnterTheNewPassword": MessageLookupByLibrary.simpleMessage(
            "Please re-enter the new password for your account!"),
        "pleaseSelectAllFields": MessageLookupByLibrary.simpleMessage(
            "Please select all required fields!"),
        "pleaseSelectDistrictOrCounty": MessageLookupByLibrary.simpleMessage(
            "Please select a district/county."),
        "pleaseSelectEnoughTechnicians": m27,
        "pleaseSelectEnoughTechniciansForServices":
            MessageLookupByLibrary.simpleMessage(
                "Please select enough technicians for each service."),
        "pleaseSelectOneTechnician":
            MessageLookupByLibrary.simpleMessage("Please select 1 technician."),
        "pleaseSelectProvinceOrCity": MessageLookupByLibrary.simpleMessage(
            "Please select a province/city."),
        "pleaseSelectService":
            MessageLookupByLibrary.simpleMessage("Please select a service."),
        "prepare": MessageLookupByLibrary.simpleMessage("In prepare"),
        "priceList": MessageLookupByLibrary.simpleMessage("Price List"),
        "processing": MessageLookupByLibrary.simpleMessage("Processing"),
        "productNotOfGuaranteedQuality": MessageLookupByLibrary.simpleMessage(
            "Sản phẩm sử dụng không đảm bảo chất lượng"),
        "profile": MessageLookupByLibrary.simpleMessage("Profile"),
        "profilePicture":
            MessageLookupByLibrary.simpleMessage("Profile picture"),
        "programDuration":
            MessageLookupByLibrary.simpleMessage("Program duration"),
        "promotion": MessageLookupByLibrary.simpleMessage("Promotion"),
        "promotionCode": m28,
        "promotionOrDiscountProgram":
            MessageLookupByLibrary.simpleMessage("Promotion/Discount program"),
        "promotionPrice": MessageLookupByLibrary.simpleMessage("Promotion"),
        "provinceName": m29,
        "provinceNamed": m30,
        "provinceOrCity": MessageLookupByLibrary.simpleMessage("Province/City"),
        "q100000VNDPerKm":
            MessageLookupByLibrary.simpleMessage("*100,000 VND/km*"),
        "q7km": MessageLookupByLibrary.simpleMessage("*7km*"),
        "qrCode": MessageLookupByLibrary.simpleMessage("QR Code"),
        "qrCodeManagement":
            MessageLookupByLibrary.simpleMessage("Personal QR Code Management"),
        "qualityOfService":
            MessageLookupByLibrary.simpleMessage("Chất lượng dịch vụ"),
        "quantity": m31,
        "quantityFormatted": m32,
        "raffleNumber": MessageLookupByLibrary.simpleMessage("Raffle number:"),
        "rating": m33,
        "reOrder": MessageLookupByLibrary.simpleMessage("Reorder"),
        "reason": MessageLookupByLibrary.simpleMessage("Vấn đề gặp phải"),
        "reasonDetail":
            MessageLookupByLibrary.simpleMessage("Details of the Issue"),
        "receive": MessageLookupByLibrary.simpleMessage("Nhận tiền hoa hồng"),
        "receiveHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Nhận tiền"),
        "receiveTourOffStatus": MessageLookupByLibrary.simpleMessage(
            "Bạn đang TẮT chế độ nhận tour"),
        "receiveTourOnStatus": MessageLookupByLibrary.simpleMessage(
            "Bạn đang BẬT chế độ nhận tour"),
        "received": MessageLookupByLibrary.simpleMessage("Received"),
        "recipientAccount":
            MessageLookupByLibrary.simpleMessage("Recipient account:"),
        "redeemPoints": MessageLookupByLibrary.simpleMessage("Redeem points"),
        "referralBonusTechnicianByLevel": MessageLookupByLibrary.simpleMessage(
            "Hoa hồng giới thiệu kỹ thuật viên theo cấp"),
        "referralCode":
            MessageLookupByLibrary.simpleMessage("Referral Code (if any)"),
        "referralCodeAlreadyUsed": MessageLookupByLibrary.simpleMessage(
            "Referral code has already been used."),
        "referralCodeCanOnlyBeEnteredOncePerAccount":
            MessageLookupByLibrary.simpleMessage(
                "The referral code can only be entered once per account!"),
        "referralCodeEnteredSuccessfully": MessageLookupByLibrary.simpleMessage(
            "Referral code has been successfully entered"),
        "referralCodee":
            MessageLookupByLibrary.simpleMessage("Referral code: "),
        "register": MessageLookupByLibrary.simpleMessage("Register"),
        "registerExpertise":
            MessageLookupByLibrary.simpleMessage("Register expertise"),
        "registration": MessageLookupByLibrary.simpleMessage("REGISTRATION"),
        "registrationSuccessfulPleaseProceedToAccountVerification":
            MessageLookupByLibrary.simpleMessage(
                "Registration successful, please proceed with account verification."),
        "remainingAndExpiry": m34,
        "remainingLabel": MessageLookupByLibrary.simpleMessage("Còn lại"),
        "remainingTime":
            MessageLookupByLibrary.simpleMessage("Thời gian còn lại"),
        "remainingUses07":
            MessageLookupByLibrary.simpleMessage("Remaining: 07 uses"),
        "resendCodeNow":
            MessageLookupByLibrary.simpleMessage("Resend code now!"),
        "resetPassword": MessageLookupByLibrary.simpleMessage("Reset Password"),
        "responseStatus": MessageLookupByLibrary.simpleMessage("Phản hồi"),
        "retry": MessageLookupByLibrary.simpleMessage("Thử lại"),
        "reviewManagement":
            MessageLookupByLibrary.simpleMessage("Review management"),
        "reviewed": MessageLookupByLibrary.simpleMessage("Reviewed"),
        "sameTime": MessageLookupByLibrary.simpleMessage("Same time"),
        "saturday": MessageLookupByLibrary.simpleMessage("Saturday"),
        "save": MessageLookupByLibrary.simpleMessage("Save"),
        "saveEdit": MessageLookupByLibrary.simpleMessage("Save Edit"),
        "saveQRCode": MessageLookupByLibrary.simpleMessage("Save QR Code"),
        "saveQRImageSuccess": MessageLookupByLibrary.simpleMessage(
            "Đã lưu mã QR vào thư viện ảnh!"),
        "saved": MessageLookupByLibrary.simpleMessage("Saved"),
        "savedService": MessageLookupByLibrary.simpleMessage("Saved service"),
        "savedStaff": MessageLookupByLibrary.simpleMessage("Saved staff"),
        "savingTitle":
            MessageLookupByLibrary.simpleMessage("Small Savings Add Up"),
        "scanQRCode": MessageLookupByLibrary.simpleMessage("Scan QR code"),
        "scanQRCodeMessage": MessageLookupByLibrary.simpleMessage(
            "Scan the QR code to pay for the order"),
        "scanQRCodeToPay":
            MessageLookupByLibrary.simpleMessage("Scan QR Code to Pay"),
        "scanQRCodeToPayMessage": MessageLookupByLibrary.simpleMessage(
            "After successfully transferring the amount, please click Confirm Transfer. The system will verify and confirm your transaction!"),
        "scheduleIssue": MessageLookupByLibrary.simpleMessage("Schedule issue"),
        "search": MessageLookupByLibrary.simpleMessage("Search"),
        "seeLater": MessageLookupByLibrary.simpleMessage("Để sau"),
        "seeMoreComments":
            MessageLookupByLibrary.simpleMessage("See More Comments"),
        "selectCalendar":
            MessageLookupByLibrary.simpleMessage("Select Calendar"),
        "selectCreditCardType":
            MessageLookupByLibrary.simpleMessage("Select credit card type"),
        "selectMinute": MessageLookupByLibrary.simpleMessage("Select minute"),
        "selectPackage": MessageLookupByLibrary.simpleMessage("Select package"),
        "selectPackageInCombo": MessageLookupByLibrary.simpleMessage(
            "Select a package in the combo"),
        "selectPackageNow":
            MessageLookupByLibrary.simpleMessage("Select package now"),
        "selectPaymentMethod":
            MessageLookupByLibrary.simpleMessage("Select payment method"),
        "selectPromotion":
            MessageLookupByLibrary.simpleMessage("Select Promotion"),
        "selectService": MessageLookupByLibrary.simpleMessage("Select service"),
        "selectSpecificServiceTime": MessageLookupByLibrary.simpleMessage(
            "Select a specific service time"),
        "selectTechnician":
            MessageLookupByLibrary.simpleMessage("Select technician"),
        "selectTechnicianAgain":
            MessageLookupByLibrary.simpleMessage("Chọn lại KTV"),
        "selectTime": MessageLookupByLibrary.simpleMessage("Select time"),
        "selectTimeAgain":
            MessageLookupByLibrary.simpleMessage("Chọn lại thời gian"),
        "selected": MessageLookupByLibrary.simpleMessage("Selected"),
        "selectedCount": m35,
        "selectedText": m36,
        "sendYourInformation":
            MessageLookupByLibrary.simpleMessage("Submit information"),
        "sent": MessageLookupByLibrary.simpleMessage("Sent"),
        "sentDate": m37,
        "sentHoursAgo": m38,
        "sentMinutesAgo": m39,
        "serveTime": MessageLookupByLibrary.simpleMessage("Service Hours"),
        "serveTimeFormatted": m40,
        "serveTimed": m41,
        "service": MessageLookupByLibrary.simpleMessage("Services"),
        "serviceBookingSuccessfulNotification":
            MessageLookupByLibrary.simpleMessage(
                "You have successfully booked the service!\nWe will notify you when the technician is ready."),
        "serviceBookingTime":
            MessageLookupByLibrary.simpleMessage("Service booking time"),
        "serviceFee": MessageLookupByLibrary.simpleMessage("Service fee"),
        "serviceL": MessageLookupByLibrary.simpleMessage("Service:"),
        "servicePrice":
            MessageLookupByLibrary.simpleMessage("Total Service Fees"),
        "serviceQuality":
            MessageLookupByLibrary.simpleMessage("Service quality"),
        "serviceRegistrationFailedPleaseTryAgain":
            MessageLookupByLibrary.simpleMessage(
                "Service registration failed. Please try again!"),
        "serviceTimeNotCorrect": MessageLookupByLibrary.simpleMessage(
            "Thời gian thực hiện dịch vụ không đúng"),
        "serviceUsed": MessageLookupByLibrary.simpleMessage("Dịch vụ sử dụng"),
        "serviceUsedTime":
            MessageLookupByLibrary.simpleMessage("Service Used Time"),
        "services": MessageLookupByLibrary.simpleMessage("Services"),
        "servicesInPackage":
            MessageLookupByLibrary.simpleMessage("Services in package"),
        "setAsDefaultAddress":
            MessageLookupByLibrary.simpleMessage("Set as default address"),
        "setAsDefaultPaymentAccount": MessageLookupByLibrary.simpleMessage(
            "Set as default payment account"),
        "setPayment": MessageLookupByLibrary.simpleMessage("Make payment"),
        "setService": MessageLookupByLibrary.simpleMessage("Set service"),
        "setServiceSuccessful":
            MessageLookupByLibrary.simpleMessage("Service set successfully"),
        "signIn": MessageLookupByLibrary.simpleMessage("SIGN IN"),
        "signInNow": MessageLookupByLibrary.simpleMessage("Sign in now!"),
        "signUpNow": MessageLookupByLibrary.simpleMessage("Sign up now!"),
        "skip": MessageLookupByLibrary.simpleMessage("Skip"),
        "sorryNoMatchingDataAvailable": MessageLookupByLibrary.simpleMessage(
            "Sorry, no matching data available."),
        "specificAddress":
            MessageLookupByLibrary.simpleMessage("Specific address"),
        "staff": MessageLookupByLibrary.simpleMessage("Staff"),
        "staffIssue": MessageLookupByLibrary.simpleMessage("Staff issue"),
        "starCount": MessageLookupByLibrary.simpleMessage("Số sao"),
        "starEvaluation": MessageLookupByLibrary.simpleMessage("Sao đánh giá"),
        "statistics": MessageLookupByLibrary.simpleMessage("Statistics"),
        "status": MessageLookupByLibrary.simpleMessage("Status"),
        "statusL": MessageLookupByLibrary.simpleMessage("Status:"),
        "statusText": m42,
        "statusValue": m43,
        "step1LoginToFamilyHealthApp": MessageLookupByLibrary.simpleMessage(
            "Bước 1: Đăng nhập vào tài khoản trên ứng dụng Family Health"),
        "step2AccessWalletInPersonalSection":
            MessageLookupByLibrary.simpleMessage(
                "Bước 2: Truy cập vào Ví Tiền trong mục cá nhân."),
        "step3SelectDepositMoney":
            MessageLookupByLibrary.simpleMessage("Bước 3: Chọn Nạp Tiền."),
        "step4ChooseDepositMethod": MessageLookupByLibrary.simpleMessage(
            "Bước 4: Chọn phương thức nạp tiền (Chuyển khoản ngân hàng, Momo, ZaloPay...)."),
        "step5EnterAmountAndConfirm": MessageLookupByLibrary.simpleMessage(
            "Bước 5: Nhập số tiền muốn nạp và xác nhận thông tin."),
        "step6CompleteDepositAndWaitForConfirmation":
            MessageLookupByLibrary.simpleMessage(
                "Bước 6: Hoàn tất nạp tiền theo hướng dẫn và chờ hệ thống xác nhận giao dịch thành công."),
        "submitReview": MessageLookupByLibrary.simpleMessage("Đánh giá"),
        "succeed": MessageLookupByLibrary.simpleMessage("Success"),
        "success": MessageLookupByLibrary.simpleMessage("Success!"),
        "successTransaction":
            MessageLookupByLibrary.simpleMessage("Hoàn thành"),
        "successfulCustomerReferrals": MessageLookupByLibrary.simpleMessage(
            "Successful customer referrals."),
        "successfulTechnicianReferrals": MessageLookupByLibrary.simpleMessage(
            "Successful technician referrals."),
        "successfullyTransaction":
            MessageLookupByLibrary.simpleMessage("Giao dịch thành công"),
        "sunday": MessageLookupByLibrary.simpleMessage("Sunday"),
        "surchargePrice": MessageLookupByLibrary.simpleMessage("Surcharge"),
        "systemAllocation":
            MessageLookupByLibrary.simpleMessage("System allocation"),
        "systemRecorded": MessageLookupByLibrary.simpleMessage(
            "The system has recorded your technician registration. We will review it and respond as soon as possible!\nFor more details, please contact the hotline:\n*0989 898709*"),
        "systemWillAutomaticallyAssignTechnicianIfNoneIsSelectedForService":
            MessageLookupByLibrary.simpleMessage(
                "The system will automatically assign a technician if none is selected for the service."),
        "takeReview": MessageLookupByLibrary.simpleMessage("Leave a Review"),
        "technicalExpertise":
            MessageLookupByLibrary.simpleMessage("Technical expertise"),
        "technicalIssue":
            MessageLookupByLibrary.simpleMessage("Technical issue"),
        "technicalProblem":
            MessageLookupByLibrary.simpleMessage("Technical problem"),
        "technician": MessageLookupByLibrary.simpleMessage("Technician"),
        "technicianBusyMessage": MessageLookupByLibrary.simpleMessage(
            "KTV bạn chọn hiện đang bận. Vui lòng chọn lại KTV."),
        "technicianDetails":
            MessageLookupByLibrary.simpleMessage("Technician details"),
        "technicianImplemented":
            MessageLookupByLibrary.simpleMessage("Kỹ thuật viên thực hiện"),
        "technicianInProgressed":
            MessageLookupByLibrary.simpleMessage("Technician In Progress"),
        "technicianNotSelected":
            MessageLookupByLibrary.simpleMessage("Technician not selected"),
        "technicianNumber": MessageLookupByLibrary.simpleMessage("Technician"),
        "technicianPendingOrdersBanner": m44,
        "technicianReceived": MessageLookupByLibrary.simpleMessage(
            "Technician Received the Order"),
        "technicianReferralDetails":
            MessageLookupByLibrary.simpleMessage("Technician referral details"),
        "technicianReferralList":
            MessageLookupByLibrary.simpleMessage("Technician referral list"),
        "technicianTooFarMessage": MessageLookupByLibrary.simpleMessage(
            "KTV bạn chọn hiện đang ở xa vị trí của bạn. Vui lòng chọn lại KTV."),
        "techniciansNearYou":
            MessageLookupByLibrary.simpleMessage("Technicians near you"),
        "thursday": MessageLookupByLibrary.simpleMessage("Thursday"),
        "time": MessageLookupByLibrary.simpleMessage("Time"),
        "timeNotSelected":
            MessageLookupByLibrary.simpleMessage("Time not selected"),
        "timeTooFarMessage": MessageLookupByLibrary.simpleMessage(
            "Thời gian bạn chọn hiện đang ở quá khứ. Vui lòng chọn thời gian từ tương lai."),
        "timesLabel": MessageLookupByLibrary.simpleMessage("times"),
        "timesUsed": MessageLookupByLibrary.simpleMessage("Lần sử dụng"),
        "topUpNow": MessageLookupByLibrary.simpleMessage("Top up now!"),
        "totalAmount": MessageLookupByLibrary.simpleMessage("Total Amount"),
        "totalNetReceived":
            MessageLookupByLibrary.simpleMessage("Total net received"),
        "totalPrice": MessageLookupByLibrary.simpleMessage("Total Payment"),
        "totalReferrals":
            MessageLookupByLibrary.simpleMessage("Total referrals"),
        "tradingType": MessageLookupByLibrary.simpleMessage("Loại giao dịch"),
        "transactionCode":
            MessageLookupByLibrary.simpleMessage("Transaction code:"),
        "transactionHistories":
            MessageLookupByLibrary.simpleMessage("Transaction Histories"),
        "transactionHistory":
            MessageLookupByLibrary.simpleMessage("Transaction history"),
        "transactionOverview":
            MessageLookupByLibrary.simpleMessage("Transaction overview"),
        "transactionSuccessful":
            MessageLookupByLibrary.simpleMessage("Transaction successful"),
        "transferFailed":
            MessageLookupByLibrary.simpleMessage("Transfer failed"),
        "tuesday": MessageLookupByLibrary.simpleMessage("Tuesday"),
        "turn": MessageLookupByLibrary.simpleMessage("turn"),
        "turnOffReceiveTour":
            MessageLookupByLibrary.simpleMessage("Tắt Nhận tour"),
        "turnOnReceiveTour":
            MessageLookupByLibrary.simpleMessage("Bật Nhận tour"),
        "turningOff": MessageLookupByLibrary.simpleMessage("Đang tắt..."),
        "turningOn": MessageLookupByLibrary.simpleMessage("Đang bật..."),
        "unprofessional": MessageLookupByLibrary.simpleMessage(
            "Kỹ thuật massage không chuyên nghiệp"),
        "updateCartMessage": m45,
        "updateInformationFailed":
            MessageLookupByLibrary.simpleMessage("Update information failed"),
        "updateInformationSuccessful": MessageLookupByLibrary.simpleMessage(
            "Update information successful"),
        "updateOrderJourney":
            MessageLookupByLibrary.simpleMessage("Update order journey"),
        "upgradeAccount":
            MessageLookupByLibrary.simpleMessage("Upgrade account"),
        "urgent": MessageLookupByLibrary.simpleMessage("Urgent"),
        "usageDate": MessageLookupByLibrary.simpleMessage("Ngày sử dụng"),
        "usageHistory": MessageLookupByLibrary.simpleMessage("Lịch sử sử dụng"),
        "usageTime": m46,
        "usageTimeFormatted": m47,
        "usageTimesFormat": m48,
        "use": MessageLookupByLibrary.simpleMessage("Sử dụng"),
        "useCurrentLocation":
            MessageLookupByLibrary.simpleMessage("Sử dụng vị trí hiện tại"),
        "useMonthlyComboNormal60ForThisService":
            MessageLookupByLibrary.simpleMessage(
                "Use Monthly Combo Normal 60 for this service."),
        "useNow": MessageLookupByLibrary.simpleMessage("Use now"),
        "usedPhone": MessageLookupByLibrary.simpleMessage(
            "This phone number is already in use. Please re-enter."),
        "username": MessageLookupByLibrary.simpleMessage("Username"),
        "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
        "viewManagementWallet":
            MessageLookupByLibrary.simpleMessage("View management wallet"),
        "viewNow": MessageLookupByLibrary.simpleMessage("Xem ngay!"),
        "viewOrder": MessageLookupByLibrary.simpleMessage("View Order"),
        "viewOrderJourney":
            MessageLookupByLibrary.simpleMessage("View Order Journey"),
        "viewOrderJourneyy":
            MessageLookupByLibrary.simpleMessage("View order journey"),
        "viewOrders": MessageLookupByLibrary.simpleMessage("Xem đơn hàng"),
        "viewed": MessageLookupByLibrary.simpleMessage("Viewed"),
        "vnd": m49,
        "voucher": MessageLookupByLibrary.simpleMessage("Voucher"),
        "voucherDetails":
            MessageLookupByLibrary.simpleMessage("Voucher details"),
        "voucherManagement": MessageLookupByLibrary.simpleMessage("Voucher"),
        "voucherText": m50,
        "walletManagement":
            MessageLookupByLibrary.simpleMessage("Wallet management"),
        "wardOrCommune": MessageLookupByLibrary.simpleMessage("Ward/Commune"),
        "wednesday": MessageLookupByLibrary.simpleMessage("Wednesday"),
        "weekend": m51,
        "whoAreYou": MessageLookupByLibrary.simpleMessage("Who are you?"),
        "withdraw": MessageLookupByLibrary.simpleMessage("Thanh toán dịch vụ"),
        "withdrawHistoryTransactions":
            MessageLookupByLibrary.simpleMessage("Rút tiền"),
        "withdrawMoney": MessageLookupByLibrary.simpleMessage("Withdraw money"),
        "withdrawToWallet":
            MessageLookupByLibrary.simpleMessage("Withdraw to wallet"),
        "withdrawalAmount":
            MessageLookupByLibrary.simpleMessage("Withdrawal amount"),
        "wrongOTPCode": MessageLookupByLibrary.simpleMessage("Wrong OTP Code"),
        "wrongOTPCodePleaseCheckAgain": MessageLookupByLibrary.simpleMessage(
            "You entered the wrong OTP code. Please check again!"),
        "youGot10PercentDiscount": MessageLookupByLibrary.simpleMessage(
            "You get a 10% service discount for each use. If you don\'t use the discount this time, it will be accumulated for the next service use."),
        "youHaveSuccessfullyPaidTheDepositForTheOrder":
            MessageLookupByLibrary.simpleMessage(
                "You have successfully paid the deposit for the order."),
        "yourApplicationHasBeenSubmitted": MessageLookupByLibrary.simpleMessage(
            "Your application to become a technician has been submitted. We will notify you once your application is approved."),
        "yourExperience":
            MessageLookupByLibrary.simpleMessage("Trải nghiệm của bạn"),
        "yourPersonalInformationHasBeenSavedSuccessfully":
            MessageLookupByLibrary.simpleMessage(
                "Your personal information has been saved successfully!"),
        "yourWalletBalance":
            MessageLookupByLibrary.simpleMessage("Your wallet balance"),
        "yourselfDescription":
            MessageLookupByLibrary.simpleMessage("Describe Yourself")
      };
}
