// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i87;
import 'package:flutter/material.dart' as _i88;
import 'package:glasses/domain/entities/accumulate_entity.dart' as _i90;
import 'package:glasses/domain/entities/cart_entity.dart' as _i95;
import 'package:glasses/domain/entities/chat_list_item_entity.dart' as _i89;
import 'package:glasses/domain/entities/order_created_entity.dart' as _i93;
import 'package:glasses/domain/entities/technician_order_entity.dart' as _i98;
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart'
    as _i92;
import 'package:glasses/domain/entities/voucher_user_entity.dart' as _i97;
import 'package:glasses/domain/enums/payment_method.dart' as _i94;
import 'package:glasses/domain/enums/user_type.dart' as _i96;
import 'package:glasses/features/enums/enums.dart' as _i91;
import 'package:glasses/features/pages/accumulated_point/accumulated_point_screen.dart'
    as _i1;
import 'package:glasses/features/pages/cart/cart_screen.dart' as _i5;
import 'package:glasses/features/pages/change-password/profile_change_password_screen.dart'
    as _i39;
import 'package:glasses/features/pages/chat/chat_screen.dart' as _i6;
import 'package:glasses/features/pages/combo-detail/combo_detail_screen.dart'
    as _i7;
import 'package:glasses/features/pages/complain/complain_screen.dart' as _i8;
import 'package:glasses/features/pages/complain/transaction_complain_screen.dart'
    as _i73;
import 'package:glasses/features/pages/conversation/conversation_screen.dart'
    as _i9;
import 'package:glasses/features/pages/favorite/favorite_screen.dart' as _i19;
import 'package:glasses/features/pages/forgot/forgot_password_screen.dart'
    as _i20;
import 'package:glasses/features/pages/help_center/help_center_complain_screen.dart'
    as _i21;
import 'package:glasses/features/pages/help_center/help_center_screen.dart'
    as _i22;
import 'package:glasses/features/pages/help_center/help_center_transaction_screen.dart'
    as _i23;
import 'package:glasses/features/pages/help_center/help_center_wallet_screen.dart'
    as _i24;
import 'package:glasses/features/pages/home/home_screen.dart' as _i26;
import 'package:glasses/features/pages/main/main_screen.dart' as _i27;
import 'package:glasses/features/pages/notification/notification_screen.dart'
    as _i28;
import 'package:glasses/features/pages/order-detail/order_detail_screen.dart'
    as _i29;
import 'package:glasses/features/pages/orders/order_screen.dart' as _i30;
import 'package:glasses/features/pages/otp/enter_otp_screen.dart' as _i12;
import 'package:glasses/features/pages/otp/succeed_otp_screen.dart' as _i56;
import 'package:glasses/features/pages/payment-address/payment_address_screen.dart'
    as _i32;
import 'package:glasses/features/pages/payment-deposit-success/payment_deposit_success_screen.dart'
    as _i33;
import 'package:glasses/features/pages/payment-done/payment_success_screen.dart'
    as _i36;
import 'package:glasses/features/pages/payment-method/payment_method_screen.dart'
    as _i34;
import 'package:glasses/features/pages/payment/pay_for_order_screen.dart'
    as _i31;
import 'package:glasses/features/pages/payment/payment_screen.dart' as _i35;
import 'package:glasses/features/pages/profile-address/profile_add_address_screen.dart'
    as _i37;
import 'package:glasses/features/pages/profile-address/profile_edit_address_screen.dart'
    as _i40;
import 'package:glasses/features/pages/profile-payment/add_bank_payment_screen.dart'
    as _i2;
import 'package:glasses/features/pages/profile-payment/add_credit_payment_screen.dart'
    as _i3;
import 'package:glasses/features/pages/profile-payment/add_wallet_payment_screen.dart'
    as _i4;
import 'package:glasses/features/pages/profile-payment/profile_payment_method_screen.dart'
    as _i42;
import 'package:glasses/features/pages/profile-qr/profile_qr_code_screen.dart'
    as _i43;
import 'package:glasses/features/pages/profile/profile_address_screen.dart'
    as _i38;
import 'package:glasses/features/pages/profile/profile_edit_screen.dart'
    as _i41;
import 'package:glasses/features/pages/profile/profile_screen.dart' as _i45;
import 'package:glasses/features/pages/profile/profile_settings_screen.dart'
    as _i46;
import 'package:glasses/features/pages/profile_qr_scan/profile_qr_scan_screen.dart'
    as _i44;
import 'package:glasses/features/pages/qr_scan/qr_scan_screen.dart' as _i47;
import 'package:glasses/features/pages/reset-password/reset_password_screen.dart'
    as _i48;
import 'package:glasses/features/pages/review/review_screen.dart' as _i49;
import 'package:glasses/features/pages/service-detail/service_detail_screen.dart'
    as _i50;
import 'package:glasses/features/pages/service/service_list_screen.dart'
    as _i51;
import 'package:glasses/features/pages/signin/signin_screen.dart' as _i53;
import 'package:glasses/features/pages/signup/signup_screen.dart' as _i54;
import 'package:glasses/features/pages/splash/splash_screen.dart' as _i55;
import 'package:glasses/features/pages/technician-detail/technician_detail_screen.dart'
    as _i61;
import 'package:glasses/features/pages/technicians/technician_list_screen.dart'
    as _i13;
import 'package:glasses/features/pages/transaction/histories_transaction_screen.dart'
    as _i25;
import 'package:glasses/features/pages/usertype/user_type_screen.dart' as _i74;
import 'package:glasses/features/pages/vouchers-details/vouchers_details_screen.dart'
    as _i76;
import 'package:glasses/features/pages/vouchers/voucher_list_screen.dart'
    as _i75;
import 'package:glasses/features/pages/wallet/family_wallet_deposit_screen.dart'
    as _i14;
import 'package:glasses/features/pages/wallet/family_wallet_deposit_success_screen.dart'
    as _i15;
import 'package:glasses/features/pages/wallet/family_wallet_screen.dart'
    as _i16;
import 'package:glasses/features/pages/wallet/family_wallet_withdraw_screen.dart'
    as _i17;
import 'package:glasses/features/pages/wallet/family_wallet_withdraw_success_screen.dart'
    as _i18;
import 'package:glasses/features/techpages/card/add_card/technician_add_cart_screen.dart'
    as _i57;
import 'package:glasses/features/techpages/complains/technician_complain_management_screen.dart'
    as _i60;
import 'package:glasses/features/techpages/notification/technician_notification_screen.dart'
    as _i63;
import 'package:glasses/features/techpages/review_details/technician_review_detail_screen.dart'
    as _i68;
import 'package:glasses/features/techpages/reviews/technician_review_management_screen.dart'
    as _i69;
import 'package:glasses/features/techpages/service-registration/service_registration_screen.dart'
    as _i52;
import 'package:glasses/features/techpages/signup/technician_sign_up_screen.dart'
    as _i70;
