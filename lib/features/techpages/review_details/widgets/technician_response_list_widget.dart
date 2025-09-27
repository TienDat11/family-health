import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class TechnicianResponseListWidget extends StatelessWidget {
  final CartItemEntity entity;

  const TechnicianResponseListWidget({
    super.key,
    required this.entity,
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
        );
      },
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h16);
      },
      itemCount: entity.selectedOptions.length,
    );
  }

  Widget _buildOptionWidget(
      BuildContext context, {
        required CartItemOptionEntity option,
      }) {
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIText(
                  title: entity.title.toUpperCase(),
                  maxLines: 2,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: UISizes.height.h8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        UIText(
                          title: option.title,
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
                          title: context.vnd(MoneyUtils.getServiceMoney(
                            price: option.price,
                            discount: option.discount,
                          )),
                          titleColor: UIColors.primaryColor,
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.square.r8),
                    UIText(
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
                    ),
                    SizedBox(height: UISizes.square.r8),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemBuilder: (_, idx) {
                        if (idx >= (option.technicians?.length ?? 0)) {
                          return Container();
                        }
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
                      separatorBuilder: (_, __) {
                        return SizedBox(height: UISizes.height.h2);
                      },
                      itemCount: option.technicians?.length ?? 1,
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
