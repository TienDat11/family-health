part of 'buttons.dart';

class UIIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final Color? background;

  const UIIconButton({
    super.key,
    this.onPressed,
    required this.child,
    this.background,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: UISizes.square.r48,
        width: UISizes.square.r48,
        decoration: BoxDecoration(
          color: background ?? UIColors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
            ),
          ],
        ),
        padding: EdgeInsets.all(UISizes.square.r12),
        child: child,
      ),
    );
  }
}
