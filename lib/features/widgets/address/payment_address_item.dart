import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/ui_radio_button.dart';
import 'package:glasses/features/widgets/chips/chips.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

typedef OnRadioPaymentAddressChanged = void Function(AddressEntity entity);

class PaymentAddressItem extends StatelessWidget {
  final bool? isSelected;
  final bool editable;
  final bool isDefault;
  final VoidCallback? onEditPressed;
  final AddressEntity entity;
  final OnRadioPaymentAddressChanged? onRadioChanged;

  const PaymentAddressItem({
    super.key,
    required this.entity,
    this.isSelected,
    this.editable = true,
    this.isDefault = false,
    this.onEditPressed,
    this.onRadioChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      width: double.infinity,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isSelected != null) ...[
            Container(
              margin: EdgeInsets.only(right: UISizes.square.r12),
              child: UIRadioButton(
                isSelected: isSelected!,
                onChanged: (newValue) {
                  if (newValue) {
                    onRadioChanged?.call(entity);
                  }
                },
              ),
            ),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: _buildUserName()),
                    Visibility(
                      visible: editable,
                      child: GestureDetector(
                        onTap: onEditPressed,
                        child: Container(
                          margin: EdgeInsets.only(left: UISizes.square.r4),
                          child: SvgPicture.asset(
                            UISvgs.editSvg,
                            colorFilter: ColorFilter.mode(
                              UIColors.text,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r8),
                _buildUserPhone(),
                SizedBox(height: UISizes.square.r8),
                _buildUserAddress(),
                Visibility(
                  visible: isDefault,
                  child: Padding(
                    padding: EdgeInsets.only(top: UISizes.square.r8),
                    child: const DefaultChip(),
                  ),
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
      title: entity.name,
      titleColor: UIColors.text,
      fontWeight: FontWeight.w600,
      titleSize: UISizes.font.sp14,
    );
  }

  Widget _buildUserPhone() {
    return UIText(
      title: entity.phone,
      titleColor: UIColors.text,
      fontWeight: FontWeight.w400,
      titleSize: UISizes.font.sp14,
    );
  }

  Widget _buildUserAddress() {
    return UIText(
      title: entity.address,
      titleColor: UIColors.text,
      fontWeight: FontWeight.w400,
      titleSize: UISizes.font.sp14,
    );
  }
}
