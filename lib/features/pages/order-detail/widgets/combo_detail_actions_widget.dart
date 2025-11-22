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
  const ComboDetailActionsWidget({super.key});

  // Logic kiểm tra ngày hết hạn (View Logic)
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
    final isWaitingActivation = raw == 'choKichHoat';
    final isActivated = raw == 'daKichHoat';

    final isCancelledRaw = raw == 'daHuy';
    final isCompletedRaw = raw == 'hoanThanh';
    final isCancelledEnum = entity.status == OrderStatus.cancelled;
    final isCompletedEnum = entity.status == OrderStatus.completed;

    if (isCancelledRaw ||
        isCompletedRaw ||
        isCancelledEnum ||
        isCompletedEnum) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: const OrderDetailComplainWidget(onComplain: null),
      );
    }

    if (isWaitingActivation) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: const OrderDetailComplainWidget(onComplain: null),
      );
    }
    final hasRemain = (entity.numberUsageRemaining ?? 0) > 0;
    final stillValid = _notExpiredByDay(entity.expireDate);
    final showUseButton = isActivated && hasRemain && stillValid;

    return Container(
      margin: EdgeInsets.only(
        top: UISizes.square.r12,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Column(
        children: [
          const OrderDetailComplainWidget(onComplain: null),
          if (showUseButton) ...[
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
        ],
      ),
    );
  }
}
