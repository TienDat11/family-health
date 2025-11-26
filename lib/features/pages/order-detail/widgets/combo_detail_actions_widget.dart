import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_complain_widget.dart';
import 'package:glasses/features/pages/orders/bloc/order_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ComboDetailActionsWidget extends StatelessWidget {
  final VoidCallback? onComplainPressed;

  const ComboDetailActionsWidget({
    super.key,
    this.onComplainPressed,
  });

  bool _notExpiredByDay(DateTime? expireDate) {
    if (expireDate == null) return true;
    final nowLocal = DateTime.now();
    final expLocal = expireDate.toLocal();
    final today = DateTime(nowLocal.year, nowLocal.month, nowLocal.day);
    final expDay = DateTime(expLocal.year, expLocal.month, expLocal.day);
    return !today.isAfter(expDay);
  }

  @override
  Widget build(BuildContext context) {
    final isInitialLoading =
        context.select<OrderDetailBloc, bool>((b) => b.state.isInitialLoading);
    if (isInitialLoading) return const SizedBox.shrink();
    final entity =
        context.select<OrderDetailBloc, OrderEntity?>((b) => b.state.entity);
    if (entity == null) return const SizedBox.shrink();
    final raw = (entity.comboStatusRaw ?? '').trim();

    final isRejected = raw == 'tuChoiKichHoat';
    final isWaitingActivation = raw == 'choKichHoat';
    final isActivated = raw == 'daKichHoat';

    final isCancelledRaw = raw == 'daHuy';
    final isCompletedRaw = raw == 'hoanThanh';
    final isCancelledEnum = entity.status == OrderStatus.cancelled;
    final isCompletedEnum = entity.status == OrderStatus.completed;

    final bool hideComplain =
        isCancelledRaw || isCompletedRaw || isCancelledEnum || isCompletedEnum;

    if (hideComplain) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: OrderDetailComplainWidget(onComplain: onComplainPressed),
      );
    }

    final hasRemain = (entity.numberUsageRemaining ?? 0) > 0;
    final stillValid = _notExpiredByDay(entity.expireDate);
    final showUseButton = isActivated && hasRemain && stillValid;
    if (isWaitingActivation || isRejected) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: OrderDetailComplainWidget(onComplain: onComplainPressed),
      );
    }

    if (showUseButton) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: Column(
          children: [
            OrderDetailComplainWidget(onComplain: onComplainPressed),
            SizedBox(height: UISizes.square.r12),
            UIFullFillButton(
              onPressed: () {
                context
                    .read<OrderBloc>()
                    .add(UseComboPressed(orderId: entity.id));
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.use,
                titleColor: UIColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      margin: EdgeInsets.only(
        top: UISizes.square.r12,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      child: OrderDetailComplainWidget(onComplain: onComplainPressed),
    );
  }
}
