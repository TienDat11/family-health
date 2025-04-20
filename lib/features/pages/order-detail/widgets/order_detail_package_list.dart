import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/pages/payment/widgets/payment_used_voucher.dart';
import 'package:glasses/features/pages/payment/widgets/ui_payment_package_item.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/carts/ui_cart_combo_service_item.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class OrderDetailPackageList extends StatelessWidget {
  const OrderDetailPackageList({super.key});

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<OrderDetailBloc, bool>(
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

    final entity = context.select<OrderDetailBloc, OrderEntity?>(
      (b) => b.state.entity,
    );

    if (entity == null) {
      return const SizedBox.shrink();
    }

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
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (_, idx) {
                OrderPackageServiceEntity item =
                    entity.services!.elementAt(idx);
                return UIOrderPackageItem(entity: item);
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.square.r16);
              },
              itemCount: entity.services?.length ?? 0,
            ),
            if (entity.voucher != null) ...[
              SizedBox(height: UISizes.square.r16),
              PaymentUsedVoucher(
                entity: entity.voucher!,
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
            entity: entity.combo!,
            cartItem: entity.comboPackage,
          ),
        ],
      ),
    );
  }
}
