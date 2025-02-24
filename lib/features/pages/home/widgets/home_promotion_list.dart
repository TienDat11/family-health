import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/packages/ui_promotion_item.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class HomePromotionList extends StatelessWidget {
  final bool isInitialLoading;
  final List<dynamic> entities;

  const HomePromotionList({
    super.key,
    required this.isInitialLoading,
    this.entities = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          child: _buildTitle(context),
        ),
        SizedBox(height: UISizes.height.h12),
        _buildContent(context),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    if (isInitialLoading) {
      return SizedBox(
        height: UISizes.height.h190,
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, idx) {
            return LoadingSkeleton(
              height: UISizes.height.h236,
              width: UISizes.width.w320,
              borderRadius: UISizes.square.r16,
            );
          },
          separatorBuilder: (_, __) {
            return SizedBox(
              width: UISizes.width.w12,
            );
          },
          itemCount: 3,
        ),
      );
    }

    if (entities.isNotEmpty) {
      return SizedBox(
        height: UISizes.height.h236,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
          shrinkWrap: true,
          itemBuilder: (_, __) {
            return const UIPromotionItem();
          },
          separatorBuilder: (_, __) {
            return SizedBox(width: UISizes.square.r12);
          },
          itemCount: 5,
        ),
      );
    }

    return SizedBox(
      height: UISizes.height.h236,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
        alignment: Alignment.center,
        child: UIText(
          title: context.sorryNoMatchingDataAvailable,
          titleColor: UIColors.text,
          titleSize: UISizes.font.sp14,
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UIText(
          title: context.promotionOrDiscountProgram,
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
