import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_complain_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class OrderDetailActionsWidget extends StatelessWidget {
  final VoidCallback? onTakeReviewPressed;
  final VoidCallback? openCancelOrderDialog;
  final VoidCallback? onComplainPressed;
  final VoidCallback? onReOrderPressed;

  const OrderDetailActionsWidget({
    super.key,
    this.openCancelOrderDialog,
    this.onTakeReviewPressed,
    this.onComplainPressed,
    this.onReOrderPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<OrderDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );
    final isReorderLoading = context.select<OrderDetailBloc, bool>(
      (b) => b.state.isReorderLoading,
    );

    Widget buildReorderChild() {
      if (isReorderLoading) {
        return SizedBox(
          height: UISizes.height.h18,
          width: UISizes.width.w18,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(UIColors.white),
          ),
        );
      }
      return UIText(
        title: context.reOrder,
        titleColor: UIColors.white,
        fontWeight: FontWeight.w500,
      );
    }

    if (isInitialLoading) {
      return const SizedBox.shrink();
    }

    final entity = context.select<OrderDetailBloc, OrderEntity?>(
      (b) => b.state.entity,
    );

    if (entity == null) {
      return const SizedBox.shrink();
    }

    if (entity.status == OrderStatus.cancelled) {
      return Container(
        color: UIColors.white,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(UISizes.square.r16),
              child: Wrap(
                runSpacing: UISizes.square.r12,
                children: [
                  UIText(
                    title: "Chi tiết huỷ đơn",
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.cancelOrderReason,
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: entity.cancelReason ?? "",
                        titleColor: UIColors.text,
                        fontWeight: FontWeight.w600,
                        titleSize: UISizes.font.sp14,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: UISizes.square.r12),
            Container(
              margin: EdgeInsets.only(
                top: UISizes.square.r12,
                bottom: MediaQuery.of(context).padding.bottom,
              ),
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: UIFullFillButton(
                onPressed: onReOrderPressed,
                isEnabled: onReOrderPressed != null && !isReorderLoading,
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: buildReorderChild(),
              ),
            )
          ],
        ),
      );
    }

    if (entity.status == OrderStatus.completed) {
      return Column(
        children: [
          OrderDetailComplainWidget(
            onComplain: onComplainPressed,
          ),
          SizedBox(height: UISizes.height.h16),
          Container(
            margin: EdgeInsets.only(
              top: UISizes.square.r12,
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
            child: Row(
              children: [
                Flexible(
                  child: UIOutlinedButton(
                    onPressed: onTakeReviewPressed,
                    style: AppButtonStyle.primaryOutlineButtonStyle,
                    isFullWidth: true,
                    child: UIText(
                      title: context.takeReview,
                      titleColor: UIColors.primary,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.width.w16),
                Flexible(
                  child: UIFullFillButton(
                    onPressed: onReOrderPressed,
                    isEnabled: onReOrderPressed != null && !isReorderLoading,
                    isFullWidth: true,
                    backgroundColor: UIColors.primary,
                    child: buildReorderChild(),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }
    // return Container(
    //   margin: EdgeInsets.only(
    //     top: UISizes.square.r12,
    //     bottom: MediaQuery.of(context).padding.bottom,
    //   ),
    //   padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
    //   child: Row(
    //     children: [
    //       Flexible(
    //         child: UIOutlinedButton(
    //           onPressed: () {
    //             // delegate?.onDialogConfirmPressed();
    //             // context.router.popForced();
    //           },
    //           style: OutlinedButton.styleFrom(
    //             side: BorderSide(
    //               width: 1.0,
    //               color: UIColors.primaryColor,
    //             ),
    //           ).merge(AppButtonStyle.cancelOutlineButtonStyle),
    //           isFullWidth: true,
    //           child: UIText(
    //             title: context.takeReview,
    //             titleColor: UIColors.primaryColor,
    //             titleSize: UISizes.font.sp12,
    //             fontWeight: FontWeight.w500,
    //           ),
    //         ),
    //       ),
    //       SizedBox(width: UISizes.width.w16),
    //       Flexible(
    //         child: UIFullFillButton(
    //           onPressed: () {
    //             // delegate?.onDialogConfirmPressed();
    //             // context.router.popForced();
    //           },
    //           isFullWidth: true,
    //           backgroundColor: UIColors.primary,
    //           child: UIText(
    //             title: context.reOrder,
    //             titleColor: UIColors.white,
    //             fontWeight: FontWeight.w500,
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );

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
              onPressed: openCancelOrderDialog,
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
              onPressed: () {
                // delegate?.onDialogConfirmPressed();
                // context.router.popForced();
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.chatWithKTV,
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
