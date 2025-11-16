import 'dart:async';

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

class UITechnicianOrderPackageItem extends StatefulWidget {
  final TechnicianOrderEntity order;
  final OrderPackageServiceEntity package;
  final OrderServiceTypeEntity option;
  final AddressEntity? address;
  final DateTime? expirationTime;
  final VoidCallback? onExpired;

  const UITechnicianOrderPackageItem({
    super.key,
    required this.order,
    required this.package,
    required this.option,
    this.address,
    this.expirationTime,
    this.onExpired,
  });

  @override
  State<UITechnicianOrderPackageItem> createState() => _UITechnicianOrderPackageItemState();
}

class _UITechnicianOrderPackageItemState extends State<UITechnicianOrderPackageItem> {
  Timer? _timer;
  Duration? _remainingTime;
  bool _isExpired = false;

  @override
  void initState() {
    super.initState();
    if (widget.expirationTime != null) {
      _remainingTime = widget.expirationTime!.difference(DateTime.now());
      if (_remainingTime!.isNegative || _remainingTime == Duration.zero) {
        _remainingTime = Duration.zero;
        _isExpired = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          widget.onExpired?.call();
        });
      } else {
        _startTimer();
      }
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final newRemaining = widget.expirationTime!.difference(now);

      if (newRemaining.isNegative || newRemaining.inSeconds <= 0) {
        if (mounted) {
          setState(() {
            _remainingTime = Duration.zero;
            _isExpired = true;
            _timer?.cancel();
          });
          widget.onExpired?.call();
        } else {
          _timer?.cancel();
        }
      } else {
        if (mounted) {
          setState(() {
            _remainingTime = newRemaining;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    return
        Row(
          children: [
            Column(
              children: [
                UIText(
                  title: buildClientLabelFromCode(widget.order.client),
                  titleSize: UISizes.font.sp12,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: UISizes.height.h8),
                BorderImage.network(
                  url: widget.package.service?.thumbnail,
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
                      title: widget.package.service?.title.toUpperCase() ??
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
                              title: widget.option.serviceOption?.title
                                      .withMinutesSuffix() ??
                                  Constants.kEmpty,
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp12,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(width: UISizes.square.r8),
                            UIText(
                              title: context.quantity(widget.option.quantity),
                              titleColor: UIColors.title,
                              titleSize: UISizes.font.sp12,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(width: UISizes.square.r8),
                            UIText(
                              title: context.vnd(MoneyUtils.getServiceMoney(
                                price: widget.option.serviceOption?.price ?? 0,
                                discount: widget.option.serviceOption?.discount ?? 0,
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
                              schedule: widget.order.schedule,
                              serveTime: widget.order.serveTime,
                              durationMinutes:
                                  widget.option.serviceOption?.title.extractNumber() ??
                                      0,
                            ),
                            DatetimeUtils.toDate(widget.order.schedule),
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
                                title: widget.address?.address ?? "",
                                titleColor: UIColors.title,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        if (_remainingTime != null && _remainingTime!.inSeconds > 0) ...[
                          SizedBox(height: UISizes.height.h4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              UIText(
                                title: '${context.remainingTime}: ',
                                titleColor: UIColors.text,
                                titleSize: UISizes.font.sp12,
                              ),
                              UIText(
                                title: _formatDuration(_remainingTime!),
                                titleColor: UIColors.text,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ],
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
