part of 'textfields.dart';

class UISelectField extends StatefulWidget {
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;

  const UISelectField({
    super.key,
    this.onChanged,
    this.validator,
    this.controller,
  });

  @override
  State<UISelectField> createState() => _UISelectFieldState();
}

class _UISelectFieldState extends State<UISelectField> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
          UIText(
            title: context.choose,
            titleColor: UIColors.hint,
            fontWeight: FontWeight.w500,
            titleSize: UISizes.font.sp14,
          ),
          const Spacer(),
          SizedBox(width: UISizes.square.r12),
          GestureDetector(
            onTap: () {},
            child: Container(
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
          ),
        ],
      ),
    );
  }
}
