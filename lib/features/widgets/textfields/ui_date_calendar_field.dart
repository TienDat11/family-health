part of 'textfields.dart';

class UIDateCalendarField extends StatefulWidget {
  final OnDateTimeSelected? onChanged;
  final OnValidated? validator;
  final DateTime? selectedDate;
  final TextEditingController? controller;

  const UIDateCalendarField({
    super.key,
    this.onChanged,
    this.validator,
    this.controller,
    this.selectedDate,
  });

  @override
  State<UIDateCalendarField> createState() => _UIDateCalendarFieldState();
}

class _UIDateCalendarFieldState extends State<UIDateCalendarField>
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
          if (widget.selectedDate != null)
            UIText(
              title: _getDate(widget.selectedDate!),
              titleColor: UIColors.text,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp16,
              overflow: TextOverflow.ellipsis,
              lineHeight: 1.0,
            ),
          if (widget.selectedDate == null)
            UIText(
              title: "MMM, dd/MM/yyyy",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp16,
              overflow: TextOverflow.ellipsis,
              lineHeight: 1.0,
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

  String _getDate(DateTime selectedDate) {
    return "${DatetimeUtils.toDateOfWeek(context, selectedDate)}, ${DatetimeUtils.toFullDate(context, selectedDate)}";
  }

  void _showDatePicker() {
    DatetimePickerDialog(
      initialSelectedDate: widget.selectedDate ?? DateTime.now(),
      enablePastDates: false,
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
