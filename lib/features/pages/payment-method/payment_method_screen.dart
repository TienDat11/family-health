import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/payment-method/bloc/payment_method_bloc.dart';
import 'package:glasses/features/pages/payment-method/widgets/add_new_payment_method_button.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class PaymentMethodScreen extends StatefulWidget {
  final PaymentMethod type;

  const PaymentMethodScreen({
    super.key,
    required this.type,
  });

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  late PaymentMethodBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<PaymentMethodBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialPaymentMethodEvent(type: widget.type));
    });
  }

  void onBackPressed() {
    context.router.popForced(_bloc.state.type);
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        onBackPressed: onBackPressed,
        title: context.paymentMethod,
      ),
      body: BlocSelector<PaymentMethodBloc, PaymentMethodState, PaymentMethod>(
        selector: (state) => state.type,
        builder: (context, type) {
          return ListView(
            padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
            children: [
              PaymentMethodItemWidget.cash(
                isSelected: type == PaymentMethod.cash,
                onSelected: (method) {
                  _bloc.add(SelectPaymentMethodEvent(type: method));
                },
              ),
              PaymentMethodItemWidget.credit(
                isSelected: type == PaymentMethod.credit,
                onSelected: (method) {
                  _bloc.add(SelectPaymentMethodEvent(type: method));
                },
              ),
            ],
          );
        },
      ),
    );
  }

  void onAddMethodPressed() {
    PaymentMethodAddDialog()
      ..initialize(context: context)
      ..show();
  }
}
