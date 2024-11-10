import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/service/service_list_screen.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/packages/packages.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class HomePackageList extends StatelessWidget {
  final List<ComboListEntity> combos;
  final OnComboItemClick? onClicked;
  final bool isInitialLoading;

  const HomePackageList({
    super.key,
    required this.combos,
    required this.onClicked,
    required this.isInitialLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Column(
        children: [
          _buildTitle(context),
          SizedBox(height: UISizes.height.h12),
          Visibility(
            visible: isInitialLoading,
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemBuilder: (_, idx) {
                return LoadingSkeleton(
                  height: UISizes.height.h96,
                  width: double.infinity,
                  borderRadius: UISizes.square.r16,
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.square.r12);
              },
              itemCount: 3,
            ),
          ),
          Visibility(
            visible: !isInitialLoading && combos.isNotEmpty,
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemBuilder: (_, idx) {
                return UIPackageItem(
                  entity: combos.elementAt(idx),
                  onClicked: onClicked,
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.square.r12);
              },
              itemCount: combos.length,
            ),
          ),
          Visibility(
            visible: !isInitialLoading && combos.isEmpty,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
              alignment: Alignment.center,
              child: UIText(
                title: "Rất tiếc, hiện không có dữ liệu nào phù hợp.",
                titleColor: UIColors.text,
                titleSize: UISizes.font.sp14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UIText(
          title: "Combo tháng",
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        GestureDetector(
          onTap: () {
            context.router.navigate(ServiceListRoute(
              type: ServiceListTypeEnum.combo.value,
            ));
          },
          child: UIText(
            title: context.viewAll,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w500,
            titleColor: UIColors.primary,
          ),
        ),
      ],
    );
  }
}
