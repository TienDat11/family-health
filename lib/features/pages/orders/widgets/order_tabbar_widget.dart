import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

typedef OnOrderTabbarChanged = void Function(OrderStatus);

class OrderTabbarWidget extends StatelessWidget {
  final List<OrderStatus> statuses;
  final OrderStatus selected;
  final OnOrderTabbarChanged? onChanged;

  const OrderTabbarWidget({
    super.key,
    required this.statuses,
    this.selected = OrderStatus.all,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      height: UISizes.height.h42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        itemBuilder: (BuildContext context, int index) {
          return OrderTabItem(
            status: statuses[index],
            isSelected: statuses[index] == selected,
            onChanged: onChanged,
          );
        },
        itemCount: statuses.length,
      ),
    );
  }
}

class OrderTabItem extends StatelessWidget {
  final OrderStatus status;
  final bool isSelected;
  final OnOrderTabbarChanged? onChanged;

  const OrderTabItem({
    super.key,
    required this.status,
    required this.isSelected,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onChanged?.call(status);
      },
      child: Container(
        padding: EdgeInsets.only(
          bottom: UISizes.height.h6,
          left: UISizes.width.w12,
          right: UISizes.width.w12,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? UIColors.primaryColor : UIColors.white,
              width: UISizes.square.r2,
            ),
          ),
        ),
        alignment: Alignment.bottomCenter,
        child: UIText(
          title: _statusTitle(context),
          titleColor: isSelected ? UIColors.primaryColor : UIColors.title,
          fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
      ),
    );
  }

  String _statusTitle(BuildContext context) {
    return switch (status) {
      OrderStatus.all => context.all,
      OrderStatus.ordered => context.ordered,
      OrderStatus.received => context.received,
      OrderStatus.progress => context.inProgress,
      OrderStatus.completed => context.completed,
      OrderStatus.cancelled => context.cancelled,
      OrderStatus.reviewed => context.reviewed,
    };
  }
}
