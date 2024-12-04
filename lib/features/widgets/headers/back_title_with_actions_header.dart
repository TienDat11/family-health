import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class BackTitleWithActionsHeader extends StatelessWidget {
  final VoidCallback? onBackPressed;
  final String title;
  final List<Widget> actions;

  const BackTitleWithActionsHeader({
    super.key,
    this.onBackPressed,
    required this.title,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.only(top: statusBarHeight),
      height: UISizes.square.r56 + statusBarHeight,
      width: screenWidth,
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          ),
        ],
      ),
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              if (onBackPressed != null) {
                onBackPressed?.call();
              } else {
                context.router.popForced();
              }
            },
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                height: UISizes.square.r40,
                width: UISizes.square.r40,
                padding: EdgeInsets.all(UISizes.square.r8),
                child: SvgPicture.asset(
                  UISvgs.arrowLeftSvg,
                  colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
                ),
              ),
            ),
          ),
          Center(
            child: UIText(
              title: title,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp16,
              titleColor: UIColors.text,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: actions,
            ),
          ),
        ],
      ),
    );
  }
}
