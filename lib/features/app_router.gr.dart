// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i58;
import 'package:flutter/material.dart' as _i59;
import 'package:glasses/domain/entities/cart_entity.dart' as _i62;
import 'package:glasses/domain/entities/chat_list_item_entity.dart' as _i60;
import 'package:glasses/domain/entities/order_created_entity.dart' as _i63;
import 'package:glasses/features/enums/enums.dart' as _i61;
import 'package:glasses/features/pages/cart/cart_screen.dart' as _i4;
import 'package:glasses/features/pages/change-password/profile_change_password_screen.dart'
    as _i31;
import 'package:glasses/features/pages/chat/chat_screen.dart' as _i5;
import 'package:glasses/features/pages/combo-detail/combo_detail_screen.dart'
    as _i6;
import 'package:glasses/features/pages/conversation/conversation_screen.dart'
    as _i7;
import 'package:glasses/features/pages/favorite/favorite_screen.dart' as _i16;
import 'package:glasses/features/pages/forgot/forgot_password_screen.dart'
    as _i17;
import 'package:glasses/features/pages/home/home_screen.dart' as _i19;
import 'package:glasses/features/pages/main/main_screen.dart' as _i20;
import 'package:glasses/features/pages/notification/notification_screen.dart'
    as _i21;
import 'package:glasses/features/pages/order-detail/order_detail_screen.dart'
    as _i22;
import 'package:glasses/features/pages/orders/order_screen.dart' as _i23;
import 'package:glasses/features/pages/otp/enter_otp_screen.dart' as _i10;
import 'package:glasses/features/pages/otp/succeed_otp_screen.dart' as _i46;
import 'package:glasses/features/pages/payment-address/payment_address_screen.dart'
    as _i24;
import 'package:glasses/features/pages/payment-deposit-success/payment_deposit_success_screen.dart'
    as _i25;
import 'package:glasses/features/pages/payment-done/payment_success_screen.dart'
    as _i28;
import 'package:glasses/features/pages/payment-method/payment_method_screen.dart'
    as _i26;
import 'package:glasses/features/pages/payment/payment_screen.dart' as _i27;
import 'package:glasses/features/pages/profile-address/profile_add_address_screen.dart'
    as _i29;
import 'package:glasses/features/pages/profile-address/profile_edit_address_screen.dart'
    as _i32;
import 'package:glasses/features/pages/profile-payment/add_bank_payment_screen.dart'
    as _i1;
import 'package:glasses/features/pages/profile-payment/add_credit_payment_screen.dart'
    as _i2;
import 'package:glasses/features/pages/profile-payment/add_wallet_payment_screen.dart'
    as _i3;
import 'package:glasses/features/pages/profile-payment/profile_payment_method_screen.dart'
    as _i34;
import 'package:glasses/features/pages/profile-qr/profile_qr_code_screen.dart'
    as _i35;
import 'package:glasses/features/pages/profile/profile_address_screen.dart'
    as _i30;
import 'package:glasses/features/pages/profile/profile_edit_screen.dart'
    as _i33;
import 'package:glasses/features/pages/profile/profile_screen.dart' as _i36;
import 'package:glasses/features/pages/profile/profile_settings_screen.dart'
    as _i37;
import 'package:glasses/features/pages/reset-password/reset_password_screen.dart'
    as _i38;
import 'package:glasses/features/pages/service-detail/service_detail_screen.dart'
    as _i39;
import 'package:glasses/features/pages/service/service_list_screen.dart'
    as _i40;
import 'package:glasses/features/pages/signin/signin_screen.dart' as _i42;
import 'package:glasses/features/pages/signup/signup_screen.dart' as _i43;
import 'package:glasses/features/pages/splash/splash_screen.dart' as _i44;
import 'package:glasses/features/pages/staffs/detail/staff_detail_screen.dart'
    as _i45;
import 'package:glasses/features/pages/transaction/histories_transaction_screen.dart'
    as _i18;
