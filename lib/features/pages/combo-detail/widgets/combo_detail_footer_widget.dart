import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

typedef AddToCartCallback = void Function(ComboEntity);
typedef PurchaseCallback = void Function(ComboEntity);

class ComboDetailFooterWidget extends StatelessWidget {
  final ComboEntity? entity;
  final AddToCartCallback? onAddToCart;
  final PurchaseCallback? onPurchase;

  const ComboDetailFooterWidget({
    super.key,
    this.onAddToCart,
    this.onPurchase,
    this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: UISizes.height.h58 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom,
        left: UISizes.width.w16,
        right: UISizes.width.w16,
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: UIFullFillButton(
              onPressed: () {
                if (entity == null) return;
                onAddToCart?.call(entity!);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: UIColors.white,
                fixedSize: Size(double.infinity, UISizes.height.h40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(UISizes.square.r8),
                ),
              ).merge(AppButtonStyle.primaryOutlineButtonStyle),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    UISvgs.cartSvg,
                    colorFilter: ColorFilter.mode(
                      UIColors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: UISizes.width.w4),
                  UIText(
                    title: "Thêm vào giỏ",
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp13,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: UISizes.width.w8),
          Expanded(
            child: UIFullFillButton(
              onPressed: () {
                if (entity == null) return;
                onPurchase?.call(entity!);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: UIColors.primary,
                fixedSize: Size(double.infinity, UISizes.height.h40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(UISizes.square.r8),
                ),
              ).merge(AppButtonStyle.fullFillButtonStyle),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UIText(
                    title: "Chọn gói ngay",
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp13,
                  ),
                  SizedBox(width: UISizes.width.w4),
                  SizedBox(
                    width: UISizes.square.r20,
                    height: UISizes.square.r20,
                    child: SvgPicture.asset(UISvgs.directionRightSvg),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
