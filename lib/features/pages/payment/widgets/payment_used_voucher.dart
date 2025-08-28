import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class PaymentUsedVoucher extends StatelessWidget {
  final VoucherEntity entity;
  final VoidCallback? onRemove;

  const PaymentUsedVoucher({
    super.key,
    required this.entity,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Row(
            children: [
              DottedBorder(
                color: UIColors.green500,
                borderType: BorderType.RRect,
                dashPattern: const [5, 2],
                padding: EdgeInsets.zero,
                radius: Radius.circular(UISizes.square.r8),
                child: Container(
                  decoration: BoxDecoration(
                    color: UIColors.green50,
                    borderRadius: BorderRadius.circular(UISizes.square.r8),
                  ),
                  width: UISizes.width.w80,
                ),
              ),
              Expanded(
                child: DottedBorder(
                  color: UIColors.green500,
                  dashPattern: const [5, 2],
                  borderType: BorderType.RRect,
                  padding: EdgeInsets.zero,
                  radius: Radius.circular(UISizes.square.r8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: UIColors.green50,
                      borderRadius: BorderRadius.circular(UISizes.square.r8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.all(UISizes.square.r8),
          decoration: BoxDecoration(color: UIColors.green50),
          child: Row(
            children: [
              Container(
                width: UISizes.width.w80,
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.only(left: UISizes.square.r16),
                child: Image.asset(
                  UIImages.discount,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(width: UISizes.square.r8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: entity.name.toUpperCase() ?? '',
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.green500,
                    ),
                    UIText(
                      title: entity.description ?? '',
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w400,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
              ),
              SizedBox(width: UISizes.square.r16),
              UIIconButton(
                onPressed: onRemove,
                background: Colors.transparent,
                child: SvgPicture.asset(
                  UISvgs.deleteOutlineSvg,
                  colorFilter: ColorFilter.mode(
                    UIColors.red500,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