import 'package:glasses/features/pages/usertype/user_type_screen.dart' as _i53;
import 'package:glasses/features/pages/vouchers/voucher_list_screen.dart'
    as _i54;
import 'package:glasses/features/pages/wallet/family_wallet_deposit_screen.dart'
    as _i11;
import 'package:glasses/features/pages/wallet/family_wallet_deposit_success_screen.dart'
    as _i12;
import 'package:glasses/features/pages/wallet/family_wallet_screen.dart'
    as _i13;
import 'package:glasses/features/pages/wallet/family_wallet_withdraw_screen.dart'
    as _i14;
import 'package:glasses/features/pages/wallet/family_wallet_withdraw_success_screen.dart'
    as _i15;
import 'package:glasses/features/techpages/service-registration/service_registration_screen.dart'
    as _i41;
import 'package:glasses/features/techpages/signup/technician_sign_up_screen.dart'
    as _i52;
import 'package:glasses/features/techpages/techhome/technician_home_screen.dart'
    as _i47;
import 'package:glasses/features/techpages/techorder/technician_order_screen.dart'
    as _i49;
import 'package:glasses/features/techpages/techorder_detail/technician_order_detail_screen.dart'
    as _i48;
import 'package:glasses/features/techpages/wallets/commission/wallet_commission_management_screen.dart'
    as _i55;
import 'package:glasses/features/techpages/wallets/customer/customer_referral_detail_screen.dart'
    as _i8;
import 'package:glasses/features/techpages/wallets/customer/customer_referral_list_screen.dart'
    as _i9;
import 'package:glasses/features/techpages/wallets/family/wallet_family_management_screen.dart'
    as _i56;
import 'package:glasses/features/techpages/wallets/list/wallet_list_management_screen.dart'
    as _i57;
import 'package:glasses/features/techpages/wallets/technician/technician_referral_detail_screen.dart'
    as _i50;
import 'package:glasses/features/techpages/wallets/technician/technician_referral_list_screen.dart'
    as _i51;

/// generated route for
/// [_i1.AddBankPaymentScreen]
class AddBankPaymentRoute extends _i58.PageRouteInfo<void> {
  const AddBankPaymentRoute({List<_i58.PageRouteInfo>? children})
      : super(
          AddBankPaymentRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddBankPaymentRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i1.AddBankPaymentScreen();
    },
  );
}

/// generated route for
/// [_i2.AddCreditPaymentScreen]
class AddCreditPaymentRoute extends _i58.PageRouteInfo<void> {
  const AddCreditPaymentRoute({List<_i58.PageRouteInfo>? children})
      : super(
          AddCreditPaymentRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddCreditPaymentRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i2.AddCreditPaymentScreen();
    },
  );
}

/// generated route for
/// [_i3.AddWalletPaymentScreen]
class AddWalletPaymentRoute extends _i58.PageRouteInfo<void> {
  const AddWalletPaymentRoute({List<_i58.PageRouteInfo>? children})
      : super(
          AddWalletPaymentRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddWalletPaymentRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i3.AddWalletPaymentScreen();
    },
  );
}

/// generated route for
/// [_i4.CartScreen]
class CartRoute extends _i58.PageRouteInfo<void> {
  const CartRoute({List<_i58.PageRouteInfo>? children})
      : super(
          CartRoute.name,
          initialChildren: children,
        );

  static const String name = 'CartRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i4.CartScreen();
    },
  );
}

/// generated route for
/// [_i5.ChatScreen]
class ChatRoute extends _i58.PageRouteInfo<void> {
  const ChatRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ChatRoute.name,
          initialChildren: children,
        );

  static const String name = 'ChatRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i5.ChatScreen();
    },
  );
}

