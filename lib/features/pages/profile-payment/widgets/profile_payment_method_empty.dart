import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ProfilePaymentMethodEmpty extends StatelessWidget {
  const ProfilePaymentMethodEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
      child: Wrap(
        runSpacing: UISizes.height.h16,
        children: [
          Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Wrap(
              runSpacing: UISizes.height.h12,
              children: [
                UIText(
                  title: "Thẻ tín dụng/Ghi nợ",
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                ),
                Row(
                  children: [
                    Image.asset(
                      UIImages.credit,
                      width: UISizes.width.w48,
                      height: UISizes.height.h32,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(width: UISizes.width.w12),
                    SvgPicture.asset(
                      UISvgs.plusSvg,
                      colorFilter: ColorFilter.mode(
                        UIColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: "Thêm thẻ mới",
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Wrap(
              runSpacing: UISizes.height.h12,
              children: [
                UIText(
                  title: "Tài khoản ngân hàng",
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                ),
                Row(
                  children: [
                    Image.asset(
                      UIImages.credit,
                      width: UISizes.width.w48,
                      height: UISizes.height.h32,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(width: UISizes.width.w12),
                    SvgPicture.asset(
                      UISvgs.plusSvg,
                      colorFilter: ColorFilter.mode(
                        UIColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: "Thêm tài khoản ngân hàng",
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Wrap(
              runSpacing: UISizes.height.h12,
              children: [
                UIText(
                  title: "Ví Family Health",
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                ),
                Row(
                  children: [
                    Image.asset(
                      UIImages.credit,
                      width: UISizes.width.w48,
                      height: UISizes.height.h32,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(width: UISizes.width.w12),
                    SvgPicture.asset(
                      UISvgs.plusSvg,
                      colorFilter: ColorFilter.mode(
                        UIColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: "Thêm thông tin ví",
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
