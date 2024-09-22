part of 'services.dart';

typedef OnServiceItemClick = void Function();

class UIServiceItem extends StatelessWidget {
  final OnServiceItemClick? onClicked;
  final bool fullSize;

  const UIServiceItem.full({
    super.key,
    this.onClicked,
  }) : fullSize = true;

  const UIServiceItem.half({
    super.key,
    this.onClicked,
  }) : fullSize = false;

  @override
  Widget build(BuildContext context) {
    if (fullSize) {
      return UIServiceFullItem(
        onClicked: onClicked,
      );
    }
    return UIServiceHalfItem(
      onClicked: onClicked,
    );
  }
}
