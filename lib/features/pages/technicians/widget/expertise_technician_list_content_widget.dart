import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';
import 'package:glasses/features/pages/technicians/bloc/technician_list_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/features/widgets/technicians/technicians.dart';

class ExpertiseTechnicianListContentWidget extends StatelessWidget {
  final RefreshCallback? onRefresh;
  final Function(ExpertiseTechnicianEntity)? onItemPressed;

  const ExpertiseTechnicianListContentWidget({
    super.key,
    this.onRefresh,
    this.onItemPressed,
  });

  Future<void> _onRefresh() async {
    await onRefresh?.call();
  }

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<ExpertiseTechnicianListBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.9,
          crossAxisSpacing: UISizes.width.w16,
          mainAxisSpacing: UISizes.height.h16,
        ),
        padding: EdgeInsets.all(UISizes.square.r16),
        itemBuilder: (_, idx) {
          return LoadingSkeleton(
            height: double.maxFinite,
            width: double.maxFinite,
            borderRadius: UISizes.square.r12,
          );
        },
        itemCount: 10,
      );
    }

    final entities = context
        .select<ExpertiseTechnicianListBloc, List<dynamic>>( // sửa selector về List<dynamic>
      (b) => b.state.entities,
    );

    if (entities.isNotEmpty) {
      return RefreshIndicator(
        onRefresh: _onRefresh,
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.9,
            crossAxisSpacing: UISizes.width.w16,
            mainAxisSpacing: UISizes.height.h16,
          ),
          padding: EdgeInsets.only(
            left: UISizes.square.r16,
            right: UISizes.square.r16,
            bottom: max(
              MediaQuery.of(context).padding.bottom,
              UISizes.square.r16,
            ),
          ),
          itemBuilder: (_, idx) {
            final entity = entities.elementAt(idx);
            return UITechnicianHalfItem(
              entity: entity,
              distance: entity is ExpertiseTechnicianDistanceEntity ? entity.distance : null,
              unit: entity is ExpertiseTechnicianDistanceEntity ? entity.unit : null,
              isFavorite: null,
              onDetailPressed: () {
                onItemPressed?.call(entity is ExpertiseTechnicianDistanceEntity ? entity.technician : entity);
              },
              isSelected: false,
            );
          },
          itemCount: entities.length,
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h54),
        children: [
          UIText(
            title: context.sorryNoMatchingDataAvailable,
            titleColor: UIColors.text,
            titleSize: UISizes.font.sp14,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
