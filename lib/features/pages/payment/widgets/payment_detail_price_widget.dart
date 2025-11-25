import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class PaymentDetailPriceWidget extends StatelessWidget {
  const PaymentDetailPriceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final totalBeforePrice = context.select<PaymentBloc, int>(
      (b) => b.state.totalBeforePrice,
    );
    final promotionPrice = context.select<PaymentBloc, int>(
      (b) => b.state.promotionPrice,
    );
    final surchargePrice = context.select<PaymentBloc, int>(
      (b) => b.state.surchargePrice,
    );
    final depositPrice = context.select<PaymentBloc, int>(
      (b) => b.state.depositPrice,
    );
    final totalPrice = context.select<PaymentBloc, int>(
      (b) => b.state.totalPrice,
    );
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
              BlocSelector<PaymentBloc, PaymentState, bool>(
                selector: (state) => state.isInitialLoading,
                builder: (_, isInitialLoading) {
                  if (isInitialLoading) {
                    return LoadingSkeleton(
                      height: UISizes.height.h20,
                      width: UISizes.width.w80,
                    );
                  }
                  return UIText(
                    title: context.vnd(MoneyUtils.getServiceMoney(
                      price: totalBeforePrice,
                      discount: 0,
                    )),
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp14,
                  );
                },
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
              BlocSelector<PaymentBloc, PaymentState, bool>(
                selector: (state) => state.isInitialLoading,
                builder: (_, isInitialLoading) {
                  if (isInitialLoading) {
                    return LoadingSkeleton(
                      height: UISizes.height.h20,
                      width: UISizes.width.w80,
                    );
                  }
                  return UIText(
                    title: context.vnd(MoneyUtils.getServiceMoney(
                      price: promotionPrice,
                      discount: 0,
                    )),
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp14,
                  );
                },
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
              BlocSelector<PaymentBloc, PaymentState, bool>(
                selector: (state) => state.isInitialLoading,
                builder: (_, isInitialLoading) {
                  if (isInitialLoading) {
                    return LoadingSkeleton(
                      height: UISizes.height.h20,
                      width: UISizes.width.w80,
                    );
                  }
                  return UIText(
                    title: context.vnd(MoneyUtils.getServiceMoney(
                      price: surchargePrice,
                      discount: 0,
                    )),
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp14,
                  );
                },
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.paymentInAdvanceRequired,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              BlocSelector<PaymentBloc, PaymentState,
                  ({bool isLoading, CartType type, int deposit, int total})>(
                // Sử dụng Record để selector lấy nhiều trường cùng lúc, hạn chế rebuild không cần thiết
                selector: (state) => (
                  isLoading: state.isInitialLoading,
                  type: state.type,
                  deposit: state.depositPrice,
                  total: state.totalPrice,
                ),
                builder: (_, data) {
                  if (data.isLoading) {
                    return LoadingSkeleton(
                      height: UISizes.height.h20,
                      width: UISizes.width.w80,
                    );
                  }

                  final int priceDisplay =
                      data.type == CartType.combo ? data.total : data.deposit;

                  return UIText(
                    title: context.vnd(MoneyUtils.getServiceMoney(
                      price: priceDisplay,
                      discount: 0,
                    )),
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp14,
                  );
                },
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
              BlocSelector<PaymentBloc, PaymentState, bool>(
                selector: (state) => state.isInitialLoading,
                builder: (_, isInitialLoading) {
                  if (isInitialLoading) {
                    return LoadingSkeleton(
                      height: UISizes.height.h24,
                      width: UISizes.width.w80,
                    );
                  }
                  return UIText(
                    title: context.vnd(MoneyUtils.getServiceMoney(
                      price: totalPrice,
                      discount: 0,
                    )),
                    titleColor: UIColors.primaryColor,
                    fontWeight: FontWeight.w700,
                    titleSize: UISizes.font.sp18,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
