import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

typedef OnDateChanged = void Function(DateTime date);

class UiDropdownCalendarField extends StatefulWidget {
  final DateTime? value;
  final OnDateChanged? onChanged;
  final String? placeholder;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool disablePastDates;

  const UiDropdownCalendarField({
    super.key,
    this.value,
    this.onChanged,
    this.placeholder,
    this.firstDate,
    this.lastDate,
    this.disablePastDates = false,
  });

  @override
  State<UiDropdownCalendarField> createState() =>
      _UiDropdownCalendarFieldState();
}

class _UiDropdownCalendarFieldState extends State<UiDropdownCalendarField> {
  final GlobalKey _anchorKey = GlobalKey();
  OverlayEntry? _entry;
  bool _open = false;

  DateTime? _internal;

  @override
  void didUpdateWidget(covariant UiDropdownCalendarField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _internal = null;
      if (_open) {
        _hide();
        _show();
      }
      setState(() {});
    }
  }

  @override
  void dispose() {
    _entry?.remove();
    super.dispose();
  }

  DateTime? get _selected => widget.value ?? _internal;

  String _displayText(BuildContext context) {
    final d = _selected;
    if (d == null) return widget.placeholder ?? "Chọn thời gian";
    return DatetimeUtils.toFullDate(context, d);
  }

  void _toggle() {
    if (_open) {
      _hide();
    } else {
      _show();
    }
  }

  void _show() {
    final renderBox =
        _anchorKey.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    _entry = OverlayEntry(
      builder: (context) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: _hide,
                behavior: HitTestBehavior.translucent,
              ),
            ),
            Positioned(
              left: offset.dx,
              top: offset.dy + size.height + UISizes.height.h4,
              width: size.width,
              child: Material(
                color: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    color: UIColors.white,
                    borderRadius: BorderRadius.circular(UISizes.square.r12),
                    boxShadow: [
                      BoxShadow(
                        color: UIColors.black.withOpacity(0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                    border: Border.all(color: UIColors.enableBorder),
                  ),
                  padding: EdgeInsets.all(UISizes.width.w12),
                  child: _CalendarPanel(
                    initial: _selected ?? DateTime.now(),
                    onPicked: (d) {
                      _internal = d;
                      widget.onChanged?.call(d);
                      _hide();
                      setState(() {});
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    Overlay.of(context).insert(_entry!);
    setState(() => _open = true);
  }

  void _hide() {
    _entry?.remove();
    _entry = null;
    setState(() => _open = false);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: _anchorKey,
      onTap: _toggle,
      child: Container(
        height: UISizes.height.h48,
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
            Expanded(
              child: UIText(
                title: _displayText(context),
                titleColor: _selected == null ? UIColors.hint : UIColors.text,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: UISizes.square.r12),
            SvgPicture.asset(
              UISvgs.calendarSvg,
              height: UISizes.square.r24,
              width: UISizes.square.r24,
            ),
          ],
        ),
      ),
    );
  }
}

class _CalendarPanel extends StatefulWidget {
  final DateTime initial;
  final ValueChanged<DateTime> onPicked;
  const _CalendarPanel({required this.initial, required this.onPicked});

  @override
  State<_CalendarPanel> createState() => _CalendarPanelState();
}

class _CalendarPanelState extends State<_CalendarPanel> {
  late DateTime _cursor;
  DateTime? _picked;

  @override
  void initState() {
    super.initState();
    _cursor = DateTime(widget.initial.year, widget.initial.month, 1);
    _picked = widget.initial;
  }

  void _prevMonth() {
    setState(() {
      _cursor = DateTime(_cursor.year, _cursor.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _cursor = DateTime(_cursor.year, _cursor.month + 1, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final days = _buildDays(_cursor);

    return Column(
      children: [
        // Header
        Row(
          children: [
            IconButton(
              onPressed: _prevMonth,
              icon: const Icon(Icons.chevron_left),
              splashRadius: 20,
            ),
            Expanded(
              child: Center(
                child: Text(
                  "${_cursor.year} - ${_cursor.month.toString().padLeft(2, '0')}",
                  style: TextStyle(
                    fontFamily: UIFonts.gilroy,
                    fontWeight: FontWeight.w500,
                    fontSize: UISizes.font.sp14,
                    color: UIColors.text,
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: _nextMonth,
              icon: const Icon(Icons.chevron_right),
              splashRadius: 20,
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h8),

        // Weekday labels
        const Row(
          children: [
            _WeekLabel("T2"),
            _WeekLabel("T3"),
            _WeekLabel("T4"),
            _WeekLabel("T5"),
            _WeekLabel("T6"),
            _WeekLabel("T7"),
            _WeekLabel("CN"),
          ],
        ),
        SizedBox(height: UISizes.height.h8),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: UISizes.height.h6,
            crossAxisSpacing: UISizes.width.w6,
            childAspectRatio: 1,
          ),
          itemCount: days.length,
          itemBuilder: (_, i) {
            final d = days[i];
            final isOutMonth = d.month != _cursor.month;
            final isSelected = _picked != null &&
                d.year == _picked!.year &&
                d.month == _picked!.month &&
                d.day == _picked!.day;

            final bg = isSelected ? UIColors.primary : UIColors.white;
            final fg = isSelected
                ? UIColors.white
                : (isOutMonth ? UIColors.hint : UIColors.text);

            return InkWell(
              onTap: () {
                setState(() => _picked = d);
                widget.onPicked(d);
              },
              borderRadius: BorderRadius.circular(UISizes.square.r10),
              child: Container(
                alignment: Alignment.center,
                height: UISizes.height.h40,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(UISizes.square.r10),
                  border: Border.all(
                    color:
                        isSelected ? UIColors.primary : UIColors.enableBorder,
                  ),
                ),
                child: Text(
                  "${d.day}",
                  style: TextStyle(
                    fontFamily: UIFonts.gilroy,
                    fontSize: UISizes.font.sp12,
                    color: fg,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            );
          },
        ),
        SizedBox(height: UISizes.height.h4),
      ],
    );
  }

  List<DateTime> _buildDays(DateTime month) {
    final firstDayOfMonth = DateTime(month.year, month.month, 1);
    final firstWeekday = firstDayOfMonth.weekday; // Mon=1 ... Sun=7
    final start = firstDayOfMonth.subtract(Duration(days: firstWeekday - 1));
    return List.generate(
        42, (i) => DateTime(start.year, start.month, start.day + i));
  }
}

class _WeekLabel extends StatelessWidget {
  final String t;
  const _WeekLabel(this.t);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Text(
          t,
          style: TextStyle(
            fontFamily: UIFonts.gilroy,
            fontWeight: FontWeight.w500,
            fontSize: UISizes.font.sp14,
            color: UIColors.title,
          ),
        ),
      ),
    );
  }
}
