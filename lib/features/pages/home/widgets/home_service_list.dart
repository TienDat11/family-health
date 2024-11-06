import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/service/service_list_screen.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class HomeServiceList extends StatelessWidget {
  final bool isInitialLoading;
  final List<ServiceListRowEntity> entities;
  final OnServiceItemClick? onClicked;

  const HomeServiceList({
    super.key,
    this.onClicked,
    required this.entities,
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
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (_, idx) {
                if (idx % 3 == 2) {
                  return LoadingSkeleton(
                    height: UISizes.height.h196,
                    width: double.infinity,
                    borderRadius: UISizes.square.r16,
                  );
                }
                return Row(children: [
                  Flexible(
                    child: LoadingSkeleton(
                      height: UISizes.height.h196,
                      width: double.infinity,
                      borderRadius: UISizes.square.r16,
                    ),
                  ),
                  SizedBox(width: UISizes.width.w12),
                  Flexible(
                    child: LoadingSkeleton(
                      height: UISizes.height.h196,
                      width: double.infinity,
                      borderRadius: UISizes.square.r16,
                    ),
                  ),
                ]);
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.height.h12);
              },
              itemCount: 3,
            ),
          ),
          Visibility(
            visible: !isInitialLoading && entities.isNotEmpty,
            child: ListView.separated(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (_, idx) {
                if (entities.elementAt(idx).type == ServiceListType.full) {
                  return UIServiceItem.full(
                    onClicked: onClicked,
                    entity: entities.elementAt(idx).first,
                  );
                }

                return Row(children: [
                  Flexible(
                    child: UIServiceItem.half(
                      onClicked: onClicked,
                      entity: entities.elementAt(idx).first,
                    ),
                  ),
                  SizedBox(width: UISizes.width.w12),
                  Flexible(
                    child: UIServiceItem.half(
                      onClicked: onClicked,
                      entity: entities.elementAt(idx).second!,
                    ),
                  ),
                ]);
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.height.h12);
              },
              itemCount: entities.length,
            ),
          ),
          Visibility(
            visible: !isInitialLoading && entities.isEmpty,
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
          title: context.service,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        GestureDetector(
          onTap: () {
            context.router.navigate(ServiceListRoute(
              type: ServiceListTypeEnum.package.value,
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
