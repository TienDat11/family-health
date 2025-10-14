import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/techpages/techorder_detail/widgets/technician_order_client_information_widget.dart';
import 'package:glasses/features/techpages/techorder_detail/widgets/technician_order_detail_actions_widget.dart';
import 'package:glasses/features/techpages/techorder_detail/widgets/technician_order_detail_information_widget.dart';
import 'package:glasses/features/techpages/techorder_detail/widgets/technician_order_detail_package_list.dart';
import 'package:glasses/features/techpages/techorder_detail/widgets/technician_order_detail_payment_detail.dart';
import 'package:glasses/features/techpages/techorder_detail/widgets/technician_order_detail_payment_widget.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class TechnicianOrderDetailScreen extends StatefulWidget {
  final String orderId;
  final String technicianOrderId;

  const TechnicianOrderDetailScreen({
    super.key,
    required this.orderId,
    required this.technicianOrderId,
  });

  @override
  State<TechnicianOrderDetailScreen> createState() =>
      _TechnicianOrderDetailScreenState();
}

class _TechnicianOrderDetailScreenState
    extends State<TechnicianOrderDetailScreen>
    with
        TechnicianCancelOngoingOrderDialogDelegate,
        TechnicianSucceedOngoingOrderDialogDelegate,
        TechnicianCancelOrderFormDialogDelegate,
        TechnicianConfirmOrderDialogDelegate {
  late TechnicianOrderDetailBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianOrderDetailBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitializeOrderDetailEvent(
        orderId: widget.orderId,
        techOrderId: widget.technicianOrderId,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.orderDetail),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: UISizes.height.h16),
            TechnicianOrderDetailInformationWidget(
              onUpdateOrderJourney: updateOrderJourney,
            ),
            // Code widget đó ở đây
            SizedBox(height: UISizes.height.h16),
            TechnicianOrderClientInformationWidget(
              // onChatWithCustomer: onChatWithCustomer,
            ),
            SizedBox(height: UISizes.height.h16),
            const TechnicianOrderDetailPackageList(),
            SizedBox(height: UISizes.height.h16),
            const TechnicianOrderDetailPaymentWidget(),
            SizedBox(height: UISizes.height.h16),
            const TechnicianOrderDetailPaymentDetail(),
            SizedBox(height: UISizes.height.h16),
            TechnicianOrderDetailActionsWidget(
              onCancelOngoingOrder: onCancelOngoingOrder,
              onConfirmWaitingOrder: onConfirmWaitingOrder,
              onDoingOngoingOrder: onDoingOngoingOrder,
              onPrepareOrder: onPrepareOrder,
              onSucceedOngoingOrder: onSucceedOngoingOrder,
            ),
            SizedBox(height: UISizes.height.h16),
          ],
        ),
      ),
    );
  }

  void updateOrderJourney() {
    UpdateOrderJourneyDialog(status: _bloc.state.entity!.status)
      ..initialize(context: context)
      ..show();
  }

  void onSucceedOngoingOrder() {
    _bloc.add(OnCompletedOrderDetailRequestEvent(
      techOrderId: widget.technicianOrderId,
      orderId: widget.orderId,
      status: OrderStatus.completed,
      onSuccess: () {
        featureLocator
            .get<TechnicianOrderBloc>()
            .add(RefreshAllOrderListEvent());
        TechnicianSucceedOngoingOrderDialog(entity: _bloc.state.entity!)
          ..initialize(context: context)
          ..delegate = this
          ..show();
      },
      onFailure: () {
        ToastUtils.show(
          context,
          message: context.orderCompletionFailedPleaseCheckAgain,
        );
      },
    ));
  }

  void onChatWithCustomer(UserModel client) {}

  void onCancelOngoingOrder() {
    TechnicianCancelOngoingOrderDialog(
      technicalOrderId: widget.technicianOrderId,
      orderId: widget.orderId,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void onConfirmWaitingOrder() {
    if (_bloc.state.technicianOrder == null) return;
    TechnicianConfirmOrderDialog(entity: _bloc.state.technicianOrder!)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void onDoingOngoingOrder() {
    if (_bloc.state.technicianOrder == null) return;
    TechnicianConfirmOrderDialog(entity: _bloc.state.technicianOrder!)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void onPrepareOrder() {
    _bloc.add(OnUpdateOrderDetailRequestEvent(
      techOrderId: widget.technicianOrderId,
      orderId: widget.orderId,
      status: OrderStatus.progress,
      onSuccess: () {
        featureLocator
            .get<TechnicianOrderBloc>()
            .add(RefreshAllOrderListEvent());
      },
      onFailure: () {
        ToastUtils.show(
          context,
          message:
              "Cập nhật trạng thái đơn hàng thất bại. Vui lòng kiểm tra lại!",
        );
      },
    ));
  }

  @override
  void onRequestCancelOngoingOrder({
    required String technicalOrderId,
    required String orderId,
  }) {
    TechnicianCancelOrderFormDialog(
      technicianOrderId: widget.technicianOrderId,
      orderId: widget.orderId,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onRequestConfirm(TechnicianOrderEntity entity) {
    _bloc.add(OnUpdateOrderDetailRequestEvent(
      techOrderId: widget.technicianOrderId,
      orderId: widget.orderId,
      status: OrderStatus.received,
      onSuccess: () {
        featureLocator
            .get<TechnicianOrderBloc>()
            .add(RefreshAllOrderListEvent());
      },
      onFailure: () {
        ToastUtils.show(
          context,
          message:
              "Cập nhật trạng thái đơn hàng thất bại. Vui lòng kiểm tra lại!",
        );
      },
    ));
  }

  @override
  void onCancelOrderRequest({
    required String technicianOrderId,
    required String orderId,
    required String reason,
    required int penalty,
    String? note,
  }) {
    _bloc.add(OnCancelOrderDetailRequestEvent(
      techOrderId: technicianOrderId,
      orderId: orderId,
      reason: reason,
      note: note,
      penaltyMoney: penalty,
      onSuccess: () {
        featureLocator
            .get<TechnicianOrderBloc>()
            .add(RefreshAllOrderListEvent());
      },
      onFailure: () {
        ToastUtils.show(
          context,
          message:
              "Cập nhật trạng thái đơn hàng thất bại. Vui lòng kiểm tra lại!",
        );
      },
    ));
  }
}