import 'package:glasses/features/techpages/statistics/technician_statistics_screen.dart'
    as _i71;
import 'package:glasses/features/techpages/techhome/technician_home_screen.dart'
    as _i62;
import 'package:glasses/features/techpages/techorder/technician_order_screen.dart'
    as _i65;
import 'package:glasses/features/techpages/techorder_detail/technician_order_detail_screen.dart'
    as _i64;
import 'package:glasses/features/techpages/wait_payment_orders/wait_payment_order_detail_screen.dart'
    as _i77;
import 'package:glasses/features/techpages/wait_payment_orders/wait_payment_order_list_screen.dart'
    as _i78;
import 'package:glasses/features/techpages/wait_payment_orders/wait_payment_order_payment_screen.dart'
    as _i79;
import 'package:glasses/features/techpages/wait_payment_orders/wait_payment_withdraw_success_screen.dart'
    as _i80;
import 'package:glasses/features/techpages/wallets/cash/technician_cash_management_screen.dart'
    as _i58;
import 'package:glasses/features/techpages/wallets/cash_transactions/technician_cash_transaction_screen.dart'
    as _i59;
import 'package:glasses/features/techpages/wallets/commission/wallet_commission_management_screen.dart'
    as _i81;
import 'package:glasses/features/techpages/wallets/commission/wallet_commission_transaction_screen.dart'
    as _i82;
import 'package:glasses/features/techpages/wallets/commission/wallet_commission_withdraw_screen.dart'
    as _i83;
import 'package:glasses/features/techpages/wallets/customer/customer_referral_detail_screen.dart'
    as _i10;
import 'package:glasses/features/techpages/wallets/customer/customer_referral_list_screen.dart'
    as _i11;
import 'package:glasses/features/techpages/wallets/family/wallet_family_management_screen.dart'
    as _i84;
import 'package:glasses/features/techpages/wallets/family/wallet_family_transaction_screen.dart'
    as _i85;
import 'package:glasses/features/techpages/wallets/list/wallet_list_management_screen.dart'
    as _i86;
import 'package:glasses/features/techpages/wallets/technician/technician_referral_detail_screen.dart'
    as _i66;
import 'package:glasses/features/techpages/wallets/technician/technician_referral_list_screen.dart'
    as _i67;
import 'package:glasses/features/techpages/wallets/transactions/technician_transaction_management_screen.dart'
    as _i72;

/// generated route for
/// [_i1.AccumulatedPointScreen]
class AccumulatedPointRoute extends _i87.PageRouteInfo<void> {
  const AccumulatedPointRoute({List<_i87.PageRouteInfo>? children})
      : super(
          AccumulatedPointRoute.name,
          initialChildren: children,
        );

  static const String name = 'AccumulatedPointRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i1.AccumulatedPointScreen();
    },
  );
}

/// generated route for
/// [_i2.AddBankPaymentScreen]
class AddBankPaymentRoute extends _i87.PageRouteInfo<void> {
  const AddBankPaymentRoute({List<_i87.PageRouteInfo>? children})
      : super(
          AddBankPaymentRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddBankPaymentRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i2.AddBankPaymentScreen();
    },
  );
}

/// generated route for
/// [_i3.AddCreditPaymentScreen]
class AddCreditPaymentRoute extends _i87.PageRouteInfo<void> {
  const AddCreditPaymentRoute({List<_i87.PageRouteInfo>? children})
      : super(
          AddCreditPaymentRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddCreditPaymentRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i3.AddCreditPaymentScreen();
    },
  );
}

/// generated route for
/// [_i4.AddWalletPaymentScreen]
class AddWalletPaymentRoute extends _i87.PageRouteInfo<void> {
  const AddWalletPaymentRoute({List<_i87.PageRouteInfo>? children})
      : super(
          AddWalletPaymentRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddWalletPaymentRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i4.AddWalletPaymentScreen();
    },
  );
}

/// generated route for
/// [_i5.CartScreen]
class CartRoute extends _i87.PageRouteInfo<void> {
  const CartRoute({List<_i87.PageRouteInfo>? children})
      : super(
          CartRoute.name,
          initialChildren: children,
        );

  static const String name = 'CartRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i5.CartScreen();
    },
  );
}

/// generated route for
/// [_i6.ChatScreen]
class ChatRoute extends _i87.PageRouteInfo<void> {
  const ChatRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ChatRoute.name,
          initialChildren: children,
        );

  static const String name = 'ChatRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i6.ChatScreen();
    },
  );
}

