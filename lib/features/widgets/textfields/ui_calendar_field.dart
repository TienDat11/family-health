part of 'textfields.dart';

class UICalendarField extends StatefulWidget {
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;

  const UICalendarField({
    super.key,
    this.onChanged,
    this.validator,
    this.controller,
  });

  @override
  State<UICalendarField> createState() => _UICalendarFieldState();
}

class _UICalendarFieldState extends State<UICalendarField> {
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
        color: UIColors.white,
        border: Border.all(color: UIColors.enableBorder),
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      padding: EdgeInsets.symmetric(
        vertical: UISizes.square.r4,
        horizontal: UISizes.square.r8,
      ),
      child: Row(
        children: [
          SizedBox(width: UISizes.square.r8),
          Expanded(
            child: UIText(
              title: "15/04/1995",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp16,
            ),
          ),
          SizedBox(width: UISizes.square.r4),
          GestureDetector(
            onTap: () {
              _showDatePicker();
            },
            child: Container(
              width: UISizes.square.r40,
              height: UISizes.square.r40,
              padding: EdgeInsets.all(UISizes.square.r8),
              child: SvgPicture.asset(
                UISvgs.calendarSvg,
                height: UISizes.square.r24,
                width: UISizes.square.r24,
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
