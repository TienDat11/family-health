import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';

class InfoBlockWidget extends StatelessWidget {
  final Widget? header;
  final Widget? content;

  const InfoBlockWidget({
    super.key,
    this.header,
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: UISizes.height.h16,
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
          if (header != null) ...[
            header!,
            SizedBox(height: UISizes.height.h12),
          ],
          if (content != null) content!,
        ],
      ),
    );
  }
}
