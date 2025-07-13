import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

typedef OnOrderTabbarChanged = void Function(OrderStatus);

class TechnicianOrderTabbarWidget extends StatefulWidget {
  final List<OrderStatus> statuses;
  final OrderStatus selected;
  final OnOrderTabbarChanged? onChanged;

  const TechnicianOrderTabbarWidget({
    super.key,
    required this.statuses,
    this.selected = OrderStatus.all,
    this.onChanged,
  });

  @override
  State<TechnicianOrderTabbarWidget> createState() =>
      _TechnicianOrderTabbarWidgetState();
}

class _TechnicianOrderTabbarWidgetState
    extends State<TechnicianOrderTabbarWidget> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _itemKeys = [];
  @override
  void initState() {
    super.initState();
    _itemKeys.addAll(widget.statuses.map((_) => GlobalKey()).toList());
    _scrollToSelected();
  }

  @override
  void didUpdateWidget(TechnicianOrderTabbarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _scrollToSelected();
    }
  }

  void _scrollToSelected() {
    final selectedIndex = widget.statuses.indexOf(widget.selected);
    if (selectedIndex != -1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        double offset = 0;

        // Calculate cumulative width of previous items.
        for (int i = 0; i < selectedIndex; i++) {
          final keyContext = _itemKeys[i].currentContext;
          if (keyContext != null) {
            final width = keyContext.size?.width ?? 0;
            offset += width;
          }
        }

        // Calculate the width of the selected item.
        final selectedItemContext = _itemKeys[selectedIndex].currentContext;
        final selectedItemWidth = selectedItemContext?.size?.width ?? 0;
        final screenWidth =
            MediaQuery.of(context).size.width - UISizes.width.w32;

        // Calculate offset to center the selected item.
        final targetOffset =
            offset - (screenWidth / 2) + (selectedItemWidth / 2);

        // Ensure offset stays within the scroll range.
        final clampedOffset = targetOffset.clamp(
          0.0,
          _scrollController.position.maxScrollExtent,
        );

        _scrollController.animateTo(
          clampedOffset,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      height: UISizes.height.h42,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        itemBuilder: (BuildContext context, int index) {
          return OrderTabItem(
            key: _itemKeys[index],
            status: widget.statuses[index],
            isSelected: widget.statuses[index] == widget.selected,
            onChanged: widget.onChanged,
          );
        },
        itemCount: widget.statuses.length,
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
      OrderStatus.ordered => context.pendingConfirmation,
      OrderStatus.received => context.received,
      OrderStatus.prepare => context.prepare,
      OrderStatus.progress => context.inProgress,
      OrderStatus.completed => context.completed,
      OrderStatus.cancelled => context.cancelled,
      OrderStatus.complain => context.complain,
    };
  }
}
