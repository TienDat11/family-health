import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/pages/payment/widgets/payment_address_widget.dart';
import 'package:glasses/features/pages/payment/widgets/payment_bottom_bar.dart';
import 'package:glasses/features/pages/payment/widgets/payment_detail_method_widget.dart';
import 'package:glasses/features/pages/payment/widgets/payment_detail_price_widget.dart';
import 'package:glasses/features/pages/payment/widgets/payment_note_widget.dart';
import 'package:glasses/features/pages/payment/widgets/payment_package_item_list.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/cart_service_item_edit_bloc.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';

@RoutePage()
class PaymentScreen extends StatefulWidget {
  final List<CartEntity>? entities;
  final AddressEntity? address;

  const PaymentScreen({
    super.key,
    this.entities,
    this.address,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen>
    with
        PaymentBottomBarInterface,
        PaymentConfirmDialogDelegate,
        PaymentDepositDialogDelegate {
  late PaymentBloc _bloc;
  late CartBloc _cartBloc;
  late CartServiceItemEditBloc _cartServiceItemEditBloc;

  @override
  void initState() {
    _bloc = featureLocator.get<PaymentBloc>();
    _cartBloc = featureLocator.get<CartBloc>();
    _cartServiceItemEditBloc = featureLocator.get<CartServiceItemEditBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialPaymentEvent(
          cartEntities: widget.entities, address: widget.address));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: context.pay,
        onBackPressed: _persistCartAndBack,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
              child: Wrap(
                runSpacing: UISizes.square.r16,
                children: [
                  PaymentAddressWidget(bloc: _bloc),
                  PaymentPackageItemList(
                    bloc: _bloc,
                    cartServiceItemEditBloc: _cartServiceItemEditBloc,
                  ),
                  PaymentDetailMethodWidget(bloc: _bloc),
                  const PaymentDetailPriceWidget(),
                  const PaymentNoteWidget(),
                ],
              ),
            ),
          ),
          PaymentBottomBar(
            confirmCheckout: confirmCheckout,
          ),
        ],
      ),
    );
  }

  void _persistCartAndBack() {
    final entities = _bloc.state.cartEntities;
    for (final e in entities) {
      for (final item in e.items) {
        _cartBloc.add(UpdateCartItemEvent(entity: item));
      }
    }
    context.router.popForced();
  }

  @override
  void confirmCheckout() {
    PaymentConfirmDialog(
      totalPrice: _bloc.state.totalPrice,
      method: _bloc.state.paymentMethod,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onCancelPressed() {}

  @override
  void onClosePressed() {
    final paymentType = _bloc.state.paymentMethod ?? PaymentMethod.cash;
    final total = _bloc.state.totalPrice;
    LogUtils.d('[UI] Checkout clicked: method=$paymentType total=$total');

    _bloc.add(CheckoutPaymentEvent(
      onPackageSuccess: (order) {
        LogUtils.d('[UI] Package checkout success: orderId=${order.id}');
        context.router.root.replaceAll([
          PaymentSuccessRoute(entity: order),
        ]);
        ToastUtils.showSuccess(
          context,
          message:
              "Bạn đã thanh toán thành công, hệ thống sẽ kiểm tra và xác nhận đơn hàng.",
        );
      },
      onComboSuccess: (resp) {
        LogUtils.d(
            '[UI] Combo checkout success: total=${resp.totalMoneyAllOrder}');
        context.router.root.replaceAll([
          PayForOrderRoute(
            entity: resp,
            method: _bloc.state.paymentMethod ?? PaymentMethod.credit,
          )
        ]);
        ToastUtils.showSuccess(
          context,
          message:
              "Tạo đơn combo thành công, vui lòng chuyển khoản theo hướng dẫn.",
        );
      },
      onFailure: () {
        LogUtils.e('[UI] Checkout failed');
        ToastUtils.show(
          context,
          message:
              "Đã có lỗi xảy ra trong quá trình tạo đơn hàng. Vui lòng thử lại!",
        );
      },
    ));
  }

  @override
  void onDepositPayment() {
    context.router.push(const PaymentDepositSuccessRoute());
  }
}
