import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/profile-payment/widgets/profile_payment_method_list.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class ProfilePaymentMethodScreen extends StatefulWidget {
  const ProfilePaymentMethodScreen({super.key});

  @override
  State<ProfilePaymentMethodScreen> createState() =>
      _ProfilePaymentMethodScreenState();
}

class _ProfilePaymentMethodScreenState
    extends State<ProfilePaymentMethodScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.paymentManagement),
      // body: const ProfilePaymentMethodEmpty(),
      body: ProfilePaymentMethodList(
        onAddBankPayment: _onAddBankPayment,
        onAddCreditPayment: _onAddCreditPayment,
        onEditWalletPayment: _onEditWalletPayment,
      ),
    );
  }

  void _onAddBankPayment() {
    context.router.push(const AddBankPaymentRoute());
  }

  void _onAddCreditPayment() {
    context.router.push(const AddCreditPaymentRoute());
  }

  void _onEditWalletPayment() {
    context.router.push(const AddWalletPaymentRoute());
  }
}
