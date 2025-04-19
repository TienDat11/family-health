import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/features/pages/combo-detail/widgets/combo_review_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class TechnicianReviewManagementScreen extends StatefulWidget {
  const TechnicianReviewManagementScreen({super.key});

  @override
  State<TechnicianReviewManagementScreen> createState() =>
      _TechnicianReviewManagementScreenState();
}

class _TechnicianReviewManagementScreenState
    extends State<TechnicianReviewManagementScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(
        title: "Quản lý đánh giá",
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: UISizes.height.h16,
              horizontal: UISizes.width.w16,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        // onTap: onCustomerList,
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
                                title: "102",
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
                    ),
                    SizedBox(width: UISizes.width.w14),
                    Expanded(
                      child: GestureDetector(
                        // onTap: onTechnicianList,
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
                                title: "4.0",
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
                    ),
                  ],
                ),
                //
                SizedBox(height: UISizes.height.h16),
                Wrap(
                  runSpacing: UISizes.height.h8,
                  children: [
                    UIText(
                      title: "Chi tiết số lượt",
                      fontWeight: FontWeight.w600,
                    ),
                    Row(
                      children: [
                        UIText(title: "5"),
                        SizedBox(width: UISizes.width.w8),
                        Expanded(
                          child: Container(
                            width: double.maxFinite,
                            height: UISizes.height.h8,
                            decoration: BoxDecoration(
                              color: UIColors.yellow500,
                              borderRadius:
                                  BorderRadius.circular(UISizes.height.h8),
                            ),
                          ),
                        ),
                        SizedBox(width: UISizes.width.w8),
                        UIText(title: "45"),
                      ],
                    ),
                    Row(
                      children: [
                        UIText(title: "5"),
                        SizedBox(width: UISizes.width.w8),
                        Expanded(
                          child: Container(
                            width: double.maxFinite,
                            height: UISizes.height.h8,
                            decoration: BoxDecoration(
                              color: UIColors.green500,
                              borderRadius:
                                  BorderRadius.circular(UISizes.height.h8),
                            ),
                          ),
                        ),
                        SizedBox(width: UISizes.width.w8),
                        UIText(title: "45"),
                      ],
                    ),
                    Row(
                      children: [
                        UIText(title: "5"),
                        SizedBox(width: UISizes.width.w8),
                        Expanded(
                          child: Container(
                            width: double.maxFinite,
                            height: UISizes.height.h8,
                            decoration: BoxDecoration(
                              color: UIColors.cyan500,
                              borderRadius:
                                  BorderRadius.circular(UISizes.height.h8),
                            ),
                          ),
                        ),
                        SizedBox(width: UISizes.width.w8),
                        UIText(title: "45"),
                      ],
                    ),
                    Row(
                      children: [
                        UIText(title: "5"),
                        SizedBox(width: UISizes.width.w8),
                        Expanded(
                          child: Container(
                            width: double.maxFinite,
                            height: UISizes.height.h8,
                            decoration: BoxDecoration(
                              color: UIColors.orange500,
                              borderRadius:
                                  BorderRadius.circular(UISizes.height.h8),
                            ),
                          ),
                        ),
                        SizedBox(width: UISizes.width.w8),
                        UIText(title: "45"),
                      ],
                    ),
                    Row(
                      children: [
                        UIText(title: "5"),
                        SizedBox(width: UISizes.width.w8),
                        Expanded(
                          child: Container(
                            width: double.maxFinite,
                            height: UISizes.height.h8,
                            decoration: BoxDecoration(
                              color: UIColors.red500,
                              borderRadius:
                                  BorderRadius.circular(UISizes.height.h8),
                            ),
                          ),
                        ),
                        SizedBox(width: UISizes.width.w8),
                        UIText(title: "45"),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
          //
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(
                    title: "Đánh giá của khách hàng",
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: UISizes.height.h12),
                  Row(
                    children: [
                      Expanded(
                        child: UIOutlineSearchBox(
                          onSearch: () {},
                        ),
                      ),
                      SizedBox(width: UISizes.width.w12),
                      UIIconButton(
                        child: SvgPicture.asset(UISvgs.filterSvg),
                      ),
                    ],
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(
                        vertical: UISizes.height.h16,
                      ),
                      separatorBuilder: (_, __) {
                        return SizedBox(height: UISizes.height.h16);
                      },
                      itemBuilder: (_, idx) {
                        return CustomerReviewItem(
                          rating: RatingEntity.mockup(),
                        );
                      },
                      itemCount: 10,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
