import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/utils/package_utils.dart';
import 'package:glasses/features/pages/service/bloc/service_list_bloc.dart';
import 'package:glasses/features/pages/service/widgets/combo_package_empty_list.dart';
import 'package:glasses/features/pages/service/widgets/single_package_empty_list.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/packages/packages.dart';
import 'package:glasses/features/widgets/services/services.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'single_package_page_view.dart';
part 'combo_package_page_view.dart';

class ServiceListPageView extends StatelessWidget {
  final ServiceListBloc bloc;
  final OnServiceItemClick? onPackageClicked;
  final OnComboItemClick? onComboClicked;
  final RefreshCallback? onSinglePackageRefresh;
  final RefreshCallback? onComboPackageRefresh;
  final TabController tabController;

  const ServiceListPageView({
    super.key,
    required this.bloc,
    required this.tabController,
    this.onComboClicked,
    this.onPackageClicked,
    this.onSinglePackageRefresh,
    this.onComboPackageRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          SinglePackagePageView(
            bloc: bloc,
            onSinglePackageRefresh: onSinglePackageRefresh,
            onPackageClicked: onPackageClicked,
          ),
          ComboPackagePageView(
            bloc: bloc,
            onComboClicked: onComboClicked,
            onComboPackageRefresh: onComboPackageRefresh,
          ),
        ],
      ),
    );
  }
}
