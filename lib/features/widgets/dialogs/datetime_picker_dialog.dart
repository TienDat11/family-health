part of 'dialogs.dart';

typedef SelectDateTimeConfirm = void Function(DateTime);

mixin DatetimePickerDialogDelegate {
  void onConfirm(DateTime datetime);
}

class DatetimePickerDialog extends BaseDialog {
  late DateRangePickerController _controller;
  DatetimePickerDialogDelegate? delegate;
  late DateTime initialSelectedDate;
  late bool enablePastDates;
  DatetimePickerDialog({
    required this.initialSelectedDate,
    this.enablePastDates = false,
  }) {
    _controller = DateRangePickerController();
  }

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.selectCalendar,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.primaryColor,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      color: UIColors.white,
      child: Column(
        children: [
          SfDateRangePicker(
            controller: _controller,
            backgroundColor: UIColors.white,
            todayHighlightColor: Colors.transparent,
            selectionColor: UIColors.primary,
            enablePastDates: enablePastDates,
            initialSelectedDate: initialSelectedDate,
            initialDisplayDate: initialSelectedDate,
            minDate: DateTime(1900, 01, 01),
            headerStyle: DateRangePickerHeaderStyle(
              backgroundColor: UIColors.white,
            ),
          ),
          Row(
            children: [
              Flexible(
                child: UIOutlinedButton(
                  onPressed: () {
                    context.router.popForced();
                  },
                  isFullWidth: true,
                  style: AppButtonStyle.cancelOutlineButtonStyle,
                  child: UIText(
                    title: context.cancel ,
                    titleColor: UIColors.red500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: UISizes.square.r16),
              Flexible(
                child: UIFullFillButton(
                  onPressed: () {
                    if (_controller.selectedDate != null) {
                      delegate?.onConfirm(_controller.selectedDate!);
                    }
                    context.router.popForced();
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.confirm,
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
