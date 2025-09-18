import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/realtime/realtime_bloc.dart';
import 'package:glasses/features/techpages/techhome/bloc/technician_home_bloc.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/services/realtime_notification_service.dart';
import 'package:glasses/shared/utils/log_utils.dart';

mixin DialogLoginMixin {
  void requestLogin();
}

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with DialogLoginMixin, WidgetsBindingObserver {
  late CartBloc _cartBloc;
  late RealtimeBloc _realtimeBloc;
  late StorageRepository _storage;
  late UserType _userType;
  late final StorageRepository localStorage;

  bool _isShowingNewOrdersDialog = false;

  @override
  void initState() {
    localStorage = featureLocator.get<StorageRepository>();
    _cartBloc = featureLocator.get<CartBloc>();
    _realtimeBloc = featureLocator.get<RealtimeBloc>();
    _storage = dataLocator.get<StorageRepository>();
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _userType = _storage.getProfileRole();
    if (_userType == UserType.client) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _cartBloc.add(InitializeCartEvent());
      });
    }
    final String? profileId = _storage.getProfileId();
    if (profileId != null) {
      final rns = RealtimeNotificationService()..setUserId(profileId);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final ids = await rns.getCreatedNotifications();
        _realtimeBloc.add(RealtimeOrderEvent(orderIds: ids));
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        rns.startListening(() async {
          final ids = await rns.getCreatedNotifications();
          _realtimeBloc.add(RealtimeOrderEvent(orderIds: ids));
        });
      });
    }
  }

  final List<PageRouteInfo<dynamic>> authRoutes = [
    const HomeRoute(),
    ServiceListRoute(),
    const OrderRoute(),
    const ProfileRoute()
  ];

  final List<PageRouteInfo<dynamic>> technicianRoutes = [
    const TechnicianHomeRoute(),
    const TechnicianOrderRoute(),
    const ProfileRoute()
  ];

  @override
  Widget build(BuildContext context) {
    LogUtils.d("_userType: $_userType");
    if (_userType == UserType.technician) {
      return BlocProvider<RealtimeBloc>.value(
        value: _realtimeBloc,
        child: BlocListener<RealtimeBloc, RealtimeState>(
          listenWhen: (prev, curr) => prev.orderIds != curr.orderIds,
          listener: (context, state) {
            if (state.orderIds.isNotEmpty && !_isShowingNewOrdersDialog) {
              _isShowingNewOrdersDialog = true;
              TechnicianNewOrdersDialog.show(
                context,
                realtimeBloc: _realtimeBloc,
                useRootNavigator: false,
              ).whenComplete(() => _isShowingNewOrdersDialog = false);
            }
          },
          child: AutoTabsScaffold(
            routes: technicianRoutes,
            floatingActionButtonBuilder: (_, __) {
              return BlocBuilder<RealtimeBloc, RealtimeState>(
                builder: (_, state) {
                  if (state.orderIds.isEmpty) return const SizedBox.shrink();
                  return Container(
                    padding: EdgeInsets.all(UISizes.square.r16),
                    decoration: BoxDecoration(
                      color: UIColors.white,
                      borderRadius: BorderRadius.circular(UISizes.square.r8),
                      boxShadow: [
                        BoxShadow(
                          color: UIColors.black.withOpacity(0.20),
                          blurRadius: UISizes.square.r12,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        UIRichText(
                          title: context.technicianPendingOrdersBanner(
                              state.orderIds.length),
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.text,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UIFullFillButton(
                          isEnabled: true,
                          onPressed: () {
                            if (_isShowingNewOrdersDialog) return;
                            _isShowingNewOrdersDialog = true;
                            TechnicianNewOrdersDialog.show(
                              context,
                              realtimeBloc: _realtimeBloc,
                              useRootNavigator: false,
                            ).whenComplete(
                                () => _isShowingNewOrdersDialog = false);
                          },
                          isFullWidth: false,
                          style: AppButtonStyle.fulfillPrimaryButtonStyle,
                          child: UIText(
                            title: context.viewNow,
                            titleColor: UIColors.white,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      ],
                    ),
                  );
                },
              );
            },
            bottomNavigationBuilder: (context, tabRouter) {
              return BottomNavigationBar(
                backgroundColor: UIColors.white,
                fixedColor: UIColors.white,
                enableFeedback: false,
                type: BottomNavigationBarType.fixed,
                useLegacyColorScheme: false,
                selectedLabelStyle: TextStyle(
                  fontSize: UISizes.font.sp10,
                  fontWeight: FontWeight.w500,
                  color: UIColors.primaryColor,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: UISizes.font.sp10,
                  fontWeight: FontWeight.w400,
                  color: UIColors.title,
                ),
                onTap: tabRouter.setActiveIndex,
                currentIndex: tabRouter.activeIndex,
                items: <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    activeIcon: SvgPicture.asset(UISvgs.homeOnSvg),
                    icon: SvgPicture.asset(UISvgs.homeOffSvg),
                    label: context.home,
                  ),
                  BottomNavigationBarItem(
                    activeIcon: SvgPicture.asset(UISvgs.bagOnSvg),
                    icon: SvgPicture.asset(UISvgs.bagOffSvg),
                    label: context.orders,
                  ),
                  // BottomNavigationBarItem(
                  //   activeIcon: SvgPicture.asset(UISvgs.chatOnSvg),
                  //   icon: SvgPicture.asset(UISvgs.chatOffSvg),
                  //   label: context.chat,
                  // ),
                  BottomNavigationBarItem(
                    activeIcon: SvgPicture.asset(UISvgs.profileOnSvg),
                    icon: SvgPicture.asset(UISvgs.profileOffSvg),
                    label: context.profile,
                  ),
                ],
              );
            },
          ),
        ),
      );
    }

    return BaseView.bloc(
      bloc: _cartBloc,
      body: AutoTabsScaffold(
        routes: authRoutes,
        bottomNavigationBuilder: (context, tabRouter) {
          return BottomNavigationBar(
            backgroundColor: UIColors.white,
            fixedColor: UIColors.white,
            enableFeedback: false,
            type: BottomNavigationBarType.fixed,
            useLegacyColorScheme: false,
            selectedLabelStyle: TextStyle(
              fontSize: UISizes.font.sp10,
              fontWeight: FontWeight.w500,
              color: UIColors.primaryColor,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: UISizes.font.sp10,
              fontWeight: FontWeight.w400,
              color: UIColors.title,
            ),
            onTap: (index) {
              if (localStorage.getAccessToken() == null ||
                  localStorage.getAccessToken()!.isEmpty) {
                if (index == 2 || index == 3) {
                  requestLogin();
                } else {
                  tabRouter.setActiveIndex(index);
                }
              } else {
                tabRouter.setActiveIndex(index);
              }
            },
            currentIndex: tabRouter.activeIndex,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(UISvgs.homeOnSvg),
                icon: SvgPicture.asset(UISvgs.homeOffSvg),
                label: context.home,
              ),
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(UISvgs.categoryOnSvg),
                icon: SvgPicture.asset(UISvgs.categoryOffSvg),
                label: context.services,
              ),
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(UISvgs.bagOnSvg),
                icon: SvgPicture.asset(UISvgs.bagOffSvg),
                label: context.orders,
              ),
              BottomNavigationBarItem(
                activeIcon: SvgPicture.asset(UISvgs.profileOnSvg),
                icon: SvgPicture.asset(UISvgs.profileOffSvg),
                label: context.profile,
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  void requestLogin() {
    SkipDialog()
      ..initialize(context: context)
      ..show();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // App has come to foreground
      debugPrint("MICA:::: App in Foreground");
      featureLocator.get<ProfileBloc>().add(
        ProfileEventInitialize(onProfileSuccess: (isOff) {
          if (isOff) return;
          featureLocator
              .get<TechnicianHomeBloc>()
              .add(TechnicianUpdateLocationEvent());
        }),
      );
    } else if (state == AppLifecycleState.paused) {
      // App in background (Android)
      debugPrint("MICA:::: App in Background");
    } else if (state == AppLifecycleState.inactive) {
      // Transition state (e.g., phone call)
    } else if (state == AppLifecycleState.detached) {
      // App still hosted but detached
    }
  }

  @override
  void dispose() {
    RealtimeNotificationService().stopListening();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
