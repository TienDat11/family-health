import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:glasses/data/requests/rating_list_request.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/domain/entities/service_combo_detail_rating_count_entity.dart';

import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';

import 'package:glasses/features/techpages/reviews/bloc/technician_review_management_bloc.dart';
import 'package:glasses/features/techpages/reviews/widgets/review_list_filter_dialog.dart';

import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

import 'package:glasses/shared/utils/datetime_utils.dart';

@RoutePage()
class TechnicianReviewManagementScreen extends StatefulWidget {
  const TechnicianReviewManagementScreen({super.key});

  @override
  State<TechnicianReviewManagementScreen> createState() =>
      _TechnicianReviewManagementScreenState();
}

class _TechnicianReviewManagementScreenState
    extends State<TechnicianReviewManagementScreen> with ReviewFilterDelegate {
  late final TechnicianReviewManagementBloc _bloc;

  @override
  void initState() {
    super.initState();
    _initializeBloc();
  }

  void _initializeBloc() {
    _bloc = featureLocator.get<TechnicianReviewManagementBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(FetchInitalTechnicianReviewsEvent());
    });
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  RatingListRequest _buildMergedSearchRequest(String search) {
    return RatingListRequest.fromFilters(
      date: _bloc.state.filterDate,
      star: _bloc.state.filterStar,
      responseStatus: _bloc.state.filterResponseStatus,
      search: search,
      page: 1,
      limit: 20,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BaseView(
        header: const BackTitleHeader(
          title: "Quản lý đánh giá",
        ),
        body:
            BlocBuilder<TechnicianReviewManagementBloc, TechnicianReviewState>(
          builder: (context, state) {
            if (state.isInitialLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.errorMessage != null) {
              return Center(child: Text(state.errorMessage!));
            }

            final maxCount = state.ratingCounts
                .map((e) => e.count)
                .fold<int>(0, (prev, next) => next > prev ? next : prev);

            return CustomScrollView(
              physics: const ClampingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: UISizes.height.h16,
                      horizontal: UISizes.width.w16,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: UISizes.height.h12,
                                  horizontal: UISizes.width.w24,
                                ),
                                decoration: BoxDecoration(
                                  color: UIColors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: UIColors.black.withOpacity(0.04),
                                      blurRadius: UISizes.square.r12,
                                    ),
                                  ],
                                  borderRadius:
                                      BorderRadius.circular(UISizes.square.r12),
                                ),
                                child: Column(
                                  children: [
                                    UIText(
                                      title: "Tổng số đánh giá",
                                      titleSize: UISizes.font.sp14,
                                      titleColor: UIColors.text,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(height: UISizes.height.h12),
                                    UIText(
                                      title: state.totalRatings.toString(),
                                      titleSize: UISizes.font.sp32,
                                      titleColor: UIColors.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    SizedBox(height: UISizes.height.h12),
                                    UIText(
                                      title: "Tăng trưởng đánh giá",
                                      titleSize: UISizes.font.sp10,
                                      titleColor: UIColors.title,
                                      fontWeight: FontWeight.w400,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: UISizes.width.w14),
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: UISizes.height.h12,
                                  horizontal: UISizes.width.w24,
                                ),
                                decoration: BoxDecoration(
                                  color: UIColors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: UIColors.black.withOpacity(0.04),
                                      blurRadius: UISizes.square.r12,
                                    ),
                                  ],
                                  borderRadius:
                                      BorderRadius.circular(UISizes.square.r12),
                                ),
                                child: Column(
                                  children: [
                                    UIText(
                                      title: "Tổng trung bình",
                                      titleSize: UISizes.font.sp14,
                                      titleColor: UIColors.text,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(height: UISizes.height.h12),
                                    UIText(
                                      title: state.averageRating
                                          .toStringAsFixed(1),
                                      titleSize: UISizes.font.sp32,
                                      titleColor: UIColors.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    SizedBox(height: UISizes.height.h12),
                                    UIText(
                                      title: "Tổng trung bình đánh giá",
                                      titleSize: UISizes.font.sp10,
                                      titleColor: UIColors.title,
                                      fontWeight: FontWeight.w400,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: UISizes.height.h16),
                        Wrap(
                          runSpacing: UISizes.height.h8,
                          children: [
                            UIText(
                              title: "Chi tiết số lượt",
                              fontWeight: FontWeight.w600,
                            ),
                            ...List.generate(5, (index) {
                              final star = 5 - index;
                              final count = state.ratingCounts
                                  .firstWhere(
                                    (count) => count.star == star,
                                    orElse: () =>
                                        ServiceComboDetailRatingCountEntity(
                                      star: star,
                                      count: 0,
                                    ),
                                  )
                                  .count;
                              final percent =
                                  maxCount == 0 ? 0.0 : count / maxCount;
                              return Row(
                                children: [
                                  UIText(title: star.toString()),
                                  SizedBox(width: UISizes.width.w8),
                                  Expanded(
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: double.maxFinite,
                                          height: UISizes.height.h8,
                                          decoration: BoxDecoration(
                                            color: UIColors.gray200,
                                            borderRadius: BorderRadius.circular(
                                              UISizes.height.h8,
                                            ),
                                          ),
                                        ),
                                        FractionallySizedBox(
                                          widthFactor: percent,
                                          child: Container(
                                            height: UISizes.height.h8,
                                            decoration: BoxDecoration(
                                              color: _getColorForStar(star),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                UISizes.height.h8,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  SizedBox(
                                    width: UISizes.width.w16,
                                    child: UIText(title: count.toString()),
                                  ),
                                ],
                              );
                            }),
                          ],
                        ),
                        SizedBox(height: UISizes.height.h16),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: UIText(
                            title: "Đánh giá của khách hàng",
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: UISizes.height.h12),
                        Row(
                          children: [
                            Expanded(
                              child: UIOutlineSearchBox(
                                onSearch: (query) {
                                  _bloc.add(
                                    FetchTechnicianReviewsEvent(
                                      params: _buildMergedSearchRequest(
                                        query.trim(),
                                      ),
                                    ),
                                  );
                                },
                                onReset: () {
                                  _bloc.add(
                                    FetchInitalTechnicianReviewsEvent()
                                  );
                                },
                              ),
                            ),
                            SizedBox(width: UISizes.width.w12),
                            UIIconButton(
                              onPressed: _openFilter,
                              child: SvgPicture.asset(UISvgs.filterSvg),
                            ),
                          ],
                        ),
                        SizedBox(height: UISizes.height.h12),
                      ],
                    ),
                  ),
                ),

                if (state.reviews.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: UIText(
                        title: "Không có bình luận nào cả",
                        titleColor: UIColors.hint,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: EdgeInsets.symmetric(
                      horizontal: UISizes.width.w16,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, idx) {
                          if (idx.isOdd) {
                            return SizedBox(height: UISizes.height.h16);
                          }
                          final itemIndex = idx ~/ 2;
                          final review = state.reviews[itemIndex];
                          return CustomerReviewItem(rating: review);
                        },
                        childCount: state.reviews.isEmpty
                            ? 0
                            : state.reviews.length * 2 - 1,
                      ),
                    ),
                  ),
                SliverToBoxAdapter(
                  child: SizedBox(height: UISizes.height.h16),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _openFilter() {
    ReviewListFilterDialog(
      bloc: _bloc,
      date: null,
      star: null,
      status: null,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onApply({DateTime? date, int? star, ResponseStatus? status}) {
    _bloc.add(
      ApplyReviewFilterEvent(
        date: date,
        star: star,
        status: status?.apiValue,
      ),
    );
  }
}

Color _getColorForStar(int star) {
  switch (star) {
    case 5:
      return UIColors.yellow500;
    case 4:
      return UIColors.green500;
    case 3:
      return UIColors.cyan500;
    case 2:
      return UIColors.orange500;
    case 1:
      return UIColors.red500;
    default:
      return UIColors.gray500;
  }
}

class CustomerReviewItem extends StatelessWidget {
  final RatingEntity rating;
  const CustomerReviewItem({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushRoute(TechnicianReviewDetailRoute(id: rating.id));
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          BorderImage.network(
            url: rating.client?.avatar,
            heightImage: UISizes.square.r40,
            widthImage: UISizes.square.r40,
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
                        title: rating.client?.username ?? '',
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
          ),
        ],
      ),
    );
  }
}
