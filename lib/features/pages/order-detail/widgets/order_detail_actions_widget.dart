import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class OrderDetailActionsWidget extends StatelessWidget {
  final VoidCallback? openCancelOrderDialog;

  const OrderDetailActionsWidget({
    super.key,
    this.openCancelOrderDialog,
  });

  @override
  Widget build(BuildContext context) {
    // return Container(
    //   margin: EdgeInsets.only(
    //     top: UISizes.square.r12,
    //     bottom: MediaQuery.of(context).padding.bottom,
    //   ),
    //   padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
    //   child: Row(
    //     children: [
    //       Flexible(
    //         child: UIOutlinedButton(
    //           onPressed: () {
    //             // delegate?.onDialogConfirmPressed();
    //             // context.router.popForced();
    //           },
    //           style: OutlinedButton.styleFrom(
    //             side: BorderSide(
    //               width: 1.0,
    //               color: UIColors.primaryColor,
    //             ),
    //           ).merge(AppButtonStyle.cancelOutlineButtonStyle),
    //           isFullWidth: true,
    //           child: UIText(
    //             title: context.takeReview,
    //             titleColor: UIColors.primaryColor,
    //             titleSize: UISizes.font.sp12,
    //             fontWeight: FontWeight.w500,
    //           ),
    //         ),
    //       ),
    //       SizedBox(width: UISizes.width.w16),
    //       Flexible(
    //         child: UIFullFillButton(
    //           onPressed: () {
    //             // delegate?.onDialogConfirmPressed();
    //             // context.router.popForced();
    //           },
    //           isFullWidth: true,
    //           backgroundColor: UIColors.primary,
    //           child: UIText(
    //             title: context.reOrder,
    //             titleColor: UIColors.white,
    //             fontWeight: FontWeight.w500,
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );

    return Container(
      margin: EdgeInsets.only(
        top: UISizes.square.r12,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Row(
        children: [
          Flexible(
            child: UIOutlinedButton(
              onPressed: openCancelOrderDialog,
              style: AppButtonStyle.cancelOutlineButtonStyle,
              isFullWidth: true,
              child: UIText(
                title: context.cancelOrder,
                titleColor: UIColors.red500,
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: UISizes.width.w16),
          Flexible(
            child: UIFullFillButton(
              onPressed: () {
                // delegate?.onDialogConfirmPressed();
                // context.router.popForced();
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.chatWithKTV,
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
