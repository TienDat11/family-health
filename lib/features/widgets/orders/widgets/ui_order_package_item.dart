import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class UIOrderPackageItem extends StatelessWidget {
  final bool? hasPayment;
  final bool? isApprovalPayment;
  final OrderPackageServiceEntity entity;
  final Function(OrderServiceTypeEntity)? onServiceItemPressed;

  const UIOrderPackageItem({
    super.key,
    required this.entity,
    this.onServiceItemPressed,
    this.hasPayment,
    this.isApprovalPayment,
  });

  int _extraMinutesFromEstimate(String? text) {
    if (text == null) return 0;
    final s = text.trim();
    if (s.isEmpty) return 0;

    final mMatch = RegExp(r'(\d+)\s*phút', caseSensitive: false).firstMatch(s);
    final gMatch = RegExp(r'(\d+)\s*giây', caseSensitive: false).firstMatch(s);

    final m = int.tryParse(mMatch?.group(1) ?? '0') ?? 0;
    final sec = int.tryParse(gMatch?.group(1) ?? '0') ?? 0;

    return m + (sec > 0 ? 1 : 0);
  }

  String _timeRangeWithEstimate({
    required DateTime schedule,
    required String serveTime,
    required int baseDuration,
    String? estimateTimeDirect,
    String? estimateTimeFromTech,
  }) {
    final est =
        (estimateTimeDirect != null && estimateTimeDirect.trim().isNotEmpty)
            ? estimateTimeDirect
            : (estimateTimeFromTech ?? '');
    final extra = _extraMinutesFromEstimate(est);
    final total = baseDuration + extra;

    return DatetimeUtils.serveTime(
      schedule: schedule,
      serveTime: serveTime,
      durationMinutes: total,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h16);
      },
      itemBuilder: (_, idx) {
        final serviceType = entity.serviceTypes.elementAt(idx);
        return GestureDetector(
          onTap: () {
            if (onServiceItemPressed != null) {
              onServiceItemPressed?.call(serviceType);
            }
          },
          child: Row(
            children: [
              BorderImage.network(
                url: entity.service?.thumbnail,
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
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: (entity.service?.title ?? Constants.kEmpty)
                                  .toUpperCase(),
                              maxLines: 2,
                              fontWeight: FontWeight.w600,
                              titleSize: UISizes.font.sp14,
                              titleColor: UIColors.text,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (isApprovalPayment == true &&
                              hasPayment == true) ...[
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h4,
                                horizontal: UISizes.width.w8,
                              ),
                              decoration: BoxDecoration(
                                color: UIColors.green50,
                                borderRadius:
                                    BorderRadius.circular(UISizes.square.r8),
                              ),
                              child: UIText(
                                title: "Đã thanh toán",
                                fontWeight: FontWeight.w500,
                                titleSize: UISizes.font.sp12,
                                titleColor: UIColors.green500,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                          if (hasPayment == false) ...[
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h4,
                                horizontal: UISizes.width.w8,
                              ),
                              decoration: BoxDecoration(
                                color: UIColors.blue50,
                                borderRadius:
                                    BorderRadius.circular(UISizes.square.r8),
                              ),
                              child: UIText(
                                title: "Chờ thanh toán",
                                fontWeight: FontWeight.w500,
                                titleSize: UISizes.font.sp12,
                                titleColor: UIColors.blue500,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                          if (isApprovalPayment == false &&
                              hasPayment == true) ...[
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h4,
                                horizontal: UISizes.width.w8,
                              ),
                              decoration: BoxDecoration(
                                color: UIColors.orange50,
                                borderRadius:
                                    BorderRadius.circular(UISizes.square.r8),
                              ),
                              child: UIText(
                                title: "Chờ duyệt",
                                fontWeight: FontWeight.w500,
                                titleSize: UISizes.font.sp12,
                                titleColor: UIColors.orange500,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ]
                        ],
                      ),
                      SizedBox(height: UISizes.height.h12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              UIText(
                                title: context.numOfMinutes(
                                  int.tryParse(
                                          serviceType.serviceOption?.title ??
                                              '0') ??
                                      0,
                                ),
                                titleColor: UIColors.title,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(width: UISizes.square.r8),
                              UIText(
                                title: context
                                    .quantityFormatted(serviceType.quantity),
                                titleColor: UIColors.title,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(width: UISizes.square.r8),
                              UIText(
                                title: context.vnd(
                                  MoneyUtils.getServiceMoney(
                                    price:
                                        serviceType.serviceOption?.price ?? 0,
                                    discount:
                                        serviceType.serviceOption?.discount ??
                                            0,
                                  ),
                                ),
                                titleColor: UIColors.primaryColor,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                          if (serviceType.schedule != null &&
                              serviceType.serveTime != null) ...[
                            SizedBox(height: UISizes.square.r8),
                            UIText(
                              title: context.serveTimeFormatted(
                                _timeRangeWithEstimate(
                                  schedule: serviceType.schedule!,
                                  serveTime: serviceType.serveTime!,
                                  baseDuration: serviceType.serviceOption?.title
                                          .extractNumber() ??
                                      0,
                                  estimateTimeDirect: serviceType.estimateTime,
                                  estimateTimeFromTech:
                                      serviceType.orderTechnicians.isNotEmpty
                                          ? serviceType.orderTechnicians.first
                                              .estimateTime
                                          : null,
                                ),
                                DatetimeUtils.toDate(serviceType.schedule!),
                              ),
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp12,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                          SizedBox(height: UISizes.square.r8),
                          ListView.separated(
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (_, idx) {
                              final orderTechnician =
                                  serviceType.orderTechnicians.elementAt(idx);
                              return Row(
                                children: [
                                  BorderImage.network(
                                    url: orderTechnician.technician?.thumbnail,
                                    widthImage: UISizes.square.r16,
                                    heightImage: UISizes.square.r16,
                                    borderRadius: UISizes.square.r2,
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: orderTechnician.technician?.name ??
                                        Constants.kEmpty,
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
                            itemCount: serviceType.orderTechnicians.length,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
      itemCount: entity.serviceTypes.length,
    );
  }
}
