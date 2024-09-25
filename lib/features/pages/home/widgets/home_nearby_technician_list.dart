import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/technicians/technicians.dart';

class HomeNearbyTechnicianList extends StatelessWidget {
  const HomeNearbyTechnicianList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          child: Column(
            children: [
              _buildTitle(context),
              SizedBox(height: UISizes.height.h8),
              Row(
                children: [
                  UIText(
                    title: "120 Nguyễn Văn Linh, Hải Châu, Đà Nẵng",
                    titleColor: UIColors.title,
                    titleSize: UISizes.font.sp12,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: UISizes.height.h12),
        SizedBox(
          height: UISizes.height.h190,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, __) {
              return SizedBox(
                width: UISizes.width.w174,
                child: const UITechnicianHalfItem(),
              );
            },
            separatorBuilder: (_, __) {
              return SizedBox(
                width: UISizes.width.w12,
              );
            },
            itemCount: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UIText(
          title: "Kỹ thuật viên gần bạn",
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.text,
        ),
        UIText(
          title: context.viewAll,
          titleSize: UISizes.font.sp12,
          fontWeight: FontWeight.w500,
          titleColor: UIColors.primary,
        ),
      ],
    );
  }
}
