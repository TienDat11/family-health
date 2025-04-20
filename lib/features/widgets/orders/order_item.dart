import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_status_mixin.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_combo_service_item.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';
import 'package:glasses/plugins/countries/strings/en.dart';

mixin OrderItemInterface {
  void onTakeReview();
  Future<void> onReOrder();
  Future<void> onCancelOrder();
}

class OrderItem extends StatelessWidget
    with OrderItemInterface, OrderStatusMixin {
  final OrderEntity entity;
  final VoidCallback? onItemPressed;
  final VoidCallback? onItemCanceled;
  final VoidCallback? onTakeReviewed;
  const OrderItem({
    super.key,
    required this.entity,
    this.onItemPressed,
    this.onItemCanceled,
    this.onTakeReviewed,
  });

  @override
  Widget build(BuildContext context) {
    if (entity.type == CartType.package) {
      return GestureDetector(
        onTap: onItemPressed,
        child: Container(
          decoration: BoxDecoration(
            color: UIColors.white,
            boxShadow: [
              BoxShadow(
                color: UIColors.black.withOpacity(0.04),
                blurRadius: UISizes.square.r12,
              ),
            ],
            borderRadius: BorderRadius.circular(UISizes.square.r12),
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(UISizes.square.r12),
                decoration: BoxDecoration(
                  color: UIColors.primary,
                ),
                child: Row(
                  children: [
                    UIText(
                      title: entity.title.toUpperCase(),
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp16,
                    ),
                    const Spacer(),
                    if (entity.status == OrderStatus.completed) ...[
                      GestureDetector(
                        onTap: onTakeReview,
                        child: Row(
                          children: [
                            UIText(
                              title: context.takeReview,
                              titleColor: UIColors.white,
                              fontWeight: FontWeight.w500,
                              titleSize: UISizes.font.sp14,
                            ),
                            SizedBox(width: UISizes.square.r8),
                            SvgPicture.asset(UISvgs.editSvg),
                          ],
                        ),
                      )
                    ],
                  ],
                ),
              ),
              ListView.separated(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (_, idx) {
                  return Padding(
                    padding: EdgeInsets.all(UISizes.square.r12),
                    child: UIOrderPackageItem(entity: entity.services![idx]),
                  );
                },
                separatorBuilder: (_, __) {
                  return Divider(
                    color: UIColors.enableBorder,
                    height: UISizes.height.h1,
                  );
                },
                itemCount: entity.services?.length ?? 0,
              ),
              Divider(
                color: UIColors.enableBorder,
                height: UISizes.height.h1,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: UISizes.square.r10,
                  vertical: UISizes.square.r6,
                ),
                child: Row(
                  children: [
                    UIText(
                      title: context.statusText(context.status),
                      titleColor: UIColors.title,
                      fontWeight: FontWeight.w500,
                      titleSize: UISizes.font.sp13,
                    ),
                    SizedBox(width: UISizes.square.r4),
                    getOrderStatus(context, entity.status),
                    const Spacer(),
                    _buildActionButton(context), //huỷ đơn hoàng
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
    return GestureDetector(
      onTap: onItemPressed,
      child: Container(
        decoration: BoxDecoration(
          color: UIColors.white,
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
            ),
          ],
          borderRadius: BorderRadius.circular(UISizes.square.r12),
        ),
        clipBehavior: Clip.hardEdge,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(UISizes.square.r12),
              decoration: BoxDecoration(
                color: UIColors.green500,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: UIText(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      title: entity.title.toUpperCase(),
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp16,
                    ),
                  ),
                  const Spacer(),
                  if (entity.status == OrderStatus.completed) ...[
                    GestureDetector(
                      onTap: onTakeReview,
                      child: Row(
                        children: [
                          UIText(
                            title: context.takeReview,
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                          SizedBox(width: UISizes.square.r8),
                          SvgPicture.asset(UISvgs.editSvg),
                        ],
                      ),
                    )
                  ],
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(UISizes.square.r12),
              child: UIOrderComboServiceItem(
                entity: entity.combo!,
                orderItem: entity.comboPackage!,
              ),
            ),
            Divider(
              color: UIColors.enableBorder,
              height: UISizes.height.h1,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.square.r10,
                vertical: UISizes.square.r6,
              ),
              child: Row(
                children: [
                  UIText(
                    title: context.statusText(context.status),
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp12,
                  ),
                  SizedBox(width: UISizes.square.r4),
                  getOrderStatus(context, entity.status),
                  const Spacer(),
                  _buildActionButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return _buildCancelActionButton(context);
  }

  Widget _buildCancelActionButton(BuildContext context) {
    //nếu đã huỷ thì hiện này
    if (entity.status == OrderStatus.cancelled) {
      return SizedBox(height: UISizes.height.h48);
    }
    // nếu chưa huỷ
    return UIOutlinedButton(
      onPressed: onItemCanceled,
      style: OutlinedButton.styleFrom(
        fixedSize: Size(double.infinity, UISizes.height.h32),
      ).merge(AppButtonStyle.cancelOutlineButtonStyle),
      child: UIText(
        title: context.cancelOrder,
        titleColor: UIColors.red500,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildReOrderActionButton(BuildContext context) {
    return UIOutlinedButton(
      onPressed: onReOrder,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.width.w16,
          vertical: UISizes.height.h8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r8),
        ),
        elevation: 0,
        shadowColor: Colors.transparent,
        side: BorderSide(
          width: 1.0,
          color: UIColors.primaryColor,
        ),
        fixedSize: Size(double.infinity, UISizes.height.h32),
      ),
      child: UIText(
        title: context.reOrder,
        titleColor: UIColors.primaryColor,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  @override
  void onTakeReview() {
    onTakeReviewed?.call();
  }

  @override
  Future<void> onCancelOrder() {
    return Future.value();
  }

  @override
  Future<void> onReOrder() {
    return Future.value();
  }
}
