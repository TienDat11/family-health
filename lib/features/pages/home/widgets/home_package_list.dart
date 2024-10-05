import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/packages/packages.dart';

class HomePackageList extends StatelessWidget {
  const HomePackageList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Column(
        children: [
          _buildTitle(context),
          SizedBox(height: UISizes.height.h12),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemBuilder: (_, __) {
              return const UIPackageItem();
            },
            separatorBuilder: (_, __) {
              return SizedBox(height: UISizes.square.r12);
            },
            itemCount: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UIText(
          title: "Combo tháng",
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        UIText(
          title: context.viewAll,
          titleSize: UISizes.font.sp12,
          fontWeight: FontWeight.w500,
          titleColor: UIColors.primary,
        ),
      ],
    );
  }
}
