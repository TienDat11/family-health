import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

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
        border: Border.all(color: UIColors.enableBorder),
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      padding: EdgeInsets.all(UISizes.square.r12),
      child: Column(
        children: [
          Row(
            children: [
              UIText(
                title: "Mã số may mắn",
                titleColor: UIColors.title,
                titleSize: UISizes.font.sp14,
              ),
              const Spacer(),
              Row(
                children: [
                  UIText(
                    title: entity.luckyNumberCode.toString(),
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                  SizedBox(width: UISizes.width.w12),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(ClipboardData(
                        text: entity.luckyNumberCode.toString(),
                      ));
                      ToastUtils.show(
                        context,
                        message: "Đã lưu số may mắn.",
                        title: "Sao chép thành công!",
                        bgColor: UIColors.green300,
                        prColor: UIColors.green500,
                      );
                    },
                    child: Icon(Icons.copy, size: 16, color: UIColors.primary),
                  ),
                ],
              )
            ],
          ),
          SizedBox(height: UISizes.height.h8),
          Row(
            children: [
              UIText(
                title: "Dịch vụ",
                titleColor: UIColors.title,
                titleSize: UISizes.font.sp14,
              ),
              const Spacer(),
              UIText(
                title: entity.service?.title.toUpperCase() ?? '',
                titleSize: UISizes.font.sp14,
                titleColor: UIColors.primary,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h8),
          Row(
            children: [
              UIText(
                title: "Mã giao dịch",
                titleColor: UIColors.title,
                titleSize: UISizes.font.sp14,
              ),
              const Spacer(),
              UIText(
                title: "#${entity.transactionCode ?? ' - '}",
                titleSize: UISizes.font.sp14,
                titleColor: UIColors.text,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
