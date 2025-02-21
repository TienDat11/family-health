import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_status_mixin.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

mixin OrderListFilterDelegate {}

class OrderListFilterDialog extends BaseDialog with OrderStatusMixin {
  OrderListFilterDelegate? delegate;

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.filter,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return Container(
      color: UIColors.white,
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Column(
        children: [
          SizedBox(height: UISizes.height.h16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.time,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h8),
              UICalendarField(selectedDate: DateTime.now()),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.status,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h8),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 4,
                  mainAxisExtent: UISizes.height.h24,
                ),
                itemCount: OrderStatus.values.length - 1,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      const UICheckboxButton(isSelected: false),
                      SizedBox(width: UISizes.width.w8),
                      UIText(
                        title: getOrderStatusName(
                          context,
                          OrderStatus.values.elementAt(index + 1),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.staff,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h8),
              UITechnicianSelectField(),
            ],
          ),
          SizedBox(height: UISizes.height.h32),
          Row(
            children: [
              Expanded(
                child: UIOutlinedButton(
                  onPressed: () {},
                  style: AppButtonStyle.cancelOutlineButtonStyle,
                  child: UIText(
                    title: context.clearAllFilter,
                    titleColor: UIColors.red500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: UISizes.width.w16),
              Expanded(
                child: UIFullFillButton(
                  onPressed: () {
                    context.router.popForced(true);
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.apply,
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  // @override
  // Dialog build(BuildContext context) {
  //   return Dialog(
  //     backgroundColor: UIColors.white,
  //     insetAnimationDuration: const Duration(milliseconds: 180),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(UISizes.square.r16),
  //     ),
  //     insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
  //     child: Padding(
  //       padding: EdgeInsets.all(UISizes.square.r16),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           UIText(
  //             title: context.filter,
  //             titleSize: UISizes.font.sp18,
  //             fontWeight: FontWeight.w700,
  //             titleColor: UIColors.dialogTitle,
  //           ),
  //           SizedBox(height: UISizes.height.h16),
  //           UIText(
  //             title: context.time,
  //             titleColor: UIColors.title,
  //             titleSize: UISizes.font.sp14,
  //             fontWeight: FontWeight.w400,
  //           ),
  //           SizedBox(height: UISizes.height.h16),
  //           UIText(
  //             title: context.status,
  //             titleColor: UIColors.title,
  //             titleSize: UISizes.font.sp14,
  //             fontWeight: FontWeight.w400,
  //           ),
  //           UIText(
  //             title: context.staff,
  //             titleColor: UIColors.title,
  //             titleSize: UISizes.font.sp14,
  //             fontWeight: FontWeight.w400,
  //           ),
  //           SizedBox(height: UISizes.height.h32),
  //           Row(
  //             children: [
  //               Flexible(
  //                 child: UIOutlinedButton(
  //                   onPressed: () {
  //                     // delegate?.onDialogConfirmPressed();
  //                     context.router.popForced();
  //                   },
  //                   style: AppButtonStyle.cancelOutlineButtonStyle,
  //                   isFullWidth: true,
  //                   child: UIText(
  //                     title: context.clearAllFilter,
  //                     titleColor: UIColors.red500,
  //                     titleSize: UISizes.font.sp12,
  //                     fontWeight: FontWeight.w500,
  //                   ),
  //                 ),
  //               ),
  //               SizedBox(width: UISizes.width.w16),
  //               Flexible(
  //                 child: UIFullFillButton(
  //                   onPressed: () {
  //                     // delegate?.onDialogConfirmPressed();
  //                     context.router.popForced();
  //                   },
  //                   isFullWidth: true,
  //                   backgroundColor: UIColors.primary,
  //                   child: UIText(
  //                     title: context.apply,
  //                     titleColor: UIColors.white,
  //                     fontWeight: FontWeight.w500,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           )
  //         ],
  //       ),
  //     ),
  //   );
  // }
}
