import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/payment-method/widgets/add_new_payment_method_button.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/pages/wallet/bloc/family_wallet_bloc.dart';
import 'package:glasses/features/pages/wallet/bloc/family_wallet_event.dart';
import 'package:glasses/features/pages/wallet/bloc/family_wallet_state.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class FamilyWalletDepositScreen extends StatefulWidget {
  const FamilyWalletDepositScreen({super.key});

  @override
  State<FamilyWalletDepositScreen> createState() =>
      _FamilyWalletDepositScreenState();
}

class _FamilyWalletDepositScreenState extends State<FamilyWalletDepositScreen> {
  late FamilyWalletBloc _bloc;
  late TextEditingController _controller;

  @override
  void initState() {
    _bloc = featureLocator.get<FamilyWalletBloc>();
    _controller = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: context.depositMoneyIntoWallet,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Container(
              color: UIColors.white,
              padding: EdgeInsets.symmetric(
                vertical: UISizes.height.h16,
                horizontal: UISizes.width.w16,
              ),
              child: Wrap(
                runSpacing: UISizes.height.h8,
                children: [
                  UIText(
                    title: context.amountToDeposit,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                  UITextField(controller: _controller),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: UIColors.white,
                  padding: EdgeInsets.symmetric(
                    vertical: UISizes.height.h16,
                    horizontal: UISizes.width.w16,
                  ),
                  child: Row(
                    children: [
                      UIText(
                        title: context.paymentMethod,
                        titleColor: UIColors.primary,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                BlocSelector<FamilyWalletBloc, FamilyWalletState,
                    List<UserBankEntity>>(
                  selector: (state) => state.banks,
                  builder: (ctx, banks) {
                    final selected =
                        ctx.select<FamilyWalletBloc, UserBankEntity?>(
                      (b) {
                        return b.state.bankSelected;
                      },
                    );
                    return ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (_, idx) {
                        final entity = banks.elementAt(idx);
                        return PaymentMethodBank(
                          isSelected: (selected?.id == entity.id),
                          entity: entity,
                          onChanged: (newVal) {
                            if (newVal) {
                              _bloc.add(UserBankSelectedEvent(entity: entity));
                            }
                          },
                        );
                      },
                      separatorBuilder: (_, __) {
                        return SizedBox(height: UISizes.height.h16);
                      },
                      itemCount: banks.length,
                    );
                  },
                ),
                // const PaymentMethodBank(isSelected: true),
                // const PaymentMethodItemWidget.wallet(),
                // const PaymentMethodItemWidget.momo(),
                // const PaymentMethodItemWidget.credit(),
                AddNewPaymentMethodButton(onAddMethodPressed: () {}),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: UISizes.height.h16,
                horizontal: UISizes.width.w16,
              ),
              child: UIFullFillButton(
                onPressed: () {
                  _bloc.add(AddMoneyToWalletEvent(
                    value: _controller.text,
                    onAddMoneyFailure: () {
                      ToastUtils.show(
                        context,
                        message: "Vui lòng nhập đủ thông tin.",
                      );
                    },
                    onAddMoneySuccess: (entity) {
                      context.router.replace(FamilyWalletDepositSuccessRoute(
                        entity: entity,
                      ));
                      ToastUtils.show(
                        context,
                        message: "Đã được nhập số tiền thành công.",
                        bgColor: UIColors.green300,
                        prColor: UIColors.green500,
                      );
                    },
                  ));
                },
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.depositMoney,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
