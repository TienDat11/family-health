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
  final void Function(int optionIndex, CartItemOptionEntity option)? onEditOption;
  final void Function(int optionIndex, CartItemOptionEntity option)? onEditTechnician;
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

  T? _getField<T>(dynamic o, String k) {
    try {
      final m = o?.toJson();
      if (m is Map<String, dynamic>) {
        final v = m[k];
        if (v is T) return v;
      }
    } catch (_) {}
    try {
      if (k == 'estimateTimeIso') {
        final v = (o as dynamic).estimateTimeIso;
        if (v is T) return v;
      }
    } catch (_) {}
    try {
      if (k == 'estimateTimeString') {
        final v = (o as dynamic).estimateTimeString;
        if (v is T) return v;
      }
    } catch (_) {}
    try {
      if (k == 'distanceString') {
        final v = (o as dynamic).distanceString;
        if (v is T) return v;
      }
    } catch (_) {}
    return null;
  }

  Duration? _parseIso8601Duration(String iso) {
    final re = RegExp(r'^P(?:(\d+)D)?T(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?$');
    final m = re.firstMatch(iso);
    if (m == null) return null;
    final d = int.tryParse(m.group(1) ?? '0') ?? 0;
    final h = int.tryParse(m.group(2) ?? '0') ?? 0;
    final mi = int.tryParse(m.group(3) ?? '0') ?? 0;
    final s = int.tryParse(m.group(4) ?? '0') ?? 0;
    return Duration(days: d, hours: h, minutes: mi, seconds: s);
  }

  Duration? _parseViDuration(String s) {
    final re = RegExp(r'^\s*(\d+)\s*phút(?:\s+(\d+)\s*giây)?\s*$');
    final m = re.firstMatch(s.toLowerCase());
    if (m == null) return null;
    final mi = int.tryParse(m.group(1) ?? '0') ?? 0;
    final se = int.tryParse(m.group(2) ?? '0') ?? 0;
    return Duration(minutes: mi, seconds: se);
  }

  double? _parseDistanceKm(String? s) {
    if (s == null) return null;
    final raw = s.toLowerCase().replaceAll('km', '').trim();
    final match = RegExp(r'([\d]+([.,]\d+)?)').firstMatch(raw);
    if (match == null) return null;
    return double.tryParse(match.group(1)!.replaceAll(',', '.'));
  }

  Duration _durationFromKm(double km, {double kmPerHour = 40}) {
    final minutes = (km / kmPerHour) * 60.0;
    int m = minutes.floor();
    int s = ((minutes - m) * 60).round();
    if (s == 60) {
      m += 1;
      s = 0;
    }
    return Duration(minutes: m, seconds: s);
  }

  Duration _minDuration(Duration? a, Duration b) {
    if (a == null) return b;
    return a < b ? a : b;
  }

  Duration? _etaDuration(CartItemOptionEntity option) {
    final techs = option.technicians ?? const [];
    Duration? best;
    for (final t in techs) {
      final iso = _getField<String>(t, 'estimateTimeIso');
      if (iso != null && iso.isNotEmpty) {
        final d = _parseIso8601Duration(iso);
        if (d != null) {
          best = _minDuration(best, d);
          continue;
        }
      }
      final str = _getField<String>(t, 'estimateTimeString');
      if (str != null && str.isNotEmpty) {
        final d = _parseViDuration(str);
        if (d != null) {
          best = _minDuration(best, d);
          continue;
        }
      }
      final distStr = _getField<String>(t, 'distanceString');
      final km = _parseDistanceKm(distStr);
      if (km != null && km > 0) {
        final d = _durationFromKm(km);
        best = _minDuration(best, d);
      }
    }
    return best;
  }

  DateTime? _scheduledDateTime(CartItemOptionEntity o) {
    if (o.date == null || o.time == null || o.time!.isEmpty) return null;
    final parts = o.time!.split(':');
    final h = int.tryParse(parts.elementAt(0)) ?? 0;
    final m = int.tryParse(parts.elementAt(1)) ?? 0;
    final d = o.date!;
    return DateTime(d.year, d.month, d.day, h, m);
  }

  String _formatHHhmm(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h' 'h' '$m';
  }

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

  Widget _buildOptionWidget(BuildContext context, {required int index, required CartItemOptionEntity option}) {
    String? serveLabel;
    if (option.date != null && option.time != null) {
      final base = _scheduledDateTime(option);
      final eta = _etaDuration(option);
      final shown = eta == null ? base : base?.add(eta);
      if (shown != null) {
        serveLabel = context.serveTimeFormatted(
          DatetimeUtils.toDate(shown),
          _formatHHhmm(shown),
        );
      }
    }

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
                        title: "${entity.title} - ${option.title.withMinutesSuffix()}",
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
                        if (idx >= (option.technicians?.length ?? 0)) {
                          return const SizedBox.shrink();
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
                      separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h2),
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
                    if (serveLabel != null)
                      UIText(
                        title: serveLabel,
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
                    if ((!isTechnicianAvailabilityValid || !isTechnicianValid) && onEditTechnician != null)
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
                    if (isTechnicianValid && isTechnicianAvailabilityValid && isTimeValid && onEditOption != null)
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
