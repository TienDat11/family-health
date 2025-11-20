import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class FavoriteComboSliver extends StatelessWidget {
  final List<FavouriteEntity> favoriteCombo;
  final bool loading;
  final ValueChanged<String>? onComboClicked;
  final int visibleCount;

  const FavoriteComboSliver({
    super.key,
    required this.favoriteCombo,
    required this.loading,
    required this.visibleCount,
    this.onComboClicked,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) return _skeletonSliverWithText();
    if (favoriteCombo.isEmpty) return _emptySliver('Bạn chưa lưu combo nào.');

    final all = _parseCombos(favoriteCombo);
    final combos = all.take(visibleCount).toList();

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

  SliverList _skeletonSliverWithText() => SliverList(
        delegate: SliverChildListDelegate.fixed([
          Padding(
            padding: EdgeInsets.only(bottom: UISizes.height.h12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LoadingSkeleton(
                  height: UISizes.height.h96,
                  width: double.infinity,
                  borderRadius: UISizes.square.r16,
                ),
                SizedBox(height: UISizes.height.h8),
                LoadingSkeleton(
                  height: UISizes.height.h12,
                  width: UISizes.width.w180,
                  borderRadius: UISizes.square.r6,
                ),
                SizedBox(height: UISizes.height.h6),
                LoadingSkeleton(
                  height: UISizes.height.h12,
                  width: UISizes.width.w120,
                  borderRadius: UISizes.square.r6,
                ),
              ],
            ),
          ),
        ]),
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
                  : '0',
              numOfUsed: e.monthComboId!.numOfUsed,
              rating: e.monthComboId!.rating,
              percent: 0,
              discount: 0,
            ))
        .toList();
  }
}
