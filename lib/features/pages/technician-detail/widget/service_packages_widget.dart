import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_package_item.dart';
import 'package:glasses/features/pages/technician-detail/bloc/technician_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ServicePackagesWidget extends StatefulWidget {
  final TechnicianDetailBloc bloc;
  final List<PackageServiceEntity> selectedPackages;

  const ServicePackagesWidget({
    super.key,
    required this.bloc,
    this.selectedPackages = const [],
  });

  @override
  State<ServicePackagesWidget> createState() => _ServicePackagesWidgetState();
}

class _ServicePackagesWidgetState extends State<ServicePackagesWidget> {
  String? _selectedId;

  @override
  void initState() {
    super.initState();
    final pre = widget.bloc.state.selectedPackages;
    if (pre.isNotEmpty) _selectedId = pre.first.id;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TechnicianDetailBloc, TechnicianDetailState>(
      bloc: widget.bloc,
      listenWhen: (prev, curr) =>
      prev.selectedPackages != curr.selectedPackages,
      listener: (_, s) {
        if (s.selectedPackages.isNotEmpty) {
          final firstId = s.selectedPackages.first.id;
          if (firstId != _selectedId) {
            setState(() => _selectedId = firstId);
          }
        } else if (_selectedId != null) {
          setState(() => _selectedId = null);
        }
      },
      child: Container(
        decoration: BoxDecoration(color: UIColors.white),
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
                  colorFilter: ColorFilter.mode(UIColors.primary, BlendMode.srcIn),
                ),
                SizedBox(width: UISizes.width.w8),
                SvgPicture.asset(
                  UISvgs.arrowRightSvg,
                  height: UISizes.square.r24,
                  width: UISizes.square.r24,
                  colorFilter: ColorFilter.mode(UIColors.primary, BlendMode.srcIn),
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h12),

            // Loading skeleton
            BlocSelector<TechnicianDetailBloc, TechnicianDetailState, bool>(
              bloc: widget.bloc,
              selector: (s) => s.isInitialLoading,
              builder: (_, isLoading) {
                if (isLoading) {
                  return ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemBuilder: (_, __) => LoadingSkeleton(
                      height: UISizes.height.h140,
                      width: double.maxFinite,
                      borderRadius: UISizes.square.r12,
                    ),
                    separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h12),
                    itemCount: 3,
                  );
                }
                return _buildList();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList() {
    return BlocSelector<TechnicianDetailBloc, TechnicianDetailState,
        List<PackageServiceEntity>>(
      bloc: widget.bloc,
      selector: (s) => s.services,
      builder: (_, packages) {
        if (packages.isEmpty) return SizedBox.shrink();

        return ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (_, idx) {
            final package = packages[idx];
            final isSelected = package.id == _selectedId;

            return ServicePackageItem(
              entity: package,
              isSelected: isSelected,
              onSelect: (String id) {
                LogUtils.d("onSelect:: $id");
                if (_selectedId == id) return;
                final prev = _selectedId;
                setState(() => _selectedId = id);
                if (prev != null) {
                  widget.bloc.add(OnPackageSelectedEvent(id: prev));
                }
                widget.bloc.add(OnPackageSelectedEvent(id: id));
              },
            );
          },
          separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h12),
          itemCount: packages.length,
        );
      },
    );
  }
}
