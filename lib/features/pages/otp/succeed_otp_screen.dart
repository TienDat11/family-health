import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

mixin SucceedOtpScreenMixin {
  void onConfirm();
}

@RoutePage()
class SucceedOtpScreen extends StatelessWidget with SucceedOtpScreenMixin {
  const SucceedOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(
      safeArea: true,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.square.r16,
          vertical: UISizes.square.r54,
        ),
        child: Column(children: [
          SvgPicture.asset(
            UISvgs.succeedSvg,
            height: UISizes.square.r124,
            width: UISizes.square.r124,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: context.succeed,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: context.yourApplicationHasBeenSubmitted,
            textAlign: TextAlign.center,
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.height.h32),
          UIFullFillButton(
            onPressed: onConfirm,
            isFullWidth: true,
            backgroundColor: UIColors.primary,
            child: UIText(
              title: context.confirm,
              titleColor: UIColors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ]),
      ),
    );
  }

  @override
  void onConfirm() {}
}
