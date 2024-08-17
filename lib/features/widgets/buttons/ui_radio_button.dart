import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';

class UIRadioButton extends StatelessWidget {
  final bool isSelected;

  const UIRadioButton({
    super.key,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: UISizes.square.r40,
      width: UISizes.square.r40,
      child: Padding(
        padding: EdgeInsets.all(UISizes.square.r8),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(UISizes.square.r20),
                border: Border.all(color: UIColors.primary),
              ),
            ),
            if (isSelected)
              Padding(
                padding: EdgeInsets.all(UISizes.square.r4),
                child: Container(
                  decoration: BoxDecoration(
                    color: UIColors.primary,
                    borderRadius: BorderRadius.circular(UISizes.square.r20),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
