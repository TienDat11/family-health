import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class FavoriteComboSliver extends StatelessWidget {
  final List<FavouriteEntity> favoriteCombo;
  final bool loading;
  final ValueChanged<String>? onComboClicked;

  const FavoriteComboSliver({
    super.key,
    required this.favoriteCombo,
    required this.loading,
    this.onComboClicked,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return _skeletonSliver();
    }
    if (favoriteCombo.isEmpty) {
      return _emptySliver('Bạn chưa lưu combo nào.');
    }

    final combos = _parseCombos(favoriteCombo);
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: index == combos.length - 1 ? 0 : UISizes.height.h12,
            ),
            child: UIServiceItem.full(
              entity: combos[index],
              onClicked: onComboClicked,
            ),
          );
        },
        childCount: combos.length,
      ),
    );
  }

  SliverList _skeletonSliver() => SliverList(
        delegate: SliverChildBuilderDelegate(
          childCount: 3,
          (context, index) => Padding(
            padding: EdgeInsets.only(
              bottom: index == 2 ? 0 : UISizes.height.h12,
            ),
            child: LoadingSkeleton(
              height: UISizes.height.h96,
              width: double.infinity,
              borderRadius: UISizes.square.r16,
            ),
          ),
        ),
      );

  SliverToBoxAdapter _emptySliver(String msg) => SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
            child: UIText(title: msg),
          ),
        ),
      );

  List<ServiceListEntity> _parseCombos(List<FavouriteEntity> favs) {
    return favs
        .where((e) => e.monthComboId != null)
        .map((e) => ServiceListEntity(
              id: e.monthComboId!.id,
              thumbnail: e.monthComboId!.thumbnail,
              title: e.monthComboId!.title,
              price: e.monthComboId!.packages.isNotEmpty 
                  ? e.monthComboId!.packages.first.price.toString()
                  : "0",
              numOfUsed: e.monthComboId!.numOfUsed,
              rating: e.monthComboId!.rating,
            ))
        .toList();
  }
} 