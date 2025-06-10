import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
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
  DateTime? _selectedDate;

  final _controllers = List.generate(3, (_) => TextEditingController());
  final _focusNodes = List.generate(3, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    if (widget.initialDate != null) {
      final d = widget.initialDate!;
      final text =
          '${d.month.toString().padLeft(2, '0')}/${d.day.toString().padLeft(2, '0')}/${d.year}';
      _controllers[0].text = text.substring(0, 2);
      _controllers[1].text = text.substring(3, 5);
      _controllers[2].text = text.substring(6);
      _updateDate();
    }
  }

  int getMaxDay(int y, int m) => DateTime(y, m + 1, 0).day;

  void _updateDate() {
    final m = int.tryParse(_controllers[0].text);
    final d = int.tryParse(_controllers[1].text);
    final y = int.tryParse(_controllers[2].text);
    if (m != null &&
        d != null &&
        y != null &&
        m >= 1 &&
        m <= 12 &&
        y >= 1900 &&
        y <= DateTime.now().year) {
      final max = getMaxDay(y, m);
      if (d >= 1 && d <= max) {
        _selectedDate = DateTime(y, m, d);
      } else
        _selectedDate = null;
    } else
      _selectedDate = null;
    widget.onChanged?.call(_selectedDate);
  }

  Widget _buildField(int idx, String hint, int maxLen, int min, int max,
      {int? nextIdx}) {
    return Expanded(
      child: TextField(
        controller: _controllers[idx],
        focusNode: _focusNodes[idx],
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(maxLen),
        ],
        decoration: InputDecoration(hintText: hint, counterText: ''),
        textAlign: TextAlign.center,
        onChanged: (_) {
          if (_controllers[idx].text.length == maxLen) {
            final v = int.tryParse(_controllers[idx].text);
            if (v != null && v >= min && v <= max) {
              if (nextIdx != null) _focusNodes[nextIdx].requestFocus();
            }
          }
          _updateDate();
        },
        onTap: () async {},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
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
      onChanged: (v) {
        if (maskFormatter.getUnmaskedText().length == 8) {
          final parts = v.split('/');
          for (int i = 0; i < 3; i++) _controllers[i].text = parts[i];
          _updateDate();
        }
      },
      onTap: () {
        _controllers.forEach((c) => c.clear());
      },
    );
  }
}
