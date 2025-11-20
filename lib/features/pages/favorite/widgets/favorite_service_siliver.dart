import 'package:flutter/cupertino.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class FavoriteServiceSliver extends StatelessWidget {
  final List<FavouriteEntity> favorites;
  final bool loading;
  final ValueChanged<String>? onPackageClicked;
  final int visibleCount;

  const FavoriteServiceSliver({
    super.key,
    required this.favorites,
    required this.loading,
    required this.visibleCount,
    this.onPackageClicked,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) return _skeletonRowWithText();
    if (favorites.isEmpty) return _emptySliver('Bạn chưa lưu dịch vụ nào.');

    final items = _mapToList(favorites).take(visibleCount).toList();

    return SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: UISizes.width.w12,
        mainAxisSpacing: UISizes.height.h12,
        mainAxisExtent: UISizes.height.h204,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final item = items[index];
          return UIServiceItem.half(
            entity: item,
            onClicked: onPackageClicked,
          );
        },
        childCount: items.length,
      ),
    );
  }

  // Skeleton: 1 hàng 2 half + text
  SliverList _skeletonRowWithText() => SliverList(
        delegate: SliverChildListDelegate.fixed([
          Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            child: Row(
              children: [
                Expanded(child: _cardSkeletonHalf()),
                SizedBox(width: UISizes.width.w12),
                Expanded(child: _cardSkeletonHalf()),
              ],
            ),
          ),
        ]),
      );

  Widget _cardSkeletonHalf() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LoadingSkeleton(
            height: UISizes.height.h160,
            width: double.infinity,
            borderRadius: UISizes.square.r16,
          ),
          SizedBox(height: UISizes.height.h8),
          LoadingSkeleton(
            height: UISizes.height.h12,
            width: UISizes.width.w120,
            borderRadius: UISizes.square.r6,
          ),
          SizedBox(height: UISizes.height.h6),
          LoadingSkeleton(
            height: UISizes.height.h12,
            width: UISizes.width.w80,
            borderRadius: UISizes.square.r6,
          ),
        ],
      );

  SliverToBoxAdapter _emptySliver(String msg) => SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: UISizes.height.h56),
            child: UIText(title: msg),
          ),
        ),
      );

  List<ServiceListEntity> _mapToList(List<FavouriteEntity> favs) {
    return favs
        .where((e) => e.service != null)
        .map((e) => e.service!)
        .map((s) => ServiceListEntity(
              id: s.id,
              thumbnail: s.thumbnail,
              title: s.title,
              price: s.price,
              numOfUsed: s.numOfUsed,
              rating: s.rating,
              percent: 0,
              discount: 0,
            ))
        .toList();
  }
}
