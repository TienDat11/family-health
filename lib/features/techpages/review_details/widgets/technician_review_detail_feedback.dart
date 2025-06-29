import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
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
  State<TechnicianReviewDetailFeedback> createState() =>
      _TechnicianReviewDetailFeedbackState();
}

class _TechnicianReviewDetailFeedbackState
    extends State<TechnicianReviewDetailFeedback> {
  TextEditingController? _feedbackController;

  @override
  void initState() {
    super.initState();
    _feedbackController = TextEditingController();
  }

  @override
  void dispose() {
    _feedbackController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: widget.bloc,
      header: const BackTitleHeader(title: 'Chi tiết đánh giá'),
      body: BlocListener<TechnicianReviewDetailBloc, TechnicianReviewDetailState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: UIText(title: state.successMessage!)),
            );
            Future.delayed(const Duration(seconds: 2), () => Navigator.pop(context));
          }
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: UIText(title: state.errorMessage!)),
            );
          }
        },
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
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
            ),
            SafeArea(
              child: Container(
                padding: const EdgeInsets.all(16.0),
                color: UIColors.white,
                child: UIFullFillButton(
                  onPressed: () {
                    final content = _feedbackController?.text ?? '';
                    if (content.isNotEmpty) {
                      widget.bloc.add(SubmitTechnicianReviewFeedbackEvent(content));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: UIText(title: 'Nội dung không được để trống')),
                      );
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
          ],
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
      children: [
        BorderImage.network(
          url: rating.clientId?.avatar,
          heightImage: UISizes.square.r40,
          widthImage: UISizes.square.r40,
          borderRadius: UISizes.square.r20,
        ),
        const SizedBox(width: 12),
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
              const SizedBox(height: 4),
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
              const SizedBox(height: 12),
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
