part of 'textfields.dart';

class UICalendarField extends StatefulWidget {
  final OnDateTimeSelected? onChanged;
  final OnValidated? validator;
  final DateTime selectedDate;

  const UICalendarField({
    super.key,
    this.onChanged,
    this.validator,
    required this.selectedDate,
  });

  @override
  State<UICalendarField> createState() => _UICalendarFieldState();
}

class _UICalendarFieldState extends State<UICalendarField>
    with DatetimePickerDialogDelegate {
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
          UIText(
            title: DatetimeUtils.toMonthYear(context, widget.selectedDate),
            titleColor: UIColors.text,
            fontWeight: FontWeight.w500,
            titleSize: UISizes.font.sp16,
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
    DatetimePickerDialog(initialSelectedDate: widget.selectedDate)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onConfirm(DateTime datetime) {
    widget.onChanged?.call(datetime);
  }
}
