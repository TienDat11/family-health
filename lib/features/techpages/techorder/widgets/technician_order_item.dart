import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/techorder/widgets/ui_technician_order_package_item.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_status_mixin.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_combo_service_item.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';

mixin TechnicianOrderItemInterface {
  void onTakeReview();
  Future<void> onReOrder();
}

class TechnicianOrderItem extends StatelessWidget
    with TechnicianOrderItemInterface, OrderStatusMixin {
  final TechnicianOrderEntity entity;
  final VoidCallback? onItemPressed;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;

  const TechnicianOrderItem({
    super.key,
    required this.entity,
    this.onItemPressed,
    this.onCancel,
    this.onConfirm,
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
                ),
              ),
              ListView.separated(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (_, idx) {
                  final service = entity.services!.elementAt(idx);
                  return ListView.separated(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (_, jdx) {
                      return Padding(
                        padding: EdgeInsets.all(UISizes.square.r12),
                        child: UITechnicianOrderPackageItem(
                          order: entity,
                          package: service,
                          option: service.serviceTypes.elementAt(jdx),
                          address: entity.address,
                        ),
                      );
                    },
                    separatorBuilder: (_, __) {
                      return Divider(
                        color: UIColors.enableBorder,
                        height: UISizes.height.h1,
                      );
                    },
                    itemCount: service.serviceTypes.length,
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
                    const Spacer(),
                    Visibility(
                      visible: entity.status == OrderStatus.ordered,
                      child: _buildActionButton(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      height: UISizes.height.h100,
      color: UIColors.cyan50,
      width: UISizes.width.w100,
    );

    // return GestureDetector(
    //   onTap: onItemPressed,
    //   child: Container(
    //     decoration: BoxDecoration(
    //       color: UIColors.white,
    //       boxShadow: [
    //         BoxShadow(
    //           color: UIColors.black.withOpacity(0.04),
    //           blurRadius: UISizes.square.r12,
    //         ),
    //       ],
    //       borderRadius: BorderRadius.circular(UISizes.square.r12),
    //     ),
    //     clipBehavior: Clip.hardEdge,
    //     child: Column(
    //       children: [
    //         Container(
    //           padding: EdgeInsets.all(UISizes.square.r12),
    //           decoration: BoxDecoration(
    //             color: UIColors.green500,
    //           ),
    //           child: Row(
    //             children: [
    //               UIText(
    //                 title: entity.title.toUpperCase(),
    //                 titleColor: UIColors.white,
    //                 fontWeight: FontWeight.w600,
    //                 titleSize: UISizes.font.sp16,
    //               ),
    //               const Spacer(),
    //               GestureDetector(
    //                 onTap: onTakeReview,
    //                 child: Row(
    //                   children: [
    //                     UIText(
    //                       title: context.takeReview,
    //                       titleColor: UIColors.white,
    //                       fontWeight: FontWeight.w500,
    //                       titleSize: UISizes.font.sp14,
    //                     ),
    //                     SizedBox(width: UISizes.square.r8),
    //                     SvgPicture.asset(UISvgs.editSvg),
    //                   ],
    //                 ),
    //               )
    //             ],
    //           ),
    //         ),
    //         Padding(
    //           padding: EdgeInsets.all(UISizes.square.r12),
    //           child: UIOrderComboServiceItem(
    //             entity: entity.combo!,
    //             orderItem: entity.comboPackage!,
    //           ),
    //         ),
    //         Divider(
    //           color: UIColors.enableBorder,
    //           height: UISizes.height.h1,
    //         ),
    //         Padding(
    //           padding: EdgeInsets.symmetric(
    //             horizontal: UISizes.square.r10,
    //             vertical: UISizes.square.r6,
    //           ),
    //           child: Row(
    //             children: [
    //               UIText(
    //                 title: "${context.status}:",
    //                 titleColor: UIColors.title,
    //                 fontWeight: FontWeight.w500,
    //                 titleSize: UISizes.font.sp12,
    //               ),
    //               SizedBox(width: UISizes.square.r4),
    //               getOrderStatus(context, entity.status),
    //               const Spacer(),
    //               _buildActionButton(context),
    //             ],
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
  //
  // Widget _buildActionButton(BuildContext context) {
  //   return _buildCancelActionButton(context);
  // }

  // Widget _buildCancelActionButton(BuildContext context) {
  //   return UIOutlinedButton(
  //     onPressed: onCancelOrder,
  //     style: OutlinedButton.styleFrom(
  //       fixedSize: Size(double.infinity, UISizes.height.h32),
  //     ).merge(AppButtonStyle.cancelOutlineButtonStyle),
  //     child: UIText(
  //       title: context.cancelOrder,
  //       titleColor: UIColors.red500,
  //       titleSize: UISizes.font.sp12,
  //       fontWeight: FontWeight.w500,
  //     ),
  //   );
  // }
  //
  // Widget _buildReOrderActionButton(BuildContext context) {
  //   return UIOutlinedButton(
  //     onPressed: onReOrder,
  //     style: OutlinedButton.styleFrom(
  //       padding: EdgeInsets.symmetric(
  //         horizontal: UISizes.width.w16,
  //         vertical: UISizes.height.h8,
  //       ),
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(UISizes.square.r8),
  //       ),
  //       elevation: 0,
  //       shadowColor: Colors.transparent,
  //       side: BorderSide(
  //         width: 1.0,
  //         color: UIColors.primaryColor,
  //       ),
  //       fixedSize: Size(double.infinity, UISizes.height.h32),
  //     ),
  //     child: UIText(
  //       title: context.reOrder,
  //       titleColor: UIColors.primaryColor,
  //       titleSize: UISizes.font.sp12,
  //       fontWeight: FontWeight.w500,
  //     ),
  //   );
  // }

  Widget _buildActionButton(BuildContext context) {
    return Wrap(
      spacing: UISizes.width.w16,
      children: [
        _buildCancelActionButton(context),
        _buildConfirmActionButton(context),
      ],
    );
  }

  Widget _buildCancelActionButton(BuildContext context) {
    return UIOutlinedButton(
      onPressed: onCancelOrder,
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

  Widget _buildConfirmActionButton(BuildContext context) {
    return UIOutlinedButton(
      onPressed: onConfirmOrder,
      style: OutlinedButton.styleFrom(
        fixedSize: Size(double.infinity, UISizes.height.h32),
      ).merge(AppButtonStyle.primaryOutlineButtonStyle),
      child: UIText(
        title: context.confirm,
        titleColor: UIColors.primary,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  @override
  void onTakeReview() {}

  void onCancelOrder() {
    onCancel?.call();
  }

  void onConfirmOrder() {
    onConfirm?.call();
  }

  @override
  Future<void> onReOrder() {
    return Future.value();
  }
}
