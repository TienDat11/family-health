import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

mixin OrderJourneyDialogDelegate {}

class OrderJourneyDialog extends BaseDialog {
  OrderJourneyDialogDelegate? delegate;

  @override
  Dialog build(BuildContext context) {
    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Padding(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: UIText(
                    title: context.orderJourney,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.router.popForced();
                  },
                  child: SvgPicture.asset(UISvgs.closeSvg),
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h16),
            Divider(
              color: UIColors.enableBorder,
              height: UISizes.height.h1,
            ),
            SizedBox(height: UISizes.height.h16),
            Stack(
              children: [
                Positioned(
                  left: UISizes.square.r19,
                  top: UISizes.square.r20,
                  bottom: UISizes.square.r20,
                  width: UISizes.square.r1,
                  child: Container(
                    color: UIColors.splashGradientTop,
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        ColoredBox(
                          color: UIColors.white,
                          child: Image.asset(
                            UIImages.timeline,
                            width: UISizes.square.r40,
                            height: UISizes.square.r40,
                          ),
                        ),
                        SizedBox(width: UISizes.width.w24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: context.orderConfirm,
                              titleColor: UIColors.text,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: UISizes.height.h4),
                            UIText(
                              title: "08h00 25/07/2024",
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.height.h24),
                    Row(
                      children: [
                        ColoredBox(
                          color: UIColors.white,
                          child: Image.asset(
                            UIImages.timeline,
                            width: UISizes.square.r40,
                            height: UISizes.square.r40,
                          ),
                        ),
                        SizedBox(width: UISizes.width.w24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: context.technicianReceived,
                              titleColor: UIColors.text,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: UISizes.height.h4),
                            UIText(
                              title: "08h00 25/07/2024",
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.height.h24),
                    Row(
                      children: [
                        ColoredBox(
                          color: UIColors.white,
                          child: Image.asset(
                            UIImages.timeline,
                            width: UISizes.square.r40,
                            height: UISizes.square.r40,
                          ),
                        ),
                        SizedBox(width: UISizes.width.w24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: context.technicianInProgressed,
                              titleColor: UIColors.text,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: UISizes.height.h4),
                            UIText(
                              title: "08h00 25/07/2024",
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.height.h24),
                    Row(
                      children: [
                        ColoredBox(
                          color: UIColors.white,
                          child: Image.asset(
                            UIImages.timeline,
                            width: UISizes.square.r40,
                            height: UISizes.square.r40,
                          ),
                        ),
                        SizedBox(width: UISizes.width.w24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: context.completedOrder,
                              titleColor: UIColors.text,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: UISizes.height.h4),
                            UIText(
                              title: "08h00 25/07/2024",
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
