import 'package:flutter/cupertino.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

mixin OrderStatusMixin {
  Widget getOrderStatus(BuildContext context, OrderStatus status) {
    switch (status) {
      case OrderStatus.ordered:
        return UIText(
          title: context.ordered,
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp12,
        );
      case OrderStatus.received:
        return UIText(
          title: context.received,
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp12,
        );
      case OrderStatus.progress:
        return UIText(
          title: context.inProgress,
          titleColor: UIColors.lightBlue500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp12,
        );
      case OrderStatus.completed:
        return UIText(
          title: context.completed,
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp12,
        );
      case OrderStatus.reviewed:
        return UIText(
          title: context.reviewed,
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp12,
        );
      case OrderStatus.cancelled:
        return UIText(
          title: context.cancelled,
          titleColor: UIColors.red500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp12,
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
