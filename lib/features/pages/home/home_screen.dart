import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/pages/home/widgets/banner_slider.dart';
import 'package:glasses/features/pages/home/widgets/home_nearby_technician_list.dart';
import 'package:glasses/features/pages/home/widgets/home_package_list.dart';
import 'package:glasses/features/pages/home/widgets/home_promotion_list.dart';
import 'package:glasses/features/pages/home/widgets/home_service_list.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/common_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/log_utils.dart';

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

  @override
  void initState() {
    _bloc = featureLocator.get<HomeBloc>();
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(OnInitialize());
      _bloc.add(FetchDefaultAddressEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) => state.isInitialLoading,
        builder: (_, state) {
          return CommonHeader<HomeBloc>(
            profile: state.profile,
            accumulate: state.accumulate,
            onOpenCart: openCartScreen,
            onOpenNotification: openNotificationScreen,
          );
        },
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              return Expanded(
                child: SingleChildScrollView(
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
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBody({
    required bool isInitialLoading,
    required List<ServiceListRowEntity> packages,
    required Map<String, bool> packageFavoriteStatus,
  }) {
    final allPackageIds = packages
      .expand((row) => [row.first.id, if (row.second != null) row.second!.id])
      .toSet()
      .toList();

    return Wrap(
      runSpacing: UISizes.height.h16,
      children: [
        UISearchBox(
          onSearch: () {},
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
        BlocSelector<HomeBloc, HomeState, List<TechnicianEntity>>(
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
        // HomePromotionList(
        //   isInitialLoading: isInitialLoading,
        // ),
      ],
    );
  }

  void _onAddressChanged() {
    ChangeCurrentAddressDialog()
      ..initialize(context: context)
      ..show();
  }

  void _onTechnicianItemPressed(TechnicianEntity entity) {
    if (entity.expertiseId != null) {
      context.router.push(TechnicianDetailRoute(
        expertiseId: entity.expertiseId!,
      ));
    }
  }

  @override
  void openCartScreen() {
    context.router.push(const CartRoute());
  }

  @override
  void openNotificationScreen() {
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
