import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/common/fh_wallet_bloc/fh_wallet_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_navigation_label.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';

import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/pages/profile-address/bloc/address_created_bloc.dart';
import 'package:glasses/features/pages/notification/bloc/notification_bloc.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/techpages/techhome/bloc/technician_home_bloc.dart';
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/techpages/realtime/realtime_bloc.dart';

mixin ProfileLogoutMixin {
  void logout();
  void withdraw();
  void onLogoutSuccess();
  void onLogoutFailure();
}

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with
        ProfileLogoutMixin,
        LogoutConfirmDialogDelegate,
        WithdrawConfirmDialogDelegate {
  late ProfileBloc _bloc;
  late final StorageRepository localStorage;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<ProfileBloc>();
    localStorage = featureLocator.get<StorageRepository>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(ProfileEventInitialize());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: TitleHeader(title: context.account),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: UISizes.height.h24),
              child: Column(
                children: [
                  _getProfileAvatar(),
                  SizedBox(height: UISizes.height.h16),
                  if (localStorage.getAccessToken() == null ||
                      localStorage.getAccessToken()!.isEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: UISizes.square.r100,
                      ),
                      child: UIFullFillButton(
                        onPressed: onLoginPressed,
                        isFullWidth: true,
                        isEnabled: true,
                        backgroundColor: UIColors.primary,
                        child: UIText(
                          title: context.signInNow,
                          titleColor: UIColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  else
                    BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                      selector: (state) => state.profile,
                      builder: (context, profile) {
                        final isLoading = context.select<ProfileBloc, bool>(
                          (bloc) => bloc.state.isInitialLoading,
                        );
                        if (isLoading) {
                          return LoadingSkeleton(
                            height: UISizes.height.h28,
                            width: UISizes.width.w88,
                          );
                        }
                        return UIText(
                          title: profile?.fullName ?? Constants.kEmpty,
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp18,
                          fontWeight: FontWeight.w700,
                        );
                      },
                    ),
                  SizedBox(height: UISizes.height.h16),
                  if (localStorage.getAccessToken() == null ||
                      localStorage.getAccessToken()!.isEmpty)
                    UIText(
                      title: context.pleaseLoginToUseTheService,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.black,
                      fontWeight: FontWeight.w400,
                    )
                  else
                    BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                      selector: (state) => state.profile,
                      builder: (context, profile) {
                        final isLoading =
                            context.select<ProfileBloc, bool>((b) {
                          return b.state.isInitialLoading;
                        });
                        if (isLoading) {
                          return LoadingSkeleton(
                            height: UISizes.height.h22,
                            width: UISizes.width.w173,
                          );
                        }
                        return UIText(
                          title: profile?.email ?? Constants.kEmpty,
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w400,
                        );
                      },
                    ),
                ],
              ),
            ),
            _buildProfileMenu(context),
          ],
        ),
      ),
    );
  }

  Widget _getProfileAvatar() {
    return BlocSelector<ProfileBloc, ProfileState, UserModel?>(
      selector: (state) => state.profile,
      builder: (_, profile) {
        if (profile?.avatar != null &&
            profile!.avatar!.isNotEmpty &&
            profile?.role == UserType.client.value) {
          return Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: UIColors.primary, width: 2),
            ),
            padding: EdgeInsets.all(UISizes.square.r4),
            child: ClipOval(
              clipBehavior: Clip.hardEdge,
              child: BorderImage.network(
                heightImage: UISizes.square.r88,
                widthImage: UISizes.square.r88,
                url: "${RemoteConfig().kBaseURL}/${profile.avatar}",
              ),
            ),
          );
        }
        if ((profile?.technicianImages ?? []).isNotEmpty &&
            profile?.role == UserType.technician.value) {
          return Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: UIColors.primary, width: 2),
            ),
            padding: EdgeInsets.all(UISizes.square.r4),
            child: ClipOval(
              clipBehavior: Clip.hardEdge,
              child: BorderImage.network(
                heightImage: UISizes.square.r88,
                widthImage: UISizes.square.r88,
                url:
                    "${RemoteConfig().kBaseURL}/${profile?.technicianImages!.first.url}",
              ),
            ),
          );
        }
        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: UIColors.primary, width: 2),
          ),
          padding: EdgeInsets.all(UISizes.square.r4),
          child: ClipOval(
            clipBehavior: Clip.hardEdge,
            child: SvgPicture.asset(
              UISvgs.profileOffSvg,
              height: UISizes.square.r88,
              width: UISizes.square.r88,
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileMenu(BuildContext context) {
    if (localStorage.getAccessToken() != null &&
        localStorage.getAccessToken()!.isNotEmpty) {
      if (localStorage.getProfileRole() == UserType.client ||
          localStorage.getProfileRole() == UserType.collaborator) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: Column(
            children: [
              UINavigationLabel.navigate(
                icon: UISvgs.accountSettingSvg,
                title: context.accountSettings,
                onNavigate: () {
                  context.router.push(const ProfileSettingsRoute());
                },
              ),
              UINavigationLabel.navigate(
                icon: UISvgs.fortuneWheelSvg,
                title: "Số may mắn",
                onNavigate: () {
                  context.router.push(const FortuneWheelRoute());
                },
              ),
              UINavigationLabel.navigate(
                icon: UISvgs.familyHealthWalletSvg,
                title: context.familyHealthWallet,
                onNavigate: () {
                  context.router.push(const FamilyWalletRoute());
                },
              ),
              UINavigationLabel.navigate(
                icon: UISvgs.savedManagementSvg,
                title: context.saved,
                onNavigate: () {
                  context.router.push(const FavoriteRoute());
                },
              ),
              UINavigationLabel.navigate(
                icon: UISvgs.transactionHistoriesSvg,
                title: context.transactionHistories,
                onNavigate: () {
                  context.router.push(const HistoriesTransactionRoute());
                },
              ),
              if (localStorage.getProfileRole() == UserType.client) ...[
                UINavigationLabel.navigate(
                  icon: UISvgs.accumulatedPointSvg,
                  title: context.accumulatedPoints,
                  onNavigate: () {
                    context.router.push(const AccumulatedPointRoute());
                  },
                ),
              ],
              if (localStorage.getProfileRole() == UserType.collaborator) ...[
                UINavigationLabel.navigate(
                  icon: UISvgs.paymentManagementSvg,
                  title: context.commissionWallet,
                  onNavigate: () {
                    context.router.push(
                        const CollaboratorWalletCommissionManagementRoute());
                  },
                ),
              ],
              if (localStorage.getAccessToken() != null &&
                  localStorage.getAccessToken()!.isNotEmpty)
                UINavigationLabel.navigate(
                  icon: UISvgs.voucherManagementSvg,
                  title: context.voucherManagement,
                  onNavigate: () {
                    context.router.push(const VoucherListRoute());
                  },
                ),
              UINavigationLabel.navigate(
                icon: UISvgs.commissionPolicySvg,
                title: context.helpCenter,
                onNavigate: () {
                  context.router.push(const HelpCenterRoute());
                },
              ),
              UINavigationLabel(
                icon: UISvgs.logoutSvg,
                title: context.logout,
                onPressed: logout,
                hasBottomBorder: true,
              ),
              // UINavigationLabel(
              //   icon: UISvgs.deleteSvg,
              //   title: context.leaveGroup,
              //   onPressed: withdraw,
              //   hasBottomBorder: false,
              // ),
            ],
          ),
        );
      } else if (localStorage.getProfileRole() == UserType.technician) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: Column(
            children: [
              UINavigationLabel.navigate(
                icon: UISvgs.accountSettingSvg,
                title: context.accountSettings,
                onNavigate: () {
                  context.router.push(const ProfileSettingsRoute());
                },
              ),
              UINavigationLabel.navigate(
                icon: UISvgs.categorySvg,
                title: "Dịch vụ của tôi",
                onNavigate: () {
                  context.router.push(TechnicianServicesRoute(
                    expertiseId:
                        _bloc.state.profile?.expertise?.model?.id ?? '',
                    technicianId: _bloc.state.profile?.id ?? '',
                  ));
                },
              ),
              UINavigationLabel.navigate(
                icon: UISvgs.luckyManagementSvg,
                title: context.upgradeAccount,
                onNavigate: () {
                  context.router.push(const UpgradingAccountRoute());
                },
              ),
              UINavigationLabel.navigate(
                icon: UISvgs.commissionPolicySvg,
                title: context.comissionPolicy,
                onNavigate: () {
                  context.router.push(const CommisionPolicyRoute());
                },
              ),
              UINavigationLabel.navigate(
                icon: UISvgs.commissionPolicySvg,
                title: context.helpCenter,
                onNavigate: () {
                  context.router.push(const HelpCenterRoute());
                },
              ),
              UINavigationLabel(
                icon: UISvgs.logoutSvg,
                title: context.logout,
                onPressed: logout,
                hasBottomBorder: true,
              ),
            ],
          ),
        );
      }
    }
    return const SizedBox.shrink();
  }

  void onLoginPressed() {
    AutoRouter.of(context).push(const SignInRoute());
  }

  @override
  void onLogoutFailure() {}

  void onWithdrawFailure() {}

  void _resetAfterLogout() {
    if (featureLocator.isRegistered<HomeBloc>()) {
      featureLocator.resetLazySingleton<HomeBloc>(
          disposingFunction: (b) => b.close());
      final freshHome = featureLocator.get<HomeBloc>();
      freshHome.add(HomeHardResetEvent());
      freshHome.add(OnInitialize());
    }

    if (featureLocator.isRegistered<AddressCreatedBloc>()) {
      featureLocator.resetLazySingleton<AddressCreatedBloc>(
          disposingFunction: (b) => b.close());
    }
    if (featureLocator.isRegistered<CartBloc>()) {
      featureLocator.resetLazySingleton<CartBloc>(
          disposingFunction: (b) => b.close());
    }
    if (featureLocator.isRegistered<NotificationBloc>()) {
      featureLocator.resetLazySingleton<NotificationBloc>(
          disposingFunction: (b) => b.close());
    }
    if (featureLocator.isRegistered<TechnicianHomeBloc>()) {
      featureLocator.resetLazySingleton<TechnicianHomeBloc>(
          disposingFunction: (b) => b.close());
    }
    if (featureLocator.isRegistered<TechnicianOrderBloc>()) {
      featureLocator.resetLazySingleton<TechnicianOrderBloc>(
          disposingFunction: (b) => b.close());
    }
    if (featureLocator.isRegistered<RealtimeBloc>()) {
      featureLocator.resetLazySingleton<RealtimeBloc>(
          disposingFunction: (b) => b.close());
    }
    if (featureLocator.isRegistered<FhWalletBloc>()) {
      featureLocator.resetLazySingleton<FhWalletBloc>(
          disposingFunction: (b) => b.close());
    }
  }

  @override
  void onLogoutSuccess() async {
    _resetAfterLogout();
    context.router.replaceAll([const SplashRoute()]);
  }

  void onWithdrawSuccess() {
    context.router.replaceAll([const SplashRoute()]);
  }

  @override
  void logout() {
    LogoutConfirmDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void withdraw() {
    WithdrawConfirmDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onLogout() {
    _bloc.add(ProfileEventLogout(
      onLogoutSuccess: onLogoutSuccess,
      onLogoutFailure: onLogoutFailure,
    ));
  }

  @override
  void onWithdraw() {
    if (_bloc.state.profile == null) return;
    _bloc.add(ProfileEventWithdraw(
      profileId: _bloc.state.profile!.id,
      onWithdrawSuccess: onWithdrawSuccess,
      onWithdrawFailure: onWithdrawFailure,
    ));
  }
}
