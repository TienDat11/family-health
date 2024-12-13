import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/payment-address/payment_address_screen.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_navigation_label.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.accountSettings),
      body: Container(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Container(
              color: UIColors.white,
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: UISizes.height.h16,
                      bottom: UISizes.height.h12,
                    ),
                    child: UIText(
                      title: context.personalNSecurity,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  UINavigationLabel.navigate(
                    title: context.infoNContact,
                    backgroundColor: UIColors.white,
                    onNavigate: () {
                      context.router.push(const ProfileEditRoute());
                    },
                  ),
                  UINavigationLabel.navigate(
                    title: context.address,
                    backgroundColor: UIColors.white,
                    onNavigate: () {
                      context.router.push(const ProfileAddressRoute());
                    },
                  ),
                  UINavigationLabel.navigate(
                    title: context.password,
                    backgroundColor: UIColors.white,
                    onNavigate: () {
                      context.router.push(const ProfileChangePasswordRoute());
                    },
                    hasBottomBorder: false,
                  ),
                ],
              ),
            ),
            // note: Mã Qr Chưa có chức năng , sắp đưa lên app , Vũ bảo ẩn đi
            // Container(
            //   color: UIColors.white,
            //   padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Padding(
            //         padding: EdgeInsets.only(
            //           top: UISizes.height.h16,
            //           bottom: UISizes.height.h12,
            //         ),
            //         child: UIText(
            //           title: context.qrCode,
            //           titleSize: UISizes.font.sp14,
            //           titleColor: UIColors.primary,
            //           fontWeight: FontWeight.w600,
            //         ),
            //       ),
            //       UINavigationLabel.navigate(
            //         title: context.qrCodeManagement,
            //         backgroundColor: UIColors.white,
            //         onNavigate: () {
            //           context.router.push(const ProfileQrCodeRoute());
            //         },
            //         hasBottomBorder: false,
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
