import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/accumulate_list_page_view.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/accumulate_list_tab_bar.dart';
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

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: const BackTitleHeader(title: "Điểm tích luỹ"),
      body: Column(
        children: [
          AccumulateListTabBar(
            tabController: _tabController,
            tabItems: const ["Thông tin", "Lịch sử tích điểm"],
          ),
          AccumulateListPageView(
            tabController: _tabController,
          ),
        ],
      ),
    );
  }
}
