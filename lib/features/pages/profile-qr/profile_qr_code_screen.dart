import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class ProfileQrCodeScreen extends StatefulWidget {
  const ProfileQrCodeScreen({super.key});

  @override
  State<ProfileQrCodeScreen> createState() => _ProfileQrCodeScreenState();
}

class _ProfileQrCodeScreenState extends State<ProfileQrCodeScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.qrCode),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h24),
        child: Column(
          children: [
            Stack(
              children: [
                Positioned.fill(
                  top: UISizes.height.h48,
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                    width: double.infinity,
                    height: 440.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(UISizes.square.r16),
                      gradient: LinearGradient(
                        colors: [
                          UIColors.splashGradientTop,
                          UIColors.splashGradientBottom,
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: UIColors.primary, width: 2),
                        ),
                        padding: EdgeInsets.all(UISizes.square.r4),
                        child: ClipOval(
                          clipBehavior: Clip.hardEdge,
                          child: CachedNetworkImage(
                            imageUrl:
                                "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
                            height: UISizes.square.r88,
                            width: UISizes.square.r88,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(height: UISizes.height.h16),
                      UIText(
                        title: "Thu Duyên Nguyễn",
                        titleColor: UIColors.white,
                        titleSize: UISizes.font.sp18,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: UISizes.height.h4),
                      UIText(
                        title: context.massageTechnician,
                        titleColor: UIColors.white,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(height: UISizes.height.h12),
                      Container(
                        width: 262.r,
                        height: 262.r,
                        color: UIColors.red500,
                      ),
                      SizedBox(height: UISizes.height.h44),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: UISizes.height.h36),
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: Row(
                children: [
                  Flexible(
                    child: UIOutlinedButton(
                      onPressed: () {},
                      style: AppButtonStyle.primaryOutlineButtonStyle,
                      isFullWidth: true,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(UISvgs.qrDownloadSvg),
                          SizedBox(width: UISizes.width.w4),
                          UIText(
                            title:context.downloadQRCode,
                            titleColor: UIColors.primary,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: UISizes.width.w16),
                  Flexible(
                    child: UIFullFillButton(
                      onPressed: () {},
                      isFullWidth: true,
                      backgroundColor: UIColors.primary,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(UISvgs.qrScanSvg),
                          SizedBox(width: UISizes.width.w4),
                          UIText(
                            title: context.scanQRCode,
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