/// generated route for
/// [_i6.ComboDetailScreen]
class ComboDetailRoute extends _i58.PageRouteInfo<ComboDetailRouteArgs> {
  ComboDetailRoute({
    _i59.Key? key,
    required String id,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          ComboDetailRoute.name,
          args: ComboDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'ComboDetailRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ComboDetailRouteArgs>();
      return _i6.ComboDetailScreen(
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

  final _i59.Key? key;

  final String id;

  @override
  String toString() {
    return 'ComboDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i7.ConversationScreen]
class ConversationRoute extends _i58.PageRouteInfo<ConversationRouteArgs> {
  ConversationRoute({
    _i59.Key? key,
    required _i60.ChatListItemEntity chatListItemEntity,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          ConversationRoute.name,
          args: ConversationRouteArgs(
            key: key,
            chatListItemEntity: chatListItemEntity,
          ),
          initialChildren: children,
        );

  static const String name = 'ConversationRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConversationRouteArgs>();
      return _i7.ConversationScreen(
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

  final _i59.Key? key;

  final _i60.ChatListItemEntity chatListItemEntity;

  @override
  String toString() {
    return 'ConversationRouteArgs{key: $key, chatListItemEntity: $chatListItemEntity}';
  }
}

/// generated route for
/// [_i8.CustomerReferralDetailScreen]
class CustomerReferralDetailRoute
    extends _i58.PageRouteInfo<CustomerReferralDetailRouteArgs> {
  CustomerReferralDetailRoute({
    _i59.Key? key,
    required String id,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          CustomerReferralDetailRoute.name,
          args: CustomerReferralDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'CustomerReferralDetailRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CustomerReferralDetailRouteArgs>();
      return _i8.CustomerReferralDetailScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class CustomerReferralDetailRouteArgs {
  const CustomerReferralDetailRouteArgs({
    this.key,
    required this.id,
  });

  final _i59.Key? key;

  final String id;

  @override
  String toString() {
    return 'CustomerReferralDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i9.CustomerReferralListScreen]
class CustomerReferralListRoute extends _i58.PageRouteInfo<void> {
  const CustomerReferralListRoute({List<_i58.PageRouteInfo>? children})
      : super(
          CustomerReferralListRoute.name,
          initialChildren: children,
        );

  static const String name = 'CustomerReferralListRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i9.CustomerReferralListScreen();
    },
  );
}

/// generated route for
/// [_i10.EnterOTPScreen]
class EnterOTPRoute extends _i58.PageRouteInfo<EnterOTPRouteArgs> {
  EnterOTPRoute({
    _i59.Key? key,
    required _i61.OTPScreenType screenType,
    String? id,
    String? email,
    String? phoneNumber,
    List<_i58.PageRouteInfo>? children,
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

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EnterOTPRouteArgs>();
      return _i10.EnterOTPScreen(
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

  final _i59.Key? key;

  final _i61.OTPScreenType screenType;

  final String? id;

  final String? email;

  final String? phoneNumber;

  @override
  String toString() {
    return 'EnterOTPRouteArgs{key: $key, screenType: $screenType, id: $id, email: $email, phoneNumber: $phoneNumber}';
  }
}

/// generated route for
/// [_i11.FamilyWalletDepositScreen]
class FamilyWalletDepositRoute extends _i58.PageRouteInfo<void> {
  const FamilyWalletDepositRoute({List<_i58.PageRouteInfo>? children})
      : super(
          FamilyWalletDepositRoute.name,
          initialChildren: children,
        );

  static const String name = 'FamilyWalletDepositRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i11.FamilyWalletDepositScreen();
    },
  );
}

/// generated route for
/// [_i12.FamilyWalletDepositSuccessScreen]
class FamilyWalletDepositSuccessRoute extends _i58.PageRouteInfo<void> {
  const FamilyWalletDepositSuccessRoute({List<_i58.PageRouteInfo>? children})
      : super(
          FamilyWalletDepositSuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'FamilyWalletDepositSuccessRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i12.FamilyWalletDepositSuccessScreen();
    },
  );
}

/// generated route for
/// [_i13.FamilyWalletScreen]
class FamilyWalletRoute extends _i58.PageRouteInfo<void> {
  const FamilyWalletRoute({List<_i58.PageRouteInfo>? children})
      : super(
          FamilyWalletRoute.name,
          initialChildren: children,
        );

  static const String name = 'FamilyWalletRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i13.FamilyWalletScreen();
    },
  );
}

/// generated route for
/// [_i14.FamilyWalletWithdrawScreen]
class FamilyWalletWithdrawRoute extends _i58.PageRouteInfo<void> {
  const FamilyWalletWithdrawRoute({List<_i58.PageRouteInfo>? children})
      : super(
          FamilyWalletWithdrawRoute.name,
          initialChildren: children,
        );

  static const String name = 'FamilyWalletWithdrawRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i14.FamilyWalletWithdrawScreen();
    },
  );
}

/// generated route for
/// [_i15.FamilyWalletWithdrawSuccessScreen]
class FamilyWalletWithdrawSuccessRoute extends _i58.PageRouteInfo<void> {
  const FamilyWalletWithdrawSuccessRoute({List<_i58.PageRouteInfo>? children})
      : super(
          FamilyWalletWithdrawSuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'FamilyWalletWithdrawSuccessRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i15.FamilyWalletWithdrawSuccessScreen();
    },
  );
}

/// generated route for
/// [_i16.FavoriteScreen]
class FavoriteRoute extends _i58.PageRouteInfo<void> {
  const FavoriteRoute({List<_i58.PageRouteInfo>? children})
      : super(
          FavoriteRoute.name,
          initialChildren: children,
        );

  static const String name = 'FavoriteRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i16.FavoriteScreen();
    },
  );
}

/// generated route for
/// [_i17.ForgotPasswordScreen]
class ForgotPasswordRoute extends _i58.PageRouteInfo<void> {
  const ForgotPasswordRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ForgotPasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i17.ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [_i18.HistoriesTransactionScreen]
class HistoriesTransactionRoute extends _i58.PageRouteInfo<void> {
  const HistoriesTransactionRoute({List<_i58.PageRouteInfo>? children})
      : super(
          HistoriesTransactionRoute.name,
          initialChildren: children,
        );

  static const String name = 'HistoriesTransactionRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i18.HistoriesTransactionScreen();
    },
  );
}

/// generated route for
/// [_i19.HomeScreen]
class HomeRoute extends _i58.PageRouteInfo<void> {
  const HomeRoute({List<_i58.PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i19.HomeScreen();
    },
  );
}

/// generated route for
/// [_i20.MainScreen]
class MainRoute extends _i58.PageRouteInfo<void> {
  const MainRoute({List<_i58.PageRouteInfo>? children})
      : super(
          MainRoute.name,
          initialChildren: children,
        );

  static const String name = 'MainRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i20.MainScreen();
    },
  );
}

