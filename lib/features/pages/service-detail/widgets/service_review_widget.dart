import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_detail_dialog_select_star.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class ServiceReviewWidget extends StatelessWidget {
  final ServiceDetailBloc _bloc;

  const ServiceReviewWidget({super.key, required ServiceDetailBloc bloc})
      : _bloc = bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceDetailBloc, ServiceDetailState>(
        builder: (context, state) {
      final ratings = state.entity?.listRatings ?? [];
      final selectedStarFilter = state.selectedStarFilter;
      final isExpanded = state.isExpanded;
      final filteredRatings = selectedStarFilter == null
          ? ratings
          : ratings
              .where((rating) => rating.star == selectedStarFilter)
              .toList();
      final displayRatings =
          isExpanded ? filteredRatings : filteredRatings.take(3).toList();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: UIText(
                  title: context.customerReview,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w700,
                  titleSize: UISizes.font.sp16,
                ),
              ),
              Row(
                children: [
                  UIText(
                    title: context.numOfReviews(ratings.length),
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                    fontStyle: FontStyle.italic,
                  ),
                  SizedBox(width: UISizes.width.w27),
                  GestureDetector(
                    onTap: () async {
                      ServiceDetailDialogSelectStar(
                        bloc: _bloc,
                        selectedStarFilter: null,
                      )
                        ..initialize(context: context)
                        ..show();
                    },
                    child: SvgPicture.asset(
                      UISvgs.filterSvg,
                      width: 24,
                      colorFilter:
                          ColorFilter.mode(UIColors.text, BlendMode.srcIn),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          if (displayRatings.isEmpty)
            UIText(
              title: "Chưa có đánh giá nào",
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
              titleSize: UISizes.font.sp14,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: displayRatings.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: UISizes.height.h12),
              itemBuilder: (context, index) {
                return CustomerReviewItem(rating: displayRatings[index]);
              },
            ),
          SizedBox(height: UISizes.height.h12),
          // if(filteredRatings.length > 3) {
          //
          // }
          GestureDetector(
            onTap: () {
              _bloc.add(ToggleExpandedEvent(!isExpanded));
            },
            child: Row(
              children: [
                UIText(
                  title: isExpanded ? context.hide : context.seeMoreComments,
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                SizedBox(width: UISizes.width.w4),
                RotatedBox(
                  quarterTurns: isExpanded ? 2 : 1,
                  child: SvgPicture.asset(UISvgs.arrowRightSvg),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }
}

class CustomerReviewItem extends StatelessWidget {
  final RatingEntity rating;
  const CustomerReviewItem({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        BorderImage.network(
          url: (rating.client.avatar.isNullOrEmpty)
              ? null
              : "${RemoteConfig().kBaseURL}/${rating.client.avatar}",
          widthImage: UISizes.square.r40,
          heightImage: UISizes.square.r40,
          borderRadius: UISizes.square.r20,
        ),
        SizedBox(width: UISizes.width.w12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: UIText(
                      title: rating.client.username,
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                  ),
                  UIText(
                    title: DatetimeUtils.formatDateTime(date: rating.date),
                    titleColor: UIColors.packageTime,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp12,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h4),
              Row(
                children: List.generate(
                  rating.star,
                  (index) => SvgPicture.asset(
                    UISvgs.starSvg,
                    height: UISizes.square.r16,
                    width: UISizes.square.r16,
                  ),
                ),
              ),
              SizedBox(height: UISizes.height.h12),
              UIText(
                title: rating.content,
                titleColor: UIColors.title,
                fontWeight: FontWeight.w400,
                titleSize: UISizes.font.sp12,
              ),
            ],
          ),
        )
      ],
    );
  }
}
