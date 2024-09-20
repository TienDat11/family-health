// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i25;
import 'package:flutter/material.dart' as _i26;
import 'package:glasses/features/enums/enums.dart' as _i27;
import 'package:glasses/features/pages/cart/cart_screen.dart' as _i1;
import 'package:glasses/features/pages/chat/chat_screen.dart' as _i2;
import 'package:glasses/features/pages/empty/empty_screen.dart' as _i3;
import 'package:glasses/features/pages/forgot/forgot_password_screen.dart'
    as _i5;
import 'package:glasses/features/pages/home/home_screen.dart' as _i6;
import 'package:glasses/features/pages/main/main_screen.dart' as _i7;
import 'package:glasses/features/pages/notification/notification_screen.dart'
    as _i8;
import 'package:glasses/features/pages/order-detail/order_detail_screen.dart'
    as _i9;
import 'package:glasses/features/pages/orders/order_screen.dart' as _i10;
import 'package:glasses/features/pages/otp/enter_otp_screen.dart' as _i4;
import 'package:glasses/features/pages/otp/succeed_otp_screen.dart' as _i23;
import 'package:glasses/features/pages/payment-address/payment_address_screen.dart'
    as _i11;
import 'package:glasses/features/pages/payment-deposit-success/payment_deposit_success_screen.dart'
    as _i12;
import 'package:glasses/features/pages/payment-done/payment_success_screen.dart'
    as _i15;
import 'package:glasses/features/pages/payment-method/payment_method_screen.dart'
    as _i13;
import 'package:glasses/features/pages/payment/payment_screen.dart' as _i14;
import 'package:glasses/features/pages/profile/profile_screen.dart' as _i16;
import 'package:glasses/features/pages/reset-password/reset_password_screen.dart'
    as _i17;
import 'package:glasses/features/pages/service-detail/service_detail_screen.dart'
    as _i18;
import 'package:glasses/features/pages/service/service_list_screen.dart'
    as _i19;
import 'package:glasses/features/pages/signin/signin_screen.dart' as _i20;
import 'package:glasses/features/pages/signup/signup_screen.dart' as _i21;
import 'package:glasses/features/pages/splash/splash_screen.dart' as _i22;
import 'package:glasses/features/pages/usertype/user_type_screen.dart' as _i24;

/// generated route for
/// [_i1.CartScreen]
class CartRoute extends _i25.PageRouteInfo<void> {
  const CartRoute({List<_i25.PageRouteInfo>? children})
      : super(
          CartRoute.name,
          initialChildren: children,
        );

  static const String name = 'CartRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i1.CartScreen();
    },
  );
}

/// generated route for
/// [_i2.ChatScreen]
class ChatRoute extends _i25.PageRouteInfo<void> {
  const ChatRoute({List<_i25.PageRouteInfo>? children})
      : super(
          ChatRoute.name,
          initialChildren: children,
        );

  static const String name = 'ChatRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i2.ChatScreen();
    },
  );
}

/// generated route for
/// [_i3.EmptyScreen]
class EmptyRoute extends _i25.PageRouteInfo<void> {
  const EmptyRoute({List<_i25.PageRouteInfo>? children})
      : super(
          EmptyRoute.name,
          initialChildren: children,
        );

  static const String name = 'EmptyRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i3.EmptyScreen();
    },
  );
}

/// generated route for
/// [_i4.EnterOTPScreen]
class EnterOTPRoute extends _i25.PageRouteInfo<EnterOTPRouteArgs> {
  EnterOTPRoute({
    _i26.Key? key,
    required _i27.OTPScreenType screenType,
    List<_i25.PageRouteInfo>? children,
  }) : super(
          EnterOTPRoute.name,
          args: EnterOTPRouteArgs(
            key: key,
            screenType: screenType,
          ),
          initialChildren: children,
        );

  static const String name = 'EnterOTPRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EnterOTPRouteArgs>();
      return _i4.EnterOTPScreen(
        key: args.key,
        screenType: args.screenType,
      );
    },
  );
}

class EnterOTPRouteArgs {
  const EnterOTPRouteArgs({
    this.key,
    required this.screenType,
  });

  final _i26.Key? key;

  final _i27.OTPScreenType screenType;

  @override
  String toString() {
    return 'EnterOTPRouteArgs{key: $key, screenType: $screenType}';
  }
}

/// generated route for
/// [_i5.ForgotPasswordScreen]
class ForgotPasswordRoute extends _i25.PageRouteInfo<void> {
  const ForgotPasswordRoute({List<_i25.PageRouteInfo>? children})
      : super(
          ForgotPasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i5.ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [_i6.HomeScreen]
class HomeRoute extends _i25.PageRouteInfo<void> {
  const HomeRoute({List<_i25.PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i6.HomeScreen();
    },
  );
}

/// generated route for
/// [_i7.MainScreen]
class MainRoute extends _i25.PageRouteInfo<void> {
  const MainRoute({List<_i25.PageRouteInfo>? children})
      : super(
          MainRoute.name,
          initialChildren: children,
        );

  static const String name = 'MainRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i7.MainScreen();
    },
  );
}

/// generated route for
/// [_i8.NotificationScreen]
class NotificationRoute extends _i25.PageRouteInfo<void> {
  const NotificationRoute({List<_i25.PageRouteInfo>? children})
      : super(
          NotificationRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotificationRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i8.NotificationScreen();
    },
  );
}