/// generated route for
/// [_i7.ComboDetailScreen]
class ComboDetailRoute extends _i87.PageRouteInfo<ComboDetailRouteArgs> {
  ComboDetailRoute({
    _i88.Key? key,
    required String id,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ComboDetailRoute.name,
          args: ComboDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'ComboDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ComboDetailRouteArgs>();
      return _i7.ComboDetailScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class ComboDetailRouteArgs {
  const ComboDetailRouteArgs({
    this.key,
    required this.id,
  });

  final _i88.Key? key;

  final String id;

  @override
  String toString() {
    return 'ComboDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i8.ComplainScreen]
class ComplainRoute extends _i87.PageRouteInfo<ComplainRouteArgs> {
  ComplainRoute({
    _i88.Key? key,
    String? orderId,
    String? transactionid,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ComplainRoute.name,
          args: ComplainRouteArgs(
            key: key,
            orderId: orderId,
            transactionid: transactionid,
          ),
          initialChildren: children,
        );

  static const String name = 'ComplainRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ComplainRouteArgs>(
          orElse: () => const ComplainRouteArgs());
      return _i8.ComplainScreen(
        key: args.key,
        orderId: args.orderId,
        transactionid: args.transactionid,
      );
    },
  );
}

class ComplainRouteArgs {
  const ComplainRouteArgs({
    this.key,
    this.orderId,
    this.transactionid,
  });

  final _i88.Key? key;

  final String? orderId;

  final String? transactionid;

  @override
  String toString() {
    return 'ComplainRouteArgs{key: $key, orderId: $orderId, transactionid: $transactionid}';
  }
}

/// generated route for
/// [_i9.ConversationScreen]
class ConversationRoute extends _i87.PageRouteInfo<ConversationRouteArgs> {
  ConversationRoute({
    _i88.Key? key,
    required _i89.ChatListItemEntity chatListItemEntity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ConversationRoute.name,
          args: ConversationRouteArgs(
            key: key,
            chatListItemEntity: chatListItemEntity,
          ),
          initialChildren: children,
        );

  static const String name = 'ConversationRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConversationRouteArgs>();
      return _i9.ConversationScreen(
        key: args.key,
        chatListItemEntity: args.chatListItemEntity,
      );
    },
  );
}

class ConversationRouteArgs {
  const ConversationRouteArgs({
    this.key,
    required this.chatListItemEntity,
  });

  final _i88.Key? key;

  final _i89.ChatListItemEntity chatListItemEntity;

  @override
  String toString() {
    return 'ConversationRouteArgs{key: $key, chatListItemEntity: $chatListItemEntity}';
  }
}

/// generated route for
/// [_i10.CustomerReferralDetailScreen]
class CustomerReferralDetailRoute
    extends _i87.PageRouteInfo<CustomerReferralDetailRouteArgs> {
  CustomerReferralDetailRoute({
    _i88.Key? key,
    required _i90.AccumulateHistoryEntity entity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          CustomerReferralDetailRoute.name,
          args: CustomerReferralDetailRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'CustomerReferralDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CustomerReferralDetailRouteArgs>();
      return _i10.CustomerReferralDetailScreen(
        key: args.key,
        entity: args.entity,
      );
    },
  );
}

class CustomerReferralDetailRouteArgs {
  const CustomerReferralDetailRouteArgs({
    this.key,
    required this.entity,
  });

  final _i88.Key? key;

  final _i90.AccumulateHistoryEntity entity;

  @override
  String toString() {
    return 'CustomerReferralDetailRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i11.CustomerReferralListScreen]
class CustomerReferralListRoute extends _i87.PageRouteInfo<void> {
  const CustomerReferralListRoute({List<_i87.PageRouteInfo>? children})
      : super(
          CustomerReferralListRoute.name,
          initialChildren: children,
        );

  static const String name = 'CustomerReferralListRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i11.CustomerReferralListScreen();
    },
  );
}

/// generated route for
/// [_i12.EnterOTPScreen]
class EnterOTPRoute extends _i87.PageRouteInfo<EnterOTPRouteArgs> {
  EnterOTPRoute({
    _i88.Key? key,
    required _i91.OTPScreenType screenType,
    String? id,
    String? email,
    String? phoneNumber,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          EnterOTPRoute.name,
          args: EnterOTPRouteArgs(
            key: key,
            screenType: screenType,
            id: id,
            email: email,
            phoneNumber: phoneNumber,
          ),
          initialChildren: children,
        );

  static const String name = 'EnterOTPRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EnterOTPRouteArgs>();
      return _i12.EnterOTPScreen(
        key: args.key,
        screenType: args.screenType,
        id: args.id,
        email: args.email,
        phoneNumber: args.phoneNumber,
      );
    },
  );
}

class EnterOTPRouteArgs {
  const EnterOTPRouteArgs({
    this.key,
    required this.screenType,
    this.id,
    this.email,
    this.phoneNumber,
  });

  final _i88.Key? key;

  final _i91.OTPScreenType screenType;

  final String? id;

  final String? email;

  final String? phoneNumber;

  @override
  String toString() {
    return 'EnterOTPRouteArgs{key: $key, screenType: $screenType, id: $id, email: $email, phoneNumber: $phoneNumber}';
  }
}

/// generated route for
/// [_i13.ExpertiseTechnicianListScreen]
class ExpertiseTechnicianListRoute extends _i87.PageRouteInfo<void> {
  const ExpertiseTechnicianListRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ExpertiseTechnicianListRoute.name,
          initialChildren: children,
        );

  static const String name = 'ExpertiseTechnicianListRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i13.ExpertiseTechnicianListScreen();
    },
  );
}

/// generated route for
/// [_i14.FamilyWalletDepositScreen]
class FamilyWalletDepositRoute extends _i87.PageRouteInfo<void> {
  const FamilyWalletDepositRoute({List<_i87.PageRouteInfo>? children})
      : super(
          FamilyWalletDepositRoute.name,
          initialChildren: children,
        );

  static const String name = 'FamilyWalletDepositRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i14.FamilyWalletDepositScreen();
    },
  );
}

/// generated route for
/// [_i15.FamilyWalletDepositSuccessScreen]
class FamilyWalletDepositSuccessRoute
    extends _i87.PageRouteInfo<FamilyWalletDepositSuccessRouteArgs> {
  FamilyWalletDepositSuccessRoute({
    _i88.Key? key,
    required _i92.TransactionManipulateEntity entity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          FamilyWalletDepositSuccessRoute.name,
          args: FamilyWalletDepositSuccessRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'FamilyWalletDepositSuccessRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FamilyWalletDepositSuccessRouteArgs>();
      return _i15.FamilyWalletDepositSuccessScreen(
        key: args.key,
        entity: args.entity,
      );
    },
  );
}

class FamilyWalletDepositSuccessRouteArgs {
  const FamilyWalletDepositSuccessRouteArgs({
    this.key,
    required this.entity,
  });

  final _i88.Key? key;

  final _i92.TransactionManipulateEntity entity;

  @override
  String toString() {
    return 'FamilyWalletDepositSuccessRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i16.FamilyWalletScreen]
class FamilyWalletRoute extends _i87.PageRouteInfo<void> {
  const FamilyWalletRoute({List<_i87.PageRouteInfo>? children})
      : super(
          FamilyWalletRoute.name,
          initialChildren: children,
        );

  static const String name = 'FamilyWalletRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i16.FamilyWalletScreen();
    },
  );
}

/// generated route for
/// [_i17.FamilyWalletWithdrawScreen]
class FamilyWalletWithdrawRoute extends _i87.PageRouteInfo<void> {
  const FamilyWalletWithdrawRoute({List<_i87.PageRouteInfo>? children})
      : super(
          FamilyWalletWithdrawRoute.name,
          initialChildren: children,
        );

  static const String name = 'FamilyWalletWithdrawRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i17.FamilyWalletWithdrawScreen();
    },
  );
}

/// generated route for
/// [_i18.FamilyWalletWithdrawSuccessScreen]
class FamilyWalletWithdrawSuccessRoute
    extends _i87.PageRouteInfo<FamilyWalletWithdrawSuccessRouteArgs> {
  FamilyWalletWithdrawSuccessRoute({
    _i88.Key? key,
    required _i92.TransactionManipulateEntity entity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          FamilyWalletWithdrawSuccessRoute.name,
          args: FamilyWalletWithdrawSuccessRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'FamilyWalletWithdrawSuccessRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FamilyWalletWithdrawSuccessRouteArgs>();
      return _i18.FamilyWalletWithdrawSuccessScreen(
        key: args.key,
        entity: args.entity,
      );
    },
  );
}

class FamilyWalletWithdrawSuccessRouteArgs {
  const FamilyWalletWithdrawSuccessRouteArgs({
    this.key,
    required this.entity,
  });

  final _i88.Key? key;

  final _i92.TransactionManipulateEntity entity;

  @override
  String toString() {
    return 'FamilyWalletWithdrawSuccessRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i19.FavoriteScreen]
class FavoriteRoute extends _i87.PageRouteInfo<void> {
  const FavoriteRoute({List<_i87.PageRouteInfo>? children})
      : super(
          FavoriteRoute.name,
          initialChildren: children,
        );

  static const String name = 'FavoriteRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i19.FavoriteScreen();
    },
  );
}

