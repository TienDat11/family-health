import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/feature_locator.dart';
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

@RoutePage()
class TechnicianOrderScreen extends StatefulWidget {
  const TechnicianOrderScreen({super.key});

  @override
  State<TechnicianOrderScreen> createState() => _TechnicianOrderScreenState();
}

class _TechnicianOrderScreenState extends State<TechnicianOrderScreen>
    with
        TechnicianCancelOrderDialogDelegate,
        TechnicianConfirmOrderDialogDelegate {
  late TechnicianOrderBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianOrderBloc>();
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
      // ..delegate = this
      ..show();
  }

  void onCancel(TechnicianOrderEntity entity) {
    TechnicianCancelOrderDialog(entity: entity)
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
}
