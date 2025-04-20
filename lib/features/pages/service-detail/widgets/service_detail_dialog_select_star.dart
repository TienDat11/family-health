import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/service_combo_detail_rating_count_entity.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/buttons/ui_radio_button.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ServiceDetailDialogSelectStar extends BaseDialog {
  final ServiceDetailBloc bloc;
  int? selectedStarFilter;

  ServiceDetailDialogSelectStar({
    required this.bloc,
    this.selectedStarFilter,
  });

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
    return BlocProvider.value(
      value: bloc,
      child: BlocBuilder<ServiceDetailBloc, ServiceDetailState>(
        builder: (context, state) {
          final ratingData = state.ratingCount;

          return Container(
            padding: EdgeInsets.all(UISizes.height.h16),
            child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: UISizes.height.h8),
                      child: UIText(
                        title: context.starEvaluation,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        titleColor: UIColors.title,
                        lineHeight: 22 / 14,
                      ),
                    ),
                    SizedBox(height: UISizes.height.h8),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 5,
                      separatorBuilder: (_, __) =>
                          SizedBox(height: UISizes.height.h12),
                      itemBuilder: (context, index) {
                        int starCount = 5 - index;

                        int count = 0;
                        if (ratingData.isNotEmpty) {
                          final ratingItem = ratingData.firstWhere(
                                (item) => item.star == starCount,
                            orElse: () => ServiceComboDetailRatingCountEntity(
                                star: starCount, count: 0),
                          );
                          count = ratingItem.count;
                        }

                        return Row(
                          children: [
                            UIRadioButton(
                              isSelected: selectedStarFilter == starCount,
                              onChanged: (newValue) {
                                setState(() {
                                  if (newValue) {
                                    selectedStarFilter = starCount;
                                  } else {
                                    selectedStarFilter = null;
                                  }
                                });
                              },
                            ),
                            SizedBox(width: UISizes.width.w3),
                            Row(
                              children: List.generate(
                                starCount,
                                    (starIndex) => Padding(
                                  padding:
                                  EdgeInsets.only(right: UISizes.width.w5),
                                  child: SvgPicture.asset(
                                    UISvgs.starSvg,
                                    height: UISizes.square.r24,
                                    width: UISizes.square.r24,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: UISizes.width.w8),
                            UIText(
                              title: '($count)',
                              titleSize: UISizes.font.sp14,
                              titleColor: UIColors.text,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: UISizes.height.h16),
                    Row(
                      children: [
                        Expanded(
                          child: UIOutlinedButton(
                            onPressed: () {
                              setState(() {
                                selectedStarFilter = null;
                              });
                              bloc.add(UpdateStarFilterEvent(null));
                            },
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
                              bloc.add(UpdateStarFilterEvent(selectedStarFilter));
                              context.router.popForced();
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
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