/// generated route for
/// [_i9.OrderDetailScreen]
class OrderDetailRoute extends _i25.PageRouteInfo<void> {
  const OrderDetailRoute({List<_i25.PageRouteInfo>? children})
      : super(
          OrderDetailRoute.name,
          initialChildren: children,
        );

  static const String name = 'OrderDetailRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i9.OrderDetailScreen();
    },
  );
}

/// generated route for
/// [_i10.OrderScreen]
class OrderRoute extends _i25.PageRouteInfo<void> {
  const OrderRoute({List<_i25.PageRouteInfo>? children})
      : super(
          OrderRoute.name,
          initialChildren: children,
        );

  static const String name = 'OrderRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i10.OrderScreen();
    },
  );
}

/// generated route for
/// [_i11.PaymentAddressScreen]
class PaymentAddressRoute extends _i25.PageRouteInfo<void> {
  const PaymentAddressRoute({List<_i25.PageRouteInfo>? children})
      : super(
          PaymentAddressRoute.name,
          initialChildren: children,
        );

  static const String name = 'PaymentAddressRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i11.PaymentAddressScreen();
    },
  );
}

/// generated route for
/// [_i12.PaymentDepositSuccessScreen]
class PaymentDepositSuccessRoute extends _i25.PageRouteInfo<void> {
  const PaymentDepositSuccessRoute({List<_i25.PageRouteInfo>? children})
      : super(
          PaymentDepositSuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'PaymentDepositSuccessRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i12.PaymentDepositSuccessScreen();
    },
  );
}

/// generated route for
/// [_i13.PaymentMethodScreen]
class PaymentMethodRoute extends _i25.PageRouteInfo<void> {
  const PaymentMethodRoute({List<_i25.PageRouteInfo>? children})
      : super(
          PaymentMethodRoute.name,
          initialChildren: children,
        );

  static const String name = 'PaymentMethodRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i13.PaymentMethodScreen();
    },
  );
}

/// generated route for
/// [_i14.PaymentScreen]
class PaymentRoute extends _i25.PageRouteInfo<void> {
  const PaymentRoute({List<_i25.PageRouteInfo>? children})
      : super(
          PaymentRoute.name,
          initialChildren: children,
        );

  static const String name = 'PaymentRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i14.PaymentScreen();
    },
  );
}

/// generated route for
/// [_i15.PaymentSuccessScreen]
class PaymentSuccessRoute extends _i25.PageRouteInfo<void> {
  const PaymentSuccessRoute({List<_i25.PageRouteInfo>? children})
      : super(
          PaymentSuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'PaymentSuccessRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i15.PaymentSuccessScreen();
    },
  );
}

/// generated route for
/// [_i16.ProfileScreen]
class ProfileRoute extends _i25.PageRouteInfo<void> {
  const ProfileRoute({List<_i25.PageRouteInfo>? children})
      : super(
          ProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i16.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i17.ResetPasswordScreen]
class ResetPasswordRoute extends _i25.PageRouteInfo<void> {
  const ResetPasswordRoute({List<_i25.PageRouteInfo>? children})
      : super(
          ResetPasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ResetPasswordRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i17.ResetPasswordScreen();
    },
  );
}

/// generated route for
/// [_i18.ServiceDetailScreen]
class ServiceDetailRoute extends _i25.PageRouteInfo<void> {
  const ServiceDetailRoute({List<_i25.PageRouteInfo>? children})
      : super(
          ServiceDetailRoute.name,
          initialChildren: children,
        );

  static const String name = 'ServiceDetailRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i18.ServiceDetailScreen();
    },
  );
}

/// generated route for
/// [_i19.ServiceListScreen]
class ServiceListRoute extends _i25.PageRouteInfo<void> {
  const ServiceListRoute({List<_i25.PageRouteInfo>? children})
      : super(
          ServiceListRoute.name,
          initialChildren: children,
        );

  static const String name = 'ServiceListRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i19.ServiceListScreen();
    },
  );
}

/// generated route for
/// [_i20.SignInScreen]
class SignInRoute extends _i25.PageRouteInfo<void> {
  const SignInRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SignInRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignInRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i20.SignInScreen();
    },
  );
}

/// generated route for
/// [_i21.SignUpScreen]
class SignUpRoute extends _i25.PageRouteInfo<void> {
  const SignUpRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SignUpRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignUpRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i21.SignUpScreen();
    },
  );
}

/// generated route for
/// [_i22.SplashScreen]
class SplashRoute extends _i25.PageRouteInfo<void> {
  const SplashRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i22.SplashScreen();
    },
  );
}

/// generated route for
/// [_i23.SucceedOtpScreen]
class SucceedOtpRoute extends _i25.PageRouteInfo<void> {
  const SucceedOtpRoute({List<_i25.PageRouteInfo>? children})
      : super(
          SucceedOtpRoute.name,
          initialChildren: children,
        );

  static const String name = 'SucceedOtpRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i23.SucceedOtpScreen();
    },
  );
}

/// generated route for
/// [_i24.UserTypeScreen]
class UserTypeRoute extends _i25.PageRouteInfo<void> {
  const UserTypeRoute({List<_i25.PageRouteInfo>? children})
      : super(
          UserTypeRoute.name,
          initialChildren: children,
        );

  static const String name = 'UserTypeRoute';

  static _i25.PageInfo page = _i25.PageInfo(
    name,
    builder: (data) {
      return const _i24.UserTypeScreen();
    },
  );
}
