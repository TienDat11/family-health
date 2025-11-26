import 'package:flutter/cupertino.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';

mixin OrderStatusMixin {
  Widget getOrderStatus(BuildContext context, OrderStatus status) {
    switch (status) {
      case OrderStatus.ordered:
        return UIText(
          title: context.ordered,
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.received:
        return UIText(
          title: context.received,
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.progress:
        return UIText(
          title: context.inProgress,
          titleColor: UIColors.lightBlue500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.completed:
        return UIText(
          title: context.completed,
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.prepare:
        return UIText(
          title: context.prepare,
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.cancelled:
        return UIText(
          title: context.cancelled,
          titleColor: UIColors.red500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget getTechnicianOrderStatus(BuildContext context, OrderStatus status) {
    LogUtils.methodIn(message: context.statusValue(status.value));
    switch (status) {
      case OrderStatus.ordered:
        return UIText(
          title: context.pendingConfirmation,
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.received:
        return UIText(
          title: context.received,
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.progress:
        return UIText(
          title: context.inProgress,
          titleColor: UIColors.lightBlue500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.completed:
        return UIText(
          title: context.completed,
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.prepare:
        return UIText(
          title: context.prepare,
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case OrderStatus.cancelled:
        return UIText(
          title: context.cancelled,
          titleColor: UIColors.red500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget getOrderStatusRaw(BuildContext context, String raw) {
    final v = raw.trim();
    switch (v) {
      case 'choThanhToan':
      case 'choKichHoat':
        return UIText(
          title: 'Chờ kích hoạt',
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case 'daThanhToan':
      case 'daKichHoat':
        return UIText(
          title: 'Đã kích hoạt',
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case 'tuChoiKichHoat':
        return UIText(
          title: 'Từ chối kích hoạt',
          titleColor: UIColors.red500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      default:
        return UIText(
          title: context.statusValue(v),
          titleColor: UIColors.title,
          fontWeight: FontWeight.w500,
          titleSize: UISizes.font.sp14,
        );
    }
  }

  String getOrderStatusName(BuildContext context, OrderStatus status) {
    switch (status) {
      case OrderStatus.ordered:
        return context.ordered;
      case OrderStatus.received:
        return context.received;
      case OrderStatus.progress:
        return context.inProgress;
      case OrderStatus.completed:
        return context.completed;
      case OrderStatus.prepare:
        return context.prepare;
      case OrderStatus.cancelled:
        return context.cancelled;
      default:
        return Constants.kEmpty;
    }
  }
}
