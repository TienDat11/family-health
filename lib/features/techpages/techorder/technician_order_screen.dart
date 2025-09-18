import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/techpages/techorder/widgets/technician_order_list_content_widget.dart';
import 'package:glasses/features/techpages/techorder/widgets/technician_order_tabbar_widget.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/technician_list_filter_dialog%20copy.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class TechnicianOrderScreen extends StatefulWidget {
  const TechnicianOrderScreen({super.key});

  @override
  State<TechnicianOrderScreen> createState() => _TechnicianOrderScreenState();
}

class _TechnicianOrderScreenState extends State<TechnicianOrderScreen>
    with
        TechnicianCancelOrderDialogDelegate,
        TechnicianConfirmOrderDialogDelegate,
        TechnicianCancelOngoingOrderDialogDelegate,
        TechnicianCancelOrderFormDialogDelegate {
  late TechnicianOrderBloc _bloc;
  late TechnicianOrderDetailBloc _detailBloc;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianOrderBloc>();
    _detailBloc = featureLocator.get<TechnicianOrderDetailBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitializeOrderEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: TitleHeader(title: context.orderManagement),
      body: Column(
        children: [
          SizedBox(height: UISizes.height.h8),
          FilterSearchWidget(
            onFilterPressed: onTechnicianFilterPressed,
            onSearchPressed: (value) {
              _bloc.add(TechnicianOrderSearchEvent(search: value));
            },
            onReset: () {
              _bloc.add(TechnicianOrderSearchEvent(search: ""));
            },
          ),
          BlocSelector<TechnicianOrderBloc, TechnicianOrderState, OrderStatus>(
            selector: (state) => state.tabSelected,
            builder: (_, tabSelected) {
              return TechnicianOrderTabbarWidget(
                selected: tabSelected,
                statuses: OrderStatus.values,
                onChanged: (OrderStatus newValue) {
                  _bloc.add(ChangedOrderStatusEvent(status: newValue));
                },
              );
            },
          ),
          Expanded(
            child: TechnicianOrderListContentWidget(
              onRefresh: () async {
                _bloc.add(RefreshOrderListEvent());
              },
              onCancel: onCancel,
              onConfirm: onConfirm,
            ),
          ),
        ],
      ),
    );
  }

  void onTechnicianFilterPressed() {
    TechnicianListFilterDialog()
      ..initialize(context: context)
      ..show();
  }

  void onCancel(TechnicianOrderEntity entity) {
    TechnicianCancelOngoingOrderDialog(
      technicalOrderId: entity.id,
      orderId: entity.orderId,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void onConfirm(TechnicianOrderEntity entity) {
    TechnicianConfirmOrderDialog(entity: entity)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onRequestCancel(TechnicianOrderEntity entity) {
    _bloc.add(OnCancelOrderRequestEvent(entity: entity));
  }

  @override
  void onRequestConfirm(TechnicianOrderEntity entity) {
    _bloc.add(OnConfirmOrderRequestEvent(entity: entity));
  }

  @override
  void onRequestCancelOngoingOrder({
    required String technicalOrderId,
    required String orderId,
  }) {
    TechnicianCancelOrderFormDialog(
      technicianOrderId: technicalOrderId,
      orderId: orderId,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onCancelOrderRequest({
    required String technicianOrderId,
    required String orderId,
    required String reason,
    required int penalty,
    String? note,
  }) {
    _detailBloc.add(OnCancelOrderDetailRequestEvent(
      techOrderId: technicianOrderId,
      orderId: orderId,
      reason: reason,
      note: note,
      penaltyMoney: penalty,
      onSuccess: () {
        _bloc.add(RefreshAllOrderListEvent());
        final storage = dataLocator.get<StorageRepository>();
        final tid = storage.getProfileId() ?? '';
        if (tid.isNotEmpty) {
          _bloc.add(TechnicianRealtimeSyncEvent(
            technicianId: tid,
            orderId: orderId,
            status: 'REJECTED',
          ));
        }
        ToastUtils.show(
          context,
          title: "Cập nhật trạng thái đơn hàng thành công!",
          message: "Đã huỷ đơn hàng. Vui lòng kiểm tra lại danh sách đơn hàng!",
          bgColor: UIColors.green300,
          prColor: UIColors.green500,
        );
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
