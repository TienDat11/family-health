part of 'textfields.dart';

class UiHourMinuteField extends StatefulWidget {
  final OnHourMinuteChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;
  final int? hour;
  final int? minute;

  const UiHourMinuteField({
    super.key,
    this.onChanged,
    this.validator,
    this.controller,
    this.hour,
    this.minute,
  });

  @override
  State<UiHourMinuteField> createState() => _UiHourMinuteFieldState();
}

class _UiHourMinuteFieldState extends State<UiHourMinuteField> {
  int? _hour;
  int? _minute;
  @override
  void initState() {
    super.initState();
    _hour = widget.hour;
    _minute = widget.minute;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showHourPicker();
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: UIColors.enableBorder),
          borderRadius: BorderRadius.circular(UISizes.square.r12),
        ),
        padding: EdgeInsets.all(UISizes.square.r12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: UISizes.square.r24,
              child: Row(
                children: [
                  UIText(
                    title: _getHour(_hour),
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp16,
                    lineHeight: 1.0,
                  ),
                  UIText(
                    title: ":",
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp16,
                    lineHeight: 1.0,
                  ),
                  UIText(
                    title: _getMinute(_minute),
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp16,
                    lineHeight: 1.0,
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.square.r12),
            SizedBox(
              height: UISizes.square.r24,
              width: UISizes.square.r24,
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

  String _getHour(int? hour) {
    if (hour != null) {
      return hour.toString().padLeft(2, '0');
    }
    return '--';
  }

  String _getMinute(int? minute) {
    if (minute != null) {
      return minute.toString().padLeft(2, '0');
    }
    return '--';
  }

  void _showHourPicker() {
    showTimePicker(
      initialTime: TimeOfDay.now(),
      context: context,
    ).then((TimeOfDay? time) {
      if (time != null) {
        _hour = time.hour;
        _minute = time.minute;
        setState(() {});
        widget.onChanged?.call(_hour!, _minute!);
      }
    });
  }
}
