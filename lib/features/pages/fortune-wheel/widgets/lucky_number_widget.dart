import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class LuckyNumberWidget extends StatelessWidget {
  final LuckyNumberEntity entity;
  const LuckyNumberWidget({
    super.key,
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              UIText(
                title: "Mã số may mắn",
              ),
              Row(
                children: [
                  UIText(
                    title: entity.luckyNumberCode.toString(),
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.text,
                  ),
                  SizedBox(width: UISizes.width.w4),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: "AAAA"));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Đã copy mã khiếu nại!')),
                      );
                    },
                    child: Icon(Icons.copy, size: 16, color: UIColors.primary),
                  ),
                ],
              )
            ],
          ),
          Row(
            children: [
              UIText(title: "Dịch vụ"),
            ],
          ),
          Row(
            children: [
              UIText(title: "Mã giao dịch"),
            ],
          ),
        ],
      ),
    );
  }
}
