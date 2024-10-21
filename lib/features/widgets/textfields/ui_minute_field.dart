part of 'textfields.dart';

class UIMinuteField extends StatefulWidget {
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;

  const UIMinuteField({
    super.key,
    this.onChanged,
    this.validator,
    this.controller,
  });

  @override
  State<UIMinuteField> createState() => _UIMinuteFieldState();
}

class _UIMinuteFieldState extends State<UIMinuteField> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: UIColors.enableBorder),
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      padding: EdgeInsets.only(
        top: UISizes.square.r8,
        bottom: UISizes.square.r12,
        left: UISizes.square.r12,
        right: UISizes.square.r12,
      ),
      child: Row(
        children: [
          UIText(
            title: "00",
            titleColor: UIColors.text,
            fontWeight: FontWeight.w500,
            titleSize: UISizes.font.sp16,
          ),
          SizedBox(width: UISizes.square.r12),
          GestureDetector(
            onTap: () {
              _showDatePicker();
            },
            child: Container(
              height: UISizes.square.r16,
              width: UISizes.square.r16,
              margin: EdgeInsets.only(top: UISizes.square.r4),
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

  void _showDatePicker() {
    showDialog(
      context: context,
      builder: (_) {
        return SfDateRangePicker();
      },
    );
  }
}
