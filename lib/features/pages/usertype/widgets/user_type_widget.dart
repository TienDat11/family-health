import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/buttons/ui_radio_button.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

typedef OnUserTypeChange = void Function(UserType type);

class UserTypeWidget extends StatelessWidget {
  final UserType type;
  final String title;
  final String thumbnail;
  final bool isSelected;

  final OnUserTypeChange? onChanged;

  const UserTypeWidget({
    super.key,
    required this.type,
    required this.title,
    required this.thumbnail,
    this.isSelected = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged?.call(type),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? UIColors.primary : UIColors.enableBorder,
            width: UISizes.square.r2,
          ),
          borderRadius: BorderRadius.circular(UISizes.square.r16),
        ),
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Stack(
          children: [
            Align(
              alignment: AlignmentDirectional.center,
              child: Column(
                children: [
                  Image.asset(
                    thumbnail,
                    height: UISizes.square.r124,
                    width: UISizes.square.r124,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: title,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.primary,
                    titleSize: UISizes.font.sp14,
                  ),
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: UIRadioButton(
                isSelected: isSelected,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
