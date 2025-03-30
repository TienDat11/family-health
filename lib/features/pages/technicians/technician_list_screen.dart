import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/pages/technicians/bloc/technician_list_bloc.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/tabbar/tab_bar_widget.dart';

@RoutePage()
class ExpertiseTechnicianListScreen extends StatefulWidget {
  const ExpertiseTechnicianListScreen({super.key});

  @override
  State<ExpertiseTechnicianListScreen> createState() =>
      _ExpertiseTechnicianListScreenState();
}

class _ExpertiseTechnicianListScreenState
    extends State<ExpertiseTechnicianListScreen> {
  late ExpertiseTechnicianListBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<ExpertiseTechnicianListBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialExpertiseTechnicianListEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(
        title: "Danh sách kỹ thuật viên",
      ),
      body: Column(
        children: [
          SizedBox(height: UISizes.height.h8),
          FilterSearchWidget(
            onFilterPressed: () {},
          ),
          BlocSelector<ExpertiseTechnicianListBloc,
              ExpertiseTechnicianListState, TechnicianMode>(
            selector: (state) => state.tabSelected,
            builder: (_, tabSelected) {
              return TabBarWidget<TechnicianMode>(
                selected: tabSelected,
                tabItems: TechnicianMode.values,
                onChanged: (newValue) {},
              );
            },
          ),
          // Expanded(
          //   child: OrderListContentWidget(
          //     onRefresh: () async {
          //       _bloc.add(RefreshOrderListEvent());
          //     },
          //     onCancelRequest: onCancelPressed,
          //   ),
          // ),
        ],
      ),
    );
  }
}
