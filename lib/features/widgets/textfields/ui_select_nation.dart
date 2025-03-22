import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

typedef OnValidated = String? Function(String value);

class UINationSelectField extends StatefulWidget {
  final TextEditingController controller;
  final String? errorMessage;
  final OnValidated? validator;

  const UINationSelectField({
    super.key,
    required this.controller,
    this.errorMessage,
    this.validator,
  });

  @override
  State<UINationSelectField> createState() => _UINationSelectFieldState();
}

class _UINationSelectFieldState extends State<UINationSelectField> {
  String countryFlag = ""; // Lưu emoji cờ quốc gia
  String? _errorMessage; // Lưu lỗi nếu có

  @override
  void initState() {
    super.initState();
    _errorMessage = widget.errorMessage;
  }

  @override
  void didUpdateWidget(covariant UINationSelectField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.errorMessage != widget.errorMessage) {
      setState(
        () {
          _errorMessage = widget.errorMessage;
        },
      );
    }
  }

  void _showCountryPicker() {
    showCountryPicker(
      context: context,
      showPhoneCode: false,
      onSelect: (Country country) {
        setState(
          () {
            widget.controller.text = country.name;
            countryFlag = country.flagEmoji;
            _errorMessage = widget.validator?.call(country.name);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: _showCountryPicker,
          child: Container(
            height: UISizes.height.h52,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: _errorMessage!.isNotEmpty
                    ? UIColors.red500
                    : UIColors.enableBorder,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (countryFlag.isNotEmpty) ...[
                  Text(
                    countryFlag,
                    style: const TextStyle(fontSize: 20),
                  ), // Hiển thị cờ
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: UIText(
                    title: widget.controller.text.isEmpty
                        ? "Chọn quốc gia"
                        : widget.controller.text,
                    titleSize: UISizes.font.sp14,
                    titleColor: widget.controller.text.isEmpty
                        ? UIColors.hint
                        : UIColors.text,
                    fontFamily: UIFonts.gilroy,
                    fontWeight: widget.controller.text.isEmpty
                        ? FontWeight.w400
                        : FontWeight.w500,
                  ),
                ),
                Container(
                  height: UISizes.height.h24,
                  width: UISizes.width.w24,
                  margin: EdgeInsets.only(top: UISizes.height.h4),
                  child: RotatedBox(
                    quarterTurns: 1,
                    child: SvgPicture.asset(
                      UISvgs.arrowRightSvg,
                      colorFilter: ColorFilter.mode(
                        UIColors.text,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!_errorMessage.isNullOrEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: UIText(
              title: _errorMessage!,
              titleSize: UISizes.font.sp12,
              titleColor: UIColors.red500,
              fontStyle: FontStyle.italic,
            ),
          ),
      ],
    );
  }
}
