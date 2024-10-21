part of 'services.dart';

typedef OnServiceItemClick = void Function(String id);
typedef OnDeleteFavoriteItemClick = void Function();
typedef OnAddFavoriteItemClick = void Function();

class UIServiceItem extends StatelessWidget {
  final ServiceListEntity entity;
  final OnServiceItemClick? onClicked;
  final OnDeleteFavoriteItemClick? onDeleteFavorite;
  final OnAddFavoriteItemClick? onAddFavorite;
  final bool fullSize;

  const UIServiceItem.full({
    super.key,
    required this.entity,
    this.onClicked,
    this.onAddFavorite,
    this.onDeleteFavorite,
  }) : fullSize = true;

  const UIServiceItem.half({
    super.key,
    required this.entity,
    this.onClicked,
    this.onAddFavorite,
    this.onDeleteFavorite,
  }) : fullSize = false;

  @override
  Widget build(BuildContext context) {
    if (fullSize) {
      return UIServiceFullItem(
        entity: entity,
        onClicked: onClicked,
        onAddFavorite: onAddFavorite,
        onDeleteFavorite: onDeleteFavorite,
      );
    }
    return UIServiceHalfItem(
      entity: entity,
      onClicked: onClicked,
      onAddFavorite: onAddFavorite,
      onDeleteFavorite: onDeleteFavorite,
    );
  }
}
