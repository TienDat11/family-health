import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/review_details/bloc/technician_review_detail_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/techpages/review_details/widgets/technician_response_list_widget.dart';
import 'package:glasses/features/techpages/review_details/widgets/technician_review_detail_feedback.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/carts/ui_cart_combo_service_item.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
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
            OrderEntity? entity = review.orderId;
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
                        title: review.clientId!.username,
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
                        title: getGenderDisplay(review.clientId?.gender),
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
                        title:
                            review.clientId!.country ?? 'Chưa có thông tin này',
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  UIText(
                    title: "Thông tin gói dịch vụ",
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp16,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    runSpacing: UISizes.square.r16,
                    children: [
                      ...?entity?.services?.map((service) => UIOrderPackageItem(
                            entity: service,
                          )),
                      if (entity?.combo != null)
                        UiCartComboServiceItem(
                          entity: entity!.combo!,
                          cartItem: entity.comboPackage,
                        ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  UIText(
                    title: "Đánh gíá",
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.primaryColor,
                    titleSize: UISizes.font.sp16,
                  ),
                  const SizedBox(height: 12),
                  CustomerReviewItem(
                    rating: review,
                  ),
                  Column(
                    children: (review.packageId?.packages ?? []).map((item) {
                      return TechnicianResponseListWidget(entity: item);
                    }).toList(),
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

  String getGenderDisplay(String? gender) {
    switch (gender?.toLowerCase()) {
      case 'male':
        return 'Nam giới';
      case 'female':
        return 'Nữ giới';
      default:
        return 'Giới tính khác';
    }
  }
}

class CustomerReviewItem extends StatelessWidget {
  final RatingDetailEntity rating;
  const CustomerReviewItem({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        BorderImage.network(
          url: rating.clientId?.avatar,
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
                      title: rating.clientId!.username,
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
    );
  }
}
