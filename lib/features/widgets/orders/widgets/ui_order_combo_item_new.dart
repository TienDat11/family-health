import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';

class UIOrderComboItemNew extends StatelessWidget {
  final OrderEntity entity;
  final VoidCallback? onPressedUse;
  final VoidCallback? onPressedHeader;
  final bool isUsing;

  const UIOrderComboItemNew({
    super.key,
    required this.entity,
    this.onPressedUse,
    this.onPressedHeader,
    this.isUsing = false,
  });

  String _formatExpire(DateTime? dt) {
    if (dt == null) return '';
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final y = dt.year.toString();
    return '$d/$m/$y';
  }

  // SỬA: TẠO HÀM LOGIC TÍNH NGÀY HẾT HẠN
  DateTime? _getExpiryDate(OrderEntity entity) {
    // Ưu tiên 1: Lấy `expireDate` (cho combo V1 cũ)
    if (entity.expireDate != null) {
      return entity.expireDate;
    }

    // Ưu tiên 2: Tính toán cho combo V2 mới
    // Logic: activateTime + usageTimeMinutes
    final activationTimeString = entity.activateTime;
    final durationMinutes = entity.usageTimeMinutes;

    // Nếu chưa kích hoạt (activateTime == null) hoặc không có thời hạn (usageTime == null)
    if (activationTimeString == null || durationMinutes == null) {
      return null;
    }

    final activationTime = DateTime.tryParse(activationTimeString);
    if (activationTime == null) {
      return null;
    }

    // Trả về ngày kích hoạt + số phút
    return activationTime.add(Duration(minutes: durationMinutes));
  }

  String _statusText(String? raw) {
    switch (raw) {
      case 'daKichHoat':
        return 'Đã kích hoạt';
      case 'choKichHoat':
        return 'Chờ kích hoạt';
      case 'tuChoiKichHoat':
        return 'Từ chối kích hoạt';
      case 'hoanThanh':
        return 'Hoàn thành';
      case 'daHuy':
        return 'Đã hủy';
      default:
        return '';
    }
  }

  Color _statusColor(String? raw) {
    switch (raw) {
      case 'daKichHoat':
        return UIColors.primary;
      case 'choKichHoat':
        return UIColors.orange500;
      case 'tuChoiKichHoat':
        return UIColors.red500;
      case 'hoanThanh':
        return UIColors.primary;
      case 'daHuy':
        return UIColors.red500;
      default:
        return UIColors.red500;
    }
  }

  @override
  Widget build(BuildContext context) {
    final serviceName =
        entity.combo?.service?.title ?? entity.service?.title ?? '';
    final comboTitle = entity.combo?.title ?? entity.title;
    final usageTime = entity.usageTimeMinutes ?? entity.combo?.usageTime ?? 0;
    final totalUses = entity.totalUses();
    final remaining = entity.numberUsageRemaining ?? 0;
    final canUse = entity.canUseCombo();
    final statusText = _statusText(entity.comboStatusRaw);

    int? daysDuration;
    // SỬA: Tính toán ngày hết hạn dựa trên logic mới
    final calculatedExpireDate = _getExpiryDate(entity);

    if (calculatedExpireDate != null && entity.orderDate != null) {
      // Dùng activateTime (nếu có) hoặc orderDate làm ngày bắt đầu
      final startTime = (entity.activateTime != null
              ? DateTime.tryParse(entity.activateTime!)
              : entity.orderDate) ??
          entity.orderDate;
      final diff = calculatedExpireDate.difference(startTime);
      daysDuration = diff.inDays;
    }

    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          ),
        ],
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onPressedHeader,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(UISizes.square.r12),
              color: UIColors.green500,
              child: UIText(
                title: comboTitle.toUpperCase(),
                titleColor: UIColors.white,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp16,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(UISizes.square.r12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BorderImage.network(
                      url: entity.combo?.thumbnail ?? entity.service?.thumbnail,
                      widthImage: UISizes.width.w120,
                      heightImage: UISizes.height.h84,
                      borderRadius: UISizes.square.r8,
                    ),
                    SizedBox(width: UISizes.square.r12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UIText(
                            title: serviceName.isNotEmpty
                                ? '$serviceName – $comboTitle x $totalUses lần'
                                : '$comboTitle x $totalUses lần',
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp14,
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(height: UISizes.height.h6),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: UISizes.square.r6,
                            runSpacing: 0,
                            children: [
                              UIRichText(
                                title: '${usageTime}p x $totalUses lần sử dụng',
                                titleColor: UIColors.text,
                                titleSize: UISizes.font.sp12,
                                fontWeight: FontWeight.w400,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if ((entity.giveMore ?? 0) > 0)
                                UIRichText(
                                  title: 'Tặng thêm ${entity.giveMore} lần',
                                  titleColor: UIColors.primary,
                                  titleSize: UISizes.font.sp12,
                                  fontWeight: FontWeight.w600,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                          if (daysDuration != null)
                            Padding(
                              padding: EdgeInsets.only(top: UISizes.height.h4),
                              child: UIText(
                                title: 'Thời hạn sử dụng: $daysDuration ngày',
                                titleColor: UIColors.text,
                                titleSize: UISizes.font.sp12,
                              ),
                            ),
                          Padding(
                            padding: EdgeInsets.only(top: UISizes.height.h6),
                            child: UIText(
                              title: context.vnd(
                                MoneyUtils.getServiceMoney(
                                  price: entity.total,
                                  discount: 0,
                                ),
                              ),
                              titleColor: UIColors.primaryColor,
                              titleSize: UISizes.font.sp13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: UISizes.square.r12,
              vertical: UISizes.square.r8,
            ),
            child: Row(
              children: [
                // LEFT: expands
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          UIText(
                            title: context.status,
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(width: UISizes.square.r6),
                          UIText(
                            title: statusText,
                            titleColor: _statusColor(entity.comboStatusRaw),
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      SizedBox(height: UISizes.height.h2),
                      Builder(
                        builder: (context) {
                          final formattedExpire =
                              _formatExpire(calculatedExpireDate);
                          final line = context.remainingAndExpiryLine(
                              remaining, totalUses, formattedExpire);
                          return UIRichText(
                            title: line,
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w600,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(width: UISizes.square.r12),
                SizedBox(
                  width: UISizes.height.h78,
                  height: UISizes.width.w32,
                  child: canUse
                      ? UIOutlinedButton(
                          onPressed: isUsing ? null : onPressedUse,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: UIColors.primary),
                            foregroundColor: UIColors.primary,
                            backgroundColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(UISizes.square.r8),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: UISizes.square.r12,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ).merge(AppButtonStyle.outlinedButtonStyle),
                          child: isUsing
                              ? Center(
                                  child: SizedBox(
                                    width: UISizes.square.r16,
                                    height: UISizes.square.r16,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                )
                              : UIText(
                                  title: context.use,
                                  titleColor: UIColors.primary,
                                  titleSize: UISizes.font.sp12,
                                  fontWeight: FontWeight.w600,
                                ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