/// generated route for
/// [_i21.NotificationScreen]
class NotificationRoute extends _i58.PageRouteInfo<void> {
  const NotificationRoute({List<_i58.PageRouteInfo>? children})
      : super(
          NotificationRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotificationRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i21.NotificationScreen();
    },
  );
}

/// generated route for
/// [_i22.OrderDetailScreen]
class OrderDetailRoute extends _i58.PageRouteInfo<OrderDetailRouteArgs> {
  OrderDetailRoute({
    _i59.Key? key,
    required String id,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          OrderDetailRoute.name,
          args: OrderDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'OrderDetailRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OrderDetailRouteArgs>();
      return _i22.OrderDetailScreen(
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

  final _i59.Key? key;

  final String id;

  @override
  String toString() {
    return 'OrderDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i23.OrderScreen]
class OrderRoute extends _i58.PageRouteInfo<void> {
  const OrderRoute({List<_i58.PageRouteInfo>? children})
      : super(
          OrderRoute.name,
          initialChildren: children,
        );

  static const String name = 'OrderRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i23.OrderScreen();
    },
  );
}

/// generated route for
/// [_i24.PaymentAddressScreen]
class PaymentAddressRoute extends _i58.PageRouteInfo<PaymentAddressRouteArgs> {
  PaymentAddressRoute({
    _i59.Key? key,
    String? id,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          PaymentAddressRoute.name,
          args: PaymentAddressRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'PaymentAddressRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentAddressRouteArgs>(
          orElse: () => const PaymentAddressRouteArgs());
      return _i24.PaymentAddressScreen(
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

  final _i59.Key? key;

  final String? id;

  @override
  String toString() {
    return 'PaymentAddressRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i25.PaymentDepositSuccessScreen]
class PaymentDepositSuccessRoute extends _i58.PageRouteInfo<void> {
  const PaymentDepositSuccessRoute({List<_i58.PageRouteInfo>? children})
      : super(
          PaymentDepositSuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'PaymentDepositSuccessRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i25.PaymentDepositSuccessScreen();
    },
  );
}

/// generated route for
/// [_i26.PaymentMethodScreen]
class PaymentMethodRoute extends _i58.PageRouteInfo<void> {
  const PaymentMethodRoute({List<_i58.PageRouteInfo>? children})
      : super(
          PaymentMethodRoute.name,
          initialChildren: children,
        );

  static const String name = 'PaymentMethodRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i26.PaymentMethodScreen();
    },
  );
}

/// generated route for
/// [_i27.PaymentScreen]
class PaymentRoute extends _i58.PageRouteInfo<PaymentRouteArgs> {
  PaymentRoute({
    _i59.Key? key,
    List<_i62.CartEntity>? entities,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          PaymentRoute.name,
          args: PaymentRouteArgs(
            key: key,
            entities: entities,
          ),
          initialChildren: children,
        );

  static const String name = 'PaymentRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args =
          data.argsAs<PaymentRouteArgs>(orElse: () => const PaymentRouteArgs());
      return _i27.PaymentScreen(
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

  final _i59.Key? key;

  final List<_i62.CartEntity>? entities;

  @override
  String toString() {
    return 'PaymentRouteArgs{key: $key, entities: $entities}';
  }
}

/// generated route for
/// [_i28.PaymentSuccessScreen]
class PaymentSuccessRoute extends _i58.PageRouteInfo<PaymentSuccessRouteArgs> {
  PaymentSuccessRoute({
    _i59.Key? key,
    required _i63.OrderCreatedEntity entity,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          PaymentSuccessRoute.name,
          args: PaymentSuccessRouteArgs(
            key: key,
            entity: entity,
          ),
          initialChildren: children,
        );

  static const String name = 'PaymentSuccessRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PaymentSuccessRouteArgs>();
      return _i28.PaymentSuccessScreen(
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

  final _i59.Key? key;

  final _i63.OrderCreatedEntity entity;

  @override
  String toString() {
    return 'PaymentSuccessRouteArgs{key: $key, entity: $entity}';
  }
}

/// generated route for
/// [_i29.ProfileAddAddressScreen]
class ProfileAddAddressRoute extends _i58.PageRouteInfo<void> {
  const ProfileAddAddressRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfileAddAddressRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileAddAddressRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i29.ProfileAddAddressScreen();
    },
  );
}

/// generated route for
/// [_i30.ProfileAddressScreen]
class ProfileAddressRoute extends _i58.PageRouteInfo<void> {
  const ProfileAddressRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfileAddressRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileAddressRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i30.ProfileAddressScreen();
    },
  );
}

/// generated route for
/// [_i31.ProfileChangePasswordScreen]
class ProfileChangePasswordRoute extends _i58.PageRouteInfo<void> {
  const ProfileChangePasswordRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfileChangePasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileChangePasswordRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i31.ProfileChangePasswordScreen();
    },
  );
}

/// generated route for
/// [_i32.ProfileEditAddressScreen]
class ProfileEditAddressRoute extends _i58.PageRouteInfo<void> {
  const ProfileEditAddressRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfileEditAddressRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileEditAddressRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i32.ProfileEditAddressScreen();
    },
  );
}

