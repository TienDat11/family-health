import 'package:flutter/material.dart';
import 'package:glasses/features/pages/service-detail/widgets/prizes/lucky_wheel_content_custom.dart';
import 'package:glasses/features/shared/ui_colors.dart';

class LuckyWheelDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: 358,
        height: 542,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [UIColors.blue500, UIColors.blue300],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox.shrink(),
              Expanded(
                child: LuckyWheelContentCustom(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}