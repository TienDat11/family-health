import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

@RoutePage()
class FamilyWalletDepositSuccessScreen extends StatefulWidget {
  final TransactionManipulateEntity entity;

  const FamilyWalletDepositSuccessScreen({
    super.key,
    required this.entity,
  });

  @override
  State<FamilyWalletDepositSuccessScreen> createState() =>
      _FamilyWalletDepositSuccessScreenState();
}

class _FamilyWalletDepositSuccessScreenState
    extends State<FamilyWalletDepositSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      safeArea: true,
      resizeToAvoidBottomInset: false,
      body: Container(
        margin: EdgeInsets.only(top: UISizes.square.r54),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: Column(children: [
          SvgPicture.asset(
            UISvgs.succeedSvg,
            height: UISizes.square.r124,
            width: UISizes.square.r124,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: context.transactionSuccessful,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h8),
          UIText(
            title: context.vnd(MoneyUtils.getServiceMoney(
              price: widget.entity.amount ?? 0,
              discount: 0,
            )),
            textAlign: TextAlign.center,
            titleColor: UIColors.primary,
            fontWeight: FontWeight.w700,
            titleSize: UISizes.font.sp32,
          ),
          SizedBox(height: UISizes.height.h32),
          Column(
            children: [
              Row(
                children: [
                  UIText(
                    title: context.transactionCode,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  UIText(
                    title: widget.entity.code,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
              Row(
                children: [
                  UIText(
                    title: context.serviceL,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  UIText(
                    title: context.depositMoneyIntoFamilyHealthWallet,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
              Row(
                children: [
                  UIText(
                    title: context.time,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  UIText(
                    title: DatetimeUtils.formatDateTime(
                      date: widget.entity.date,
                    ),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h44),
          Row(
            children: [
              Flexible(
                child: UIOutlinedButton(
                  onPressed: () {
                    context.router.replaceAll([const MainRoute()]);
                  },
                  style: AppButtonStyle.primaryOutlineButtonStyle,
                  isFullWidth: true,
                  child: UIText(
                    title: context.backToHome,
                    titleColor: UIColors.primary,
                    titleSize: UISizes.font.sp12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: UISizes.width.w16),
              Flexible(
                child: UIFullFillButton(
                  onPressed: () {
                    context.router.replace(const FamilyWalletDepositRoute());
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.continueDeposit,
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ]),
      ),
    );
  }
}
