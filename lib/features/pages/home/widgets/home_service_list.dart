import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';

class HomeServiceList extends StatelessWidget {
  final OnServiceItemClick? onClicked;

  const HomeServiceList({
    super.key,
    this.onClicked,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Column(
        children: [
          _buildTitle(context),
          SizedBox(height: UISizes.height.h12),
          Row(children: [
            Flexible(child: UIServiceItem.half(onClicked: onClicked)),
            SizedBox(width: UISizes.width.w12),
            Flexible(child: UIServiceItem.half(onClicked: onClicked)),
          ]),
          SizedBox(height: UISizes.height.h12),
          Row(children: [
            Flexible(child: UIServiceItem.half(onClicked: onClicked)),
            SizedBox(width: UISizes.width.w12),
            Flexible(child: UIServiceItem.half(onClicked: onClicked)),
          ]),
          SizedBox(height: UISizes.height.h12),
          UIServiceItem.full(onClicked: onClicked),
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
          title: context.service,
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
