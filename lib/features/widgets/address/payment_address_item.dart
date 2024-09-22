import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/ui_radio_button.dart';
import 'package:glasses/features/widgets/chips/chips.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class PaymentAddressItem extends StatelessWidget {
  final bool? isSelected;
  final bool isDefault;

  const PaymentAddressItem({
    super.key,
    this.isSelected,
    this.isDefault = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isSelected == null) {
      return Container(
        color: UIColors.white,
        width: double.infinity,
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserName(),
            SizedBox(height: UISizes.square.r8),
            _buildUserPhone(),
            SizedBox(height: UISizes.square.r8),
            _buildUserAddress(),
          ],
        ),
      );
    }

    return Container(
      color: UIColors.white,
      width: double.infinity,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIRadioButton(isSelected: isSelected!),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: _buildUserName()),
                    SizedBox(width: UISizes.square.r4),
                    SvgPicture.asset(
                      UISvgs.editSvg,
                      colorFilter: ColorFilter.mode(
                        UIColors.text,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r8),
                _buildUserPhone(),
                SizedBox(height: UISizes.square.r8),
                _buildUserAddress(),
                if (isDefault)
                  Column(
                    children: [
                      SizedBox(height: UISizes.square.r8),
                      const DefaultChip(),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserName() {
    return UIText(
      title: "Thu Duyên Nguyễn",
      titleColor: UIColors.text,
      fontWeight: FontWeight.w600,
      titleSize: UISizes.font.sp14,
    );
  }

  Widget _buildUserPhone() {
    return UIText(
      title: "0932420899",
      titleColor: UIColors.text,
      fontWeight: FontWeight.w400,
      titleSize: UISizes.font.sp14,
    );
  }

  Widget _buildUserAddress() {
    return UIText(
      title: "35  Thái Phiên, Phước Ninh, Hải Châu, Đà Nẵng",
      titleColor: UIColors.text,
      fontWeight: FontWeight.w400,
      titleSize: UISizes.font.sp14,
    );
  }
}
