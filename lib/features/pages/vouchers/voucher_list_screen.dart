import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/vouchers/bloc/voucher_list_bloc.dart';
import 'package:glasses/features/pages/vouchers/widgets/voucher_list_page_view.dart';
import 'package:glasses/features/pages/vouchers/widgets/voucher_list_tabbar.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class VoucherListScreen extends StatefulWidget {
  const VoucherListScreen({super.key});

  @override
  State<VoucherListScreen> createState() => _VoucherListScreenState();
}

class _VoucherListScreenState extends State<VoucherListScreen>
    with SingleTickerProviderStateMixin {
  late VoucherListBloc _bloc;
  late TabController _tabController;

  @override
  void initState() {
    _bloc = featureLocator.get<VoucherListBloc>();
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitializeVoucherListEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: context.discountCode,
      ),
      body: Column(
        children: [
          VoucherListTabbar(
            tabController: _tabController,
            tabItems: [
              context.savedStaff,
              context.redeemPoints,
            ],
          ),
          VoucherListPageView(
            bloc: _bloc,
            tabController: _tabController,
          ),
        ],
      ),
    );
  }
}
