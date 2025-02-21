import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class TechnicianReferralDetailScreen extends StatefulWidget {
  final String id;

  const TechnicianReferralDetailScreen({
    super.key,
    required this.id,
  });

  @override
  State<TechnicianReferralDetailScreen> createState() =>
      _TechnicianReferralDetailScreenState();
}

class _TechnicianReferralDetailScreenState
    extends State<TechnicianReferralDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header:  BackTitleHeader(
        title: context.technicianReferralDetails,
      ),
      body: Container(),
    );
  }

  Widget _buildTechnicianItem() {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r8),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: EdgeInsets.all(UISizes.square.r12),
      child: Row(
        children: [
          BorderImage.network(
            url: null,
            widthImage: UISizes.square.r60,
            heightImage: UISizes.square.r60,
            borderRadius: UISizes.square.r30,
          ),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    UIText(
                      title: "Nguyễn Thị Thu Hồng",
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: "(16/08/2024)",
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.italic,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h4),
                Row(
                  children: [
                    UIText(
                      title: context.expertiseL,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w300,
                      titleColor: UIColors.title,
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: context.fullBodyMassage,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h4),
                Row(
                  children: [
                    UIText(
                      title: context.status ,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w300,
                      titleColor: UIColors.title,
                      fontStyle: FontStyle.italic,
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: context.completed,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.green500,
                      fontStyle: FontStyle.italic,
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
