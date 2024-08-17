part of 'textfields.dart';

class UITextField extends StatelessWidget {
  final TextInputType? keyboardType;
  final OnTextChanged? onChanged;

  const UITextField({
    super.key,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLength: 60,
      onChanged: onChanged,
      style: TextStyle(
        fontSize: UISizes.font.sp14,
        color: UIColors.text,
        fontWeight: FontWeight.w500,
        height: UISizes.square.r24 / UISizes.font.sp14,
      ),
      keyboardType: keyboardType,
      cursorColor: UIColors.focusBorder,
      cursorHeight: UISizes.square.r24,
      decoration: InputDecoration(
        counterText: '',
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(color: UIColors.enableBorder, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(color: UIColors.focusBorder, width: 1.0),
        ),
        filled: true,
        isDense: true,
        isCollapsed: true,
        contentPadding: EdgeInsets.all(UISizes.square.r12),
        fillColor: UIColors.white,
        hintText: context.pleaseEntering,
        hintStyle: TextStyle(
          fontSize: UISizes.font.sp14,
          color: UIColors.hint,
          fontWeight: FontWeight.w400,
          height: UISizes.square.r24 / UISizes.font.sp14,
        ),
      ),
    );
  }
}
