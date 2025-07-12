import 'package:flutter/material.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';
import 'package:flutter/services.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

class TechnicianComplainDetailInfo extends StatelessWidget {
  final ComplainDetailEntity detail;
  const TechnicianComplainDetailInfo({Key? key, required this.detail}) : super(key: key);

  String _getGenderText(BuildContext context, String? gender) {
    switch (gender?.toLowerCase()) {
      case 'male':
        return context.male;
      case 'female':
        return context.female;
      case 'other':
        return context.other;
      default:
        return gender ?? '';
    }
  }

  String _formatCreatedAt(DateTime? createdAt) {
    if (createdAt == null) return '';
    return DatetimeUtils.formatDateTime(date: createdAt);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: 'Thông tin khiếu nại',
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h8),
          _row(context, 'Mã khiếu nại', detail.code, canCopy: true),
          _row(context, 'Mã đơn hàng', detail.order?.orderCode, canCopy: true, valueColor: UIColors.red500),
          _row(context, 'Mã khách hàng', detail.client?.id),
          _row(context, 'Tên khách hàng', detail.client?.fullName),
          _row(context, 'Số điện thoại', detail.client?.phoneNumber),
          _row(context, 'Giới tính', _getGenderText(context, detail.client?.gender)),
          _row(context, 'Quốc tịch', detail.client?.address),
          _row(context, 'Lý do', detail.reason),
          _row(context, 'Nội dung khiếu nại', detail.description),
          _row(context, 'Thời gian tạo khiếu nại', _formatCreatedAt(detail.createdAt)),
          _row(context, 'Trạng thái', '', trailing: _statusChip(detail.responseStatus), skipValueCheck: true),
        ],
      );
  }

  Widget _row(BuildContext context, String label, String? value, {bool canCopy = false, Color? valueColor, bool highlight = false, Widget? trailing, bool skipValueCheck = false}) {
    final displayValue = skipValueCheck ? (value ?? '') : ((value == null || value.isEmpty) ? context.notAvailable : value);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: UISizes.height.h4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          UIText(
            title: label,
            fontWeight: FontWeight.w500,
            titleSize: UISizes.font.sp14,
            titleColor: UIColors.title,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              UIText(
                title: displayValue,
                fontWeight: highlight ? FontWeight.w700 : FontWeight.w400,
                titleColor: valueColor ?? UIColors.text,
                titleSize: UISizes.font.sp14,
              ),
              if (canCopy && value != null && value.isNotEmpty) ...[
                SizedBox(width: UISizes.width.w4),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: value));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: UIText(title: 'Đã copy!')),
                    );
                  },
                  child: Icon(Icons.copy, size: 16, color: UIColors.primary),
                ),
              ],
              if (trailing != null) ...[
                SizedBox(width: UISizes.width.w8),
                trailing,
              ]
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusChip(String? status) {
    Color color = UIColors.gray400;
    String text = status ?? '';
    if (status == 'responded') {
      color = UIColors.green500;
      text = 'Đã phản hồi';
    } else if (status == 'yetResponse') {
      color = UIColors.orange500;
      text = 'Chờ phản hồi';
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: UISizes.width.w8, vertical: UISizes.height.h4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(UISizes.square.r8),
      ),
      child: UIText(
        title: text,
        titleColor: color,
        fontWeight: FontWeight.w600,
        titleSize: UISizes.font.sp12,
      ),
    );
  }
} 