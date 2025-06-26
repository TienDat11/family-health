import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CustomDatePicker extends StatefulWidget {
  final DateTime? initialDate;
  final ValueChanged<DateTime?>? onChanged;

  const CustomDatePicker({Key? key, this.initialDate, this.onChanged})
      : super(key: key);

  @override
  _CustomDatePickerState createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  final maskFormatter =
  MaskTextInputFormatter(mask: '##/##/####', filter: {"#": RegExp(r'\d')});
  final TextEditingController _controller = TextEditingController();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    if (widget.initialDate != null) {
      _selectedDate = widget.initialDate;
      final d = widget.initialDate!;
      _controller.text =
      '${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')}/${d.year}';
    }
  }

  @override
  void didUpdateWidget(covariant CustomDatePicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialDate != oldWidget.initialDate && widget.initialDate != null) {
      _selectedDate = widget.initialDate;
      final d = widget.initialDate!;
      _controller.text =
      '${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')}/${d.year}';
    }
  }

  void _updateDate(String value) {
    // Parse the input string (MM/DD/YYYY)
    final date = DatetimeUtils.parseDDMMYYYY(value);
    if (date != null &&
        date.year >= 1900 &&
        date.year <= DateTime.now().year &&
        date.month >= 1 &&
        date.month <= 12 &&
        date.day >= 1 &&
        date.day <= DateTime(date.year, date.month + 1, 0).day) {
      _selectedDate = date;
    } else {
      _selectedDate = null;
    }
    widget.onChanged?.call(_selectedDate);
    print('[DEBUG] Gửi lên bloc: $_selectedDate');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      inputFormatters: [maskFormatter],
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: 'MM/DD/YYYY',
        filled: true,
        fillColor: UIColors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(color: UIColors.enableBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(color: UIColors.enableBorder),
        ),
      ),
      onChanged: (value) {
        _updateDate(value);
      },
    );
  }
}