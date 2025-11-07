import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/technicians/technicians.dart';

class FavoriteTechnicianList extends StatelessWidget {
  final List<ExpertiseTechnicianEntity> entities;
  final bool isInitialLoading;
  final Function(ExpertiseTechnicianEntity)? onItemPressed;
  final int visibleCount;
  final VoidCallback? onLoadMore;
  final VoidCallback? onCollapse;

  const FavoriteTechnicianList({
    super.key,
    required this.entities,
    required this.isInitialLoading,
    required this.visibleCount,
    this.onLoadMore,
    this.onCollapse,
    this.onItemPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (isInitialLoading) {
      // Skeleton: 1 hàng 2 card + text (không thêm top margin để không "tụt" khỏi header).
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Row(
          children: [
            Expanded(child: _cardSkeleton()),
            SizedBox(width: UISizes.width.w12),
            Expanded(child: _cardSkeleton()),
          ],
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

    const base = 2;
    final display = entities.take(visibleCount).toList();
    final hasMore = entities.length > display.length;
    final isExpanded = visibleCount > base;
    final showButton = hasMore || (isExpanded && entities.length > base);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Không padding top để bám sát header; chỉ padding ngang.
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          child: GridView.builder(
            padding: EdgeInsets.zero, // tránh GridView tự chèn padding
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: UISizes.width.w12,
              mainAxisSpacing: UISizes.height.h12,
              mainAxisExtent: UISizes.height.h190,
            ),
            itemCount: display.length,
            itemBuilder: (_, idx) {
              final entity = display[idx];
              return UITechnicianHalfItem(
                entity: TechnicianEntity(
                  id: entity.technician.id,
                  name: entity.technician.name,
                  thumbnail: entity.technician.thumbnail,
                  expertiseId: entity.id,
                  description: entity.technician.description,
                  isFavorite: true,
                ),
                isFavorite: true,
                onDetailPressed: () => onItemPressed?.call(entity),
                isSelected: false,
              );
            },
          ),
        ),
        if (showButton)
          Padding(
            padding: EdgeInsets.only(
              top: UISizes.height.h8, // thống nhất spacing với section khác
              bottom: UISizes.height.h12,
            ),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  if (isExpanded) {
                    onCollapse?.call();
                  } else {
                    onLoadMore?.call();
                  }
                },
                child: UIText(
                  title: isExpanded ? 'Thu gọn' : 'Xem thêm',
                  titleColor: UIColors.primary,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _cardSkeleton() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: UISizes.height.h160,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(UISizes.square.r16),
            ),
          ),
          SizedBox(height: UISizes.height.h8),
          Container(
            height: UISizes.height.h12,
            width: UISizes.width.w120,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(UISizes.square.r6),
            ),
          ),
          SizedBox(height: UISizes.height.h6),
          Container(
            height: UISizes.height.h12,
            width: UISizes.width.w80,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(UISizes.square.r6),
            ),
          ),
        ],
      );
}