/// generated route for
/// [_i33.ProfileEditScreen]
class ProfileEditRoute extends _i58.PageRouteInfo<void> {
  const ProfileEditRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfileEditRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileEditRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i33.ProfileEditScreen();
    },
  );
}

/// generated route for
/// [_i34.ProfilePaymentMethodScreen]
class ProfilePaymentMethodRoute extends _i58.PageRouteInfo<void> {
  const ProfilePaymentMethodRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfilePaymentMethodRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfilePaymentMethodRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i34.ProfilePaymentMethodScreen();
    },
  );
}

/// generated route for
/// [_i35.ProfileQrCodeScreen]
class ProfileQrCodeRoute extends _i58.PageRouteInfo<void> {
  const ProfileQrCodeRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfileQrCodeRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileQrCodeRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i35.ProfileQrCodeScreen();
    },
  );
}

/// generated route for
/// [_i36.ProfileScreen]
class ProfileRoute extends _i58.PageRouteInfo<void> {
  const ProfileRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i36.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i37.ProfileSettingsScreen]
class ProfileSettingsRoute extends _i58.PageRouteInfo<void> {
  const ProfileSettingsRoute({List<_i58.PageRouteInfo>? children})
      : super(
          ProfileSettingsRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileSettingsRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i37.ProfileSettingsScreen();
    },
  );
}

