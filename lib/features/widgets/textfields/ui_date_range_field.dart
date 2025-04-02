import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

class UiDateRangeField extends StatefulWidget {
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final Function(DateTime?, DateTime?) onDateRangeSelected;
  final String placeholder;

  const UiDateRangeField({
    Key? key,
    this.initialStartDate,
    this.initialEndDate,
    required this.onDateRangeSelected,
    this.placeholder = 'Chọn thời gian',
  }) : super(key: key);

  @override
  State<UiDateRangeField> createState() => UiDateRangeFieldState();
}

class UiDateRangeFieldState extends State<UiDateRangeField> {
  DateTime? _startDate;
  DateTime? _endDate;
  DateTime _focusedDate = DateTime.now();
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _key = GlobalKey();
  final ScrollController _scrollController = ScrollController();

  DateTime? _tempStartDate;
  DateTime? _tempEndDate;

  @override
  void initState() {
    super.initState();
    _startDate = widget.initialStartDate;
    _endDate = widget.initialEndDate;
    _tempStartDate = _startDate;
    _tempEndDate = _endDate;
  }

  @override
  void dispose() {
    _removeOverlay();
    _scrollController.dispose();
    super.dispose();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _toggleCalendar() {
    if (_overlayEntry != null) {
      _removeOverlay();
    } else {
      _showCalendarOverlay();
    }
  }

  void _showCalendarOverlay() {
    setState(() {
      _tempStartDate = _startDate;
      _tempEndDate = _endDate;
    });

    final RenderBox renderBox =
        _key.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    final screenHeight = MediaQuery.of(context).size.height;
    final maxHeight =
        screenHeight - offset.dy - size.height - 20;

    _overlayEntry = OverlayEntry(
      builder: (context) =>
          StatefulBuilder(builder: (context, setOverlayState) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _removeOverlay,
                child: Container(color: Colors.black.withOpacity(0.1)),
              ),
            ),
            Positioned(
              width: size.width,
              left: offset.dx,
              top: offset.dy + size.height,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, size.height),
                child: Card(
                  elevation: 8.0,
                  margin: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(UISizes.square.r12),
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: maxHeight),
                    child: _buildCalendarPopup(size.width, setOverlayState),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        key: _key,
        onTap: _toggleCalendar,
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: UISizes.square.r12, vertical: UISizes.square.r14),
          decoration: BoxDecoration(
            border: Border.all(color: UIColors.enableBorder, width: 1.0),
            borderRadius: BorderRadius.circular(UISizes.square.r12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UIText(
                title: _getDisplayText(),
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.text,
              ),
              SvgPicture.asset(UISvgs.calendarSvg, width: 24, height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarPopup(double parentWidth, StateSetter setOverlayState) {
    return Container(
      width: parentWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UISizes.square.r12),
        color: UIColors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildMonthSelector(setOverlayState),

          Flexible(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildDayLabels(),

                  _buildCalendarGrid(parentWidth, setOverlayState),

                  SizedBox(height: UISizes.height.h16),
                ],
              ),
            ),
          ),

          Container(
            padding: EdgeInsets.all(UISizes.square.r12),
            child: ElevatedButton(
              onPressed: _applySelectedDates,
              style: ElevatedButton.styleFrom(
                backgroundColor: UIColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(UISizes.square.r12),
                ),
                padding: EdgeInsets.symmetric(vertical: UISizes.height.h12),
              ),
              child: const Text('Áp dụng'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthSelector(StateSetter setOverlayState) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: UISizes.height.h12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: UIColors.enableBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: Icon(Icons.chevron_left, color: UIColors.text),
            onPressed: () {
              setOverlayState(() {
                _focusedDate = DateTime(
                  _focusedDate.year,
                  _focusedDate.month - 1,
                  1,
                );
              });
            },
          ),
          Expanded(
            child: Center(
              child: UIText(
                title: 'Tháng ${_focusedDate.month} ${_focusedDate.year}',
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: Icon(Icons.chevron_right, color: UIColors.text),
            onPressed: () {
              setOverlayState(() {
                _focusedDate = DateTime(
                  _focusedDate.year,
                  _focusedDate.month + 1,
                  1,
                );
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDayLabels() {
    return Padding(
      padding: EdgeInsets.only(
        top: UISizes.height.h12,
        bottom: UISizes.height.h8,
        left: UISizes.width.w4,
        right: UISizes.width.w4,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _dayLabel('Sun'),
          _dayLabel('Mon'),
          _dayLabel('Tue'),
          _dayLabel('Wed'),
          _dayLabel('Thu'),
          _dayLabel('Fri'),
          _dayLabel('Sat'),
        ],
      ),
    );
  }

  void _applySelectedDates() {
    setState(() {
      _startDate = _tempStartDate;
      _endDate = _tempEndDate;
    });
    widget.onDateRangeSelected(_startDate, _endDate);
    _removeOverlay();
  }

  Widget _dayLabel(String text) {
    return Expanded(
      child: Center(
        child: UIText(
          title: text,
          titleSize: UISizes.font.sp12,
          titleColor: UIColors.hint,
        ),
      ),
    );
  }

  Widget _buildCalendarGrid(double parentWidth, StateSetter setOverlayState) {
    final firstDayOfMonth = DateTime(_focusedDate.year, _focusedDate.month, 1);
    final daysFromPreviousMonth = firstDayOfMonth.weekday % 7;
    final startDate =
        firstDayOfMonth.subtract(Duration(days: daysFromPreviousMonth));
    const totalDays = 42;

    final calendarDates = List.generate(
        totalDays, (index) => startDate.add(Duration(days: index)));

    final availableWidth = parentWidth - 16;
    final cellSize = availableWidth / 7;

    final weeks = <Widget>[];
    for (var i = 0; i < calendarDates.length; i += 7) {
      final weekDays = calendarDates.sublist(i, i + 7);
      weeks.add(_buildWeekRow(weekDays, cellSize, i ~/ 7, setOverlayState));
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Column(children: weeks),
    );
  }

  Widget _buildWeekRow(List<DateTime> days, double cellSize, int weekIndex,
      StateSetter setOverlayState) {
    return Padding(
      padding: EdgeInsets.only(bottom: UISizes.height.h8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: days.asMap().entries.map((entry) {
          final i = entry.key;
          final day = entry.value;
          return _buildDayCell(day, cellSize, weekIndex, i, setOverlayState);
        }).toList(),
      ),
    );
  }

  bool _isDateInRange(DateTime date) {
    if (_tempStartDate == null || _tempEndDate == null) return false;
    return date.isAfter(_tempStartDate!) && date.isBefore(_tempEndDate!);
  }

  Widget _buildDayCell(DateTime day, double cellSize, int weekIndex,
      int dayIndex, StateSetter setOverlayState) {
    final isCurrentMonth = day.month == _focusedDate.month;
    final isToday =
        DatetimeUtils.isEquals(day, DateTime.now());

    final isStartSelected = _tempStartDate != null &&
        DatetimeUtils.isEquals(day, _tempStartDate!);
    final isEndSelected = _tempEndDate != null &&
        DatetimeUtils.isEquals(day, _tempEndDate!);
    final isInRange = _isDateInRange(day);

    Color textColor =
        isCurrentMonth ? UIColors.text : UIColors.hint.withOpacity(0.4);
    Color backgroundColor = Colors.transparent;
    BorderRadius borderRadius = BorderRadius.zero;

    final isFirstDayOfWeek = dayIndex == 0;
    final isLastDayOfWeek = dayIndex == 6;

    if (_tempStartDate != null && _tempEndDate != null) {
      if (isStartSelected) {
        backgroundColor = UIColors.primary;
        textColor = Colors.white;
        borderRadius = BorderRadius.horizontal(
            left: Radius.circular(UISizes.square.r12),
            right: Radius.circular(UISizes.square.r12));
      } else if (isEndSelected) {
        backgroundColor = UIColors.primary;
        textColor = Colors.white;
        borderRadius = BorderRadius.horizontal(
            left: Radius.circular(UISizes.square.r12),
            right: Radius.circular(UISizes.square.r12));
      } else if (isInRange) {
        backgroundColor = UIColors.primary.withOpacity(0.2);
        textColor = UIColors.primary;

        if (isFirstDayOfWeek) {
          borderRadius = BorderRadius.horizontal(
              left: Radius.circular(UISizes.square.r12 * 0.25),
              right: Radius.zero);
        } else if (isLastDayOfWeek) {
          borderRadius = BorderRadius.horizontal(
              left: Radius.zero,
              right: Radius.circular(UISizes.square.r12 * 0.25));
        }
      }
    }

    return GestureDetector(
      onTap: isCurrentMonth
          ? () {
              setOverlayState(() {
                _onDaySelected(day);
              });
            }
          : null,
      child: Container(
        width: cellSize,
        height: cellSize,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: borderRadius,
        ),
        child: Center(
          child: isStartSelected || isEndSelected
              ? CircleAvatar(
                  backgroundColor: UIColors.primary,
                  radius: cellSize * 0.35,
                  child: UIText(
                    title: day.day.toString(),
                    titleSize: UISizes.font.sp14,
                    titleColor: Colors.white,
                    fontWeight: isToday ? FontWeight.w600 : FontWeight.normal,
                  ),
                )
              : UIText(
                  title: day.day.toString(),
                  titleSize: UISizes.font.sp14,
                  titleColor: textColor,
                  fontWeight: isToday ? FontWeight.w600 : FontWeight.normal,
                ),
        ),
      ),
    );
  }

  void _onDaySelected(DateTime selectedDay) {
    if (_tempStartDate == null || _tempEndDate != null) {
      _tempStartDate = selectedDay;
      _tempEndDate = null;
    } else {
      if (selectedDay.isBefore(_tempStartDate!)) {
        _tempEndDate = _tempStartDate;
        _tempStartDate = selectedDay;
      } else {
        _tempEndDate = selectedDay;
      }
    }
  }

  String _getDisplayText() {
    if (_startDate == null) {
      return widget.placeholder;
    } else if (_endDate == null) {
      return DatetimeUtils.toDate(_startDate!);
    } else {
      return '${DatetimeUtils.toDate(_startDate!)} - ${DatetimeUtils.toDate(_endDate!)}';
    }
  }

  void clearDates() {
    setState(() {
      _startDate = null;
      _endDate = null;
      _tempStartDate = null;
      _tempEndDate = null;
    });
    widget.onDateRangeSelected(null, null);
  }

  DateTime? get startDate => _startDate;
  DateTime? get endDate => _endDate;
}
