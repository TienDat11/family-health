import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/accumulate_commission_statistic_entity.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/pages/transaction/histories_transaction_item.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/wait_payment_orders/wait_payment_order_list_screen.dart';
import 'package:glasses/features/techpages/wallets/cash/bloc/technician_cash_management_bloc.dart';
import 'package:glasses/features/techpages/wallets/transactions/bloc/technician_history_transaction_bloc.dart';
import 'package:glasses/features/techpages/wallets/widgets/wallet_commission_chart.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/history_transaction_list_filter_dialog.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/tabbar/tab_bar_widget.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';

@RoutePage()
class TechnicianCashManagementScreen extends StatefulWidget {
  const TechnicianCashManagementScreen({super.key});

  @override
  State<TechnicianCashManagementScreen> createState() =>
      _TechnicianCashManagementScreenState();
}

class _TechnicianCashManagementScreenState
    extends State<TechnicianCashManagementScreen> {
  late TechnicianCashManagementBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianCashManagementBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialTechnicianCashManagementEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.cashPayment),
      body: Column(
        children: <Widget>[
          Container(
            padding: EdgeInsets.only(
              bottom: UISizes.height.h16,
              top: UISizes.height.h16,
              left: UISizes.width.w16,
              right: UISizes.width.w16,
            ),
            decoration: BoxDecoration(
              color: UIColors.white,
              boxShadow: [
                BoxShadow(
                  color: UIColors.black.withOpacity(0.04),
                  blurRadius: UISizes.square.r12,
                  offset: const Offset(0, -4),
                )
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: "Tài khoản thanh toán",
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ),
                    GestureDetector(
                      child: UIText(
                        title: "Thay đổi",
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w500,
                        titleColor: UIColors.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h12),
                const PaymentMethodWallet(),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.only(
              bottom: UISizes.height.h16,
              top: UISizes.height.h16,
              left: UISizes.width.w16,
              right: UISizes.width.w16,
            ),
            decoration: BoxDecoration(
              color: UIColors.white,
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              boxShadow: [
                BoxShadow(
                  color: UIColors.black.withOpacity(0.04),
                  blurRadius: UISizes.square.r12,
                  offset: const Offset(0, -4),
                )
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: "Tổng quan giao dịch",
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h12),
                Row(
                  children: [
                    SizedBox(
                      height: UISizes.height.h204,
                      child: WalletCommissionChart(
                        size: UISizes.square.r158,
                        entity: mockAccumulateCommissionStatistic(),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      constraints: BoxConstraints(
                        minWidth: UISizes.width.w100,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildAnnotation(
                            color: UIColors.primary,
                            title: context.succeed,
                            numOfTimes: mockAccumulateCommissionStatistic()
                                    ?.countStatusSuccess ??
                                0,
                          ),
                          SizedBox(height: UISizes.height.h16),
                          _buildAnnotation(
                            color: UIColors.cyan500,
                            title: context.processing,
                            numOfTimes: mockAccumulateCommissionStatistic()
                                    ?.countStatusProcessing ??
                                0,
                          ),
                          SizedBox(height: UISizes.height.h16),
                          _buildAnnotation(
                            color: UIColors.red500,
                            title: context.failed,
                            numOfTimes: mockAccumulateCommissionStatistic()
                                    ?.countStatusFailed ??
                                0,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: UISizes.height.h28),
          Container(
            padding: EdgeInsets.only(
              bottom: UISizes.height.h16,
              top: UISizes.height.h16,
              left: UISizes.width.w16,
              right: UISizes.width.w16,
            ),
            decoration: BoxDecoration(
              color: UIColors.white,
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              boxShadow: [
                BoxShadow(
                  color: UIColors.black.withOpacity(0.04),
                  blurRadius: UISizes.square.r12,
                  offset: const Offset(0, -4),
                )
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: UIOutlinedButton(
                    onPressed: () {
                      context.router
                          .push(const TechnicianCashTransactionRoute());
                    },
                    style: AppButtonStyle.primaryOutlineButtonStyle,
                    child: UIText(
                      title: context.transactionHistories,
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.width.w16),
                Expanded(
                  child: UIFullFillButton(
                    onPressed: () {
                      // bloc.add(UpdateStarFilterEvent(selectedStarFilter));
                      // context.router.popForced();
                      context.router.push(const WaitPaymentOrderListRoute());
                    },
                    isFullWidth: true,
                    backgroundColor: UIColors.primary,
                    child: UIText(
                      title: "Danh sách đơn hàng",
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnnotation({
    required Color color,
    required String title,
    required int numOfTimes,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          width: UISizes.square.r10,
          height: UISizes.square.r10,
          margin: EdgeInsets.all(UISizes.square.r4),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: title,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp12,
            ),
            SizedBox(height: UISizes.height.h8),
            UIText(
              title: context.numOfTimes(numOfTimes),
              titleColor: UIColors.text,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp14,
            ),
          ],
        ),
      ],
    );
  }
}
