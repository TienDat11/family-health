import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/vouchers-details/bloc/voucher_details_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class VouchersDetailsScreen extends StatefulWidget {
  final String id;

  const VouchersDetailsScreen({
    super.key,
    required this.id,
  });

  @override
  State<VouchersDetailsScreen> createState() => _VouchersDetailsScreenState();
}

class _VouchersDetailsScreenState extends State<VouchersDetailsScreen> {
  late VoucherDetailsBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<VoucherDetailsBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialVoucherDetailEvent(id: widget.id));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: "Voucher Details"),
      body: Column(
        children: [
          UIText(
            title: context.paymentMethod,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
        ],
      ),
    );
  }
}
