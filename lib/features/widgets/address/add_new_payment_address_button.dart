import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class AddNewPaymentAddressButton extends StatelessWidget {
  final VoidCallback? onAddAddressPressed;

  const AddNewPaymentAddressButton({
    super.key,
    this.onAddAddressPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: UISizes.height.h8),
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      padding: EdgeInsets.all(UISizes.square.r16),
      child: UIOutlinedButton(
        onPressed: onAddAddressPressed,
        style: AppButtonStyle.primaryOutlineButtonStyle,
        isFullWidth: true,
        child: UIText(
          title: context.addNewAddress,
          titleColor: UIColors.primary,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
