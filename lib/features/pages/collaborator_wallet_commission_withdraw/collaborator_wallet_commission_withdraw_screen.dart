import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/collaborator_wallet_commission_withdraw/bloc/collaborator_wallet_commission_withdraw_bloc.dart';
import 'package:glasses/features/pages/payment-method/widgets/add_new_payment_method_button.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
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
class CollaboratorWalletCommissionWithdrawScreen extends StatefulWidget {
  const CollaboratorWalletCommissionWithdrawScreen({super.key});

  @override
  State<CollaboratorWalletCommissionWithdrawScreen> createState() => _CollaboratorWalletCommissionWithdrawScreenState();
}

class _CollaboratorWalletCommissionWithdrawScreenState extends State<CollaboratorWalletCommissionWithdrawScreen> {
  late CollaboratorWalletCommissionWithdrawBloc _bloc;
  late TextEditingController _controller;

  @override
  void initState() {
    _bloc = featureLocator.get<CollaboratorWalletCommissionWithdrawBloc>();
    _controller = TextEditingController();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialCollaboratorWalletCommissionWithdrawEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: context.withdrawMoney,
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
                    title: context.withdrawalAmount,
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
                        title: context.withdrawToWallet,
                        titleColor: UIColors.primary,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                BlocSelector<CollaboratorWalletCommissionWithdrawBloc, CollaboratorWalletCommissionWithdrawState, List<UserBankEntity>>(
                  selector: (state) => state.banks,
                  builder: (ctx, banks) {
                    final selected = ctx
                        .select<CollaboratorWalletCommissionWithdrawBloc, UserBankEntity?>(
                      (b) {
                        return b.state.bankSelected;
                      },
                    );
                    return ListView.builder(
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
                              _bloc.add(
                                  UserBankSelectedCollaboratorWalletCommissionWithdrawEvent(
                                entity: entity,
                              ));
                            }
                          },
                        );
                      },
                      itemCount: banks.length,
                    );
                  },
                ),
                AddNewPaymentMethodButton(onAddMethodPressed: () {
                  context.router.push(const AddBankPaymentRoute()).then((_) {
                    _bloc.add(InitialCollaboratorWalletCommissionWithdrawEvent());
                  });
                }),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: UISizes.height.h16,
                horizontal: UISizes.width.w16,
              ),
              child: UIFullFillButton(
                onPressed: () {
                  _bloc.add(WithdrawMoneyFromCollaboratorWalletCommissionEvent(
                    value: _controller.text,
                    onAddMoneyFailure: (e) {
                      if (e != null) {
                        ToastUtils.show(
                          context,
                          message:
                              "Thông tin đang không chính xác. Vui lòng kiểm tra lại!",
                        );
                        return;
                      }
                      ToastUtils.show(
                        context,
                        message: "Vui lòng nhập đủ thông tin.",
                      );
                    },
                    onAddMoneySuccess: (entity) {
                      context.router.replace(FamilyWalletWithdrawSuccessRoute(
                        entity: entity,
                      ));
                      ToastUtils.show(
                        context,
                        message: "Đã yêu cầu rút tiền thành công.",
                        bgColor: UIColors.green300,
                        prColor: UIColors.green500,
                      );
                    },
                  ));
                },
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.withdrawMoney,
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