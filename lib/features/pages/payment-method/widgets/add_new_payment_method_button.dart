import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class AddNewPaymentMethodButton extends StatelessWidget {
  final VoidCallback? onAddMethodPressed;

  const AddNewPaymentMethodButton({
    super.key,
    this.onAddMethodPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      padding: EdgeInsets.only(
        top: UISizes.square.r24,
        bottom: UISizes.square.r16,
        left: UISizes.square.r16,
        right: UISizes.square.r16,
      ),
      child: UIOutlinedButton(
        onPressed: onAddMethodPressed,
        style: AppButtonStyle.primaryOutlineButtonStyle,
        isFullWidth: true,
        child: UIText(
          title: context.addNewPaymentMethod,
          titleColor: UIColors.primary,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
