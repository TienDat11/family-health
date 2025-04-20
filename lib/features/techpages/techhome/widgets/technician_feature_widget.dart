import 'package:flutter/material.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/carts/ui_badge.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class TechnicianFeatureWidget extends StatelessWidget {
  final TechnicianManagementType type;
  final int numOfItems;
  final Function(TechnicianManagementType)? onPressed;

  const TechnicianFeatureWidget({
    super.key,
    required this.type,
    this.onPressed,
    this.numOfItems = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () => onPressed?.call(type),
          child: Container(
            margin: EdgeInsets.symmetric(
              vertical: UISizes.height.h8,
              horizontal: UISizes.width.w8,
            ),
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: UIColors.white,
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              boxShadow: [
                BoxShadow(
                  color: UIColors.black.withOpacity(0.04),
                  blurRadius: UISizes.square.r12,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              children: [
                const Spacer(),
                Image.asset(
                  getManagementIcon(),
                  height: UISizes.square.r100,
                  width: UISizes.square.r100,
                ),
                SizedBox(height: UISizes.height.h12),
                UIText(
                  title: getManagementTitle(context),
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w500,
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
        Visibility(
          visible: numOfItems != 0,
          child: UIBadge(numOfItems: numOfItems),
        ),
      ],
    );
  }

  String getManagementTitle(BuildContext context) {
    switch (type) {
      // case TechnicianManagementType.complaint:
      //   return context.complaintManagement;
      case TechnicianManagementType.order:
        return context.orderManagement;
      // case TechnicianManagementType.transaction:
      //   return context.executionHistory;
      case TechnicianManagementType.review:
        return context.reviewManagement;
      case TechnicianManagementType.wallet:
        return context.walletManagement;
      // case TechnicianManagementType.statistic:
      //   return context.statistics;
    }
  }

  String getManagementIcon() {
    switch (type) {
      // case TechnicianManagementType.complaint:
      //   return UIImages.complaintManagement;
      case TechnicianManagementType.order:
        return UIImages.orderManagement;
      // case TechnicianManagementType.transaction:
      //   return UIImages.transactionManagement;
      case TechnicianManagementType.review:
        return UIImages.reviewManagement;
      case TechnicianManagementType.wallet:
        return UIImages.walletManagement;
      // case TechnicianManagementType.statistic:
      //   return UIImages.statisticManagement;
    }
  }
}
