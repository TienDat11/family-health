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
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/technician_new_orders_dialog.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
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
  late TechnicianOrderBloc _techOrderBloc;
  late StorageRepository _storage;
  late UserType _userType;
  late final StorageRepository localStorage;

  bool _isShowingNewOrdersDialog = false;
  bool _badgeDismissed = false;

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
  void initState() {
    localStorage = featureLocator.get<StorageRepository>();
    _cartBloc = featureLocator.get<CartBloc>();
    _realtimeBloc = featureLocator.get<RealtimeBloc>();
    _techOrderBloc = featureLocator.get<TechnicianOrderBloc>();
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
    if (profileId != null && _userType == UserType.technician) {
      final rns = RealtimeNotificationService()..setUserId(profileId);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final ordersMap = await rns.getCreatedNotifications();
        if (mounted) {
          _realtimeBloc.add(RealtimeOrderEvent(newOrders: ordersMap));
        }
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        rns.startListening(() async {
          final ordersMap = await rns.getCreatedNotifications();
          if (mounted) {
            _realtimeBloc.add(RealtimeOrderEvent(newOrders: ordersMap));
          }
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    LogUtils.d("_userType: $_userType");
    if (_userType == UserType.technician) {
      return MultiBlocProvider(
        providers: [
          BlocProvider<RealtimeBloc>.value(value: _realtimeBloc),
          BlocProvider<TechnicianOrderBloc>.value(value: _techOrderBloc),
        ],
        child: AutoTabsScaffold(
          routes: technicianRoutes,
          floatingActionButtonBuilder: (_, __) {
            final closeHit = UISizes.height.h28;
            return MultiBlocListener(
              listeners: [
                BlocListener<RealtimeBloc, RealtimeState>(
                  listenWhen: (p, c) => c.newOrders.length > p.newOrders.length,
                  listener: (_, __) {
                    if (!mounted) return;
                    setState(() => _badgeDismissed = false);
                  },
                ),
              ],
              child: BlocBuilder<RealtimeBloc, RealtimeState>(
                builder: (_, state) {
                  final count = state.newOrders.length;
                  if (count == 0 || _badgeDismissed) {
                    return const SizedBox.shrink();
                  }
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: EdgeInsets.fromLTRB(
                          UISizes.square.r16,
                          UISizes.height.h25,
                          UISizes.width.w35,
                          UISizes.square.r16,
                        ),
                        decoration: BoxDecoration(
                          color: UIColors.white,
                          borderRadius: BorderRadius.circular(UISizes.square.r12),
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
                              title: context.technicianPendingOrdersBanner(count),
                              titleSize: UISizes.font.sp14,
                              titleColor: UIColors.text,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: UISizes.height.h10),
                            UIFullFillButton(
                              isEnabled: true,
                              onPressed: () {
                                if (_isShowingNewOrdersDialog) return;
                                _isShowingNewOrdersDialog = true;
                                TechnicianNewOrdersDialog.show(
                                  context,
                                  realtimeBloc: _realtimeBloc,
                                  orderBloc: _techOrderBloc,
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
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: UISizes.width.w4,
                        top: UISizes.height.h4,
                        child: InkWell(
                          onTap: () => setState(() => _badgeDismissed = true),
                          customBorder: const CircleBorder(),
                          child: Container(
                            width: closeHit,
                            height: closeHit,
                            alignment: Alignment.center,
                            child: SvgPicture.asset(
                              UISvgs.closeSvg,
                              width: UISizes.square.r16,
                              height: UISizes.square.r16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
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
      featureLocator.get<ProfileBloc>().add(
        ProfileEventInitialize(onProfileSuccess: (isOff) {
          if (isOff) return;
          featureLocator
              .get<TechnicianHomeBloc>()
              .add(TechnicianUpdateLocationEvent());
        }),
      );
    }
  }

  @override
  void dispose() {
    RealtimeNotificationService().stopListening();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
