import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/upgrading_account/bloc/upgrading_account_bloc.dart';
import 'package:glasses/features/techpages/upgrading_account/widgets/iam_footer_widget.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class YearlyIAPPageView extends StatelessWidget {
  final List<UpgradeAccountEntity> entities;
  final Function(UpgradeAccountEntity) onPurchase;
  final VoidCallback? onViewHistories;
  const YearlyIAPPageView({
    super.key,
    required this.entities,
    required this.onPurchase,
    this.onViewHistories,
  });

  @override
  Widget build(BuildContext context) {
    if (entities.isEmpty) {
      return SizedBox(
        height: MediaQuery.of(context).size.height,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
            alignment: Alignment.center,
            child: UIText(
              title: context.sorryNoMatchingDataAvailable,
              titleColor: UIColors.text,
              titleSize: UISizes.font.sp14,
            ),
          ),
        ),
      );
    }

    final selected =
        context.select<UpgradingAccountBloc, UpgradeAccountEntity?>(
      (b) => b.state.yearSelected,
    );
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            child: Column(
              children: [
                ListView.separated(
                  padding: EdgeInsets.zero,
                  separatorBuilder: (_, __) {
                    return SizedBox(height: UISizes.height.h16);
                  },
                  itemBuilder: (_, idx) {
                    final e = entities.elementAt(idx);
                    return GestureDetector(
                      onTap: () {
                        context
                            .read<UpgradingAccountBloc>()
                            .add(SelectYearlyAccountPackagesEvent(id: e.id));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: (e.id == selected?.id)
                              ? UIColors.blue50
                              : UIColors.white,
                          border: (e.id == selected?.id)
                              ? Border.all(color: UIColors.primaryColor)
                              : Border.all(
                                  color: UIColors.primaryColor.withOpacity(0.2),
                                ),
                          borderRadius:
                              BorderRadius.circular(UISizes.square.r8),
                        ),
                        padding: EdgeInsets.all(UISizes.square.r12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(UISvgs.diamondSvg),
                                const Spacer(),
                                if (e.isPropose)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: UISizes.height.h4,
                                      horizontal: UISizes.width.w12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: UIColors.white,
                                      borderRadius: BorderRadius.circular(
                                        UISizes.square.r8,
                                      ),
                                    ),
                                    child: UIText(
                                      title: "Đề xuất cho bạn",
                                      titleSize: UISizes.font.sp12,
                                      titleColor: UIColors.primaryColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: UISizes.height.h12),
                            Row(
                              children: [
                                UIText(
                                  title: e.title.toUpperCase(),
                                  titleSize: UISizes.font.sp18,
                                  titleColor: UIColors.primaryColor,
                                  fontWeight: FontWeight.w700,
                                ),
                                const Spacer(),
                                UIText(
                                  title: context.vnd(MoneyUtils.getServiceMoney(
                                    price: e.currency,
                                    discount: 0,
                                  )),
                                  titleSize: UISizes.font.sp16,
                                  titleColor: UIColors.primaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            SizedBox(height: UISizes.height.h8),
                            UIText(
                              title: "Lợi ích",
                              titleSize: UISizes.font.sp14,
                              titleColor: UIColors.text,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: UISizes.height.h4),
                            ListView.separated(
                              physics: const NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              itemBuilder: (_, idx) {
                                return UIRichText(
                                  title: e.cons.elementAt(idx),
                                  titleSize: UISizes.font.sp14,
                                  titleColor: UIColors.title,
                                  fontWeight: FontWeight.w400,
                                );
                              },
                              separatorBuilder: (_, __) {
                                return SizedBox(height: UISizes.height.h4);
                              },
                              itemCount: e.cons.length,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: entities.length,
                ),
                SizedBox(height: UISizes.height.h24),
                UIOutlinedButton(
                  onPressed: onViewHistories,
                  style: AppButtonStyle.primaryOutlineButtonStyle,
                  isFullWidth: true,
                  child: UIText(
                    title: "Lịch sử nâng cấp",
                    titleColor: UIColors.primary,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        BlocSelector<UpgradingAccountBloc, UpgradingAccountState,
            UpgradeAccountEntity?>(
          selector: (state) => state.yearSelected,
          builder: (_, selected) {
            if (selected == null) {
              return const SizedBox.shrink();
            }
            return IAMFooterWidget(entity: selected, onPurchase: onPurchase);
          },
        ),
      ],
    );
  }
}