/// generated route for
/// [_i20.ForgotPasswordScreen]
class ForgotPasswordRoute extends _i87.PageRouteInfo<void> {
  const ForgotPasswordRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ForgotPasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i20.ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [_i21.HelpCenterComplainScreen]
class HelpCenterComplainRoute extends _i87.PageRouteInfo<void> {
  const HelpCenterComplainRoute({List<_i87.PageRouteInfo>? children})
      : super(
          HelpCenterComplainRoute.name,
          initialChildren: children,
        );

  static const String name = 'HelpCenterComplainRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i21.HelpCenterComplainScreen();
    },
  );
}

/// generated route for
/// [_i22.HelpCenterScreen]
class HelpCenterRoute extends _i87.PageRouteInfo<void> {
  const HelpCenterRoute({List<_i87.PageRouteInfo>? children})
      : super(
          HelpCenterRoute.name,
          initialChildren: children,
        );

  static const String name = 'HelpCenterRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i22.HelpCenterScreen();
    },
  );
}

/// generated route for
/// [_i23.HelpCenterTransactionScreen]
class HelpCenterTransactionRoute extends _i87.PageRouteInfo<void> {
  const HelpCenterTransactionRoute({List<_i87.PageRouteInfo>? children})
      : super(
          HelpCenterTransactionRoute.name,
          initialChildren: children,
        );

  static const String name = 'HelpCenterTransactionRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i23.HelpCenterTransactionScreen();
    },
  );
}

/// generated route for
/// [_i24.HelpCenterWalletScreen]
class HelpCenterWalletRoute extends _i87.PageRouteInfo<void> {
  const HelpCenterWalletRoute({List<_i87.PageRouteInfo>? children})
      : super(
          HelpCenterWalletRoute.name,
          initialChildren: children,
        );

  static const String name = 'HelpCenterWalletRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i24.HelpCenterWalletScreen();
    },
  );
}

/// generated route for
/// [_i25.HistoriesTransactionScreen]
class HistoriesTransactionRoute extends _i87.PageRouteInfo<void> {
  const HistoriesTransactionRoute({List<_i87.PageRouteInfo>? children})
      : super(
          HistoriesTransactionRoute.name,
          initialChildren: children,
        );

  static const String name = 'HistoriesTransactionRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i25.HistoriesTransactionScreen();
    },
  );
}

/// generated route for
/// [_i26.HomeScreen]
class HomeRoute extends _i87.PageRouteInfo<void> {
  const HomeRoute({List<_i87.PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i26.HomeScreen();
    },
  );
}

/// generated route for
/// [_i27.MainScreen]
class MainRoute extends _i87.PageRouteInfo<void> {
  const MainRoute({List<_i87.PageRouteInfo>? children})
      : super(
          MainRoute.name,
          initialChildren: children,
        );

  static const String name = 'MainRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i27.MainScreen();
    },
  );
}

/// generated route for
/// [_i28.NotificationScreen]
class NotificationRoute extends _i87.PageRouteInfo<void> {
  const NotificationRoute({List<_i87.PageRouteInfo>? children})
      : super(
          NotificationRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotificationRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i28.NotificationScreen();
    },
  );
}

/// generated route for
/// [_i29.OrderDetailScreen]
class OrderDetailRoute extends _i87.PageRouteInfo<OrderDetailRouteArgs> {
  OrderDetailRoute({
    _i88.Key? key,
    required String id,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          OrderDetailRoute.name,
          args: OrderDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'OrderDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderDetailRouteArgs>();
      return _i29.OrderDetailScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class OrderDetailRouteArgs {
  const OrderDetailRouteArgs({
    this.key,
    required this.id,
  });

  final _i88.Key? key;

  final String id;

  @override
  String toString() {
    return 'OrderDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i30.OrderScreen]
class OrderRoute extends _i87.PageRouteInfo<void> {
  const OrderRoute({List<_i87.PageRouteInfo>? children})
      : super(
          OrderRoute.name,
          initialChildren: children,
        );

  static const String name = 'OrderRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i30.OrderScreen();
    },
  );
}

/// generated route for
/// [_i31.PayForOrderScreen]
class PayForOrderRoute extends _i87.PageRouteInfo<PayForOrderRouteArgs> {
  PayForOrderRoute({
    _i88.Key? key,
    required _i93.OrderCreatedEntity entity,
    required _i94.PaymentMethod method,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          PayForOrderRoute.name,
          args: PayForOrderRouteArgs(
            key: key,
            entity: entity,
            method: method,
          ),
          initialChildren: children,
        );

  static const String name = 'PayForOrderRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PayForOrderRouteArgs>();
      return _i31.PayForOrderScreen(
        key: args.key,
        entity: args.entity,
        method: args.method,
      );
    },
  );
}

class PayForOrderRouteArgs {
  const PayForOrderRouteArgs({
    this.key,
    required this.entity,
    required this.method,
  });

  final _i88.Key? key;

  final _i93.OrderCreatedEntity entity;

  final _i94.PaymentMethod method;

  @override
  String toString() {
    return 'PayForOrderRouteArgs{key: $key, entity: $entity, method: $method}';
  }
}

/// generated route for
/// [_i32.PaymentAddressScreen]
class PaymentAddressRoute extends _i87.PageRouteInfo<PaymentAddressRouteArgs> {
  PaymentAddressRoute({
    _i88.Key? key,
    String? id,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          PaymentAddressRoute.name,
          args: PaymentAddressRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'PaymentAddressRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentAddressRouteArgs>(
          orElse: () => const PaymentAddressRouteArgs());
      return _i32.PaymentAddressScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class PaymentAddressRouteArgs {
  const PaymentAddressRouteArgs({
    this.key,
    this.id,
  });

  final _i88.Key? key;

  final String? id;

  @override
  String toString() {
    return 'PaymentAddressRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i33.PaymentDepositSuccessScreen]
class PaymentDepositSuccessRoute extends _i87.PageRouteInfo<void> {
  const PaymentDepositSuccessRoute({List<_i87.PageRouteInfo>? children})
      : super(
          PaymentDepositSuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'PaymentDepositSuccessRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i33.PaymentDepositSuccessScreen();
    },
  );
}

/// generated route for
/// [_i34.PaymentMethodScreen]
class PaymentMethodRoute extends _i87.PageRouteInfo<PaymentMethodRouteArgs> {
  PaymentMethodRoute({
    _i88.Key? key,
    required _i94.PaymentMethod type,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          PaymentMethodRoute.name,
          args: PaymentMethodRouteArgs(
            key: key,
            type: type,
          ),
          initialChildren: children,
        );

  static const String name = 'PaymentMethodRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentMethodRouteArgs>();
      return _i34.PaymentMethodScreen(
        key: args.key,
        type: args.type,
      );
    },
  );
}

class PaymentMethodRouteArgs {
  const PaymentMethodRouteArgs({
    this.key,
    required this.type,
  });

  final _i88.Key? key;

  final _i94.PaymentMethod type;

  @override
  String toString() {
    return 'PaymentMethodRouteArgs{key: $key, type: $type}';
  }
}

/// generated route for
/// [_i35.PaymentScreen]
class PaymentRoute extends _i87.PageRouteInfo<PaymentRouteArgs> {
  PaymentRoute({
    _i88.Key? key,
    List<_i95.CartEntity>? entities,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          PaymentRoute.name,
          args: PaymentRouteArgs(
            key: key,
            entities: entities,
          ),
          initialChildren: children,
        );

  static const String name = 'PaymentRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args =
          data.argsAs<PaymentRouteArgs>(orElse: () => const PaymentRouteArgs());
      return _i35.PaymentScreen(
        key: args.key,
        entities: args.entities,
      );
    },
  );
}

class PaymentRouteArgs {
  const PaymentRouteArgs({
    this.key,
    this.entities,
  });

  final _i88.Key? key;

  final List<_i95.CartEntity>? entities;

  @override
  String toString() {
    return 'PaymentRouteArgs{key: $key, entities: $entities}';
  }
}

/// generated route for
/// [_i36.PaymentSuccessScreen]
class PaymentSuccessRoute extends _i87.PageRouteInfo<PaymentSuccessRouteArgs> {
  PaymentSuccessRoute({
    _i88.Key? key,
    required _i93.OrderCreatedEntity entity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          PaymentSuccessRoute.name,
          args: PaymentSuccessRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'PaymentSuccessRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentSuccessRouteArgs>();
      return _i36.PaymentSuccessScreen(
        key: args.key,
        entity: args.entity,
      );
    },
  );
}

class PaymentSuccessRouteArgs {
  const PaymentSuccessRouteArgs({
    this.key,
    required this.entity,
  });

  final _i88.Key? key;

  final _i93.OrderCreatedEntity entity;

  @override
  String toString() {
    return 'PaymentSuccessRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i37.ProfileAddAddressScreen]
class ProfileAddAddressRoute extends _i87.PageRouteInfo<void> {
  const ProfileAddAddressRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfileAddAddressRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileAddAddressRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i37.ProfileAddAddressScreen();
    },
  );
}

/// generated route for
/// [_i38.ProfileAddressScreen]
class ProfileAddressRoute extends _i87.PageRouteInfo<void> {
  const ProfileAddressRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfileAddressRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileAddressRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i38.ProfileAddressScreen();
    },
  );
}

/// generated route for
/// [_i39.ProfileChangePasswordScreen]
class ProfileChangePasswordRoute extends _i87.PageRouteInfo<void> {
  const ProfileChangePasswordRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfileChangePasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileChangePasswordRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i39.ProfileChangePasswordScreen();
    },
  );
}

