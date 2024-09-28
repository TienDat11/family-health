part of 'services.dart';

typedef OnServiceItemClick = void Function();
typedef OnDeleteFavoriteItemClick = void Function();
typedef OnAddFavoriteItemClick = void Function();

class UIServiceItem extends StatelessWidget {
  final OnServiceItemClick? onClicked;
  final OnDeleteFavoriteItemClick? onDeleteFavorite;
  final OnAddFavoriteItemClick? onAddFavorite;
  final bool fullSize;

  const UIServiceItem.full({
    super.key,
    this.onClicked,
    this.onAddFavorite,
    this.onDeleteFavorite,
  }) : fullSize = true;

  const UIServiceItem.half({
    super.key,
    this.onClicked,
    this.onAddFavorite,
    this.onDeleteFavorite,
  }) : fullSize = false;

  @override
  Widget build(BuildContext context) {
    if (fullSize) {
      return UIServiceFullItem(
        onClicked: onClicked,
        onAddFavorite: onAddFavorite,
        onDeleteFavorite: onDeleteFavorite,
      );
    }
    return UIServiceHalfItem(
      onClicked: onClicked,
      onAddFavorite: onAddFavorite,
      onDeleteFavorite: onDeleteFavorite,
    );
  }
}
