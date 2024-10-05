import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class UIPromotionItem extends StatelessWidget {
  const UIPromotionItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: UISizes.height.h236,
      width: UISizes.width.w320,
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r16),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        vertical: UISizes.height.h12,
        horizontal: UISizes.width.w12,
      ),
      child: Column(
        children: [
          BorderImage.network(
            heightImage: UISizes.height.h120,
            widthImage: double.infinity,
            borderRadius: UISizes.square.r12,
            url:
                "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
          ),
          const Spacer(),
          UIText(
            title:
                "Ưu đãi tháng 9 - Giảm ngay 40% cho lần đặt thứ 3 trong tháng",
            maxLines: 2,
            fontWeight: FontWeight.w500,
            titleSize: UISizes.font.sp14,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h4),
          UIText(
            title:
                "Hand comment vertical pencil line. Rotate mask vector librarydz",
            maxLines: 2,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp12,
            titleColor: UIColors.title,
          ),
        ],
      ),
    );
  }
}
