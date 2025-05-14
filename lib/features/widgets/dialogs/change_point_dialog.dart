import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/domain/entities/voucher_details_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/features/pages/vouchers/bloc/voucher_list_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/vouchers/vouchers.dart';

class ChangePointDialog extends StatelessWidget {
  final int point;
  final VoucherEntity? voucherEntity;
  final VoucherDetailsEntity? voucherUserId;
  final String? userId;
  final VoucherListBloc bloc;

  const ChangePointDialog({
    super.key,
    required this.point,
    required this.bloc,
    this.voucherEntity,
    this.voucherUserId,
    this.userId,
  });

  @override
  Widget build(BuildContext context) {
    final currentPoint = bloc.state.accumulate?.currentPoint ?? 0;
    final bool hasEnoughPoints = currentPoint >= point;

    final code = voucherUserId?.code;
    final canRedeem = hasEnoughPoints && code != null && userId != null;

    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Padding(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              UISvgs.warningSvg,
              height: UISizes.square.r64,
              width: UISizes.square.r64,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: "Xác nhận",
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp20,
              fontWeight: FontWeight.w700,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: hasEnoughPoints
                  ? "Bạn có chắc chắn muốn đổi điểm cho giao dịch này không?"
                  : "Bạn không đủ điểm để đổi voucher này.",
              titleColor: hasEnoughPoints ? UIColors.title : UIColors.red400,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                UIText(
                  title: "Điểm cần đổi",
                  titleColor: UIColors.title,
                  titleSize: UISizes.font.sp15,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    UIText(
                      title: "$point",
                      titleSize: UISizes.font.sp20,
                      titleColor: UIColors.orange400,
                      fontWeight: FontWeight.w700,
                    ),
                    SizedBox(width: UISizes.width.w4),
                    Padding(
                      padding: EdgeInsets.only(bottom: UISizes.height.h4),
                      child: SvgPicture.asset(
                        UISvgs.icGroup,
                        width: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h20),
            Align(
              alignment: Alignment.centerLeft,
              child: UIText(
                title: "Khuyến mãi",
                titleColor: UIColors.title,
                titleSize: UISizes.font.sp15,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.left,
              ),
            ),
            SizedBox(height: UISizes.height.h16),
            VoucherItem.point(
              hasBorder: false,
              voucherEntity: voucherEntity,
              useImmediately: false,
            ),
            SizedBox(height: UISizes.height.h22),
            Row(
              children: [
                Flexible(
                  child: UIOutlinedButton(
                    onPressed: () {
                      context.router.popForced();
                    },
                    style: AppButtonStyle.primaryOutlineButtonStyle,
                    isFullWidth: true,
                    child: UIText(
                      title: context.goBack,
                      titleColor: UIColors.blue500,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.width.w16),
                Flexible(
                  child: UIFullFillButton(
                    onPressed: canRedeem
                        ? () {
                            bloc.add(
                              RedeemVoucherEvent(
                                code: code,
                                userId: userId ?? '',
                              ),
                            );
                            print("Đổi điểm với code: $code - userId: $userId");
                            context.router.popForced();
                          }
                        : null,
                    isFullWidth: true,
                    backgroundColor:
                        canRedeem ? UIColors.primary : UIColors.gray300,
                    child: UIText(
                      title: context.confirm,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
