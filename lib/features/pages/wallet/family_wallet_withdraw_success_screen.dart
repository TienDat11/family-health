import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

@RoutePage()
class FamilyWalletWithdrawSuccessScreen extends StatefulWidget {
  final TransactionManipulateEntity entity;
  const FamilyWalletWithdrawSuccessScreen({
    super.key,
    required this.entity,
  });

  @override
  State<FamilyWalletWithdrawSuccessScreen> createState() =>
      _FamilyWalletWithdrawSuccessScreenState();
}

class _FamilyWalletWithdrawSuccessScreenState
    extends State<FamilyWalletWithdrawSuccessScreen> {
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
            titleColor: UIColors.red500,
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
                    title: context.withdrawMoney,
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
                    title: context.recipientAccount,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  _buildBankImage(entity: widget.entity.bank),
                  SizedBox(width: UISizes.width.w8),
                  UIText(
                    title: widget.entity.bank?.name ?? '',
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
                    context.router.replace(const FamilyWalletWithdrawRoute());
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.continueWithdrawal,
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

  Widget _buildBankImage({UserBankEntity? entity}) {
    if (entity?.type == UserBankType.bank &&
        entity?.bank == PaymentBankType.techcombank.value) {
      return Image.asset(
        UIImages.techcombank,
        width: UISizes.square.r24,
        height: UISizes.square.r24,
      );
    }
    if (entity?.type == UserBankType.bank &&
        entity?.bank == PaymentBankType.vietcombank.value) {
      return Image.asset(
        UIImages.vietcombank,
        width: UISizes.square.r24,
        height: UISizes.square.r24,
      );
    }
    if (entity?.type == UserBankType.bank &&
        entity?.bank == PaymentBankType.vietinbank.value) {
      return Image.asset(
        UIImages.vietinbank,
        width: UISizes.square.r24,
        height: UISizes.square.r24,
      );
    }
    if (entity?.type == UserBankType.bank &&
        entity?.bank == PaymentBankType.vib.value) {
      return Image.asset(
        UIImages.vib,
        width: UISizes.square.r24,
        height: UISizes.square.r24,
      );
    }
    if (entity?.type == UserBankType.bank &&
        entity?.bank == PaymentBankType.bidv.value) {
      return Image.asset(
        UIImages.bidv,
        width: UISizes.square.r24,
        height: UISizes.square.r24,
      );
    }
    return SizedBox(
      width: UISizes.square.r24,
      height: UISizes.square.r24,
    );
  }
}
