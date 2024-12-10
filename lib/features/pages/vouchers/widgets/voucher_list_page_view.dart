import 'package:flutter/material.dart';
import 'package:glasses/features/pages/vouchers/bloc/voucher_list_bloc.dart';
import 'package:glasses/features/pages/vouchers/widgets/point_voucher_list_page_view.dart';
import 'package:glasses/features/pages/vouchers/widgets/saving_voucher_list_page_view.dart';

class VoucherListPageView extends StatelessWidget {
  final VoucherListBloc bloc;
  final TabController tabController;

  const VoucherListPageView({
    super.key,
    required this.bloc,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          SavingVoucherListPageView(
            bloc: bloc,
          ),
          PointVoucherListPageView(
            bloc: bloc,
          ),
        ],
      ),
    );
  }
}
