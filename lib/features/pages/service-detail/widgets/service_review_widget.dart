import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_detail_dialog_select_star.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ServiceReviewWidget extends StatelessWidget {
  final ServiceDetailBloc _bloc;

  const ServiceReviewWidget({super.key, required ServiceDetailBloc bloc})
      : _bloc = bloc;

  @override
  Widget build(BuildContext context) {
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
                  title: context.numOfReviews(50),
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
                    )..initialize(context: context)..show();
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
        const CustomerReviewItem(),
        SizedBox(height: UISizes.height.h12),
        const CustomerReviewItem(),
        SizedBox(height: UISizes.height.h12),
        const CustomerReviewItem(),
        SizedBox(height: UISizes.height.h12),
        Row(
          children: [
            UIText(
              title: context.seeMoreComments,
              titleColor: UIColors.primaryColor,
              fontWeight: FontWeight.w400,
              titleSize: UISizes.font.sp14,
            ),
            SizedBox(width: UISizes.width.w4),
            RotatedBox(
              quarterTurns: 1,
              child: SvgPicture.asset(UISvgs.arrowRightSvg),
            ),
          ],
        ),
      ],
    );
  }
}

class CustomerReviewItem extends StatelessWidget {
  const CustomerReviewItem({super.key});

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
            imageUrl:
            "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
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
                      title: "Jennie Dang",
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                  ),
                  UIText(
                    title: "30/06/2024",
                    titleColor: UIColors.packageTime,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp12,
                  ),
                ],
              ),
              SizedBox(height: UISizes.height.h4),
              Row(children: [
                SvgPicture.asset(UISvgs.starSvg),
                SvgPicture.asset(UISvgs.starSvg),
                SvgPicture.asset(UISvgs.starSvg),
                SvgPicture.asset(UISvgs.starSvg),
                SvgPicture.asset(UISvgs.starSvg),
              ]),
              SizedBox(height: UISizes.height.h12),
              UIText(
                title: "pencilAssetEditor",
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
