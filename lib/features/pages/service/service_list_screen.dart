import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/service/bloc/service_list_bloc.dart';
import 'package:glasses/features/pages/service/widgets/service_list_page_view.dart';
import 'package:glasses/features/pages/service/widgets/service_list_tabbar.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';

enum ServiceListTypeEnum {
  package("package"),
  combo("combo");

  const ServiceListTypeEnum(this.value);
  final String value;
}

@RoutePage()
class ServiceListScreen extends StatefulWidget {
  final String? type;

  const ServiceListScreen({
    super.key,
    this.type,
  });

  @override
  State<ServiceListScreen> createState() => _ServiceListScreenState();
}

mixin ServiceListScreenInterface {
  void openComboDetail(ComboListEntity entity);
  void openPackageDetail(String id);
}

class _ServiceListScreenState extends State<ServiceListScreen>
    with
        SingleTickerProviderStateMixin,
        WidgetsBindingObserver,
        ServiceListScreenInterface {
  late ServiceListBloc _bloc;
  late TabController _tabController;

  @override
  void initState() {
    _bloc = featureLocator.get<ServiceListBloc>();
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    if (widget.type == ServiceListTypeEnum.package.value) {
      _tabController.index = 0;
    } else if (widget.type == ServiceListTypeEnum.combo.value) {
      _tabController.index = 1;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(ServiceListInitialize());
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _onComboPackageRefresh() async {
    _bloc.add(ComboPackageListRefresh());
  }

  Future<void> _onSinglePackageRefresh() async {
    _bloc.add(SinglePackageListRefresh());
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: TitleHeader(title: context.service),
      body: Column(
        children: [
          ServiceListTabBar(
            tabController: _tabController,
            tabItems: const ["Gói lẻ", "Gói tháng"],
          ),
          ServiceListPageView(
            bloc: _bloc,
            tabController: _tabController,
            onComboPackageRefresh: _onComboPackageRefresh,
            onSinglePackageRefresh: _onSinglePackageRefresh,
            onComboClicked: openComboDetail,
            onPackageClicked: openPackageDetail,
          )
        ],
      ),
    );
  }

  @override
  void openComboDetail(ComboListEntity entity) {
    context.router.push(ComboDetailRoute(id: entity.id));
  }

  @override
  void openPackageDetail(String id) {
    context.router.push(ServiceDetailRoute(id: id));
  }
}
