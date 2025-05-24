import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class PrizeDialog extends StatelessWidget {
  final PrizeEntity prize;

  const PrizeDialog({super.key, required this.prize});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: UIColors.white.withOpacity(0.8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                UIText(
                  title: 'Thông báo',
                  titleSize: 16,
                  titleColor: UIColors.black,
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: SvgPicture.asset(UISvgs.redXClose, width: 24, height: 24),
                ),
              ],
            ),
            const SizedBox(height: 10),
            UIText(
              title: 'XIN CHÚC MỪNG!!!',
              titleSize: 20,
              titleColor: UIColors.blue500,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 10),
            Image.asset(prize.image, height: 100),
            const SizedBox(height: 10),
            UIText(
              title: 'Bạn đã nhận may mắn trong đợt quay số thửng: thưởng ${prize.name}',
              titleSize: 14,
              titleColor: UIColors.black,
            ),
            const SizedBox(height: 10),
            UIText(
              title: 'Vui lòng liên hệ hotline: 0989877879 để được hướng dẫn đổi thưởng',
              titleSize: 14,
              titleColor: UIColors.black,
            ),
            const SizedBox(height: 20),
            UIFullFillButton(
              onPressed: () => Navigator.of(context).pop(),
              backgroundColor: UIColors.primaryColor,
              child: UIText(
                title: 'Xác nhận',
                titleSize: 14,
                titleColor: UIColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}