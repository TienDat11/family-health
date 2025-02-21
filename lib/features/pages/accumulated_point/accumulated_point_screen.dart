import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/accumulated_point/bloc/accumulate_point_bloc.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/accumulate_list_page_view.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/accumulate_list_tab_bar.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class AccumulatedPointScreen extends StatefulWidget {
  const AccumulatedPointScreen({super.key});

  @override
  State<AccumulatedPointScreen> createState() => _AccumulatedPointScreenState();
}

class _AccumulatedPointScreenState extends State<AccumulatedPointScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late AccumulatePointBloc _bloc;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _bloc = featureLocator.get<AccumulatePointBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialAccumulatePointEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title:context.accumulatedPoints,
      ),
      body: Column(
        children: [
          AccumulateListTabBar(
            tabController: _tabController,
            tabItems: const ["Thông tin", "Lịch sử tích điểm"],
          ),
          AccumulateListPageView(
            bloc: _bloc,
            tabController: _tabController,
          ),
        ],
      ),
    );
  }
}
