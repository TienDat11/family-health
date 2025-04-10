import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/pages/technician-detail/bloc/technician_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

typedef AddToCartCallback = void Function(ServiceEntity);
typedef PurchaseCallback = void Function(ServiceEntity);

class TechnicianDetailFooterWidget extends StatelessWidget {
  final AddToCartCallback? onAddToCart;
  final PurchaseCallback? onPurchase;

  const TechnicianDetailFooterWidget({
    super.key,
    this.onAddToCart,
    this.onPurchase,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: UISizes.height.h58 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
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
          SizedBox(width: UISizes.width.w16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.selected,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp12,
                ),
                SizedBox(height: UISizes.height.h4),
                BlocSelector<TechnicianDetailBloc, TechnicianDetailState,
                    List<String>>(
                  selector: (state) => state.selectedServices,
                  builder: (_, selectedPackages) {
                    return UIText(
                      title: context.numOfSelectedServices(
                        selectedPackages.length.toString(),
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
          UIFullFillButton(
            onPressed: () {
              // if (entity == null) return;
              // onAddToCart?.call(entity!);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: UIColors.white,
              fixedSize: Size(UISizes.square.r40, UISizes.height.h40),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(UISizes.square.r8),
              ),
            ).merge(AppButtonStyle.primaryOutlineButtonStyle),
            child: SvgPicture.asset(
              UISvgs.cartSvg,
              colorFilter: ColorFilter.mode(UIColors.primary, BlendMode.srcIn),
            ),
          ),
          SizedBox(width: UISizes.width.w8),
          UIFullFillButton(
            onPressed: () {
              // if (entity == null) return;
              // onPurchase?.call(entity!);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: UIColors.primary,
              fixedSize: Size(double.infinity, UISizes.height.h40),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(UISizes.square.r8),
              ),
            ).merge(AppButtonStyle.fullFillButtonStyle),
            child: Row(
              children: [
                UIText(
                  title: context.bookNow,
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
          SizedBox(width: UISizes.width.w16),
        ],
      ),
    );
  }
}
