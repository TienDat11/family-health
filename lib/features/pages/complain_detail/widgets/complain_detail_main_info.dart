import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';

class ComplainDetailMainInfo extends StatelessWidget {
  final ComplainDetailEntity complain;
  const ComplainDetailMainInfo({super.key, required this.complain});

  @override
  Widget build(BuildContext context) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
          SizedBox(height: UISizes.height.h16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UIText(
                title: 'Tổng tiền hoàn lại',
                titleSize: UISizes.font.sp13,
                titleColor: UIColors.gray600,
                fontWeight: FontWeight.w500,
              ),
              UIText(
                title: _formatMoney(complain.order?.total),
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w700,
                titleColor: UIColors.primary,
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          _buildDetailRow('Lý do', complain.reason),
          SizedBox(height: UISizes.height.h8),
          _buildDetailRow('Mô tả', complain.description),
          if (complain.listImage != null && complain.listImage!.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: UISizes.height.h8),
              child: Row(
                children: [
                  ...complain.listImage!.map((img) => Padding(
                        padding: EdgeInsets.only(right: UISizes.width.w8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(UISizes.square.r6),
                          child: Image.network(
                            img,
                            width: UISizes.square.r40,
                            height: UISizes.square.r40,
                            fit: BoxFit.cover,
                          ),
                        ),
                      )),
                ],
              ),
            ),
        ],
      );
  }

  Widget _buildDetailRow(String label, String? value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        UIText(
          title: '$label :',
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

  String _formatMoney(num? value) {
    if (value == null) return '---';
    return '${value.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',')} đ';
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
} 