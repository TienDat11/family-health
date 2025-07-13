import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:intl/intl.dart';

class OrderComplainsItem extends StatelessWidget {
  final TechnicianComplainEntity complain;
  final VoidCallback? onReOrder;
  final VoidCallback? onDetail;

  const OrderComplainsItem({
    super.key,
    required this.complain,
    this.onReOrder,
    this.onDetail,
  });


  @override
  Widget build(BuildContext context) {
    final order = complain.order;
    return Container(
      margin: EdgeInsets.only(bottom: UISizes.height.h12),
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          ),
        ],
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: UIColors.primary,
            ),
            child: Row(
              children: [
                Expanded(
                  child: UIText(
                    title: order?.title.toUpperCase() ?? '',
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp16,
                  ),
                ),
                const Spacer(),
                // No review action here
              ],
            ),
          ),
          if (order != null && order.services != null && order.services!.isNotEmpty)
            ListView.separated(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (_, idx) {
                return Padding(
                  padding: EdgeInsets.all(12),
                  child: UIOrderPackageItem(entity: order.services![idx]),
                );
              },
              separatorBuilder: (_, __) {
                return Divider(
                  color: UIColors.enableBorder,
                  height: UISizes.height.h1,
                );
              },
              itemCount: order.services?.length ?? 0,
            ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: UISizes.width.w10,
              vertical: UISizes.height.h12,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIText(
                  title: 'Trạng thái:',
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp13,
                ),
                SizedBox(height: UISizes.height.h2),
                UIText(
                  title: complain.responseStatusText,
                  titleColor: UIColors.green500,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp13,
                ),
                const Spacer(),
                UIOutlinedButton(
                  onPressed: onReOrder,
                  child: UIText(
                    title: 'Đặt lại',
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp12,
                    fontWeight: FontWeight.w500,
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: UIColors.primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(UISizes.square.r8),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: UISizes.width.w16,
                      vertical: UISizes.height.h8,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.height.h8),
                UIOutlinedButton(
                  onPressed: onDetail,
                  child: UIText(
                    title: 'Xem chi tiết',
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp12,
                    fontWeight: FontWeight.w500,
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: UIColors.primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(UISizes.square.r8),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: UISizes.width.w16,
                      vertical: UISizes.height.h8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 