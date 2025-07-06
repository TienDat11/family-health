import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ServicePromotionWidget extends StatelessWidget {
  final String packageId;
  
  const ServicePromotionWidget({
    super.key,
    required this.packageId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceDetailBloc, ServiceDetailState>(
      builder: (context, state) {
        if (state.promotions.isEmpty) {
          return const SizedBox.shrink();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: context.promotion,
              titleColor: UIColors.text,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp16,
            ),
            ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.promotions.length,
              separatorBuilder: (context, index) => SizedBox(height: UISizes.height.h12),
              itemBuilder: (context, index) {
                final promotion = state.promotions[index];
                return _buildPromotionCard(context, promotion);
              },
            ),
            SizedBox(height: UISizes.height.h12),
          ],
        );
      },
    );
  }

  Widget _buildPromotionCard(BuildContext context, promotion) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              promotion.background.isNotEmpty 
                  ? promotion.background 
                  : UIImages.savingBackground,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  UIImages.savingBackground,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(UISizes.height.h16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: promotion.title,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w900,
                  titleColor: UIColors.savingTitle,
                ),
                SizedBox(height: UISizes.height.h12),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: promotion.listContentDescriptions.length,
                  separatorBuilder: (context, index) => SizedBox(height: UISizes.height.h12),
                  itemBuilder: (context, index) {
                    return PromotionItemLine(
                      dotColor: UIColors.savingDot,
                      promotionContent: promotion.listContentDescriptions[index],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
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
