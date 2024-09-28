import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class HistoriesTransactionScreen extends StatefulWidget {
  const HistoriesTransactionScreen({super.key});

  @override
  State<HistoriesTransactionScreen> createState() =>
      _HistoriesTransactionScreenState();
}

class _HistoriesTransactionScreenState
    extends State<HistoriesTransactionScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.transactionHistories),
      body: Container(),
    );
  }
}
