import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class UINavigationLabel extends StatelessWidget {
  final String? icon;
  final String title;
  final VoidCallback? onNavigate;
  final VoidCallback? onPressed;
  final bool hasBottomBorder;
  final Color? backgroundColor;

  const UINavigationLabel.navigate({
    super.key,
    this.icon,
    required this.title,
    this.onPressed,
    required this.onNavigate,
    this.hasBottomBorder = true,
    this.backgroundColor,
  });

  const UINavigationLabel({
    super.key,
    this.icon,
    required this.title,
    required this.onPressed,
    this.onNavigate,
    this.hasBottomBorder = true,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onNavigate ?? onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? UIColors.background,
          border: !hasBottomBorder
              ? null
              : Border(
                  bottom: BorderSide(
                  width: 1.0,
                  color: UIColors.enableBorder,
                )),
        ),
        height: UISizes.height.h56,
        child: Row(
          children: [
            if (icon != null)
              Container(
                height: UISizes.square.r32,
                width: UISizes.square.r32,
                padding: EdgeInsets.all(UISizes.square.r4),
                decoration: BoxDecoration(
                  color: UIColors.lightBlue100,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  icon!,
                  colorFilter: ColorFilter.mode(
                    UIColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.square.r8),
                child: UIText(
                  title: title,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp14,
                ),
              ),
            ),
            if (onNavigate != null)
              Container(
                decoration: BoxDecoration(),
                child: SvgPicture.asset(
                  UISvgs.arrowRightSvg,
                  colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
