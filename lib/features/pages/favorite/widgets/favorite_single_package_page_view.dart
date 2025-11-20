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

  double get _aspectRatio =>
      UISizes.width.w174 / UISizes.height.h196;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return GridView.count(
        padding: EdgeInsets.all(UISizes.square.r16),
        crossAxisCount: 2,
        mainAxisSpacing: UISizes.height.h12,
        crossAxisSpacing: UISizes.width.w12,
        childAspectRatio: _aspectRatio,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(
          6,
              (_) => LoadingSkeleton(
            height: UISizes.height.h196,
            width: double.infinity,
            borderRadius: UISizes.square.r16,
          ),
        ),
      );
    }
    if (favorites.isEmpty) {
      return Center(child: UIText(title: 'Bạn chưa lưu dịch vụ nào.'));
    }

    final services = _mapToServiceEntities(favorites);

    return GridView.builder(
      padding: EdgeInsets.all(UISizes.square.r16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: UISizes.height.h12,
        crossAxisSpacing: UISizes.width.w12,
        childAspectRatio: _aspectRatio,
      ),
      itemCount: services.length,
      itemBuilder: (ctx, idx) {
        final s = services[idx];
        return UIServiceItem.half(
          entity: s,
          onClicked: onPackageClicked,
        );
      },
    );
  }

  List<ServiceListEntity> _mapToServiceEntities(List<FavouriteEntity> favs) {
    return favs
        .where((e) => e.service != null)
        .map((e) {
      final s = e.service!;
      return ServiceListEntity(
        id: s.id,
        thumbnail: s.thumbnail,
        title: s.title,
        price: '', // chưa cần giá
        numOfUsed: s.numOfUsed,
        rating: s.rating,
        percent: 0,
        discount: 0,
      );
    })
        .toList();
  }
}
