import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class DropFormField extends StatefulWidget {
  final String? selected;
  final List<DropdownMenuItem<String>>? items;
  final double? maxWidth;
  final TextInputType? keyboardType;
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;
  final String? errorMessage;
  final bool enabled;
  final int? maxLines;

  const DropFormField({
    this.selected = '0',
    this.items,
    this.onChanged,
    this.maxWidth,
    this.keyboardType,
    this.validator,
    this.controller,
    this.errorMessage,
    this.enabled = true,
    this.maxLines = 1,
    super.key,
  });

  @override
  State<DropFormField> createState() => _DropFormFieldState();
}

class _DropFormFieldState extends State<DropFormField> {
  late TextEditingController _controller;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _errorMessage = widget.errorMessage;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // @override
  // void didUpdateWidget(covariant UITextField oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   if (oldWidget.errorMessage != widget.errorMessage) {
  //     _errorMessage = widget.errorMessage;
  //     setState(() {});
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: widget.selected,
      style: TextStyle(
        fontSize: UISizes.font.sp14,
        color: UIColors.text,
        fontWeight: FontWeight.w500,
        fontFamily: UIFonts.gilroy,
      ),
      decoration: InputDecoration(
        counterText: '',
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(
            color: _errorMessage.isNullOrEmpty
                ? UIColors.enableBorder
                : UIColors.red500,
            width: 1.0,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(
            color: UIColors.enableBorder,
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(color: UIColors.focusBorder, width: 1.0),
        ),
        filled: true,
        contentPadding: EdgeInsets.all(UISizes.square.r12),
        fillColor: widget.enabled ? UIColors.white : UIColors.enableBorder,
        hintStyle: TextStyle(
          fontSize: UISizes.font.sp14,
          color: UIColors.hint,
          fontWeight: FontWeight.w400,
          fontFamily: UIFonts.gilroy,
        ),
      ),
      dropdownColor: UIColors.background,
      borderRadius: BorderRadius.circular(8.0),
      elevation: 4,
      items: widget.items,
      onChanged: (s) {
        widget.onChanged?.call(s!);
        if (widget.validator != null) {
          widget.validator!.call(s!);
        }
      },
    );
  }
}
