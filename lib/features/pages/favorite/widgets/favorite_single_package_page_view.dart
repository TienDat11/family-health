import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/features/shared/ui_sizes.dart';

class FavoriteSinglePackagePageView extends StatelessWidget {
  final List<FavouriteEntity> favorites;
  final bool isLoading;
  final VoidCallback? onRefresh;
  final Function(String id)? onPackageClicked;

  const FavoriteSinglePackagePageView({
    super.key,
    required this.favorites,
    this.isLoading = false,
    this.onRefresh,
    this.onPackageClicked,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return ListView.separated(
        padding: EdgeInsets.all(UISizes.square.r16),
        separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h12),
        itemBuilder: (_, idx) {
          return LoadingSkeleton(
            height: UISizes.height.h196,
            width: double.infinity,
            borderRadius: UISizes.square.r16,
          );
        },
        itemCount: 6,
      );
    }
    if (favorites.isEmpty) {
      return Center(child: UIText(title: 'Bạn chưa lưu dịch vụ nào.'));
    }
    final rows = _parseFavoriteRows(favorites);
    return ListView.separated(
      padding: EdgeInsets.all(UISizes.square.r16),
      separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h12),
      itemBuilder: (_, idx) {
        if (rows[idx].type == ServiceListType.full) {
          return UIServiceItem.full(
            entity: rows[idx].first,
            onClicked: onPackageClicked,
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: UIServiceItem.half(
                entity: rows[idx].first,
                onClicked: onPackageClicked,
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            Flexible(
              child: UIServiceItem.half(
                entity: rows[idx].second!,
                onClicked: onPackageClicked,
              ),
            ),
          ],
        );
      },
      itemCount: rows.length,
    );
  }

  List<ServiceListRowEntity> _parseFavoriteRows(List<FavouriteEntity> favs) {
    final list = favs
        .where((e) => e.service != null)
        .map((e) {
          final s = e.service!;
          return ServiceListEntity(
            id: s.id,
            thumbnail: s.thumbnail,
            title: s.title,
            price: '',
            numOfUsed: s.numOfUsed,
            rating: s.rating,
          );
        })
        .toList();
    List<ServiceListRowEntity> rows = [];
    for (int i = 0; i < list.length; i += 1) {
      if (i + 1 < list.length) {
        rows.add(ServiceListRowEntity(
          type: ServiceListType.half,
          first: list[i],
          second: list[i + 1],
        ));
      }
    }
    return rows;
  }
} 