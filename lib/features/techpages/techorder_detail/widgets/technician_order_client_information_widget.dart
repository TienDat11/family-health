import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class TechnicianOrderClientInformationWidget extends StatelessWidget {
  const TechnicianOrderClientInformationWidget({super.key});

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
              title: "Thông tin khách hàng",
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

    final client = context.select<TechnicianOrderDetailBloc, UserModel?>(
      (b) => b.state.client,
    );

    if (client == null) {
      return const SizedBox.shrink();
    }

    return Container(
      color: UIColors.white,
      width: double.infinity,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: "Thông tin khách hàng",
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primaryColor,
          ),
          SizedBox(height: UISizes.square.r12),
          UIText(
            title: client.fullName.toUpperCase(),
            titleColor: UIColors.text,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.square.r8),
          UIText(
            title: client.phone,
            titleColor: UIColors.text,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
          ),
          if (!client.address.isNullOrEmpty) ...[
            SizedBox(height: UISizes.square.r8),
            UIText(
              title: client.address ?? "",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w400,
              titleSize: UISizes.font.sp14,
            ),
          ],
        ],
      ),
    );
  }
}
