import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';

class BackHeader extends StatelessWidget {
  final VoidCallback? onBackPressed;
  const BackHeader({
    super.key,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.only(top: statusBarHeight),
      height: UISizes.square.r56 + statusBarHeight,
      width: screenWidth,
      color: UIColors.background,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (onBackPressed != null) {
                onBackPressed?.call();
              } else {
                context.router.popForced();
              }
            },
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
        ],
      ),
    );
  }
}
