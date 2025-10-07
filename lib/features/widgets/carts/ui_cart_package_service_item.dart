import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_swipe_action_cell/core/cell.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class UiCartPackageServiceItem extends StatelessWidget {
  final CartItemEntity entity;
  final VoidCallback? onEditPressed;
  final VoidCallback? onOptionEditPressed;
  final Function(CartItemEntity, CartItemOptionEntity, bool) onItemSelected;
  final Function(CartItemEntity, CartItemOptionEntity)? onDeleteItemPressed;

  const UiCartPackageServiceItem({
    super.key,
    this.onEditPressed,
    this.onOptionEditPressed,
    this.onDeleteItemPressed,
    required this.entity,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (entity.selectedOptions.isEmpty) {
      return _buildPackageItem(context);
    }
    return ListView.separated(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h16);
      },
      itemBuilder: (_, idx) {
        final item = entity.selectedOptions[idx];
        return SwipeActionCell(
          backgroundColor: UIColors.white,
          key: ObjectKey(item.uuid),
          trailingActions: [
            SwipeAction(
              title: context.delete,
              style: TextStyle(
                fontSize: UISizes.font.sp14,
                color: UIColors.white,
                fontWeight: FontWeight.w600,
              ),
              onTap: (CompletionHandler handler) async {
                onDeleteItemPressed?.call(entity, item);
              },
              color: UIColors.red500,
            )
          ],
          child: _buildPackageItem(
            context,
            option: entity.selectedOptions[idx],
          ),
        );
      },
      itemCount: entity.selectedOptions.length,
    );
  }

  Widget _buildPackageItem(
    BuildContext context, {
    CartItemOptionEntity? option,
  }) {
    return Row(
      children: [
        UICheckboxButton(
          color: !(option?.isEnabled ?? false)
              ? UIColors.gray400
              : UIColors.primary,
          isSelected: option?.isSelected ?? false,
          onChanged: (newVal) {
            if (option == null || !option.isEnabled) {
              return;
            }
            onItemSelected.call(entity, option, newVal);
          },
        ),
        SizedBox(width: UISizes.square.r12),
        Expanded(
          child: GestureDetector(
            onTap: () {
              if (option == null) {
                onEditPressed?.call();
              } else {
                onOptionEditPressed?.call();
              }
            },
            child: Container(
              color: Colors.white,
              child: Row(
                children: [
                  BorderImage.network(
                    url: entity.thumbnail,
                    borderRadius: UISizes.square.r8,
                    heightImage: UISizes.square.r100,
                    widthImage: UISizes.square.r100,
                  ),
                  SizedBox(width: UISizes.square.r12),
                  Expanded(
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: UISizes.square.r4),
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
                              SvgPicture.asset(
                                UISvgs.editSvg,
                                width: UISizes.square.r24,
                                height: UISizes.square.r24,
                                colorFilter: ColorFilter.mode(
                                  UIColors.title,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: UISizes.square.r12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildBookOption(context, option: option),
                              SizedBox(height: UISizes.square.r8),
                              _buildBookTime(option: option, context: context),
                              SizedBox(height: UISizes.square.r8),
                              _buildBookTechnician(
                                  option: option, context: context),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildBookOption(
    BuildContext context, {
    CartItemOptionEntity? option,
  }) {
    if (option != null) {
      return Row(
        children: [
          UIText(
            title: context.numOfMinutes(int.tryParse(option.title) ?? 0),
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(width: UISizes.square.r8),
          UIText(
            title: context.numOfOption(option.numOfOption),
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(width: UISizes.square.r8),
          UIText(
            title: context.vnd(
              MoneyUtils.getServiceMoney(
                price: option.price,
                discount: option.discount,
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
      title: context.packageNotSelected,
      titleColor: UIColors.hint,
      titleSize: UISizes.font.sp12,
      fontWeight: FontWeight.w400,
      fontStyle: FontStyle.italic,
    );
  }

  Widget _buildBookTime({
    CartItemOptionEntity? option,
    required BuildContext context,
  }) {
    if (option == null || option.date == null) {
      return UIText(
        title: context.timeNotSelected,
        titleColor: UIColors.hint,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic,
      );
    }

    return UIText(
      title: context.serveTimeFormatted(
        DatetimeUtils.serveTime(
          schedule: option.date!,
          serveTime: option.time!,
          durationMinutes: option.title.extractNumber(),
        ),
        DatetimeUtils.toDate(option.date!),
      ),
      titleColor: UIColors.title,
      titleSize: UISizes.font.sp12,
      fontWeight: FontWeight.w500,
    );
  }

  Widget _buildBookTechnician({
    CartItemOptionEntity? option,
    required BuildContext context,
  }) {
    if (option?.technicians == null) {
      return UIText(
        title: context.technicianNotSelected,
        titleColor: UIColors.hint,
        titleSize: UISizes.font.sp12,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic,
      );
    }

    if (option!.technicians!.isEmpty) {
      // return Row(
      //   children: [
      //     SvgPicture.asset(
      //       UISvgs.system,
      //       width: UISizes.square.r16,
      //       height: UISizes.square.r16,
      //     ),
      //     SizedBox(width: UISizes.width.w8),
      //     UIText(
      //       title: context.systemAllocation,
      //       titleColor: UIColors.red500,
      //       titleSize: UISizes.font.sp12,
      //       fontWeight: FontWeight.w400,
      //       fontStyle: FontStyle.italic,
      //     ),
      //   ],
      // );
      // TODO: ĐỢI CHỨC NĂNG TỰ PHÂN BỐ HOÀN THÀNH
      return Row(
        children: [
          UIText(
            title: context.pleaseEnterTheTechnician,
            titleColor: UIColors.red500,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w400,
            fontStyle: FontStyle.italic,
          ),
        ],
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, idx) {
        final ExpertiseTechnicianDistanceEntity technician =
            option.technicians!.elementAt(idx);
        return Row(
          children: [
            BorderImage.network(
              url: technician.technician.thumbnail,
              borderRadius: UISizes.square.r2,
              widthImage: UISizes.square.r16,
              heightImage: UISizes.square.r16,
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
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h4);
      },
      itemCount: option.technicians?.length ?? 0,
    );
  }
}
