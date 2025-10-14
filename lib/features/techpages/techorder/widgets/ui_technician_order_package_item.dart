import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class UITechnicianOrderPackageItem extends StatelessWidget {
  final TechnicianOrderEntity order;
  final OrderPackageServiceEntity package;
  final OrderServiceTypeEntity option;
  final AddressEntity? address;

  const UITechnicianOrderPackageItem({
    super.key,
    required this.order,
    required this.package,
    required this.option,
    this.address,
  });

  @override
  Widget build(BuildContext context) {
    return
        Row(
          children: [
            Column(
              children: [
                UIText(
                  title: buildClientLabelFromCode(order.client),
                  titleSize: UISizes.font.sp12,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: UISizes.height.h8),
                BorderImage.network(
                  url: package.service?.thumbnail,
                  widthImage: UISizes.square.r100,
                  heightImage: UISizes.square.r100,
                  borderRadius: UISizes.square.r8,
                ),
              ],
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
                      title: package.service?.title.toUpperCase() ??
                          Constants.kEmpty,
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
                              title: option.serviceOption?.title
                                      .withMinutesSuffix() ??
                                  Constants.kEmpty,
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp12,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(width: UISizes.square.r8),
                            UIText(
                              title: context.quantity(option.quantity),
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp12,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(width: UISizes.square.r8),
                            UIText(
                              title: context.vnd(MoneyUtils.getServiceMoney(
                                price: option.serviceOption?.price ?? 0,
                                discount: option.serviceOption?.discount ?? 0,
                              )),
                              titleColor: UIColors.primaryColor,
                              titleSize: UISizes.font.sp12,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        SizedBox(height: UISizes.height.h4),
                        UIText(
                          title: context.serveTimeFormatted(
                            DatetimeUtils.serveTime(
                              schedule: order.schedule,
                              serveTime: order.serveTime,
                              durationMinutes:
                                  option.serviceOption?.title.extractNumber() ??
                                      0,
                            ),
                            DatetimeUtils.toDate(order.schedule),
                          ),
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(height: UISizes.height.h4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              UISvgs.pinSvg,
                              width: UISizes.square.r16,
                              height: UISizes.square.r16,
                            ),
                            SizedBox(width: UISizes.width.w4),
                            Expanded(
                              child: UIText(
                                title: address?.address ?? "",
                                titleColor: UIColors.title,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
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
