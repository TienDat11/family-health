import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class UIPaymentPackageItem extends StatelessWidget {
  final CartItemEntity entity;
  final bool isTechnicianValid;
  final bool isTechnicianAvailabilityValid;
  final bool isTimeValid;
  final bool hasTimeSelected;
  final void Function(int optionIndex, CartItemOptionEntity option)?
      onEditOption;
  final void Function(int optionIndex, CartItemOptionEntity option)?
      onEditTechnician;
  final void Function(int optionIndex, CartItemOptionEntity option)? onEditTime;

  const UIPaymentPackageItem({
    super.key,
    required this.entity,
    this.isTechnicianValid = true,
    this.isTechnicianAvailabilityValid = true,
    this.isTimeValid = true,
    required this.hasTimeSelected,
    this.onEditOption,
    this.onEditTechnician,
    this.onEditTime,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, idx) {
        return _buildOptionWidget(
          context,
          option: entity.selectedOptions.elementAt(idx),
          index: idx,
        );
      },
      separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h16),
      itemCount: entity.selectedOptions.length,
    );
  }

  Widget _buildOptionWidget(BuildContext context,
      {required int index, required CartItemOptionEntity option}) {
    return Row(
      children: [
        BorderImage.network(
          url: entity.thumbnail,
          widthImage: UISizes.square.r100,
          heightImage: UISizes.square.r100,
          borderRadius: UISizes.square.r8,
        ),
        SizedBox(width: UISizes.square.r12),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: UIText(
                        title:
                            "${entity.title} - ${option.title.withMinutesSuffix()}",
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.w600,
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.text,
                      ),
                    ),
                    SizedBox(width: UISizes.width.w8),
                    ConstrainedBox(
                      constraints: BoxConstraints(minWidth: UISizes.width.w72),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.topRight,
                          child: UIText(
                            title: context.vnd(
                              MoneyUtils.getServiceMoney(
                                price: option.price,
                                discount: option.discount,
                              ),
                            ),
                            titleColor: UIColors.green500,
                            titleSize: UISizes.font.sp14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemBuilder: (_, idx) {
                        if (idx >= (option.technicians?.length ?? 0))
                          return const SizedBox.shrink();
                        final technician = option.technicians!.elementAt(idx);
                        return Row(
                          children: [
                            BorderImage.network(
                              url: technician.technician.thumbnail,
                              widthImage: UISizes.square.r16,
                              heightImage: UISizes.square.r16,
                              borderRadius: UISizes.square.r2,
                            ),
                            SizedBox(width: UISizes.width.w8),
                            UIText(
                              title: technician.technician.name,
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp12,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (_, __) =>
                          SizedBox(height: UISizes.height.h2),
                      itemCount: option.technicians?.length ?? 0,
                    ),
                    if (!hasTimeSelected)
                      Padding(
                        padding: EdgeInsets.only(top: UISizes.height.h8),
                        child: UIText(
                          title: context.timeNotSelected,
                          titleSize: UISizes.font.sp12,
                          titleColor: UIColors.red500,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    else if (!isTimeValid)
                      Padding(
                        padding: EdgeInsets.only(top: UISizes.height.h8),
                        child: UIText(
                          title: context.timeTooFarMessage,
                          titleSize: UISizes.font.sp12,
                          titleColor: UIColors.red500,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    else if (!isTechnicianAvailabilityValid)
                      Padding(
                        padding: EdgeInsets.only(top: UISizes.height.h8),
                        child: UIText(
                          title: context.technicianBusyMessage,
                          titleSize: UISizes.font.sp12,
                          titleColor: UIColors.red500,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    else if (!isTechnicianValid)
                      Padding(
                        padding: EdgeInsets.only(top: UISizes.height.h8),
                        child: UIText(
                          title: context.technicianTooFarMessage,
                          titleSize: UISizes.font.sp12,
                          titleColor: UIColors.red500,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    SizedBox(height: UISizes.height.h8),
                    if (option.date != null && option.time != null)
                      UIText(
                        title: context.serveTimeFormatted(
                          DatetimeUtils.toDate(option.date!),
                          option.time ?? '00h00',
                        ),
                        titleColor: UIColors.title,
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w500,
                      ),
                    if (!hasTimeSelected && onEditTime != null)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: UIFullFillButton(
                          onPressed: () => onEditTime!(index, option),
                          isFullWidth: false,
                          backgroundColor: UIColors.primary,
                          autoFitText: true,
                          child: UIText(
                            title: context.selectTimeAgain,
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp13,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                    else if (!isTimeValid && onEditTime != null)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: UIFullFillButton(
                          onPressed: () => onEditTime!(index, option),
                          isFullWidth: false,
                          backgroundColor: UIColors.primary,
                          autoFitText: true,
                          child: UIText(
                            title: context.selectTimeAgain,
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp13,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    SizedBox(height: UISizes.height.h8),
                    if ((!isTechnicianAvailabilityValid ||
                            !isTechnicianValid) &&
                        onEditTechnician != null)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: UIFullFillButton(
                          onPressed: () => onEditTechnician!(index, option),
                          isFullWidth: false,
                          backgroundColor: UIColors.primary,
                          autoFitText: true,
                          child: UIText(
                            title: context.selectTechnicianAgain,
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp13,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    if (isTechnicianValid &&
                        isTechnicianAvailabilityValid &&
                        isTimeValid &&
                        onEditOption != null)
                      GestureDetector(
                        onTap: () => onEditOption!(index, option),
                        child: UIText(
                          title: context.edit,
                          titleColor: UIColors.primary,
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w600,
                          fontStyle: FontStyle.italic,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
