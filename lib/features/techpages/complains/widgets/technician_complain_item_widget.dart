import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:flutter/services.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';
import 'package:intl/intl.dart';

class TechnicianComplainItemWidget extends StatelessWidget {
  final TechnicianComplainEntity complain;
  final VoidCallback? onDetail;

  const TechnicianComplainItemWidget({
    super.key,
    required this.complain,
    this.onDetail,
  });

  String _formatDateTime(DateTime dateTime) {
    return DateFormat('HH:mm, dd/MM/yyyy').format(dateTime);
  }

  String get _createdAt {
    return complain.dateRequest != null
        ? 'Tạo lúc: ${_formatDateTime(complain.dateRequest!)}'
        : 'N/A';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r12),
      decoration: BoxDecoration(
        color: UIColors.white,
        border: Border.all(color: UIColors.white, width: 1),
        borderRadius: BorderRadius.circular(UISizes.square.r8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  UIText(
                    title: 'Mã khiếu nại',
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w500,
                    titleSize: UISizes.font.sp14,
                  ),
                  SizedBox(width: 2),
                  UIText(
                    title: '#${complain.code}',
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp12,
                  ),
                  SizedBox(width: UISizes.width.w12),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: complain.code));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Đã copy mã khiếu nại!')),
                      );
                    },
                    child: Icon(Icons.copy, size: 16, color: UIColors.primary),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: UIColors.red100,
                  borderRadius: BorderRadius.circular(UISizes.square.r80),
                ),
                child: UIText(
                  title: complain.responseStatusText,
                  titleColor: UIColors.red400,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp12,
                ),
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h8),
          Row(
            children: [
              UIText(
                title: 'Mã đơn hàng #${complain.order?.orderCode ?? 'N/A'}',
                titleColor: UIColors.red500,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp13,
              ),
              SizedBox(width: UISizes.width.w12),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: complain.code));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Đã copy mã khiếu nại!')),
                  );
                },
                child: Icon(Icons.copy, size: 16, color: UIColors.red500),
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h8),
          if (complain.order != null &&
              complain.order!.services != null &&
              complain.order!.services!.isNotEmpty) ...[
            ...complain.order!.services!.map(
              (service) => UIOrderPackageItem(
                entity: service,
              ),
            ),
            SizedBox(height: UISizes.height.h12),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: 'Lý do:',
                titleColor: UIColors.text,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp12,
              ),
              SizedBox(width: 4),
              Expanded(
                child: UIText(
                  title: complain.reason ??
                      complain.description ??
                      'Không có lý do',
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp12,
                ),
              ),
              SizedBox(width: UISizes.height.h8),
              UIOutlinedButton(
                onPressed: onDetail,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: UIColors.primary),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  padding: EdgeInsets.symmetric(
                      horizontal: UISizes.height.h16,
                      vertical: UISizes.width.w4),
                ),
                child: UIText(
                  title: 'Chi tiết',
                  titleColor: UIColors.primary,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp12,
                ),
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h4),
          UIText(
            title: _createdAt,
            titleColor: UIColors.gray500,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp11,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
    );
  }
}
