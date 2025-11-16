import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class TechnicianOrderClientInformationWidget extends StatelessWidget {
  final Function(UserModel)? onChatWithCustomer;

  const TechnicianOrderClientInformationWidget({
    super.key,
    this.onChatWithCustomer,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<TechnicianOrderDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    String genderVi(String? gender) {
      final g = (gender ?? '').toLowerCase();
      if (g == 'male') return 'Nam';
      if (g == 'female') return 'Nữ';
      return 'Khác';
    }

    if (isInitialLoading) {
      return Container(
        color: UIColors.white,
        width: double.infinity,
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: context.customerInformation,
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

    final address = context.select<TechnicianOrderDetailBloc, AddressEntity?>(
      (b) => b.state.entity?.address,
    );
    final entity =
        context.select<TechnicianOrderDetailBloc, TechnicianOrderEntity?>(
      (b) => b.state.technicianOrder,
    );

    String addressText = [address?.street, address?.province, address?.district, address?.ward].where((e) => e?.isNotEmpty == true).join(', ');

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
          Row(
            children: [
              UIText(
                title: context.customerInformation,
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.primaryColor,
              ),
              const Spacer(),
              if (entity?.status == OrderStatus.ordered) ...[
                GestureDetector(
                  onTap: () {
                    onChatWithCustomer?.call(client);
                  },
                  child: SvgPicture.asset(
                    UISvgs.chatSvg,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: UISizes.square.r12),
          UIText(
            title: (address?.name ?? '').toUpperCase(),
            titleColor: UIColors.text,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.square.r8),
          UIText(
            title:
                'Khách ${genderVi(client.gender)}, ${client.nationality ?? ''}',
            titleColor: UIColors.text,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.square.r8),
          UIText(
            title: client.phone ?? '',
            titleColor: UIColors.text,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
          ),
          if (addressText.isNotEmpty) ...[
            SizedBox(height: UISizes.square.r8),
            UIText(
              title: addressText,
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
