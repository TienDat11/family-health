import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class LuckyWheelPrizeDialog extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final String hotline;
  final VoidCallback? onConfirm;

  const LuckyWheelPrizeDialog({
    Key? key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.hotline,
    this.onConfirm,
  }) : super(key: key);

  bool get _isNetworkImage => imageUrl.startsWith('http');

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.all(16),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w16, vertical: UISizes.height.h16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    UIText(
                      title: 'Thông báo',
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: SvgPicture.asset(UISvgs.closeSvg),
                    )
                  ],
                ),
                SizedBox(height: UISizes.height.h8),
                Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: UISizes.height.h16,
                      horizontal: UISizes.width.w8),
                  child: Column(
                    children: [
                      if (imageUrl.isNotEmpty)
                        _isNetworkImage
                            ? Image.network(
                                imageUrl,
                                height: UISizes.height.h120,
                                fit: BoxFit.contain,
                                errorBuilder: (c, e, s) =>
                                    const Icon(Icons.card_giftcard, size: 100),
                              )
                            : Image.asset(
                                imageUrl,
                                height: UISizes.height.h120,
                                fit: BoxFit.contain,
                                errorBuilder: (c, e, s) =>
                                    const Icon(Icons.card_giftcard, size: 100),
                              ),
                      SizedBox(height: UISizes.height.h12),
                      UIText(
                        title: title,
                        titleSize: UISizes.font.sp18,
                        fontWeight: FontWeight.bold,
                        titleColor: UIColors.primaryColor,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: UISizes.height.h8),
                      UIText(
                        title: description,
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.text,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: UISizes.height.h16),
                Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: UISizes.height.h12,
                      horizontal: UISizes.width.w8),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(
                          color: Colors.black, fontSize: UISizes.font.sp14),
                      children: [
                        const TextSpan(text: 'Vui lòng liên hệ hotline: '),
                        TextSpan(
                          text: hotline,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(text: ' để được hướng dẫn nhận giải!'),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: UISizes.height.h20),
                UIFullFillButton(
                  isFullWidth: true,
                  backgroundColor: UIColors.primaryColor,
                  onPressed: onConfirm ?? () => Navigator.of(context).pop(),
                  child: UIText(
                    title: 'Xác nhận',
                    titleColor: UIColors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
