import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/history_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class UIComboHistoryItem extends StatelessWidget {
  final HistoryServiceEntity entity;
  final String? formattedDate;

  const UIComboHistoryItem({
    super.key,
    required this.entity,
    this.formattedDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: UISizes.height.h16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BorderImage.network(
            url: entity.image,
            widthImage: UISizes.square.r100,
            heightImage: UISizes.square.r100,
            borderRadius: UISizes.square.r8,
          ),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIText(
                  title: (entity.name).toUpperCase(),
                  maxLines: 2,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: UISizes.height.h8),
                if (entity.listServiceType.isNotEmpty)
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: entity.listServiceType.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: UISizes.height.h8),
                    itemBuilder: (_, idx) {
                      final type = entity.listServiceType[idx];

                      final technician =
                          type.technicians.firstOrNull?.technician;
                      final ktvImage = (technician?.images.isNotEmpty ?? false)
                          ? technician!.images.first
                          : '';
                      final ktvName = technician?.name ?? '';

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              UIText(
                                title: "${type.name} phút",
                                titleColor: UIColors.title,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(width: UISizes.square.r8),
                              UIText(
                                title: "x${type.quantity}",
                                titleColor: UIColors.title,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                          if (ktvName.isNotEmpty) ...[
                            SizedBox(height: UISizes.height.h4),
                            Row(
                              children: [
                                BorderImage.network(
                                  url: ktvImage,
                                  widthImage: UISizes.width.w18,
                                  heightImage: UISizes.height.h18,
                                  borderRadius: UISizes.square.r10,
                                ),
                                SizedBox(width: UISizes.square.r8),
                                Expanded(
                                  child: UIText(
                                    title: "$ktvName",
                                    titleColor: UIColors.text,
                                    fontWeight: FontWeight.w500,
                                    titleSize: UISizes.font.sp12,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            )
                          ],
                          if (formattedDate != null &&
                              formattedDate!.isNotEmpty) ...[
                            SizedBox(height: UISizes.height.h8),
                            UIText(
                              title: "$formattedDate",
                              titleColor: UIColors.text,
                              titleSize: UISizes.font.sp12,
                              fontWeight: FontWeight.w500,
                            )
                          ]
                        ],
                      );
                    },
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
