import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class IAMFooterWidget extends StatelessWidget {
  final UpgradeAccountEntity entity;
  final Function(UpgradeAccountEntity)? onPurchase;

  const IAMFooterWidget({
    super.key,
    required this.entity,
    this.onPurchase,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom,
        top: UISizes.height.h16,
        left: UISizes.width.w16,
        right: UISizes.width.w16,
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: Column(
        children: [
          UIRichText(
            title:
                "Khi nhấn tiếp tục, bạn sẽ được tính phí, gói đăng ký của bạn sẽ được tự động gia hạn và đồng thời cũng chấp nhận Điều khoản của chúng tôi.",
            titleColor: UIColors.title,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp10,
          ),
          SizedBox(height: UISizes.height.h8),
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: entity.title,
                      titleColor: UIColors.title,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp12,
                    ),
                    SizedBox(height: UISizes.height.h4),
                    UIText(
                      title: context.vnd(MoneyUtils.getServiceMoney(
                        price: entity.currency,
                        discount: 0,
                      )),
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                  ],
                ),
              ),
              UIFullFillButton(
                onPressed: () {
                  onPurchase?.call(entity);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: UIColors.primary,
                  fixedSize: Size(double.infinity, UISizes.height.h40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(UISizes.square.r8),
                  ),
                ).merge(AppButtonStyle.fullFillButtonStyle),
                child: Row(
                  children: [
                    UIText(
                      title: context.pay,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                      titleSize: UISizes.font.sp13,
                    ),
                    SizedBox(width: UISizes.width.w4),
                    SizedBox(
                      width: UISizes.square.r20,
                      height: UISizes.square.r20,
                      child: SvgPicture.asset(UISvgs.directionRightSvg),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
