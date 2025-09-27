import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/payment-address/bloc/payment_address_bloc.dart';
import 'package:glasses/features/pages/payment-address/widgets/payment_address_list_content_widget.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/address/add_new_payment_address_button.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/log_utils.dart';

mixin _PaymentAddressScreenStateInterface {
  void onBackPressed();
}

@RoutePage()
class PaymentAddressScreen extends StatefulWidget {
  final String? id;
  const PaymentAddressScreen({
    super.key,
    this.id,
  });

  @override
  State<PaymentAddressScreen> createState() => _PaymentAddressScreenState();
}

class _PaymentAddressScreenState extends State<PaymentAddressScreen>
    with _PaymentAddressScreenStateInterface, PaymentAddressAddDialogDelegate {
  late PaymentAddressBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<PaymentAddressBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitializePaymentAddressEvent(id: widget.id));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        onBackPressed: onBackPressed,
        title: context.address,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
        child: Column(
          children: [
            const PaymentAddressListContentWidget(),
            BlocSelector<PaymentAddressBloc, PaymentAddressState, bool>(
              selector: (state) => state.isInitialLoading,
              builder: (_, isInitialLoading) {
                if (isInitialLoading) {
                  return const SizedBox.shrink();
                }
                return AddNewPaymentAddressButton(
                  onAddAddressPressed: onAddNewAddress,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void onAddNewAddress() {
    PaymentAddressAddDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onBackPressed() {
    final AddressEntity? addressSelected = _bloc.state.selected;
    final paymentBloc = featureLocator.get<PaymentBloc>();
    paymentBloc.add(
      RefreshAddressAndLocationEvent(addressId: addressSelected?.id),
    );
    context.router.popForced(addressSelected);
  }

  @override
  void onReload() {
    _bloc.add(InitializePaymentAddressEvent());
  }
}
