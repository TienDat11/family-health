import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/orders/bloc/order_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_item.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class OrderListContentWidget extends StatelessWidget {
  final RefreshCallback? onRefresh;
  final Function(OrderEntity)? onCancelRequest;

  const OrderListContentWidget({
    super.key,
    this.onRefresh,
    this.onCancelRequest,
  });

  Future<void> _onRefresh() async {
    await onRefresh?.call();
  }

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<OrderBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return ListView.separated(
        padding: EdgeInsets.all(UISizes.square.r16),
        itemBuilder: (_, idx) {
          return LoadingSkeleton(
            height: UISizes.height.h214,
            width: double.maxFinite,
            borderRadius: UISizes.square.r12,
          );
        },
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h16);
        },
        itemCount: 4,
      );
    }

    final entities = context.select<OrderBloc, List<OrderEntity>>(
      (b) => b.state.entities,
    );

    if (entities.isNotEmpty) {
      return RefreshIndicator(
        onRefresh: _onRefresh,
        child: ListView.separated(
          padding: EdgeInsets.all(UISizes.square.r16),
          itemBuilder: (_, idx) {
            final entity = entities.elementAt(idx);
            return OrderItem(
              entity: entity,
              onItemPressed: () {
                context.router.push(OrderDetailRoute(id: entity.id));
              },
              onItemCanceled: () {
                // màn hình trong suốt ở đây
                onCancelRequest?.call(entity);
              },
              onTakeReviewed: () {
                context.router.push(ReviewRoute(orderId: entity.id));
              },
            );
          },
          separatorBuilder: (_, __) {
            return SizedBox(height: UISizes.height.h16);
          },
          itemCount: entities.length,
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h54),
        children: [
          UIText(
            title: context.sorryNoMatchingDataAvailable,
            titleColor: UIColors.text,
            titleSize: UISizes.font.sp14,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
