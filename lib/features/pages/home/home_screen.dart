import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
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
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/common_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

mixin HomeScreenInterface {
  void openCartScreen();
  void openNotificationScreen();
  void openPackageDetail(String id);
  void openComboDetail(String id);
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
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BlocSelector<HomeBloc, HomeState, UserModel?>(
        selector: (state) => state.profile,
        builder: (context, profile) {
          return CommonHeader<HomeBloc>(
            profile: profile,
            onOpenCart: openCartScreen,
            onOpenNotification: openNotificationScreen,
          );
        },
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            child: UIText(
              title: "Trở thành đối tác của Family Health!",
              titleSize: UISizes.font.sp12,
              titleColor: UIColors.primaryColor,
            ),
          ),
          SizedBox(height: UISizes.height.h8),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: UISizes.height.h16,
                top: UISizes.height.h8,
              ),
              child: _buildBody(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Wrap(
      runSpacing: UISizes.height.h16,
      children: [
        UISearchBox(
          onSearch: () {},
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        ),
        const BannerSlider(),
        BlocSelector<HomeBloc, HomeState, List<ServiceListRowEntity>>(
          selector: (state) => state.packages,
          builder: (context, packages) {
            return HomeServiceList(
              onClicked: openPackageDetail,
              entities: packages,
            );
          },
        ),
        const HomePackageList(),
        HomeNearbyTechnicianList(
          onAddressChanged: _onAddressChanged,
        ),
        const HomePromotionList(),
      ],
    );
  }

  void _onAddressChanged() {
    ChangeCurrentAddressDialog()
      ..initialize(context: context)
      ..show();
  }

  @override
  void openCartScreen() {
    context.router.push(const CartRoute());
  }

  @override
  void openNotificationScreen() {}

  @override
  void openComboDetail(String id) {
    context.router.push(const ServiceDetailRoute());
  }

  @override
  void openPackageDetail(String id) {
    context.router.push(const ServiceDetailRoute());
  }
}
