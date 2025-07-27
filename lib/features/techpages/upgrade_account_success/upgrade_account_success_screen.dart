import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/manipulate_upgrade_account_entity.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

@RoutePage()
class UpgradeAccountSuccessScreen extends StatefulWidget {
  final ManipulateUpgradeAccountEntity manipulate;
  final UpgradeAccountEntity entity;

  const UpgradeAccountSuccessScreen({
    super.key,
    required this.entity,
    required this.manipulate,
  });

  @override
  State<UpgradeAccountSuccessScreen> createState() =>
      _UpgradeAccountSuccessScreenState();
}

class _UpgradeAccountSuccessScreenState
    extends State<UpgradeAccountSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      safeArea: true,
      resizeToAvoidBottomInset: false,
      body: Container(
        margin: EdgeInsets.only(top: UISizes.square.r54),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: Column(children: [
          SvgPicture.asset(
            UISvgs.succeedSvg,
            height: UISizes.square.r124,
            width: UISizes.square.r124,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: "Nâng cấp thành công",
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title:
                "Tài khoản của bạn đã được nâng cấp thành công. Bạn đã nhận được các lợi ích của gói.",
            textAlign: TextAlign.center,
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.height.h32),
          Column(
            children: [
              Row(
                children: [
                  UIText(
                    title: "Tên gói",
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  UIText(
                    title: widget.entity.title.toString(),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
              Row(
                children: [
                  UIText(
                    title: "Đơn giá",
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  UIText(
                    title: context.vnd(MoneyUtils.getServiceMoney(
                      price: widget.entity.currency,
                      discount: 0,
                    )),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
              Row(
                children: [
                  UIText(
                    title: "Ngày bắt đầu",
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  UIText(
                    title: DatetimeUtils.formatDateTime(
                      date: widget.manipulate.startDate,
                    ),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h12),
              Row(
                children: [
                  UIText(
                    title: "Ngày kết thúc",
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  UIText(
                    title: DatetimeUtils.formatDateTime(
                      date: widget.manipulate.endDate,
                    ),
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h44),
          const Spacer(),
          Row(
            children: [
              Flexible(
                child: UIOutlinedButton(
                  onPressed: () {
                    context.router.replaceAll([const MainRoute()]);
                  },
                  isFullWidth: true,
                  style: AppButtonStyle.primaryOutlineButtonStyle,
                  child: UIText(
                    title: context.backToHome,
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: UISizes.width.w16),
              Flexible(
                child: UIFullFillButton(
                  onPressed: () {
                    context.router
                        .replace(const UpgradingAccountHistoriesRoute());
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: "Lịch sử nâng cấp",
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          )
        ]),
      ),
    );
  }
}
