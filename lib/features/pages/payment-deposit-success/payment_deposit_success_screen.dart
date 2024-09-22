import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class PaymentDepositSuccessScreen extends StatelessWidget {
  const PaymentDepositSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(
      safeArea: true,
      resizeToAvoidBottomInset: false,
      body: Container(
        margin: EdgeInsets.only(top: UISizes.height.h128),
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.square.r16,
        ),
        child: Column(children: [
          SvgPicture.asset(
            UISvgs.succeedSvg,
            height: UISizes.square.r124,
            width: UISizes.square.r124,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: "Thanh toán cọc thành công!",
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: "Bạn đã thanh toán cọc cho đơn hàng thành công.",
            textAlign: TextAlign.center,
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.height.h44),
          Row(
            children: [
              Flexible(
                child: UIOutlinedButton(
                  onPressed: () {},
                  style: AppButtonStyle.primaryOutlineButtonStyle,
                  isFullWidth: true,
                  child: UIText(
                    title: "Xem ví quản lý",
                    titleColor: UIColors.primary,
                    titleSize: UISizes.font.sp12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: UISizes.width.w16),
              Flexible(
                child: UIFullFillButton(
                  onPressed: () {},
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: "Xem đơn hàng",
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          UIFullFillButton(
            onPressed: () {},
            isFullWidth: true,
            backgroundColor: UIColors.primary,
            child: UIText(
              title: context.backToHome,
              titleColor: UIColors.white,
              fontWeight: FontWeight.w500,
            ),
          )
        ]),
      ),
    );
  }
}
