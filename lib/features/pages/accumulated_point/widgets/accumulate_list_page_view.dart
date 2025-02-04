import 'package:flutter/material.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/accumulate_histories_widget.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/accumulate_information_widget.dart';
import 'package:glasses/features/pages/vouchers/bloc/voucher_list_bloc.dart';
import 'package:glasses/features/pages/vouchers/widgets/point_voucher_list_page_view.dart';
import 'package:glasses/features/pages/vouchers/widgets/saving_voucher_list_page_view.dart';

class AccumulateListPageView extends StatelessWidget {
  final TabController tabController;

  const AccumulateListPageView({
    super.key,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: const [
          AccumulateInformationWidget(),
          AccumulateHistoriesWidget(),
        ],
      ),
    );
  }
}
