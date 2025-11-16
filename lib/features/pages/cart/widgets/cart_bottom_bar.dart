import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

mixin CartBottomBarInterface {
  void pay();
}

class CartBottomBar extends StatelessWidget {
  final VoidCallback? pay;

  const CartBottomBar({
    super.key,
    this.pay,
  });

  @override
  Widget build(BuildContext context) {
    final paddingBottom =
        max(MediaQuery.of(context).padding.bottom, UISizes.height.h16);

    return Container(
      height: UISizes.height.h62 + paddingBottom,
      padding: EdgeInsets.only(
        bottom: paddingBottom,
        top: UISizes.height.h16,
        left: UISizes.width.w16,
        right: UISizes.width.w16,
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r12),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.selected,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp12,
                ),
                SizedBox(height: UISizes.height.h4),
                BlocSelector<CartBloc, CartState, List<CartEntity>>(
                  selector: (state) => state.entities,
                  builder: (_, entities) {
                    int totalServices = 0;
                    for (var e in entities) {
                      if (e.type == CartType.package) {
                        totalServices += e.items.expand((e) {
                          return e.selectedOptions;
                        }).where((e) {
                          return e.isSelected;
                        }).length;
                      } else {
                        totalServices += e.items.where((e) {
                          return e.isSelected;
                        }).length;
                      }
                    }

                    return UIText(
                      title: context.numOfSelectedServices(
                        totalServices.toString(),
                      ),
                      titleColor: UIColors.primaryColor,
                      fontWeight: FontWeight.w500,
                      titleSize: UISizes.font.sp14,
                    );
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.totalAmount,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp12,
                ),
                SizedBox(height: UISizes.height.h4),
                BlocSelector<CartBloc, CartState, List<CartEntity>>(
                  selector: (state) => state.entities,
                  builder: (_, entities) {
                    int totalPrices = 0;
                    for (var e in entities) {
                      if (e.type == CartType.package) {
                        e.items.expand((e) => e.selectedOptions).where((e) {
                          return e.isSelected;
                        }).forEach((option) {
                          totalPrices += MoneyUtils.getTotalServiceMoney(
                            price: option.price,
                            discount: option.discount,
                            amount: option.numOfOption,
                          );
                        });
                      } else {
                        CartItemEntity? item = e.items.firstOrNull;
                        if (item != null && item.isSelected) {
                          totalPrices += MoneyUtils.getTotalServiceMoney(
                            price: item.price,
                            discount: item.discount,
                            amount: 1,
                          );
                        }
                      }
                    }

                    return UIText(
                      title: context.vnd(MoneyUtils.getServiceMoney(
                        price: totalPrices,
                        discount: 0,
                      )),
                      titleColor: UIColors.primaryColor,
                      fontWeight: FontWeight.w500,
                      titleSize: UISizes.font.sp14,
                    );
                  },
                ),
              ],
            ),
          ),
          BlocSelector<CartBloc, CartState, bool>(
            selector: (state) => state.isPayEnabled,
            builder: (_, isPayEnabled) {
              return UIFullFillButton(
                onPressed: isPayEnabled ? pay : null,
                backgroundColor: isPayEnabled ? UIColors.primary : UIColors.gray400,
                child: Row(
                  children: [
                    UIText(
                      title: context.pay,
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
              );
            },
          ),
        ],
      ),
    );
  }
}
