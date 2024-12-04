part of 'textfields.dart';

class UIMinuteField extends StatefulWidget {
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;
  final int? minute;

  const UIMinuteField({
    super.key,
    this.onChanged,
    this.validator,
    this.controller,
    this.minute,
  });

  @override
  State<UIMinuteField> createState() => _UIMinuteFieldState();
}

class _UIMinuteFieldState extends State<UIMinuteField>
    with MinutePickerDialogDelegate {
  int _minute = 0;

  @override
  void initState() {
    super.initState();
    _minute = widget.minute ?? 0;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showMinutePicker();
      },
      child: Container(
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
              title: _minute.toString().padLeft(2, '0'),
              titleColor: UIColors.text,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp16,
            ),
            SizedBox(width: UISizes.square.r12),
            Container(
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
          ],
        ),
      ),
    );
  }

  void _showMinutePicker() {
    MinutePickerDialog(minuteSelected: _minute)
      ..delegate = this
      ..initialize(context: context)
      ..show();
  }

  @override
  void onChoose(int value) {
    _minute = value;
    setState(() {});
  }
}
