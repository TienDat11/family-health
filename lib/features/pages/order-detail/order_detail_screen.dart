import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_actions_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_address_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_complain_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_information_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_package_list.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_payment_detail.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_payment_widget.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/dialogs/order_journey_dialog.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

mixin OrderDetailScreenInterface {
  void onViewOrderJourney();
  void openCancelOrderDialog();
}

@RoutePage()
class OrderDetailScreen extends StatefulWidget {
  final String id;

  const OrderDetailScreen({
    super.key,
    required this.id,
  });

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen>
    with
        OrderDetailScreenInterface,
        OrderCancelRequestDialogDelegate,
        OrderCancelFormDialogDelegate,
        OrderCancelCompletedDialogDelegate {
  late OrderDetailBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<OrderDetailBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialOrderDetailEvent(id: widget.id));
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
            OrderDetailInformationWidget(
              onViewOrderJourney: onViewOrderJourney,
            ),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailAddressWidget(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailPackageList(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailPaymentWidget(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailPaymentDetail(),
            SizedBox(height: UISizes.height.h16),
            OrderDetailActionsWidget(
              onComplainPressed: onComplainPressed,
              openCancelOrderDialog: openCancelOrderDialog,
              onTakeReviewPressed:() {
                context.router.push(ReviewRoute(orderId: widget.id));
              },
            ),
            SizedBox(height: UISizes.height.h16),
          ],
        ),
      ),
    );
  }

  void onComplainPressed() {
    context.router.push(ComplainRoute(orderId: widget.id));
  }

  @override
  void onViewOrderJourney() {
    OrderJourneyDialog()
      ..initialize(context: context)
      // ..delegate = this
      ..show();
  }

  @override
  void openCancelOrderDialog() {
    OrderCancelRequestDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onCancelPressed() {
    if (_bloc.state.entity == null) return;
    OrderCancelFormDialog(entity: _bloc.state.entity!)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onClosePressed() {}

  @override
  void onCancelOrderRequest(OrderEntity entity, String reason) {
    OrderCancelCompletedDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void backToHome() {}

  @override
  void openOrder() {}
}
