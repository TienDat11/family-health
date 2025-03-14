part of 'textfields.dart';

class UICalendarField extends StatefulWidget {
  final OnDateTimeSelected? onChanged;
  final OnValidated? validator;
  final DateTime? selectedDate;
  final DateTime? startDate;
  final TextEditingController? controller;

  const UICalendarField({
    super.key,
    this.onChanged,
    this.validator,
    this.controller,
    this.selectedDate,
    this.startDate,
  });

  @override
  State<UICalendarField> createState() => _UICalendarFieldState();
}

class _UICalendarFieldState extends State<UICalendarField>
    with DatetimePickerDialogDelegate {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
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
          if (widget.selectedDate == null)
            Expanded(
              child: UIText(
                title: "--:--",
                titleColor: UIColors.hint,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
              ),
            ),
          if (widget.selectedDate != null)
            Expanded(
              child: UIText(
                title: DatetimeUtils.toFullDate(context, widget.selectedDate),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          GestureDetector(
            onTap: () {
              _showDatePicker();
            },
            child: Container(
              width: UISizes.square.r40,
              height: UISizes.square.r40,
              padding: EdgeInsets.all(UISizes.square.r10),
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
    DatetimePickerDialog(
      initialSelectedDate:
          widget.selectedDate ?? widget.startDate ?? DateTime(1970, 01, 01),
      enablePastDates: true,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onConfirm(DateTime datetime) {
    widget.onChanged?.call(datetime);
  }
}
