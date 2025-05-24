import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/mocks/order_package_service_mock.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/techpages/wait_payment_orders/bloc/wait_payment_order_bloc.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_combo_service_item.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';
import 'package:glasses/plugins/countries/strings/en.dart';

@RoutePage()
class WaitPaymentOrderListScreen extends StatefulWidget {
  const WaitPaymentOrderListScreen({super.key});

  @override
  State<WaitPaymentOrderListScreen> createState() =>
      _WaitPaymentOrderListScreenState();
}

class _WaitPaymentOrderListScreenState
    extends State<WaitPaymentOrderListScreen> {
  late WaitPaymentOrderBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<WaitPaymentOrderBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitializeWaitPaymentOrderEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: "Danh sách đơn hàng"),
      body: Container(
        color: UIColors.white,
        child: BlocBuilder<WaitPaymentOrderBloc, WaitPaymentOrderState>(
          builder: (_, state) {
            return ListView.separated(
              padding: EdgeInsets.all(UISizes.square.r16),
              itemBuilder: (_, idx) {
                final TechnicianOrderEntity entity =
                    state.entities.elementAt(idx);
                if (entity.type == CartType.combo) {
                  return UIOrderComboServiceItem(
                    entity: entity.combo!,
                    orderItem: entity.comboPackage!,
                  );
                }

                return Column(
                  children: (entity.services ?? []).map((service) {
                    return UIOrderPackageItem(
                      hasPayment: entity.isPayment,
                      entity: service,
                      onServiceItemPressed: (serviceItem) {
                        context.router.push(WaitPaymentOrderDetailRoute(
                          id: entity.id,
                        ));
                      },
                    );
                  }).toList(),
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.height.h16);
              },
              itemCount: state.entities.length,
            );
          },
        ),
      ),
    );
  }
}
