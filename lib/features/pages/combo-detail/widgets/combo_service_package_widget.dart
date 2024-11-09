import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/combo-detail/bloc/combo_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class ComboServicePackageWidget extends StatelessWidget {
  final ServiceEntity? entity;

  const ComboServicePackageWidget({
    super.key,
    this.entity,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<ComboDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: UIText(
                title: "Dịch vụ trong gói",
                titleColor: UIColors.text,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp16,
              ),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        _buildContentList(isInitialLoading),
      ],
    );
  }

  Widget _buildContentList(bool isInitialLoading) {
    if (isInitialLoading) {
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h8);
        },
        itemBuilder: (_, idx) {
          // last row item
          if (idx % 2 == 1) {
            return LoadingSkeleton(
              height: UISizes.height.h204,
              width: double.maxFinite,
              borderRadius: UISizes.square.r12,
            );
          }

          // row item
          return Row(
            children: [
              Flexible(
                child: LoadingSkeleton(
                  height: UISizes.height.h204,
                  width: double.maxFinite,
                  borderRadius: UISizes.square.r12,
                ),
              ),
              SizedBox(width: UISizes.width.w8),
              Flexible(
                child: LoadingSkeleton(
                  height: UISizes.height.h204,
                  width: double.maxFinite,
                  borderRadius: UISizes.square.r12,
                ),
              ),
            ],
          );
        },
        itemCount: 3,
      );
    }
    if (entity == null || entity!.packages.isEmpty) {
      return Container(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
        alignment: Alignment.center,
        child: UIText(
          title: "Rất tiếc, hiện không có dữ liệu nào phù hợp.",
          titleColor: UIColors.text,
          titleSize: UISizes.font.sp14,
        ),
      );
    }

    if (entity != null && entity!.packages.isNotEmpty) {
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h8);
        },
        itemBuilder: (_, idx) {
          final firstEntity = entity!.packages.elementAt(idx * 2);

          // last row item
          if ((idx * 2 + 1) == entity!.packages.length) {
            return ComboPackageItem(package: firstEntity);
          }

          final secondEntity = entity!.packages.elementAt(idx * 2 + 1);
          // row item
          return Row(
            children: [
              Flexible(child: ComboPackageItem(package: firstEntity)),
              SizedBox(width: UISizes.width.w8),
              Flexible(child: ComboPackageItem(package: secondEntity)),
            ],
          );
        },
        itemCount: entity!.packages.length ~/ 2 + (entity!.packages.length % 2),
      );
    }

    return const SizedBox.shrink();
  }
}

class ComboPackageItem extends StatelessWidget {
  final PackageServiceEntity package;

  const ComboPackageItem({
    super.key,
    required this.package,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r8),
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r8),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          )
        ],
        border: Border.all(color: UIColors.white),
      ),
      height: UISizes.height.h204,
      child: Column(
        children: [
          BorderImage.network(
            url: package.thumbnail,
            borderRadius: UISizes.square.r8,
            heightImage: UISizes.square.r154,
            widthImage: double.infinity,
          ),
          SizedBox(height: UISizes.height.h12),
          UIText(
            title: package.title.toUpperCase(),
            titleColor: UIColors.text,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
          SizedBox(width: UISizes.width.w12),
        ],
      ),
    );
  }
}