/// generated route for
/// [_i38.ResetPasswordScreen]
class ResetPasswordRoute extends _i58.PageRouteInfo<ResetPasswordRouteArgs> {
  ResetPasswordRoute({
    _i59.Key? key,
    String? email,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          ResetPasswordRoute.name,
          args: ResetPasswordRouteArgs(
            key: key,
            email: email,
          ),
          initialChildren: children,
        );

  static const String name = 'ResetPasswordRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResetPasswordRouteArgs>(
          orElse: () => const ResetPasswordRouteArgs());
      return _i38.ResetPasswordScreen(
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

  final _i59.Key? key;

  final String? email;

  @override
  String toString() {
    return 'ResetPasswordRouteArgs{key: $key, email: $email}';
  }
}

/// generated route for
/// [_i39.ServiceDetailScreen]
class ServiceDetailRoute extends _i58.PageRouteInfo<ServiceDetailRouteArgs> {
  ServiceDetailRoute({
    _i59.Key? key,
    required String id,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          ServiceDetailRoute.name,
          args: ServiceDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'ServiceDetailRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceDetailRouteArgs>();
      return _i39.ServiceDetailScreen(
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

  final _i59.Key? key;

  final String id;

  @override
  String toString() {
    return 'ServiceDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i40.ServiceListScreen]
class ServiceListRoute extends _i58.PageRouteInfo<ServiceListRouteArgs> {
  ServiceListRoute({
    _i59.Key? key,
    String? type,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          ServiceListRoute.name,
          args: ServiceListRouteArgs(
            key: key,
            type: type,
          ),
          initialChildren: children,
        );

  static const String name = 'ServiceListRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceListRouteArgs>(
          orElse: () => const ServiceListRouteArgs());
      return _i40.ServiceListScreen(
        key: args.key,
        type: args.type,
      );
    },
  );
}

class ServiceListRouteArgs {
  const ServiceListRouteArgs({
    this.key,
    this.type,
  });

  final _i59.Key? key;

  final String? type;

  @override
  String toString() {
    return 'ServiceListRouteArgs{key: $key, type: $type}';
  }
}

/// generated route for
/// [_i41.ServiceRegistrationScreen]
class ServiceRegistrationRoute
    extends _i58.PageRouteInfo<ServiceRegistrationRouteArgs> {
  ServiceRegistrationRoute({
    _i59.Key? key,
    required String technicianId,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          ServiceRegistrationRoute.name,
          args: ServiceRegistrationRouteArgs(
            key: key,
            technicianId: technicianId,
          ),
          initialChildren: children,
        );

  static const String name = 'ServiceRegistrationRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceRegistrationRouteArgs>();
      return _i41.ServiceRegistrationScreen(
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

  final _i59.Key? key;

  final String technicianId;

  @override
  String toString() {
    return 'ServiceRegistrationRouteArgs{key: $key, technicianId: $technicianId}';
  }
}

/// generated route for
/// [_i42.SignInScreen]
class SignInRoute extends _i58.PageRouteInfo<void> {
  const SignInRoute({List<_i58.PageRouteInfo>? children})
      : super(
          SignInRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignInRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i42.SignInScreen();
    },
  );
}

/// generated route for
/// [_i43.SignUpScreen]
class SignUpRoute extends _i58.PageRouteInfo<void> {
  const SignUpRoute({List<_i58.PageRouteInfo>? children})
      : super(
          SignUpRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignUpRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i43.SignUpScreen();
    },
  );
}

/// generated route for
/// [_i44.SplashScreen]
class SplashRoute extends _i58.PageRouteInfo<void> {
  const SplashRoute({List<_i58.PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i44.SplashScreen();
    },
  );
}

/// generated route for
/// [_i45.StaffDetailScreen]
class StaffDetailRoute extends _i58.PageRouteInfo<StaffDetailRouteArgs> {
  StaffDetailRoute({
    _i59.Key? key,
    required String expertiseId,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          StaffDetailRoute.name,
          args: StaffDetailRouteArgs(
            key: key,
            expertiseId: expertiseId,
          ),
          initialChildren: children,
        );

  static const String name = 'StaffDetailRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<StaffDetailRouteArgs>();
      return _i45.StaffDetailScreen(
        key: args.key,
        expertiseId: args.expertiseId,
      );
    },
  );
}

class StaffDetailRouteArgs {
  const StaffDetailRouteArgs({
    this.key,
    required this.expertiseId,
  });

  final _i59.Key? key;

  final String expertiseId;

  @override
  String toString() {
    return 'StaffDetailRouteArgs{key: $key, expertiseId: $expertiseId}';
  }
}

/// generated route for
/// [_i46.SucceedOtpScreen]
class SucceedOtpRoute extends _i58.PageRouteInfo<void> {
  const SucceedOtpRoute({List<_i58.PageRouteInfo>? children})
      : super(
          SucceedOtpRoute.name,
          initialChildren: children,
        );

  static const String name = 'SucceedOtpRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i46.SucceedOtpScreen();
    },
  );
}

/// generated route for
/// [_i47.TechnicianHomeScreen]
class TechnicianHomeRoute extends _i58.PageRouteInfo<void> {
  const TechnicianHomeRoute({List<_i58.PageRouteInfo>? children})
      : super(
          TechnicianHomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianHomeRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i47.TechnicianHomeScreen();
    },
  );
}

