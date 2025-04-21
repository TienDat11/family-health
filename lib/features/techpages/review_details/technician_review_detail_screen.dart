import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/techpages/review_details/bloc/technician_review_detail_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/techpages/review_details/widgets/technician_response_list_widget.dart';
import 'package:glasses/features/techpages/review_details/widgets/technician_review_detail_feedback.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/log_utils.dart';

@RoutePage()
class TechnicianReviewDetailScreen extends StatefulWidget {
  final String id;
  const TechnicianReviewDetailScreen(
      {super.key, @PathParam('id') required this.id});

  @override
  State<TechnicianReviewDetailScreen> createState() =>
      _TechnicianReviewDetailScreenState();
}

class _TechnicianReviewDetailScreenState
    extends State<TechnicianReviewDetailScreen> {
  late final TechnicianReviewDetailBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<TechnicianReviewDetailBloc>();
    _bloc.add(FetchTechnicianReviewDetailEvent(widget.id));
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child:
          BlocBuilder<TechnicianReviewDetailBloc, TechnicianReviewDetailState>(
        builder: (context, state) {
          Widget bodyContent;
          if (state.isInitialLoading) {
            bodyContent = const Center(child: CircularProgressIndicator());
          } else if (state.errorMessage != null) {
            bodyContent = Center(child: Text(state.errorMessage!));
          } else if (state.review != null) {
            final review = state.review!;
            bodyContent = SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 0),
                  UIText(
                    title: "Thông tin khách hàng",
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp16,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UIText(
                        title: 'Mã khách hàng',
                        titleColor: UIColors.title,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                      ),
                      UIText(
                        title: review.code,
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UIText(
                        title: 'Tên khách hàng',
                        titleColor: UIColors.title,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                      ),
                      UIText(
                        title: review.client.username,
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UIText(
                        title: 'Giới tính',
                        titleColor: UIColors.title,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                      ),
                      UIText(
                        title: review.client.gender ?? 'N/A',
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UIText(
                        title: 'Quốc gia',
                        titleColor: UIColors.title,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                      ),
                      UIText(
                        title: review.client.country ?? 'Chưa có thông tin này',
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  UIText(
                    title: "Đánh giá",
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp16,
                  ),
                  const SizedBox(height: 12),
                  UIText(
                    title: "Thông tin gói dịch vụ",
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp16,
                  ),
                  const SizedBox(height: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: review.package.packages
                        .map((item) =>
                            TechnicianResponseListWidget(entity: item))
                        .toList(),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            );
          } else {
            bodyContent =
                const Center(child: UIText(title: 'Không có dữ liệu'));
          }

          return Scaffold(
            appBar: AppBar(title: const Text('Chi tiết đánh giá')),
            body: bodyContent,
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: BlocBuilder<TechnicianReviewDetailBloc,
                  TechnicianReviewDetailState>(
                builder: (context, state) {
                  final rating = state.review;
                  return UIFullFillButton(
                    onPressed: rating != null
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TechnicianReviewDetailFeedback(
                                  rating: rating,
                                  bloc: _bloc,
                                ),
                              ),
                            );
                          }
                        : null,
                    isFullWidth: true,
                    backgroundColor: UIColors.splashGradientTop,
                    child: UIText(
                      title: 'Phản hồi',
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
