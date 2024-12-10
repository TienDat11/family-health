import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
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

@RoutePage()
class TechnicianOrderDetailScreen extends StatefulWidget {
  final String id;

  const TechnicianOrderDetailScreen({
    super.key,
    required this.id,
  });

  @override
  State<TechnicianOrderDetailScreen> createState() =>
      _TechnicianOrderDetailScreenState();
}

class _TechnicianOrderDetailScreenState
    extends State<TechnicianOrderDetailScreen>
    with
        TechnicianCancelOngoingOrderDialogDelegate,
        TechnicianSucceedOngoingOrderDialogDelegate {
  late TechnicianOrderDetailBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianOrderDetailBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitializeOrderDetailEvent(id: widget.id));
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
              onUpdateOrderJourney: () {},
            ),
            SizedBox(height: UISizes.height.h16),
            const TechnicianOrderClientInformationWidget(),
            SizedBox(height: UISizes.height.h16),
            const TechnicianOrderDetailPackageList(),
            SizedBox(height: UISizes.height.h16),
            const TechnicianOrderDetailPaymentWidget(),
            SizedBox(height: UISizes.height.h16),
            const TechnicianOrderDetailPaymentDetail(),
            SizedBox(height: UISizes.height.h16),
            TechnicianOrderDetailActionsWidget(
              onCancelOngoingOrder: onCancelOngoingOrder,
              onSucceedOngoingOrder: onSucceedOngoingOrder,
            ),
            SizedBox(height: UISizes.height.h16),
          ],
        ),
      ),
    );
  }

  void onSucceedOngoingOrder() {
    if (_bloc.state.entity == null) return;
    TechnicianSucceedOngoingOrderDialog(entity: _bloc.state.entity!)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void onCancelOngoingOrder() {
    if (_bloc.state.entity == null) return;
    TechnicianCancelOngoingOrderDialog(entity: _bloc.state.entity!)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onRequestCancelOngoingOrder(OrderEntity entity) {}
}
