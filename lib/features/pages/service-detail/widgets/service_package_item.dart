import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_package_widget.dart';
import 'package:glasses/features/pages/service-detail/widgets/service_tag_item.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ServicePackageItem extends StatelessWidget {
  final PackageServiceEntity entity;
  final bool isSelected;
  final OnPackageServiceItemClick? onSelect;

  const ServicePackageItem({
    super.key,
    required this.entity,
    this.isSelected = false,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    if (entity.options.isEmpty) {
      return const SizedBox.shrink();
    }

    List<PackageServiceOptionEntity> options = entity.options;

    return GestureDetector(
      onTap: () {
        onSelect?.call(entity.id);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.square.r8,
          vertical: UISizes.square.r8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? UIColors.lightBlue50 : UIColors.white,
          borderRadius: BorderRadius.circular(UISizes.square.r8),
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
            )
          ],
          border: Border.all(
            color: isSelected ? UIColors.primary : UIColors.white,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BorderImage.network(
              url: entity.thumbnail,
              borderRadius: UISizes.square.r8,
              widthImage: UISizes.square.r124,
              heightImage: UISizes.square.r124,
            ),
            SizedBox(width: UISizes.width.w8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: entity.title.toUpperCase(),
                          titleColor: UIColors.text,
                          fontWeight: FontWeight.w600,
                          titleSize: UISizes.font.sp14,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ),
                      const ServiceTagItem.hot(),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h12),
                  ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (_, idx) {
                      final option = options.elementAt(idx);
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: UIText(
                              title: context.numOfMinutes(
                                int.tryParse(option.title) ?? 0,
                              ),
                              titleColor: UIColors.text,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          SizedBox(width: UISizes.width.w2),
                          Visibility(
                            visible: option.discount != 0,
                            child: UIText(
                              title: context.vnd(
                                MoneyUtils.getServiceMoney(
                                  price: option.price,
                                  discount: 0,
                                ),
                              ),
                              titleColor: UIColors.discountPrice,
                              fontWeight: FontWeight.w300,
                              titleSize: UISizes.font.sp12,
                              fontStyle: FontStyle.italic,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          SizedBox(width: UISizes.width.w4),
                          UIText(
                            title: context.vnd(
                              MoneyUtils.getServiceMoney(
                                price: option.price,
                                discount: option.discount,
                              ),
                            ),
                            titleColor: UIColors.primaryColor,
                            fontWeight: FontWeight.w600,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (_, __) {
                      return SizedBox(height: UISizes.height.h4);
                    },
                    itemCount: options.length,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
