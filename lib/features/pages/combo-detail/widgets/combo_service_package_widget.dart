import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/combo-detail/bloc/combo_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ComboServicePackageWidget extends StatelessWidget {
  const ComboServicePackageWidget({
    super.key,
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
                title: context.servicesInPackage,
                titleColor: UIColors.text,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp16,
              ),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        _buildContentList(context, isInitialLoading: isInitialLoading),
      ],
    );
  }

  Widget _buildContentList(
    BuildContext context, {
    required bool isInitialLoading,
  }) {
    if (isInitialLoading) {
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h8);
        },
        itemBuilder: (_, idx) {
          if (idx % 2 == 1) {
            return LoadingSkeleton(
              height: UISizes.height.h204,
              width: double.maxFinite,
              borderRadius: UISizes.square.r12,
            );
          }
          return Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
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

    final entity = context.select<ComboDetailBloc, ComboEntity?>(
      (b) => b.state.entity,
    );

    final selectedPackage =
        context.select<ComboDetailBloc, PackageComboEntity?>(
      (b) => b.state.selectedPackage,
    );

    final List<PackageComboEntity> packages = entity?.packages ?? [];

    if (entity == null || packages.isEmpty) {
      return Container(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
        alignment: Alignment.center,
        child: UIText(
          title: context.sorryNoMatchingDataAvailable,
          titleColor: UIColors.text,
          titleSize: UISizes.font.sp14,
        ),
      );
    }

    if (packages.isNotEmpty) {
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h8);
        },
        itemBuilder: (_, idx) {
          final firstEntity = packages.elementAt(idx * 2);

          if ((idx * 2 + 1) == packages.length) {
            return ComboPackageItem(
              package: firstEntity,
              selectedPackage: selectedPackage,
              onSelected: (e) => onSelected(context, entity: e),
            );
          }

          final secondEntity = packages.elementAt(idx * 2 + 1);
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: ComboPackageItem(
                  package: firstEntity,
                  selectedPackage: selectedPackage,
                  onSelected: (e) => onSelected(context, entity: e),
                ),
              ),
              SizedBox(width: UISizes.width.w8),
              Flexible(
                child: ComboPackageItem(
                  package: secondEntity,
                  selectedPackage: selectedPackage,
                  onSelected: (e) => onSelected(context, entity: e),
                ),
              ),
            ],
          );
        },
        itemCount: packages.length ~/ 2 + (packages.length % 2),
      );
    }

    return const SizedBox.shrink();
  }

  void onSelected(
    BuildContext context, {
    required PackageComboEntity entity,
  }) {
    context.read<ComboDetailBloc>().add(SelectedPackageEvent(entity: entity));
  }
}

class ComboPackageItem extends StatelessWidget {
  final PackageComboEntity package;
  final PackageComboEntity? selectedPackage;
  final Function(PackageComboEntity)? onSelected;

  const ComboPackageItem({
    super.key,
    required this.package,
    this.selectedPackage,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final service = package.service;
    final title = service?.title ?? package.title;
    final thumbnail = service?.thumbnail ?? package.thumbnail;

    return GestureDetector(
      onTap: () {
        onSelected?.call(package);
      },
      child: Container(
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
          border: Border.all(
            color: (selectedPackage?.id == package.id)
                ? UIColors.primary
                : UIColors.white,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BorderImage.network(
              url: thumbnail,
              borderRadius: UISizes.square.r8,
              heightImage: UISizes.square.r154,
              widthImage: double.infinity,
            ),
            SizedBox(height: UISizes.height.h12),
            UIText(
              title: title.toUpperCase(),
              titleColor: UIColors.text,
              fontWeight: FontWeight.w600,
              titleSize: UISizes.font.sp14,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
