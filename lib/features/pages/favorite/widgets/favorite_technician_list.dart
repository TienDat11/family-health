import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/technicians/technicians.dart';

class FavoriteTechnicianList extends StatelessWidget {
  final List<ExpertiseTechnicianEntity> entities;
  final bool isInitialLoading;
  final Function(ExpertiseTechnicianEntity)? onItemPressed;

  const FavoriteTechnicianList({
    super.key,
    required this.entities,
    required this.isInitialLoading,
    this.onItemPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (isInitialLoading) {
      return SizedBox(
        height: UISizes.height.h190,
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, idx) {
            return SizedBox(
              width: UISizes.width.w174,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(UISizes.square.r16),
                ),
              ),
            );
          },
          separatorBuilder: (_, __) {
            return SizedBox(width: UISizes.width.w12);
          },
          itemCount: 3,
        ),
      );
    }

    if (entities.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
        child: const Center(
          child: UIText(title: 'Bạn chưa lưu kỹ thuật viên nào.'),
        ),
      );
    }

    return SizedBox(
      height: UISizes.height.h190,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, idx) {
          final entity = entities[idx];
          return SizedBox(
            width: UISizes.width.w174,
            child: UITechnicianHalfItem(
              entity: TechnicianEntity(
                id: entity.technician.id,
                name: entity.technician.name,
                thumbnail: entity.technician.thumbnail,
                expertiseId: entity.id,
                description: entity.technician.description,
                isFavorite: true,
              ),
              distance: null,
              unit: null,
              isFavorite: true,
              onDetailPressed: () => onItemPressed?.call(entity),
              isSelected: false,
            ),
          );
        },
        separatorBuilder: (_, __) {
          return SizedBox(width: UISizes.width.w12);
        },
        itemCount: entities.length,
      ),
    );
  }
}
