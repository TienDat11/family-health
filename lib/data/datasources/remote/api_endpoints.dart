class ApiEndpoints {
  static const String api = "/";
  // Auth Endpoints
  static const String login = "/auth/login";
  static const String register = "/auth/register";
  static const String refreshToken = "/auth/refresh_token";
  static const String forgotPassword = "/auth/forgot-password";
  static const String checkOtp = "/auth/check-otp";
  static const String sendOtp = "/auth/re-send-otp";
  static const String updatePassword = "/auth/update-password";
  static const String technicianRegister = "/auth/technician-register";
  static const String technicianServiceRegister =
      "/auth/technician-register-expertise";

  // Feature Endpoints
  static const String banners = "/banners";
  static const String banks = "/banks/users";
  static const String createBanks = "/banks";
  static const String userAddresses = "/address/users";
  static const String addresses = "/address";
  static const String packages = "/packages";
  static const String registrationServices = "/auth/services";
  static const String services = "/services";
  static const String combos = "/month-combos";
  static const String technicians = "/expertise-technicians";
  static const String techniciansIncludeDistance =
      "/expertise-technicians/technician-include-distance";
  static const String userOrders = "/orders/users";
  static const String technicianOrders = "/orders/order-technicians";
  static const String waitPaymentOrders = "/orders/technician";
  static const String updateTechnicianOrders =
      "/orders/order-technician-comfirm";
  static const String orders = "/orders";
  static String cancelOrders(String orderId) => "/orders/cancel-order/$orderId";
  static const String vouchersUsersd = "/vouchers/users";
  static const String vouchers = "/vouchers";
  static const String vouchersVoucherByPoint = "/vouchers/voucher-by-point";
  static const String vouchersChangeVoucher = "/vouchers/change-voucher";
  static const String chat = "$api/chats/room";
  // Profile Endpoints
  static const String profile = "/users/me";
  static const String users = "/users";
  static const String usersQrCode = "/users/qr-code/generate";
  static const String usersQrCodeDownload = "/users/qr-code/download";
  // transaction
  static const String manipulateTransaction =
      "/transaction/manipulate-with-wallet";
  static const String cashTransaction = "/transaction/cash-payment";
  static const String userTransactions = "/transaction/users";
  static const String disableUsers = "/users/disable";
  static const String accumulate = "/accumulate";
  static const String historyAccumulate = "/accumulate/histories";
  static String statisticAccumulate(String userId) =>
      "/accumulate/wallet-comission/statistical?userId=$userId";
  static const String addAccumulate = "/accumulate/introduce";
  static String changePassword(String userId) => "/users/$userId/password";
  static String changeAvatar(String userId) => "/users/$userId/upload-image";
  static String addTechnicianPhotos(String id) {
    return "/auth/technician/$id/upload-image";
  }

  static String fetchUserByQRCode(String pId) {
    return "/auth/profile/$pId";
  }

  static String changeProfileApiEndpoints(String id) => "/users/$id";
  static const String ratings = '/ratings';
  static String ratingCountByStar({String? packageId, String? monthComboId}) {
    if (packageId == null && monthComboId == null) {
      throw ArgumentError(
          "Phải cung cấp một trong hai tham số: packageId hoặc monthComboId");
    }
    return packageId != null
        ? "/ratings/count-rating-by-star?packageId=$packageId"
        : "/ratings/count-rating-by-star?monthComboId=$monthComboId";
  }

  static const String responses = '/responses';
  static String ratingTechnician = '/ratings/rating-technician';
  static const String technicianStatisticsGender = '/statistics/gender';
  static const String technicianStatisticsCountWorkHour =
      '/statistics/count-work-hour';
  static const String technicianStatisticsCountClient =
      '/statistics/count-client';
  static const String technicianStatisticsCountry = '/statistics/country';
  static const String technicianStatisticsWorkHour = '/statistics/work-hour';
  static const String technicianStatisticsTransaction =
      '/statistics/chart/wallet-fh-transaction';
  static const String ordersUsersConfirm = "/orders/users/confirm-order";
  static const String orderComplain = "/complains";
  static const String faq = "/faq";
  static const String notificationUser = "/notifications/user";
  static const String notification = "/notifications";
  static const String notificationsReadAll = "/notifications/read-all";
  static const String faqCategory = "/faq-category";
  static const String favourites = "/favourites";
  static const String favouritesUsers = "/favourites/user";
  static const String technicianComplains = "/complains/technician";
  static const String luckyNumber = "/lucky-number";
  static const String luckyNumberGifts = "/lucky-number/gifts";
  static const String userLuckyNumbers = "/lucky-number/user";
  static const String promotions = "/promotions";
  static const String upgradeAccount = "/account-upgrade";
  static const String upgradeAccountPayment = "$upgradeAccount/payment";
  static String technicianToggleReceiveTour(String userId) =>
      '/users/on-off/$userId';
  static const String commissions = "/commissions";
  static const String updateTechnicianLocation =
      "/expertise-technicians/update-location";
  static const String ordersCheckTimeKTV = "/orders/check-job-time";
  static const String clearDeviceId = "/users/clear-device-id";
  static const String orderMonthCombo = '/orders/month-combo';
  static const String paymentOrderCombo = "/orders/payment-order-combo";
  static const String validateOrderCombo = "/orders/validate-order-combo";
  static const String showQrBank = '/banks/show-qr-bank?isAccountPaymentDefault=true&isPaymentDisplay=true';
}