/// generated route for
/// [_i40.ProfileEditAddressScreen]
class ProfileEditAddressRoute
    extends _i87.PageRouteInfo<ProfileEditAddressRouteArgs> {
  ProfileEditAddressRoute({
    _i88.Key? key,
    required String id,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ProfileEditAddressRoute.name,
          args: ProfileEditAddressRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'ProfileEditAddressRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileEditAddressRouteArgs>();
      return _i40.ProfileEditAddressScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class ProfileEditAddressRouteArgs {
  const ProfileEditAddressRouteArgs({
    this.key,
    required this.id,
  });

  final _i88.Key? key;

  final String id;

  @override
  String toString() {
    return 'ProfileEditAddressRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i41.ProfileEditScreen]
class ProfileEditRoute extends _i87.PageRouteInfo<void> {
  const ProfileEditRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfileEditRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileEditRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i41.ProfileEditScreen();
    },
  );
}

/// generated route for
/// [_i42.ProfilePaymentMethodScreen]
class ProfilePaymentMethodRoute extends _i87.PageRouteInfo<void> {
  const ProfilePaymentMethodRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfilePaymentMethodRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfilePaymentMethodRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i42.ProfilePaymentMethodScreen();
    },
  );
}

/// generated route for
/// [_i43.ProfileQrCodeScreen]
class ProfileQrCodeRoute extends _i87.PageRouteInfo<void> {
  const ProfileQrCodeRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfileQrCodeRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileQrCodeRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i43.ProfileQrCodeScreen();
    },
  );
}

/// generated route for
/// [_i44.ProfileQrScanScreen]
class ProfileQrScanRoute extends _i87.PageRouteInfo<void> {
  const ProfileQrScanRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfileQrScanRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileQrScanRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i44.ProfileQrScanScreen();
    },
  );
}

/// generated route for
/// [_i45.ProfileScreen]
class ProfileRoute extends _i87.PageRouteInfo<void> {
  const ProfileRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i45.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i46.ProfileSettingsScreen]
class ProfileSettingsRoute extends _i87.PageRouteInfo<void> {
  const ProfileSettingsRoute({List<_i87.PageRouteInfo>? children})
      : super(
          ProfileSettingsRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileSettingsRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i46.ProfileSettingsScreen();
    },
  );
}

/// generated route for
/// [_i47.QrScanScreen]
class QrScanRoute extends _i87.PageRouteInfo<void> {
  const QrScanRoute({List<_i87.PageRouteInfo>? children})
      : super(
          QrScanRoute.name,
          initialChildren: children,
        );

  static const String name = 'QrScanRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i47.QrScanScreen();
    },
  );
}

/// generated route for
/// [_i48.ResetPasswordScreen]
class ResetPasswordRoute extends _i87.PageRouteInfo<ResetPasswordRouteArgs> {
  ResetPasswordRoute({
    _i88.Key? key,
    String? email,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ResetPasswordRoute.name,
          args: ResetPasswordRouteArgs(
            key: key,
            email: email,
          ),
          initialChildren: children,
        );

  static const String name = 'ResetPasswordRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResetPasswordRouteArgs>(
          orElse: () => const ResetPasswordRouteArgs());
      return _i48.ResetPasswordScreen(
        key: args.key,
        email: args.email,
      );
    },
  );
}

class ResetPasswordRouteArgs {
  const ResetPasswordRouteArgs({
    this.key,
    this.email,
  });

  final _i88.Key? key;

  final String? email;

  @override
  String toString() {
    return 'ResetPasswordRouteArgs{key: $key, email: $email}';
  }
}

/// generated route for
/// [_i49.ReviewScreen]
class ReviewRoute extends _i87.PageRouteInfo<ReviewRouteArgs> {
  ReviewRoute({
    _i88.Key? key,
    required String orderId,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ReviewRoute.name,
          args: ReviewRouteArgs(
            key: key,
            orderId: orderId,
          ),
          initialChildren: children,
        );

  static const String name = 'ReviewRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ReviewRouteArgs>();
      return _i49.ReviewScreen(
        key: args.key,
        orderId: args.orderId,
      );
    },
  );
}

