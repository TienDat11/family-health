import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';

import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/pages/home/widgets/banner_slider.dart';
import 'package:glasses/features/pages/home/widgets/home_nearby_technician_list.dart';
import 'package:glasses/features/pages/home/widgets/home_package_list.dart';
import 'package:glasses/features/pages/home/widgets/home_service_list.dart';
import 'package:glasses/features/pages/profile-address/bloc/address_created_bloc.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/common_header.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';

mixin HomeScreenInterface {
  void openCartScreen();
  void openNotificationScreen();
  void openPackageDetail(String id);
  void openComboDetail(ComboListEntity id);
  void openExpertiseTechniciansScreen();
}

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with HomeScreenInterface {
  late HomeBloc _bloc;
  late AddressCreatedBloc _addressCreatedBloc;
  late final StorageRepository _localStorage;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<HomeBloc>();
    _addressCreatedBloc = featureLocator.get<AddressCreatedBloc>();
    _localStorage = featureLocator.get<StorageRepository>();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(OnInitialize());
      final token = _localStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        _bloc.add(FetchDefaultAddressEvent());
      }
    });
  }

  bool _shouldShowNotification() {
    final token = _localStorage.getAccessToken();
    final role = _localStorage.getProfileRole();
    if (token == null || token.isEmpty) return false;
    if (role == null) return false;
    return role == UserType.client || role == UserType.technician || role == UserType.collaborator;
  }

  @override
  Widget build(BuildContext context) {

    bool _isLoggedIn() {
      final t = _localStorage.getAccessToken();
      return t != null && t.isNotEmpty;
    }

    return BlocProvider<AddressCreatedBloc>.value(
      value: _addressCreatedBloc,
      child: BaseView.bloc(
        bloc: _bloc,
        header: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) => state.isInitialLoading,
          builder: (_, state) {
            return CommonHeader<HomeBloc>(
              profile: _isLoggedIn() ? state.profile : null,
              accumulate: _isLoggedIn() ? state.accumulate : null,
              onOpenCart: openCartScreen,
              onOpenNotification: openNotificationScreen,
              showNotification: _shouldShowNotification(),
            );
          },
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                return Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context.read<HomeBloc>().add(OnInitialize());
                      context.read<HomeBloc>().add(FetchDefaultAddressEvent());
                    },
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.only(
                        bottom: UISizes.height.h16,
                        top: UISizes.height.h8,
                      ),
                      child: _buildBody(
                        isInitialLoading: state.isInitialLoading,
                        packages: state.packages,
                        packageFavoriteStatus: state.packageFavoriteStatus,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody({
    required bool isInitialLoading,
    required List<ServiceListRowEntity> packages,
    required Map<String, bool> packageFavoriteStatus,
  }) {
    return Wrap(
      runSpacing: UISizes.height.h16,
      children: [
        UISearchBox(
          onSearch: () {
            context.router.push(const HomeSearchResultRoute());
          },
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        ),
        BlocSelector<HomeBloc, HomeState, List<BannerEntity>>(
          selector: (state) => state.banners,
          builder: (context, banners) {
            return BannerSlider(
              entities: banners,
              isInitialLoading: isInitialLoading,
            );
          },
        ),
        HomeServiceList(
          onClicked: openPackageDetail,
          entities: packages,
          isInitialLoading: isInitialLoading,
          packageFavoriteStatus: packageFavoriteStatus,
        ),
        BlocSelector<HomeBloc, HomeState, List<ComboListEntity>>(
          selector: (state) => state.combos,
          builder: (context, combos) {
            return HomePackageList(
              combos: combos,
              onClicked: openComboDetail,
              isInitialLoading: isInitialLoading,
            );
          },
        ),
        BlocSelector<HomeBloc, HomeState, List<dynamic>>(
          selector: (state) => state.technicians,
          builder: (_, technicians) {
            return HomeNearbyTechnicianList(
              onViewAll: openExpertiseTechniciansScreen,
              entities: technicians,
              onAddressChanged: _onAddressChanged,
              isInitialLoading: isInitialLoading,
              onItemPressed: _onTechnicianItemPressed,
            );
          },
        ),
      ],
    );
  }

  void _onAddressChanged() {
    ChangeCurrentAddressDialog()
      ..initialize(context: context)
      ..show();
  }

  void _onTechnicianItemPressed(String routeId) {
    context.router.push(TechnicianDetailRoute(expertiseId: routeId));
  }

  @override
  void openCartScreen() {
    context.router.push(const CartRoute());
  }

  @override
  void openNotificationScreen() {
    if (!_shouldShowNotification()) return;
    context.router.push(const NotificationRoute());
  }

  @override
  void openComboDetail(ComboListEntity entity) {
    context.router.push(ComboDetailRoute(id: entity.id));
  }

  @override
  void openPackageDetail(String id) {
    context.router.push(ServiceDetailRoute(id: id));
  }

  @override
  void openExpertiseTechniciansScreen() {
    context.router.push(const ExpertiseTechnicianListRoute());
  }
}
