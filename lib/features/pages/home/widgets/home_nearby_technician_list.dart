import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/features/widgets/technicians/technicians.dart';

class HomeNearbyTechnicianList extends StatelessWidget {
  final VoidCallback? onViewAll;
  final VoidCallback? onAddressChanged;
  final Function(String routeId)? onItemPressed;
  final List<dynamic> entities;
  final bool isInitialLoading;

  const HomeNearbyTechnicianList({
    super.key,
    this.onAddressChanged,
    this.onViewAll,
    this.onItemPressed,
    this.entities = const [],
    required this.isInitialLoading,
  });

  @override
  Widget build(BuildContext context) {
    final addressText = context.select<HomeBloc, String?>(
      (bloc) =>
          bloc.state.currentAddressText ?? bloc.state.defaultAddress?.address,
    );
    final currentLat =
        context.select<HomeBloc, double?>((b) => b.state.currentLat);
    final currentLon =
        context.select<HomeBloc, double?>((b) => b.state.currentLon);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          child: Column(
            children: [
              _buildTitle(context),
              SizedBox(height: UISizes.height.h4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: UIText(
                      title: (addressText?.isNotEmpty ?? false)
                          ? addressText!
                          : context.address120NguyenVanLinhHaiChauDaNang,
                      titleColor: UIColors.title,
                      titleSize: UISizes.font.sp12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  SizedBox(width: UISizes.width.w8),
                  GestureDetector(
                    onTap: () {
                      final text = addressText ?? '';
                      context.read<HomeBloc>().add(UpdateCurrentAddressEvent(
                            fullAddressText: text,
                            setAsDefault: false,
                            lat: currentLat,
                            lon: currentLon,
                          ));
                    },
                    child:
                        Icon(Icons.refresh, size: 30, color: UIColors.primary),
                  ),
                  SizedBox(width: UISizes.width.w12),
                  GestureDetector(
                    onTap: onAddressChanged,
                    child: SizedBox(
                      width: UISizes.square.r24,
                      height: UISizes.square.r24,
                      child: SvgPicture.asset(
                        UISvgs.editSvg,
                        colorFilter: ColorFilter.mode(
                            UIColors.primary, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: UISizes.height.h12),
        _buildContent(context),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    final technicianFavoriteStatus =
        context.select<HomeBloc, Map<String, bool>>(
      (bloc) => bloc.state.technicianFavoriteStatus,
    );

    if (isInitialLoading) {
      return SizedBox(
        height: UISizes.height.h190,
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, __) => SizedBox(
            width: UISizes.width.w174,
            child: LoadingSkeleton(
              height: UISizes.height.h190,
              width: double.maxFinite,
              borderRadius: UISizes.square.r16,
            ),
          ),
          separatorBuilder: (_, __) => SizedBox(width: UISizes.width.w12),
          itemCount: 3,
        ),
      );
    }

    if (entities.isNotEmpty) {
      return SizedBox(
        height: UISizes.height.h190,
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, idx) {
            final raw = entities.elementAt(idx);
            final TechnicianEntity tech =
                raw is ExpertiseTechnicianDistanceEntity
                    ? raw.technician
                    : raw as TechnicianEntity;
            final String? distanceString =
                raw is ExpertiseTechnicianDistanceEntity
                    ? raw.distanceString
                    : null;
            final String routeId =
                raw is ExpertiseTechnicianDistanceEntity ? raw.id : tech.id;
            final String favKey =
                raw is ExpertiseTechnicianDistanceEntity ? raw.id : tech.id;
            final bool isFavorite =
                technicianFavoriteStatus[favKey] ?? (tech.isFavorite);

            final int averageStar = tech.averageStar;
            final int totalComment =
            raw is ExpertiseTechnicianDistanceEntity ? raw.totalComment : 0;
            return SizedBox(
              width: UISizes.width.w174,
              child: UITechnicianHalfItem(
                entity: tech,
                distanceString: distanceString,
                isFavorite: isFavorite,
                onDetailPressed: () => onItemPressed?.call(routeId),
                onSelectedPressed: (_) => onItemPressed?.call(routeId),
                averageStar: averageStar,
                totalComment: totalComment,
                isSelected: false,
              ),
            );
          },
          separatorBuilder: (_, __) => SizedBox(width: UISizes.width.w12),
          itemCount: entities.length,
        ),
      );
    }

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

  Widget _buildTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UIText(
          title: context.techniciansNearYou,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        GestureDetector(
          onTap: onViewAll,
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
