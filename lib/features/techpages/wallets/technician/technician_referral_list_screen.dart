import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_with_actions_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class TechnicianReferralListScreen extends StatefulWidget {
  const TechnicianReferralListScreen({super.key});

  @override
  State<TechnicianReferralListScreen> createState() =>
      _TechnicianReferralListScreenState();
}

class _TechnicianReferralListScreenState
    extends State<TechnicianReferralListScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleWithActionsHeader(
        title: context.technicianReferralList,
        actions: buildHeaderActions(),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(
          vertical: UISizes.height.h16,
          horizontal: UISizes.width.w16,
        ),
        itemBuilder: (_, idx) {
          return _buildTechnicianItem(
            onPressed: onTechnicianItemPressed,
          );
        },
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h16);
        },
        itemCount: 10,
      ),
    );
  }

  void onTechnicianItemPressed() {
    context.router.push(TechnicianReferralDetailRoute(id: "id"));
  }

  Widget _buildTechnicianItem({
    VoidCallback? onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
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
                        title: context.statusL,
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
      ),
    );
  }

  List<Widget> buildHeaderActions() {
    return [
      Container(
        height: UISizes.square.r40,
        width: UISizes.square.r40,
        padding: EdgeInsets.all(UISizes.square.r8),
        child: SvgPicture.asset(
          UISvgs.filterSvg,
          colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
        ),
      ),
    ];
  }
}
