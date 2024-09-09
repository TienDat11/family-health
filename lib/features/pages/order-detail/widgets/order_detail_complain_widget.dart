import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class OrderDetailComplainWidget extends StatelessWidget {
  final VoidCallback? onComplain;
  const OrderDetailComplainWidget({
    super.key,
    this.onComplain,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Row(
        children: [
          GestureDetector(
            onTap: onComplain,
            child: UIText(
              title: context.complainAboutOrder,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w500,
              titleColor: UIColors.red500,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}
