import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/techpages/review_details/bloc/technician_review_detail_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/techpages/review_details/widgets/technician_response_list_widget.dart';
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
      child: Scaffold(
        appBar: AppBar(title: Text('Chi tiết đánh giá')),
        body: BlocBuilder<TechnicianReviewDetailBloc, TechnicianReviewDetailState>(
          builder: (context, state) {
            if (state.isInitialLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.errorMessage != null) {
              return Center(child: Text(state.errorMessage!));
            } else if (state.review != null) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                          title: state.review!.code,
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
                          title: state.review!.client.username,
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
                          title: state.review!.client.gender ?? 'N/A',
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
                          title: state.review!.client.country ?? 'Chưa có thông tin này',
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
                      children: state.review!.package.packages.map((item) {
                        return TechnicianResponseListWidget(entity: item);
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              );
            } else {
              return const Center(child: UIText(title: 'Không có dữ liệu'));
            }
          },
        ),
      ),
    );
  }
}
