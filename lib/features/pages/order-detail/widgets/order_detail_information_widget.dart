import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_status_mixin.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

class OrderDetailInformationWidget extends StatelessWidget
    with OrderStatusMixin {
  final VoidCallback? onViewOrderJourney;

  const OrderDetailInformationWidget({
    super.key,
    this.onViewOrderJourney,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<OrderDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return Container(
        color: UIColors.white,
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Wrap(
          runSpacing: UISizes.square.r12,
          children: [
            UIText(
              title: context.orderInfo,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.primaryColor,
            ),
            Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.orderCode,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                ),
                LoadingSkeleton(
                  height: UISizes.height.h22,
                  width: UISizes.width.w60,
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.orderType,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                ),
                LoadingSkeleton(
                  height: UISizes.height.h22,
                  width: UISizes.width.w50,
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.status,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                ),
                LoadingSkeleton(
                  height: UISizes.height.h22,
                  width: UISizes.width.w80,
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.orderTime,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                ),
                LoadingSkeleton(
                  height: UISizes.height.h22,
                  width: UISizes.width.w80,
                ),
              ],
            ),
            GestureDetector(
              onTap: onViewOrderJourney,
              child: UIText(
                title: context.viewOrderJourney,
                titleColor: UIColors.yellow700,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
                fontStyle: FontStyle.italic,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
      );
    }

    final entity = context.select<OrderDetailBloc, OrderEntity?>(
      (b) => b.state.entity,
    );

    if (entity == null) {
      return const SizedBox.shrink();
    }

    final String? rawStatus = entity.statusRaw ?? entity.comboStatusRaw;

    return Container(
      color: UIColors.white,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Wrap(
        runSpacing: UISizes.square.r12,
        children: [
          UIText(
            title: context.orderInfo,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primaryColor,
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.orderCode,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: entity.orderCode,
                titleColor: UIColors.text,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.orderType,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: entity.type == CartType.package ? "Gói lẻ" : "Combo",
                titleColor: UIColors.text,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.status,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              if (rawStatus != null && rawStatus.isNotEmpty)
                getOrderStatusRaw(context, rawStatus)
              else
                getOrderStatus(context, entity.status),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.orderTime,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: DatetimeUtils.formatDateTime(date: entity.orderDate),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          GestureDetector(
            onTap: onViewOrderJourney,
            child: UIText(
              title: context.viewOrderJourney,
              titleColor: UIColors.yellow700,
              fontWeight: FontWeight.w600,
              titleSize: UISizes.font.sp14,
              fontStyle: FontStyle.italic,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}