/// generated route for
/// [_i48.TechnicianOrderDetailScreen]
class TechnicianOrderDetailRoute
    extends _i58.PageRouteInfo<TechnicianOrderDetailRouteArgs> {
  TechnicianOrderDetailRoute({
    _i59.Key? key,
    required String id,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          TechnicianOrderDetailRoute.name,
          args: TechnicianOrderDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'TechnicianOrderDetailRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TechnicianOrderDetailRouteArgs>();
      return _i48.TechnicianOrderDetailScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class TechnicianOrderDetailRouteArgs {
  const TechnicianOrderDetailRouteArgs({
    this.key,
    required this.id,
  });

  final _i59.Key? key;

  final String id;

  @override
  String toString() {
    return 'TechnicianOrderDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i49.TechnicianOrderScreen]
class TechnicianOrderRoute extends _i58.PageRouteInfo<void> {
  const TechnicianOrderRoute({List<_i58.PageRouteInfo>? children})
      : super(
          TechnicianOrderRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianOrderRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i49.TechnicianOrderScreen();
    },
  );
}

/// generated route for
/// [_i50.TechnicianReferralDetailScreen]
class TechnicianReferralDetailRoute
    extends _i58.PageRouteInfo<TechnicianReferralDetailRouteArgs> {
  TechnicianReferralDetailRoute({
    _i59.Key? key,
    required String id,
    List<_i58.PageRouteInfo>? children,
  }) : super(
          TechnicianReferralDetailRoute.name,
          args: TechnicianReferralDetailRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'TechnicianReferralDetailRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TechnicianReferralDetailRouteArgs>();
      return _i50.TechnicianReferralDetailScreen(
        key: args.key,
        id: args.id,
      );
    },
  );
}

class TechnicianReferralDetailRouteArgs {
  const TechnicianReferralDetailRouteArgs({
    this.key,
    required this.id,
  });

  final _i59.Key? key;

  final String id;

  @override
  String toString() {
    return 'TechnicianReferralDetailRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i51.TechnicianReferralListScreen]
class TechnicianReferralListRoute extends _i58.PageRouteInfo<void> {
  const TechnicianReferralListRoute({List<_i58.PageRouteInfo>? children})
      : super(
          TechnicianReferralListRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianReferralListRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i51.TechnicianReferralListScreen();
    },
  );
}

/// generated route for
/// [_i52.TechnicianSignUpScreen]
class TechnicianSignUpRoute extends _i58.PageRouteInfo<void> {
  const TechnicianSignUpRoute({List<_i58.PageRouteInfo>? children})
      : super(
          TechnicianSignUpRoute.name,
          initialChildren: children,
        );

  static const String name = 'TechnicianSignUpRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i52.TechnicianSignUpScreen();
    },
  );
}

/// generated route for
/// [_i53.UserTypeScreen]
class UserTypeRoute extends _i58.PageRouteInfo<void> {
  const UserTypeRoute({List<_i58.PageRouteInfo>? children})
      : super(
          UserTypeRoute.name,
          initialChildren: children,
        );

  static const String name = 'UserTypeRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i53.UserTypeScreen();
    },
  );
}

