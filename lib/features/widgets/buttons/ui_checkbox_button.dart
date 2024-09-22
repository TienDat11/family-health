part of 'buttons.dart';

typedef UICheckBoxChanged = void Function(bool);

class UICheckboxButton extends StatelessWidget {
  final bool isSelected;
  final Color? color;
  final UICheckBoxChanged? onChanged;

  const UICheckboxButton({
    super.key,
    required this.isSelected,
    this.onChanged,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (!isSelected) {
      return GestureDetector(
        onTap: () {
          onChanged?.call(!isSelected);
        },
        child: SvgPicture.asset(
          UISvgs.uncheckedBoxSvg,
          colorFilter: ColorFilter.mode(
            color ?? UIColors.primary,
            BlendMode.srcIn,
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        onChanged?.call(!isSelected);
      },
      child: SvgPicture.asset(
        UISvgs.checkedBoxSvg,
        colorFilter: ColorFilter.mode(
          color ?? UIColors.primary,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
