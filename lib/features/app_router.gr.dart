// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i15;
import 'package:flutter/material.dart' as _i16;
import 'package:glasses/features/enums/enums.dart' as _i17;
import 'package:glasses/features/pages/forgot/forgot_password_screen.dart'
    as _i2;
import 'package:glasses/features/pages/home/home_screen.dart' as _i3;
import 'package:glasses/features/pages/main/main_screen.dart' as _i4;
import 'package:glasses/features/pages/notification/notification_screen.dart'
    as _i5;
import 'package:glasses/features/pages/otp/enter_otp_screen.dart' as _i1;
import 'package:glasses/features/pages/otp/succeed_otp_screen.dart' as _i13;
import 'package:glasses/features/pages/profile/profile_screen.dart' as _i6;
import 'package:glasses/features/pages/reset-password/reset_password_screen.dart'
    as _i7;
import 'package:glasses/features/pages/service-detail/service_detail_screen.dart'
    as _i8;
import 'package:glasses/features/pages/service/service_list_screen.dart' as _i9;
import 'package:glasses/features/pages/signin/signin_screen.dart' as _i10;
import 'package:glasses/features/pages/signup/signup_screen.dart' as _i11;
import 'package:glasses/features/pages/splash/splash_screen.dart' as _i12;
import 'package:glasses/features/pages/usertype/user_type_screen.dart' as _i14;

/// generated route for
/// [_i1.EnterOTPScreen]
class EnterOTPRoute extends _i15.PageRouteInfo<EnterOTPRouteArgs> {
  EnterOTPRoute({
    _i16.Key? key,
    required _i17.OTPScreenType screenType,
    List<_i15.PageRouteInfo>? children,
  }) : super(
          EnterOTPRoute.name,
          args: EnterOTPRouteArgs(
            key: key,
            screenType: screenType,
          ),
          initialChildren: children,
        );

  static const String name = 'EnterOTPRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EnterOTPRouteArgs>();
      return _i1.EnterOTPScreen(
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

  final _i16.Key? key;

  final _i17.OTPScreenType screenType;

  @override
  String toString() {
    return 'EnterOTPRouteArgs{key: $key, screenType: $screenType}';
  }
}

/// generated route for
/// [_i2.ForgotPasswordScreen]
class ForgotPasswordRoute extends _i15.PageRouteInfo<void> {
  const ForgotPasswordRoute({List<_i15.PageRouteInfo>? children})
      : super(
          ForgotPasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ForgotPasswordRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i2.ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [_i3.HomeScreen]
class HomeRoute extends _i15.PageRouteInfo<void> {
  const HomeRoute({List<_i15.PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i3.HomeScreen();
    },
  );
}

/// generated route for
/// [_i4.MainScreen]
class MainRoute extends _i15.PageRouteInfo<void> {
  const MainRoute({List<_i15.PageRouteInfo>? children})
      : super(
          MainRoute.name,
          initialChildren: children,
        );

  static const String name = 'MainRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i4.MainScreen();
    },
  );
}

/// generated route for
/// [_i5.NotificationScreen]
class NotificationRoute extends _i15.PageRouteInfo<void> {
  const NotificationRoute({List<_i15.PageRouteInfo>? children})
      : super(
          NotificationRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotificationRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i5.NotificationScreen();
    },
  );
}

/// generated route for
/// [_i6.ProfileScreen]
class ProfileRoute extends _i15.PageRouteInfo<void> {
  const ProfileRoute({List<_i15.PageRouteInfo>? children})
      : super(
          ProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i6.ProfileScreen();
    },
  );
}

/// generated route for
/// [_i7.ResetPasswordScreen]
class ResetPasswordRoute extends _i15.PageRouteInfo<void> {
  const ResetPasswordRoute({List<_i15.PageRouteInfo>? children})
      : super(
          ResetPasswordRoute.name,
          initialChildren: children,
        );

  static const String name = 'ResetPasswordRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i7.ResetPasswordScreen();
    },
  );
}

/// generated route for
/// [_i8.ServiceDetailScreen]
class ServiceDetailRoute extends _i15.PageRouteInfo<void> {
  const ServiceDetailRoute({List<_i15.PageRouteInfo>? children})
      : super(
          ServiceDetailRoute.name,
          initialChildren: children,
        );

  static const String name = 'ServiceDetailRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i8.ServiceDetailScreen();
    },
  );
}

/// generated route for
/// [_i9.ServiceListScreen]
class ServiceListRoute extends _i15.PageRouteInfo<void> {
  const ServiceListRoute({List<_i15.PageRouteInfo>? children})
      : super(
          ServiceListRoute.name,
          initialChildren: children,
        );

  static const String name = 'ServiceListRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i9.ServiceListScreen();
    },
  );
}

/// generated route for
/// [_i10.SignInScreen]
class SignInRoute extends _i15.PageRouteInfo<void> {
  const SignInRoute({List<_i15.PageRouteInfo>? children})
      : super(
          SignInRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignInRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i10.SignInScreen();
    },
  );
}

/// generated route for
/// [_i11.SignUpScreen]
class SignUpRoute extends _i15.PageRouteInfo<void> {
  const SignUpRoute({List<_i15.PageRouteInfo>? children})
      : super(
          SignUpRoute.name,
          initialChildren: children,
        );

  static const String name = 'SignUpRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i11.SignUpScreen();
    },
  );
}

/// generated route for
/// [_i12.SplashScreen]
class SplashRoute extends _i15.PageRouteInfo<void> {
  const SplashRoute({List<_i15.PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i12.SplashScreen();
    },
  );
}

/// generated route for
/// [_i13.SucceedOtpScreen]
class SucceedOtpRoute extends _i15.PageRouteInfo<void> {
  const SucceedOtpRoute({List<_i15.PageRouteInfo>? children})
      : super(
          SucceedOtpRoute.name,
          initialChildren: children,
        );

  static const String name = 'SucceedOtpRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i13.SucceedOtpScreen();
    },
  );
}

/// generated route for
/// [_i14.UserTypeScreen]
class UserTypeRoute extends _i15.PageRouteInfo<void> {
  const UserTypeRoute({List<_i15.PageRouteInfo>? children})
      : super(
          UserTypeRoute.name,
          initialChildren: children,
        );

  static const String name = 'UserTypeRoute';

  static _i15.PageInfo page = _i15.PageInfo(
    name,
    builder: (data) {
      return const _i14.UserTypeScreen();
    },
  );
}
