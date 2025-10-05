part of 'buttons.dart';

class UIFullFillButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? child;

  final bool isFullWidth;
  final Color? backgroundColor;
  final bool isEnabled;
  final ButtonStyle? style;
  final EdgeInsetsGeometry? contentPadding;
  final bool autoFitText;

  const UIFullFillButton({
    super.key,
    this.onPressed,
    this.child,
    this.backgroundColor,
    this.isFullWidth = false,
    this.isEnabled = true,
    this.style,
    this.contentPadding,
    this.autoFitText = false,
  });

  @override
  Widget build(BuildContext context) {
    final ButtonStyle base = ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      padding: contentPadding ??
          EdgeInsets.symmetric(horizontal: UISizes.height.h16),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );

    ButtonStyle merged = base;
    if (style != null) merged = merged.merge(style);
    merged = merged.merge(AppButtonStyle.fullFillButtonStyle);

    Widget effectiveChild = child ?? const SizedBox.shrink();
    if (autoFitText) {
      effectiveChild = FittedBox(fit: BoxFit.scaleDown, child: effectiveChild);
    }

    final btn = ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: merged,
      child: effectiveChild,
    );

    return FullWidthWrapper(
      isFullWidth: isFullWidth,
      child: btn,
    );
  }
}
