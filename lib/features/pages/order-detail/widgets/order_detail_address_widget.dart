import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class OrderDetailAddressWidget extends StatelessWidget {
  const OrderDetailAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<OrderDetailBloc, bool>(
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
              title: context.address,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.primaryColor,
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

    final address = context.select<OrderDetailBloc, AddressEntity?>(
      (b) => b.state.address,
    );

    if (address == null) {
      return Container(
        color: UIColors.white,
        width: double.infinity,
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: context.address,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.primaryColor,
            ),
            SizedBox(height: UISizes.square.r12),
            UIText(
              title: "Địa chỉ chưa được thiết lập",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w400,
              titleSize: UISizes.font.sp14,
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
            title: context.address,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primaryColor,
          ),
          SizedBox(height: UISizes.square.r12),
          UIText(
            title: address.name,
            titleColor: UIColors.text,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.square.r8),
          UIText(
            title: address.phone,
            titleColor: UIColors.text,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.square.r8),
          UIText(
            title: address.address,
            titleColor: UIColors.text,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
          ),
        ],
      ),
    );
  }
}
