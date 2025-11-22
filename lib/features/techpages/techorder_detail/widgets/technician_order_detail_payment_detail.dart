import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class TechnicianOrderDetailPaymentDetail extends StatelessWidget {
  const TechnicianOrderDetailPaymentDetail({super.key});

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
              title: context.paymentDetail,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.servicePrice,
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
                    title: context.promotionPrice,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                ),
                LoadingSkeleton(
                  height: UISizes.height.h22,
                  width: UISizes.width.w40,
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.surchargePrice,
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
                    title: context.totalPrice,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp16,
                  ),
                ),
                UIText(
                  title: context.vnd("600.000"),
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w700,
                  titleSize: UISizes.font.sp18,
                ),
                LoadingSkeleton(
                  height: UISizes.height.h28,
                  width: UISizes.width.w100,
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: UIColors.green100,
                borderRadius: BorderRadius.circular(UISizes.square.r24),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.square.r12,
                vertical: UISizes.square.r4,
              ),
              child: LoadingSkeleton(
                height: UISizes.height.h22,
                width: UISizes.width.w100,
              ),
            )
          ],
        ),
      );
    }

    final entity = context.select<TechnicianOrderDetailBloc, OrderEntity?>(
      (b) => b.state.entity,
    );

    final technicianOrder =
        context.select<TechnicianOrderDetailBloc, TechnicianOrderEntity?>(
      (b) => b.state.technicianOrder,
    );
    if (entity == null) {
      return const SizedBox.shrink();
    }
    if (technicianOrder == null) {
      return const SizedBox.shrink();
    }

    final int technicianSurchargeTotal =
        (technicianOrder.technicianSurchargeByDistance +
            technicianOrder.technicianSurchargeByTime);

    return Container(
      color: UIColors.white,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Wrap(
        runSpacing: UISizes.square.r12,
        children: [
          UIText(
            title: context.paymentDetail,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.servicePrice,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: context.vnd(MoneyUtils.getServiceMoney(
                  price: entity.total,
                  discount: 0,
                )),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.appCost,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: context.vnd(MoneyUtils.getServiceMoney(
                  price: entity.total - (entity.technicianAmount ?? 0),
                  discount: 0,
                )),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.surchargePrice,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: context.vnd(MoneyUtils.getServiceMoney(
                  price: technicianSurchargeTotal,
                  discount: 0,
                )),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.totalNetReceived,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp16,
                ),
              ),
              UIText(
                title: context.vnd(MoneyUtils.getServiceMoney(
                  price:
                      (entity.technicianAmount ?? 0) - technicianSurchargeTotal,
                  discount: 0,
                )),
                titleColor: UIColors.primaryColor,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp18,
              ),
            ],
          ),
          UIText(
            title: context.fundsTransferAfterOrderCompletion,
            titleColor: UIColors.text,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp12,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
    );
  }
}