class ReviewRouteArgs {
  const ReviewRouteArgs({
    this.key,
    required this.orderId,
  });

  final _i88.Key? key;

  final String orderId;

  @override
  String toString() {
    return 'ReviewRouteArgs{key: $key, orderId: $orderId}';
  }
}

/// generated route for
/// [_i50.ServiceDetailScreen]
class ServiceDetailRoute extends _i87.PageRouteInfo<ServiceDetailRouteArgs> {
  ServiceDetailRoute({
    _i88.Key? key,
    required String id,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ServiceDetailRoute.name,
          args: ServiceDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'ServiceDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceDetailRouteArgs>();
      return _i50.ServiceDetailScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class ServiceDetailRouteArgs {
  const ServiceDetailRouteArgs({
    this.key,
    required this.id,
  });

  final _i88.Key? key;

  final String id;

  @override
  String toString() {
    return 'ServiceDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i51.ServiceListScreen]
class ServiceListRoute extends _i87.PageRouteInfo<ServiceListRouteArgs> {
  ServiceListRoute({
    _i88.Key? key,
    _i51.ServiceListTypeEnum type = _i51.ServiceListTypeEnum.package,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ServiceListRoute.name,
          args: ServiceListRouteArgs(
            key: key,
            type: type,
          ),
          initialChildren: children,
        );

  static const String name = 'ServiceListRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceListRouteArgs>(
          orElse: () => const ServiceListRouteArgs());
      return _i51.ServiceListScreen(
        key: args.key,
        type: args.type,
      );
    },
  );
}

class ServiceListRouteArgs {
  const ServiceListRouteArgs({
    this.key,
    this.type = _i51.ServiceListTypeEnum.package,
  });

  final _i88.Key? key;

  final _i51.ServiceListTypeEnum type;

  @override
  String toString() {
    return 'ServiceListRouteArgs{key: $key, type: $type}';
  }
}

/// generated route for
/// [_i52.ServiceRegistrationScreen]
class ServiceRegistrationRoute
    extends _i87.PageRouteInfo<ServiceRegistrationRouteArgs> {
  ServiceRegistrationRoute({
    _i88.Key? key,
    required String technicianId,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          ServiceRegistrationRoute.name,
          args: ServiceRegistrationRouteArgs(
            key: key,
            technicianId: technicianId,
          ),
          initialChildren: children,
        );

  static const String name = 'ServiceRegistrationRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceRegistrationRouteArgs>();
      return _i52.ServiceRegistrationScreen(
        key: args.key,
        technicianId: args.technicianId,
      );
    },
  );
}

class ServiceRegistrationRouteArgs {
  const ServiceRegistrationRouteArgs({
    this.key,
    required this.technicianId,
  });

  final _i88.Key? key;

  final String technicianId;

  @override
  String toString() {
    return 'ServiceRegistrationRouteArgs{key: $key, technicianId: $technicianId}';
  }
}

/// generated route for
/// [_i53.SignInScreen]
class SignInRoute extends _i87.PageRouteInfo<void> {
  const SignInRoute({List<_i87.PageRouteInfo>? children})
      : super(
          SignInRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignInRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i53.SignInScreen();
    },
  );
}

/// generated route for
/// [_i54.SignUpScreen]
class SignUpRoute extends _i87.PageRouteInfo<SignUpRouteArgs> {
  SignUpRoute({
    _i88.Key? key,
    required _i96.UserType userType,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          SignUpRoute.name,
          args: SignUpRouteArgs(
            key: key,
            userType: userType,
          ),
          initialChildren: children,
        );

  static const String name = 'SignUpRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignUpRouteArgs>();
      return _i54.SignUpScreen(
        key: args.key,
        userType: args.userType,
      );
    },
  );
}

class SignUpRouteArgs {
  const SignUpRouteArgs({
    this.key,
    required this.userType,
  });

  final _i88.Key? key;

  final _i96.UserType userType;

  @override
  String toString() {
    return 'SignUpRouteArgs{key: $key, userType: $userType}';
  }
}

/// generated route for
/// [_i55.SplashScreen]
class SplashRoute extends _i87.PageRouteInfo<void> {
  const SplashRoute({List<_i87.PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i55.SplashScreen();
    },
  );
}

/// generated route for
/// [_i56.SucceedOtpScreen]
class SucceedOtpRoute extends _i87.PageRouteInfo<void> {
  const SucceedOtpRoute({List<_i87.PageRouteInfo>? children})
      : super(
          SucceedOtpRoute.name,
          initialChildren: children,
        );

  static const String name = 'SucceedOtpRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i56.SucceedOtpScreen();
    },
  );
}

/// generated route for
/// [_i57.TechnicianAddCartScreen]
class TechnicianAddCartRoute extends _i87.PageRouteInfo<void> {
  const TechnicianAddCartRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianAddCartRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianAddCartRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i57.TechnicianAddCartScreen();
    },
  );
}

/// generated route for
/// [_i58.TechnicianCashManagementScreen]
class TechnicianCashManagementRoute extends _i87.PageRouteInfo<void> {
  const TechnicianCashManagementRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianCashManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianCashManagementRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i58.TechnicianCashManagementScreen();
    },
  );
}

/// generated route for
/// [_i59.TechnicianCashTransactionScreen]
class TechnicianCashTransactionRoute extends _i87.PageRouteInfo<void> {
  const TechnicianCashTransactionRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianCashTransactionRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianCashTransactionRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i59.TechnicianCashTransactionScreen();
    },
  );
}

/// generated route for
/// [_i60.TechnicianComplainManagementScreen]
class TechnicianComplainManagementRoute extends _i87.PageRouteInfo<void> {
  const TechnicianComplainManagementRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianComplainManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianComplainManagementRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i60.TechnicianComplainManagementScreen();
    },
  );
}

/// generated route for
/// [_i61.TechnicianDetailScreen]
class TechnicianDetailRoute
    extends _i87.PageRouteInfo<TechnicianDetailRouteArgs> {
  TechnicianDetailRoute({
    _i88.Key? key,
    required String expertiseId,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          TechnicianDetailRoute.name,
          args: TechnicianDetailRouteArgs(
            key: key,
            expertiseId: expertiseId,
          ),
          initialChildren: children,
        );

  static const String name = 'TechnicianDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TechnicianDetailRouteArgs>();
      return _i61.TechnicianDetailScreen(
        key: args.key,
        expertiseId: args.expertiseId,
      );
    },
  );
}

class TechnicianDetailRouteArgs {
  const TechnicianDetailRouteArgs({
    this.key,
    required this.expertiseId,
  });

  final _i88.Key? key;

  final String expertiseId;

  @override
  String toString() {
    return 'TechnicianDetailRouteArgs{key: $key, expertiseId: $expertiseId}';
  }
}

