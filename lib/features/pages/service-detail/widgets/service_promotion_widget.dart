import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ServicePromotionWidget extends StatelessWidget {
  const ServicePromotionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title: context.promotion,
          titleColor: UIColors.text,
          fontWeight: FontWeight.w700,
          titleSize: UISizes.font.sp16,
        ),
        SizedBox(height: UISizes.height.h12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(UISizes.square.r16),
          ),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  UIImages.savingBackground,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(UISizes.square.r16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: context.savingTitle,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w900,
                      titleColor: UIColors.savingTitle,
                    ),
                    SizedBox(height: UISizes.height.h12),
                    PromotionItemLine(
                      dotColor: UIColors.savingDot,
                      promotionContent:
                          "Bạn được khuyến mãi 10% giá dịch vụ cho mỗi lần sử dụng. Nếu không sử dụng khuyến mãi ở lần sử dụng dịch vụ này, khuyến mãi sẽ tự động cộng dồn vào lần dùng dịch vụ tiếp theo.",
                    ),
                    SizedBox(height: UISizes.height.h12),
                    PromotionItemLine(
                      dotColor: UIColors.savingDot,
                      promotionContent:
                          "Tích trữ 4 lần khuyến mãi sẽ được MIỄN PHÍ gói dịch vụ cho lần sử dụng thứ 5.",
                    ),
                    SizedBox(height: UISizes.height.h12),
                    PromotionItemLine(
                      dotColor: UIColors.savingDot,
                      promotionContent:
                          "Ví dụ: Lần 1 bạn không dùng khuyến mãi 10% trên giá gói. Lần tiếp theo bạn sẽ được khuyến mãi 20%, tương tự 30%, 40% cho các lần tiếp theo. Lần thứ 5 được Miễn phí gói dịch vụ.",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: UISizes.height.h12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(UISizes.square.r16),
          ),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  UIImages.luckyBackground,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(UISizes.square.r16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: context.luckyDrawTitle,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w900,
                      titleColor: UIColors.luckyTitle,
                    ),
                    SizedBox(height: UISizes.height.h12),
                    PromotionItemLine(
                      dotColor: UIColors.luckyDot,
                      promotionContent:
                          "Mỗi 1 lần sử dụng dịch vụ (không sử dụng khuyến mãi 10%) bạn sẽ được gắn một mã số trúng thưởng.",
                    ),
                    SizedBox(height: UISizes.height.h12),
                    PromotionItemLine(
                      dotColor: UIColors.luckyDot,
                      promotionContent:
                          "Mã số trúng thưởng sẽ được quay hàng tháng tại fanpage Facebook: Family Health. Với những phần quà hấp dẫn như: Xe Mecedes Benz C300, Tủ lại Sharp, Máy giặc, Lò vi sóng, Xe máy SH,...",
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}

class PromotionItemLine extends StatelessWidget {
  final Color dotColor;
  final String promotionContent;
  const PromotionItemLine({
    super.key,
    required this.dotColor,
    required this.promotionContent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: UISizes.height.h4),
          child: Dot(dotColor: dotColor),
        ),
        SizedBox(width: UISizes.square.r8),
        Flexible(
          child: UIText(
            title: promotionContent,
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.text,
          ),
        ),
      ],
    );
  }
}

class Dot extends StatelessWidget {
  final Color dotColor;

  const Dot({
    super.key,
    required this.dotColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: dotColor,
      ),
      height: UISizes.square.r8,
      width: UISizes.square.r8,
    );
  }
}
