import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ComplainDetailRequestInfo extends StatelessWidget {
  final ComplainDetailEntity complain;
  const ComplainDetailRequestInfo({super.key, required this.complain});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title: 'Chi tiết yêu cầu',
          titleSize: UISizes.font.sp15,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        SizedBox(height: UISizes.height.h12),
        _buildDetailRow('Phương thức hoàn tiền', complain.plan),
        SizedBox(height: UISizes.height.h8),
        _buildDetailRow('Ngày xử lý', _formatDate(complain.dateHandle)),
        SizedBox(height: UISizes.height.h8),
        if (complain.order != null)
          _buildDetailRowCopy('Mã đơn hàng', complain.order?.orderCode, context),
        if (complain.transaction != null)
          _buildDetailRowCopy('Mã giao dịch', complain.transaction?.code, context),
      ],
    );
  }

  Widget _buildDetailRow(String label, String? value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        UIText(
          title: label,
          titleSize: UISizes.font.sp12,
          titleColor: UIColors.gray600,
          fontWeight: FontWeight.w500,
        ),
        UIText(
          title: value ?? '---',
          titleSize: UISizes.font.sp14,
          titleColor: UIColors.text,
        ),
      ],
    );
  }

  Widget _buildDetailRowCopy(String label, String? value, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        UIText(
          title: label,
          titleSize: UISizes.font.sp12,
          titleColor: UIColors.gray600,
          fontWeight: FontWeight.w500,
        ),
        Row(
          children: [
            UIText(
              title: value ?? '---',
              titleSize: UISizes.font.sp14,
              titleColor: UIColors.text,
            ),
            SizedBox(width: UISizes.width.w4),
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
        )
      ],
    );
  }

  String? _formatDate(DateTime? date) {
    if (date == null) return null;
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}
