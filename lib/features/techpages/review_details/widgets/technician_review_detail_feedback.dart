import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/features/techpages/review_details/bloc/technician_review_detail_bloc.dart';

class TechnicianReviewDetailFeedback extends StatefulWidget {
  final RatingDetailEntity rating;
  final TechnicianReviewDetailBloc bloc;

  const TechnicianReviewDetailFeedback({
    super.key,
    required this.rating,
    required this.bloc,
  });

  @override
  State<TechnicianReviewDetailFeedback> createState() => _TechnicianReviewDetailFeedbackState();
}

class _TechnicianReviewDetailFeedbackState extends State<TechnicianReviewDetailFeedback> {
  late TextEditingController _feedbackController;

  @override
  void initState() {
    super.initState();
    _feedbackController = TextEditingController();
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: widget.bloc,
      child: BlocListener<TechnicianReviewDetailBloc, TechnicianReviewDetailState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.successMessage!)));
            Future.delayed(Duration(seconds: 2), () => Navigator.pop(context));
          }
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Chi tiết đánh giá'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomerReviewItem(rating: widget.rating),
                const SizedBox(height: 16),
                UIText(
                  title: 'Phản hồi',
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                const SizedBox(height: 8),
                UITextArea(
                  controller: _feedbackController,
                  keyboardType: TextInputType.multiline,
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: UIFullFillButton(
              onPressed: () {
                final content = _feedbackController.text;
                if (content.isNotEmpty) {
                  widget.bloc.add(SubmitTechnicianReviewFeedbackEvent(content));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Nội dung không được để trống')));
                }
              },
              isFullWidth: true,
              backgroundColor: UIColors.splashGradientTop,
              child: UIText(
                title: 'Gửi',
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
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
        Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          clipBehavior: Clip.hardEdge,
          child: CachedNetworkImage(
            imageUrl: rating.clientId?.avatar ?? '',
            height: UISizes.square.r40,
            width: UISizes.square.r40,
            fit: BoxFit.cover,
          ),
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
                      title: rating.clientId!.username ?? '',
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
