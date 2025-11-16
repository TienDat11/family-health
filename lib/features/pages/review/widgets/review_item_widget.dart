import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/rating_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

class ReviewItemWidget extends StatefulWidget {
  final OrderPackageServiceEntity entity;

  const ReviewItemWidget({
    super.key,
    required this.entity,
  });

  @override
  State<ReviewItemWidget> createState() => ReviewItemWidgetState();
}

class ReviewItemWidgetState extends State<ReviewItemWidget> {
  int star = 0;
  String content = '';

  void setStar(int value) {
    setState(() {
      star = value;
    });
  }

  void setContent(String value) {
    setState(() {
      content = value;
    });
  }

  RatingEntity getRating() {
    return RatingEntity(
      star: star,
      content: content,
      serviceId: widget.entity.service?.id ?? widget.entity.id,
      type: 'service',
      monthComboId: null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // đảm bảo full width -> tách rõ từng khối
      padding: EdgeInsets.all(UISizes.square.r16),
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r12),
        border: Border.all(color: UIColors.enableBorder),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIOrderPackageItem(entity: widget.entity),
          SizedBox(height: UISizes.height.h12),
           UIText(
             title: context.yourExperience,
             fontWeight: FontWeight.w600,
             titleSize: UISizes.font.sp16,
             titleColor: UIColors.text,
           ),
          SizedBox(height: UISizes.height.h4),
          Row(
            children: List.generate(
              5,
                  (index) {
                return GestureDetector(
                  onTap: () => setStar(index + 1),
                  child: Padding(
                    padding: EdgeInsets.only(right: UISizes.square.r8),
                    child: SvgPicture.asset(
                      UISvgs.starSvg,
                      height: UISizes.square.r24,
                      width: UISizes.square.r24,
                      colorFilter: star > index
                          ? null
                          : ColorFilter.mode(UIColors.gray200, BlendMode.srcATop),
                    ),
                  ),
                );
              },
            ).toList(),
          ),
          SizedBox(height: UISizes.height.h12),
          UIText(
            title: "Nhận xét",
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
            titleColor: UIColors.title,
          ),
          SizedBox(height: UISizes.height.h8),
          UITextArea(
            onChanged: setContent,
          ),
        ],
      ),
    );
  }
}
