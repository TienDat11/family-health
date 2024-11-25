part of 'textfields.dart';

typedef OnSelectFieldPressed = void Function();

class UISelectField extends StatefulWidget {
  final OnValidated? validator;
  final String? placeholder;
  final String? value;
  final OnSelectFieldPressed? onPressed;

  const UISelectField({
    super.key,
    this.onPressed,
    this.validator,
    this.placeholder,
    this.value,
  });

  @override
  State<UISelectField> createState() => _UISelectFieldState();
}

class _UISelectFieldState extends State<UISelectField> {
  @override
  void didUpdateWidget(covariant UISelectField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: Container(
        height: 48.0,
        decoration: BoxDecoration(
          color: UIColors.white,
          border: Border.all(color: UIColors.enableBorder),
          borderRadius: BorderRadius.circular(UISizes.square.r12),
        ),
        padding: EdgeInsets.only(
          top: UISizes.height.h8,
          bottom: UISizes.height.h8,
          left: UISizes.square.r12,
          right: UISizes.square.r8,
        ),
        child: Row(
          children: [
            if (widget.value.isNullOrEmpty)
              Expanded(
                child: UIText(
                  title: widget.placeholder ?? context.choose,
                  titleColor: UIColors.hint,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp14,
                ),
              ),
            if (!widget.value.isNullOrEmpty)
              Expanded(
                child: UIText(
                  title: widget.value!,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp14,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            SizedBox(width: UISizes.square.r12),
            Container(
              height: UISizes.height.h24,
              width: UISizes.width.w24,
              margin: EdgeInsets.only(top: UISizes.height.h4),
              child: RotatedBox(
                quarterTurns: 1,
                child: SvgPicture.asset(
                  UISvgs.arrowRightSvg,
                  colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
