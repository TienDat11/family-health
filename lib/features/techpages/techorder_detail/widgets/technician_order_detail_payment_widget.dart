import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class TechnicianOrderDetailPaymentWidget extends StatelessWidget {
  const TechnicianOrderDetailPaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<TechnicianOrderDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return Container(
        color: UIColors.white,
        width: double.infinity,
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: context.paymentMethod,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            SizedBox(height: UISizes.square.r12),
            LoadingSkeleton(
              height: UISizes.height.h84,
              width: double.maxFinite,
              borderRadius: UISizes.square.r8,
            ),
          ],
        ),
      );
    }

    final isCashPayment = context.select<TechnicianOrderDetailBloc, bool?>(
      (b) => b.state.entity?.isCashPayment,
    );

    if (isCashPayment != null && isCashPayment == true) {
      return Container(
        color: UIColors.white,
        width: double.infinity,
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: context.paymentMethod,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            SizedBox(height: UISizes.square.r12),
            const PaymentMethodCash(),
            SizedBox(height: UISizes.square.r12),
            UIText(
              title:
                  "Đối với hình thức thanh toán bằng tiền mặt, KTV bắt buộc phải chuyển khoản đủ Tổng tiền phí dịch vụ vào hệ thống trong 24 giờ trước khi xác nhận hoàn thành.",
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              titleColor: UIColors.red500,
              fontStyle: FontStyle.italic,
            ),
          ],
        ),
      );
    }

    return Container(
      color: UIColors.white,
      width: double.infinity,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: context.paymentMethod,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.square.r12),
          Row(
            children: [
              Image.asset(UIImages.credit),
              SizedBox(width: UISizes.square.r12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(
                    title: "************226",
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp14,
                  ),
                  SizedBox(height: UISizes.square.r8),
                  UIText(
                    title: "Thu Duyên Nguyễn",
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