/// generated route for
/// [_i54.VoucherListScreen]
class VoucherListRoute extends _i58.PageRouteInfo<void> {
  const VoucherListRoute({List<_i58.PageRouteInfo>? children})
      : super(
          VoucherListRoute.name,
          initialChildren: children,
        );

  static const String name = 'VoucherListRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i54.VoucherListScreen();
    },
  );
}

/// generated route for
/// [_i55.WalletCommissionManagementScreen]
class WalletCommissionManagementRoute extends _i58.PageRouteInfo<void> {
  const WalletCommissionManagementRoute({List<_i58.PageRouteInfo>? children})
      : super(
          WalletCommissionManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletCommissionManagementRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i55.WalletCommissionManagementScreen();
    },
  );
}

/// generated route for
/// [_i56.WalletFamilyManagementScreen]
class WalletFamilyManagementRoute extends _i58.PageRouteInfo<void> {
  const WalletFamilyManagementRoute({List<_i58.PageRouteInfo>? children})
      : super(
          WalletFamilyManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletFamilyManagementRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i56.WalletFamilyManagementScreen();
    },
  );
}

/// generated route for
/// [_i57.WalletListManagementScreen]
class WalletListManagementRoute extends _i58.PageRouteInfo<void> {
  const WalletListManagementRoute({List<_i58.PageRouteInfo>? children})
      : super(
          WalletListManagementRoute.name,
          initialChildren: children,
        );

  static const String name = 'WalletListManagementRoute';

  static _i58.PageInfo page = _i58.PageInfo(
    name,
    builder: (data) {
      return const _i57.WalletListManagementScreen();
    },
  );
}