/// generated route for
/// [_i62.TechnicianHomeScreen]
class TechnicianHomeRoute extends _i87.PageRouteInfo<void> {
  const TechnicianHomeRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianHomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianHomeRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i62.TechnicianHomeScreen();
    },
  );
}

/// generated route for
/// [_i63.TechnicianNotificationScreen]
class TechnicianNotificationRoute extends _i87.PageRouteInfo<void> {
  const TechnicianNotificationRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianNotificationRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianNotificationRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i63.TechnicianNotificationScreen();
    },
  );
}

/// generated route for
/// [_i64.TechnicianOrderDetailScreen]
class TechnicianOrderDetailRoute
    extends _i87.PageRouteInfo<TechnicianOrderDetailRouteArgs> {
  TechnicianOrderDetailRoute({
    _i88.Key? key,
    required String orderId,
    required String technicianOrderId,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          TechnicianOrderDetailRoute.name,
          args: TechnicianOrderDetailRouteArgs(
            key: key,
            orderId: orderId,
            technicianOrderId: technicianOrderId,
          ),
          initialChildren: children,
        );

  static const String name = 'TechnicianOrderDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TechnicianOrderDetailRouteArgs>();
      return _i64.TechnicianOrderDetailScreen(
        key: args.key,
        orderId: args.orderId,
        technicianOrderId: args.technicianOrderId,
      );
    },
  );
}

class TechnicianOrderDetailRouteArgs {
  const TechnicianOrderDetailRouteArgs({
    this.key,
    required this.orderId,
    required this.technicianOrderId,
  });

  final _i88.Key? key;

  final String orderId;

  final String technicianOrderId;

  @override
  String toString() {
    return 'TechnicianOrderDetailRouteArgs{key: $key, orderId: $orderId, technicianOrderId: $technicianOrderId}';
  }
}

/// generated route for
/// [_i65.TechnicianOrderScreen]
class TechnicianOrderRoute extends _i87.PageRouteInfo<void> {
  const TechnicianOrderRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianOrderRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianOrderRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i65.TechnicianOrderScreen();
    },
  );
}

/// generated route for
/// [_i66.TechnicianReferralDetailScreen]
class TechnicianReferralDetailRoute
    extends _i87.PageRouteInfo<TechnicianReferralDetailRouteArgs> {
  TechnicianReferralDetailRoute({
    _i88.Key? key,
    required _i90.AccumulateHistoryEntity entity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          TechnicianReferralDetailRoute.name,
          args: TechnicianReferralDetailRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'TechnicianReferralDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TechnicianReferralDetailRouteArgs>();
      return _i66.TechnicianReferralDetailScreen(
        key: args.key,
        entity: args.entity,
      );
    },
  );
}

class TechnicianReferralDetailRouteArgs {
  const TechnicianReferralDetailRouteArgs({
    this.key,
    required this.entity,
  });

  final _i88.Key? key;

  final _i90.AccumulateHistoryEntity entity;

  @override
  String toString() {
    return 'TechnicianReferralDetailRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i67.TechnicianReferralListScreen]
class TechnicianReferralListRoute extends _i87.PageRouteInfo<void> {
  const TechnicianReferralListRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianReferralListRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianReferralListRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i67.TechnicianReferralListScreen();
    },
  );
}

/// generated route for
/// [_i68.TechnicianReviewDetailScreen]
class TechnicianReviewDetailRoute
    extends _i87.PageRouteInfo<TechnicianReviewDetailRouteArgs> {
  TechnicianReviewDetailRoute({
    _i88.Key? key,
    required String id,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          TechnicianReviewDetailRoute.name,
          args: TechnicianReviewDetailRouteArgs(
            key: key,
            id: id,
          ),
          rawPathParams: {'id': id},
          initialChildren: children,
        );

  static const String name = 'TechnicianReviewDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<TechnicianReviewDetailRouteArgs>(
          orElse: () =>
              TechnicianReviewDetailRouteArgs(id: pathParams.getString('id')));
      return _i68.TechnicianReviewDetailScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class TechnicianReviewDetailRouteArgs {
  const TechnicianReviewDetailRouteArgs({
    this.key,
    required this.id,
  });

  final _i88.Key? key;

  final String id;

  @override
  String toString() {
    return 'TechnicianReviewDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i69.TechnicianReviewManagementScreen]
class TechnicianReviewManagementRoute extends _i87.PageRouteInfo<void> {
  const TechnicianReviewManagementRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianReviewManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianReviewManagementRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i69.TechnicianReviewManagementScreen();
    },
  );
}

/// generated route for
/// [_i70.TechnicianSignUpScreen]
class TechnicianSignUpRoute extends _i87.PageRouteInfo<void> {
  const TechnicianSignUpRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianSignUpRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianSignUpRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i70.TechnicianSignUpScreen();
    },
  );
}

/// generated route for
/// [_i71.TechnicianStatisticScreen]
class TechnicianStatisticRoute extends _i87.PageRouteInfo<void> {
  const TechnicianStatisticRoute({List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianStatisticRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianStatisticRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i71.TechnicianStatisticScreen();
    },
  );
}

/// generated route for
/// [_i72.TechnicianTransactionManagementScreen]
class TechnicianTransactionManagementRoute extends _i87.PageRouteInfo<void> {
  const TechnicianTransactionManagementRoute(
      {List<_i87.PageRouteInfo>? children})
      : super(
          TechnicianTransactionManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianTransactionManagementRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i72.TechnicianTransactionManagementScreen();
    },
  );
}

/// generated route for
/// [_i73.TransactionComplainScreen]
class TransactionComplainRoute
    extends _i87.PageRouteInfo<TransactionComplainRouteArgs> {
  TransactionComplainRoute({
    _i88.Key? key,
    required String transactionId,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          TransactionComplainRoute.name,
          args: TransactionComplainRouteArgs(
            key: key,
            transactionId: transactionId,
          ),
          initialChildren: children,
        );

  static const String name = 'TransactionComplainRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TransactionComplainRouteArgs>();
      return _i73.TransactionComplainScreen(
        key: args.key,
        transactionId: args.transactionId,
      );
    },
  );
}

class TransactionComplainRouteArgs {
  const TransactionComplainRouteArgs({
    this.key,
    required this.transactionId,
  });

  final _i88.Key? key;

  final String transactionId;

  @override
  String toString() {
    return 'TransactionComplainRouteArgs{key: $key, transactionId: $transactionId}';
  }
}

/// generated route for
/// [_i74.UserTypeScreen]
class UserTypeRoute extends _i87.PageRouteInfo<void> {
  const UserTypeRoute({List<_i87.PageRouteInfo>? children})
      : super(
          UserTypeRoute.name,
          initialChildren: children,
        );

  static const String name = 'UserTypeRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i74.UserTypeScreen();
    },
  );
}

