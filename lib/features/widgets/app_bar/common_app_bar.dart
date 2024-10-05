import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final Widget? leading;
  final bool centerTitle;
  final Color? backgroundColor;
  final List<Widget> actions;

  const CommonAppBar({
    super.key,
    this.leading,
    this.title,
    this.centerTitle = true,
    this.backgroundColor,
    this.actions = const [],
    this.titleWidget,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: titleWidget ??
          (title.isNullOrEmpty
              ? null
              : UIText(
                  title: title ?? '',
                  titleSize: UISizes.font.sp16,
                  fontWeight: FontWeight.w500,
                )),
      centerTitle: centerTitle,
      shadowColor: UIColors.black.withOpacity(0.18),
      surfaceTintColor: Colors.transparent,
      backgroundColor: backgroundColor ?? UIColors.white,
      leading: leading ??
          IconButton(
            onPressed: () => context.router.maybePop(),
            icon: SvgPicture.asset(
              UISvgs.arrowLeftSvg,
              colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
              width: UISizes.width.w24,
            ),
          ),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
