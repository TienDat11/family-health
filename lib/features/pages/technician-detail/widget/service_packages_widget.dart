import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_package_item.dart';
import 'package:glasses/features/pages/technician-detail/bloc/technician_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/ui_radio_button.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/log_utils.dart';

typedef OnPackageServiceItemClick = void Function(String id);

class ServicePackagesWidget extends StatelessWidget {
  final TechnicianDetailBloc bloc;
  final List<PackageServiceEntity> selectedPackages;

  const ServicePackagesWidget({
    super.key,
    required this.bloc,
    this.selectedPackages = const [],
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<TechnicianDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    final packages =
        context.select<TechnicianDetailBloc, List<PackageServiceEntity>>(
      (b) => b.state.services,
    );

    final selectedPackages =
        context.select<TechnicianDetailBloc, List<PackageServiceEntity>>(
      (b) => b.state.selectedPackages,
    );

    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.services,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w700,
                  titleSize: UISizes.font.sp16,
                ),
              ),
              SvgPicture.asset(
                UISvgs.arrowLeftSvg,
                height: UISizes.square.r24,
                width: UISizes.square.r24,
                colorFilter: ColorFilter.mode(
                  UIColors.primary,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: UISizes.width.w8),
              SvgPicture.asset(
                UISvgs.arrowRightSvg,
                height: UISizes.square.r24,
                width: UISizes.square.r24,
                colorFilter: ColorFilter.mode(
                  UIColors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          _buildContentList(packages, selectedPackages, isInitialLoading),
        ],
      ),
    );
  }

  Widget _buildContentList(List<PackageServiceEntity> packages,
      List<PackageServiceEntity> selectedServices, bool isInitialLoading) {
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

    if (packages.isNotEmpty) {
      return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemBuilder: (_, idx) {
          final package = packages.elementAt(idx);
          return ServicePackageItem(
            entity: package,
            isSelected: selectedServices.map((e) => e.id).contains(package.id),
            onSelect: (String id) {
              LogUtils.d("onSelect:: $id");
              bloc.add(OnPackageSelectedEvent(id: id));
            },
          );
        },
        separatorBuilder: (_, __) {
          return SizedBox(height: UISizes.height.h12);
        },
        itemCount: packages.length,
      );
    }

    return const SizedBox.shrink();
  }
}
