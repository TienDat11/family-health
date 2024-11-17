import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/pages/vouchers/widgets/voucher_list_page_view.dart';
import 'package:glasses/features/pages/vouchers/widgets/voucher_list_tabbar.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class VoucherListScreen extends StatefulWidget {
  const VoucherListScreen({super.key});

  @override
  State<VoucherListScreen> createState() => _VoucherListScreenState();
}

class _VoucherListScreenState extends State<VoucherListScreen> {
  late TabController _tabController;

  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: const BackTitleHeader(title: "Mã giảm giá"),
      body: Column(
        children: [
          VoucherListTabbar(
            tabController: _tabController,
            tabItems: const ["Đã lưu", "Đổi điểm"],
          ),
          VoucherListPageView(
            // bloc: _bloc,
            tabController: _tabController,
            // onComboPackageRefresh: _onComboPackageRefresh,
            // onSinglePackageRefresh: _onSinglePackageRefresh,
            // onComboClicked: openComboDetail,
            // onPackageClicked: openPackageDetail,
          )
        ],
      ),
    );
  }
}
