import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/pages/payment/widgets/payment_used_voucher.dart';
import 'package:glasses/features/pages/payment/widgets/ui_payment_package_item.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/carts/ui_cart_combo_service_item.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/features/widgets/vouchers/vouchers.dart';

class PaymentPackageItemList extends StatelessWidget
    with PaymentVoucherDialogDelegate {
  final PaymentBloc bloc;

  const PaymentPackageItemList({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<PaymentBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemBuilder: (_, idx) {
          return Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: LoadingSkeleton(
              height: UISizes.height.h100,
              width: double.maxFinite,
              borderRadius: UISizes.square.r12,
            ),
          );
        },
        itemCount: 3,
      );
    }

    final entities = context.select<PaymentBloc, List<CartEntity>>(
      (b) => b.state.cartEntities,
    );

    final voucherMap = context.select<PaymentBloc, Map<String, VoucherEntity>>(
      (b) => b.state.cartVouchers,
    );

    final packageVoucherMap =
        context.select<PaymentBloc, Map<String, List<VoucherEntity>>>(
      (b) => b.state.voucherMap,
    );

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemBuilder: (_, idx) {
        CartEntity entity = entities.elementAt(idx);
        if (entity.type == CartType.package) {
          return Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: entity.title.toUpperCase(),
                  titleSize: UISizes.font.sp16,
                  fontWeight: FontWeight.w600,
                  titleColor: UIColors.text,
                ),
                SizedBox(height: UISizes.square.r12),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (_, jdx) {
                    CartItemEntity cartItem = entity.items.elementAt(jdx);
                    return UIPaymentPackageItem(
                      entity: cartItem,
                    );
                  },
                  separatorBuilder: (_, __) {
                    return SizedBox(height: UISizes.square.r12);
                  },
                  itemCount: entity.items.length,
                ),
                SizedBox(height: UISizes.square.r12),
                if (voucherMap[entity.id] == null) ...[
                  UIOutlinedButton(
                    onPressed: () {
                      PaymentVoucherDialog(entity: entity)
                        ..initialize(context: context)
                        ..packageVouchers = packageVoucherMap[entity.id] ?? []
                        ..delegate = this
                        ..show();
                    },
                    style: OutlinedButton.styleFrom(
                      fixedSize: Size(double.infinity, UISizes.height.h40),
                    ).merge(AppButtonStyle.primaryOutlineButtonStyle),
                    isFullWidth: false,
                    child: UIText(
                      title: context.selectPromotion,
                      titleColor: UIColors.primary,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                if (voucherMap[entity.id] != null) ...[
                  PaymentUsedVoucher(
                    entity: voucherMap[entity.id]!,
                    onRemove: () {
                      bloc.add(RemoveVoucherEvent(entityId: entity.id));
                    },
                  ),
                ],
              ],
            ),
          );
        }
        return Container(
          color: UIColors.white,
          padding: EdgeInsets.all(UISizes.square.r16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: entity.title.toUpperCase(),
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.text,
              ),
              SizedBox(height: UISizes.square.r12),
              UiCartComboServiceItem(
                entity: entity,
                cartItem: entity.items.firstOrNull,
              ),
              SizedBox(height: UISizes.square.r12),
              if (voucherMap[entity.id] == null) ...[
                UIOutlinedButton(
                  onPressed: () {
                    PaymentVoucherDialog(entity: entity)
                      ..initialize(context: context)
                      ..packageVouchers = packageVoucherMap[entity.id] ?? []
                      ..delegate = this
                      ..show();
                  },
                  style: OutlinedButton.styleFrom(
                    fixedSize: Size(double.infinity, UISizes.height.h40),
                  ).merge(AppButtonStyle.primaryOutlineButtonStyle),
                  isFullWidth: false,
                  child: UIText(
                    title: context.selectPromotion,
                    titleColor: UIColors.primary,
                    titleSize: UISizes.font.sp12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
              if (voucherMap[entity.id] != null) ...[
                PaymentUsedVoucher(
                  entity: voucherMap[entity.id]!,
                  onRemove: () {
                    bloc.add(RemoveVoucherEvent(entityId: entity.id));
                  },
                ),
              ],
            ],
          ),
        );
      },
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.square.r16);
      },
      itemCount: entities.length,
    );
  }

  @override
  void onChoose(CartEntity entity, VoucherEntity voucher) {
    bloc.add(SelectVoucherEvent(entityId: entity.id, voucher: voucher));
  }
}
