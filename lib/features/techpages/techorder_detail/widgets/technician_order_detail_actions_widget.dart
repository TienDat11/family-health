import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class TechnicianOrderDetailActionsWidget extends StatelessWidget {
  final VoidCallback? onCancelOngoingOrder;
  final VoidCallback? onConfirmWaitingOrder;
  final VoidCallback? onDoingOngoingOrder;
  final VoidCallback? onPrepareOrder;
  final VoidCallback? onSucceedOngoingOrder;

  const TechnicianOrderDetailActionsWidget({
    super.key,
    this.onCancelOngoingOrder,
    this.onConfirmWaitingOrder,
    this.onDoingOngoingOrder,
    this.onPrepareOrder,
    this.onSucceedOngoingOrder,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<TechnicianOrderDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: LoadingSkeleton(
          width: double.maxFinite,
          height: UISizes.height.h40,
          borderRadius: UISizes.square.r4,
        ),
      );
    }

    final entity =
        context.select<TechnicianOrderDetailBloc, TechnicianOrderEntity?>(
      (b) => b.state.technicianOrder,
    );

    if (entity == null) {
      return const SizedBox.shrink();
    }

    if (entity.status == OrderStatus.ordered) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: Row(
          children: [
            Flexible(
              child: UIOutlinedButton(
                onPressed: onCancelOngoingOrder,
                style: AppButtonStyle.cancelOutlineButtonStyle,
                isFullWidth: true,
                child: UIText(
                  title: context.cancelOrder,
                  titleColor: UIColors.red500,
                  titleSize: UISizes.font.sp12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(width: UISizes.width.w16),
            Flexible(
              child: UIFullFillButton(
                onPressed: onConfirmWaitingOrder,
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.confirm,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (entity.status == OrderStatus.progress) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: UIFullFillButton(
          onPressed: onSucceedOngoingOrder,
          isFullWidth: true,
          backgroundColor: UIColors.primary,
          child: UIText(
            title: "Xác nhận hoàn thành!",
            titleColor: UIColors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    if (entity.status == OrderStatus.prepare) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: UIFullFillButton(
          onPressed: onDoingOngoingOrder,
          isFullWidth: true,
          backgroundColor: UIColors.primary,
          child: UIText(
            title: "Xác nhận thực hiện",
            titleColor: UIColors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    if (entity.status == OrderStatus.cancelled ||
        entity.status == OrderStatus.completed) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: EdgeInsets.only(
        top: UISizes.square.r12,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Row(
        children: [
          Flexible(
            child: UIOutlinedButton(
              onPressed: onCancelOngoingOrder,
              style: AppButtonStyle.cancelOutlineButtonStyle,
              isFullWidth: true,
              child: UIText(
                title: context.cancelOrder,
                titleColor: UIColors.red500,
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: UISizes.width.w16),
          Flexible(
            child: UIFullFillButton(
              onPressed: onPrepareOrder,
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: "Xác nhận thực hiện",
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
