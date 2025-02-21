import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

mixin TechnicianListFilterDelegate {}

class TechnicianListFilterDialog extends BaseDialog with OrderStatusMixin {
  TechnicianListFilterDelegate? delegate;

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
                title: context.filterBy,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h8),
               UITechnicianSelectField(
                text: context.latest,
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.package,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h8),
               UITechnicianSelectField(
                text: context.selectPackage,
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.services,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h8),
               UITechnicianSelectField(
                text: context.selectService,
              ),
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
}
