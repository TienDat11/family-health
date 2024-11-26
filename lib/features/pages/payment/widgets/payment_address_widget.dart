import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class PaymentAddressWidget extends StatelessWidget {
  final PaymentBloc bloc;

  const PaymentAddressWidget({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<PaymentBloc, bool>(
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

    final address = context.select<PaymentBloc, AddressEntity?>(
      (b) => b.state.address,
    );

    if (address != null) {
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
            Row(
              children: [
                UIText(
                  title: address.name,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                ),
                SizedBox(width: UISizes.square.r8),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    _onSelectAddress(context);
                  },
                  child: SvgPicture.asset(
                    UISvgs.editSvg,
                    colorFilter:
                        ColorFilter.mode(UIColors.text, BlendMode.srcIn),
                  ),
                ),
              ],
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
          Row(
            children: [
              UIText(
                title: "Địa chỉ chưa được thiết lập",
                titleColor: UIColors.text,
                fontWeight: FontWeight.w400,
                titleSize: UISizes.font.sp14,
              ),
              SizedBox(width: UISizes.square.r8),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  _onSelectAddress(context);
                },
                child: SvgPicture.asset(
                  UISvgs.editSvg,
                  colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _onSelectAddress(BuildContext context) async {
    final AddressEntity? address =
        await context.router.push(PaymentAddressRoute(
      id: bloc.state.address?.id,
    ));
    if (address != null) {
      bloc.add(SelectPaymentAddressEvent(entity: address));
    }
  }
}
