import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_status_mixin.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

class TechnicianOrderDetailInformationWidget extends StatelessWidget
    with OrderStatusMixin {
  final VoidCallback? onUpdateOrderJourney;

  const TechnicianOrderDetailInformationWidget({
    super.key,
    this.onUpdateOrderJourney,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<TechnicianOrderDetailBloc, bool>(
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
            Center(
              child: UIFullFillButton(
                onPressed: onUpdateOrderJourney,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: "Cập nhập hành trình đơn hàng",
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp13,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final entity = context.select<TechnicianOrderDetailBloc, OrderEntity?>(
      (b) => b.state.entity,
    );

    if (entity == null) {
      return const SizedBox.shrink();
    }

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
                  title: context.status,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              getTechnicianOrderStatus(context, entity.status),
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
          Center(
            child: UIFullFillButton(
              onPressed: onUpdateOrderJourney,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: "Cập nhập hành trình đơn hàng",
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
