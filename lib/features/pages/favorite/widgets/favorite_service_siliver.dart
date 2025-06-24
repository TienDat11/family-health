import 'package:flutter/cupertino.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/services/services.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class FavoriteServiceSliver extends StatelessWidget {
  final List<FavouriteEntity> favorites;
  final bool loading;
  final ValueChanged<String>? onPackageClicked;

  const FavoriteServiceSliver({
    super.key,
    required this.favorites,
    required this.loading,
    this.onPackageClicked,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return _skeletonSliver();
    }
    if (favorites.isEmpty) {
      return _emptySliver('Bạn chưa lưu dịch vụ nào.');
    }

    final rows = _parseRows(favorites);
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, idx) {
          final row = rows[idx];
          return Padding(
            padding: EdgeInsets.only(
                bottom: idx == rows.length - 1 ? 0 : UISizes.height.h12),
            child: row.type == ServiceListType.full
                ? UIServiceItem.full(
                    entity: row.first,
                    onClicked: onPackageClicked,
                  )
                : Row(
                    children: [
                      Expanded(
                        child: UIServiceItem.half(
                          entity: row.first,
                          onClicked: onPackageClicked,
                        ),
                      ),
                      SizedBox(width: UISizes.width.w12),
                      Expanded(
                        child: UIServiceItem.half(
                          entity: row.second!,
                          onClicked: onPackageClicked,
                        ),
                      ),
                    ],
                  ),
          );
        },
        childCount: rows.length,
      ),
    );
  }

  SliverList _skeletonSliver() => SliverList(
        delegate: SliverChildBuilderDelegate(
          childCount: 6,
          (c, i) => Padding(
            padding: EdgeInsets.only(
                bottom: i == 5 ? 0 : UISizes.height.h12,
                left: UISizes.square.r16,
                right: UISizes.square.r16),
            child: LoadingSkeleton(
              height: UISizes.height.h196,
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

  List<ServiceListRowEntity> _parseRows(List<FavouriteEntity> favs) {
    final list = favs
        .where((e) => e.service != null)
        .map((e) => e.service!)
        .map((s) => ServiceListEntity(
              id: s.id,
              thumbnail: s.thumbnail,
              title: s.title,
              price: s.price,
              numOfUsed: s.numOfUsed,
              rating: s.rating,
            ))
        .toList();

    final rows = <ServiceListRowEntity>[];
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
