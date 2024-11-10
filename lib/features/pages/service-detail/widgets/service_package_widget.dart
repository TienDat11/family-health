import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_package_item.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/log_utils.dart';

typedef OnPackageServiceItemClick = void Function(String id);

class ServicePackageWidget extends StatelessWidget {
  final OnPackageServiceItemClick? onItemSelect;
  final List<PackageServiceEntity> selectedPackages;

  const ServicePackageWidget({
    super.key,
    this.onItemSelect,
    this.selectedPackages = const [],
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<ServiceDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    final entity = context.select<ServiceDetailBloc, ServiceEntity?>(
      (b) => b.state.entity,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title: context.priceList,
          titleColor: UIColors.text,
          fontWeight: FontWeight.w700,
          titleSize: UISizes.font.sp16,
        ),
        SizedBox(height: UISizes.height.h12),
        _buildContentList(entity, isInitialLoading),
      ],
    );
  }

  Widget _buildContentList(ServiceEntity? entity, bool isInitialLoading) {
    if (isInitialLoading) {
      return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemBuilder: (_, idx) {
          return LoadingSkeleton(
            height: UISizes.height.h140,
            width: double.maxFinite,
            borderRadius: UISizes.square.r12,
          );
        },
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h12);
        },
        itemCount: 3,
      );
    }

    if (entity != null && entity.packages.isNotEmpty) {
      return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemBuilder: (_, idx) {
          final package = entity.packages.elementAt(idx);
          return ServicePackageItem(
            entity: package,
            isSelected: selectedPackages.map((e) {
              return e.id;
            }).contains(package.id),
            onSelect: onItemSelect,
          );
        },
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h12);
        },
        itemCount: entity.packages.length,
      );
    }

    return const SizedBox.shrink();
  }
}