/// generated route for
/// [_i75.VoucherListScreen]
class VoucherListRoute extends _i87.PageRouteInfo<void> {
  const VoucherListRoute({List<_i87.PageRouteInfo>? children})
      : super(
          VoucherListRoute.name,
          initialChildren: children,
        );

  static const String name = 'VoucherListRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i75.VoucherListScreen();
    },
  );
}

/// generated route for
/// [_i76.VouchersDetailsScreen]
class VouchersDetailsRoute
    extends _i87.PageRouteInfo<VouchersDetailsRouteArgs> {
  VouchersDetailsRoute({
    _i88.Key? key,
    required _i97.UserVoucherEntity entity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          VouchersDetailsRoute.name,
          args: VouchersDetailsRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'VouchersDetailsRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VouchersDetailsRouteArgs>();
      return _i76.VouchersDetailsScreen(
        key: args.key,
        entity: args.entity,
      );
    },
  );
}

class VouchersDetailsRouteArgs {
  const VouchersDetailsRouteArgs({
    this.key,
    required this.entity,
  });

  final _i88.Key? key;

  final _i97.UserVoucherEntity entity;

  @override
  String toString() {
    return 'VouchersDetailsRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i77.WaitPaymentOrderDetailScreen]
class WaitPaymentOrderDetailRoute
    extends _i87.PageRouteInfo<WaitPaymentOrderDetailRouteArgs> {
  WaitPaymentOrderDetailRoute({
    _i88.Key? key,
    required String id,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          WaitPaymentOrderDetailRoute.name,
          args: WaitPaymentOrderDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'WaitPaymentOrderDetailRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WaitPaymentOrderDetailRouteArgs>();
      return _i77.WaitPaymentOrderDetailScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class WaitPaymentOrderDetailRouteArgs {
  const WaitPaymentOrderDetailRouteArgs({
    this.key,
    required this.id,
  });

  final _i88.Key? key;

  final String id;

  @override
  String toString() {
    return 'WaitPaymentOrderDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i78.WaitPaymentOrderListScreen]
class WaitPaymentOrderListRoute extends _i87.PageRouteInfo<void> {
  const WaitPaymentOrderListRoute({List<_i87.PageRouteInfo>? children})
      : super(
          WaitPaymentOrderListRoute.name,
          initialChildren: children,
        );

  static const String name = 'WaitPaymentOrderListRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i78.WaitPaymentOrderListScreen();
    },
  );
}

/// generated route for
/// [_i79.WaitPaymentOrderPaymentScreen]
class WaitPaymentOrderPaymentRoute
    extends _i87.PageRouteInfo<WaitPaymentOrderPaymentRouteArgs> {
  WaitPaymentOrderPaymentRoute({
    _i88.Key? key,
    required _i98.TechnicianOrderEntity entity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          WaitPaymentOrderPaymentRoute.name,
          args: WaitPaymentOrderPaymentRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'WaitPaymentOrderPaymentRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WaitPaymentOrderPaymentRouteArgs>();
      return _i79.WaitPaymentOrderPaymentScreen(
        key: args.key,
        entity: args.entity,
      );
    },
  );
}

class WaitPaymentOrderPaymentRouteArgs {
  const WaitPaymentOrderPaymentRouteArgs({
    this.key,
    required this.entity,
  });

  final _i88.Key? key;

  final _i98.TechnicianOrderEntity entity;

  @override
  String toString() {
    return 'WaitPaymentOrderPaymentRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i80.WaitPaymentWithdrawSuccessScreen]
class WaitPaymentWithdrawSuccessRoute
    extends _i87.PageRouteInfo<WaitPaymentWithdrawSuccessRouteArgs> {
  WaitPaymentWithdrawSuccessRoute({
    _i88.Key? key,
    required _i92.CashTransactionManipulateEntity entity,
    List<_i87.PageRouteInfo>? children,
  }) : super(
          WaitPaymentWithdrawSuccessRoute.name,
          args: WaitPaymentWithdrawSuccessRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'WaitPaymentWithdrawSuccessRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WaitPaymentWithdrawSuccessRouteArgs>();
      return _i80.WaitPaymentWithdrawSuccessScreen(
        key: args.key,
        entity: args.entity,
      );
    },
  );
}

class WaitPaymentWithdrawSuccessRouteArgs {
  const WaitPaymentWithdrawSuccessRouteArgs({
    this.key,
    required this.entity,
  });

  final _i88.Key? key;

  final _i92.CashTransactionManipulateEntity entity;

  @override
  String toString() {
    return 'WaitPaymentWithdrawSuccessRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i81.WalletCommissionManagementScreen]
class WalletCommissionManagementRoute extends _i87.PageRouteInfo<void> {
  const WalletCommissionManagementRoute({List<_i87.PageRouteInfo>? children})
      : super(
          WalletCommissionManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletCommissionManagementRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i81.WalletCommissionManagementScreen();
    },
  );
}

/// generated route for
/// [_i82.WalletCommissionTransactionScreen]
class WalletCommissionTransactionRoute extends _i87.PageRouteInfo<void> {
  const WalletCommissionTransactionRoute({List<_i87.PageRouteInfo>? children})
      : super(
          WalletCommissionTransactionRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletCommissionTransactionRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i82.WalletCommissionTransactionScreen();
    },
  );
}

/// generated route for
/// [_i83.WalletCommissionWithdrawScreen]
class WalletCommissionWithdrawRoute extends _i87.PageRouteInfo<void> {
  const WalletCommissionWithdrawRoute({List<_i87.PageRouteInfo>? children})
      : super(
          WalletCommissionWithdrawRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletCommissionWithdrawRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i83.WalletCommissionWithdrawScreen();
    },
  );
}

/// generated route for
/// [_i84.WalletFamilyManagementScreen]
class WalletFamilyManagementRoute extends _i87.PageRouteInfo<void> {
  const WalletFamilyManagementRoute({List<_i87.PageRouteInfo>? children})
      : super(
          WalletFamilyManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletFamilyManagementRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i84.WalletFamilyManagementScreen();
    },
  );
}

/// generated route for
/// [_i85.WalletFamilyTransactionScreen]
class WalletFamilyTransactionRoute extends _i87.PageRouteInfo<void> {
  const WalletFamilyTransactionRoute({List<_i87.PageRouteInfo>? children})
      : super(
          WalletFamilyTransactionRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletFamilyTransactionRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i85.WalletFamilyTransactionScreen();
    },
  );
}

/// generated route for
/// [_i86.WalletListManagementScreen]
class WalletListManagementRoute extends _i87.PageRouteInfo<void> {
  const WalletListManagementRoute({List<_i87.PageRouteInfo>? children})
      : super(
          WalletListManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletListManagementRoute';

  static _i87.PageInfo page = _i87.PageInfo(
    name,
    builder: (data) {
      return const _i86.WalletListManagementScreen();
    },
  );
}
