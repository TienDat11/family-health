import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

class UiCartPackageServiceItem extends StatelessWidget {
  final CartItemEntity entity;
  final VoidCallback? onEditPressed;
  final Function(CartItemEntity, bool) onItemSelected;

  const UiCartPackageServiceItem({
    super.key,
    this.onEditPressed,
    required this.entity,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        UICheckboxButton(
          color: !entity.isEnabled ? UIColors.gray400 : UIColors.primary,
          isSelected: entity.isSelected,
          onChanged: (newVal) {
            if (!entity.isEnabled) {
              return;
            }
            onItemSelected.call(entity, newVal);
          },
        ),
        SizedBox(width: UISizes.square.r12),
        BorderImage.network(
          url: entity.thumbnail,
          borderRadius: UISizes.square.r8,
          heightImage: UISizes.square.r100,
          widthImage: UISizes.square.r100,
        ),
        SizedBox(width: UISizes.square.r12),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: entity.title.toUpperCase(),
                        maxLines: 2,
                        fontWeight: FontWeight.w600,
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.text,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: UISizes.square.r8),
                    GestureDetector(
                      onTap: onEditPressed,
                      child: SvgPicture.asset(
                        UISvgs.editSvg,
                        width: UISizes.square.r24,
                        height: UISizes.square.r24,
                        colorFilter: ColorFilter.mode(
                          UIColors.title,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBookOption(context),
                    SizedBox(height: UISizes.square.r8),
                    _buildBookTime(),
                    SizedBox(height: UISizes.square.r8),
                    _buildBookTechnician(),
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildBookOption(BuildContext context) {
    if (entity.option != null) {
      return Row(
        children: [
          UIText(
            title: entity.option!.title,
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(width: UISizes.square.r8),
          UIText(
            title: "x${entity.numOfOption}",
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(width: UISizes.square.r8),
          UIText(
            title: context.vnd(
              MoneyUtils.getServiceMoney(
                price: entity.option!.price,
                discount: entity.option!.discount,
              ),
            ),
            titleColor: UIColors.primaryColor,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w600,
          ),
        ],
      );
    }
    return UIText(
      title: "Chưa chọn gói",
      titleColor: UIColors.hint,
      titleSize: UISizes.font.sp12,
      fontWeight: FontWeight.w400,
      fontStyle: FontStyle.italic,
    );
  }

  Widget _buildBookTime() {
    if (entity.bookingTime == null) {
      return UIText(
        title: "Chưa chọn thời gian",
        titleColor: UIColors.hint,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic,
      );
    }
    return UIText(
      title: "08h30 - 09h30 ${DatetimeUtils.toDate(entity.bookingTime!)}",
      titleColor: UIColors.title,
      titleSize: UISizes.font.sp12,
      fontWeight: FontWeight.w500,
    );
  }

  Widget _buildBookTechnician() {
    if (entity.technician == null) {
      return UIText(
        title: "Chưa chọn kỹ thuật viên",
        titleColor: UIColors.hint,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic,
      );
    }
    return Row(
      children: [
        BorderImage.network(
          url: entity.technician?.thumbnail,
          borderRadius: UISizes.square.r2,
          widthImage: UISizes.square.r16,
          heightImage: UISizes.square.r16,
        ),
        SizedBox(width: UISizes.width.w8),
        UIText(
          title: entity.technician!.name,
          titleColor: UIColors.title,
          titleSize: UISizes.font.sp12,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }
}
