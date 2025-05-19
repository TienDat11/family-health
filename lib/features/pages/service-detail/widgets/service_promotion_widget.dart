import 'package:flutter/material.dart';
import 'package:glasses/features/pages/service-detail/widgets/prizes/lucky_wheel_dialog.dart';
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
                           context.youGot10PercentDiscount,
                    ),
                    SizedBox(height: UISizes.height.h12),
                    PromotionItemLine(
                      dotColor: UIColors.savingDot,
                      promotionContent:
                           context.accumulate4DiscountsGet5thFree,
                    ),
                    SizedBox(height: UISizes.height.h12),
                    PromotionItemLine(
                      dotColor: UIColors.savingDot,
                      promotionContent:
                          context.exampleProgressiveDiscounts,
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
                    SizedBox(height: UISizes.height.h12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return LuckyWheelDialog();
                            },
                          );
                        },
                        child: UIText(
                          title: 'Tham gia ngay',
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.blue500,
                        ),
                      ),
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
