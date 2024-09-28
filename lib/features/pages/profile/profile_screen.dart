import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/features/widgets/labels/ui_navigation_label.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: TitleHeader(title: context.account),
      body: FlexibleScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: UISizes.height.h24),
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
                    titleColor: UIColors.text,
                    titleSize: UISizes.font.sp18,
                    fontWeight: FontWeight.w700,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: "thuduyennguyen@gmail.com",
                    titleColor: UIColors.text,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.height.h12),
                  UIText(
                    title: "Trở thành đối tác của Family Health!",
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
              child: Column(
                children: [
                  UINavigationLabel.navigate(
                    icon: UISvgs.accountSettingSvg,
                    title: context.accountSettings,
                    onNavigate: () {
                      context.router.push(const ProfileSettingsRoute());
                    },
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.comboManagementSvg,
                    title: context.monthlyCombo,
                    onNavigate: () {},
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.paymentManagementSvg,
                    title: context.paymentManagement,
                    onNavigate: () {
                      context.router.push(const ProfilePaymentMethodRoute());
                    },
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.familyHealthWalletSvg,
                    title: context.familyHealthWallet,
                    onNavigate: () {
                      context.router.push(const FamilyWalletRoute());
                    },
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.savedManagementSvg,
                    title: context.saved,
                    onNavigate: () {
                      context.router.push(const FavoriteRoute());
                    },
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.transactionHistoriesSvg,
                    title: context.transactionHistories,
                    onNavigate: () {
                      context.router.push(const HistoriesTransactionRoute());
                    },
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.accumulatedPointSvg,
                    title: context.accumulatedPoints,
                    onNavigate: () {},
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.voucherManagementSvg,
                    title: context.voucherManagement,
                    onNavigate: () {},
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.luckyManagementSvg,
                    title: context.luckyNumberManagement,
                    onNavigate: () {},
                  ),
                  UINavigationLabel.navigate(
                    icon: UISvgs.commissionPolicySvg,
                    title: context.commissionPolicy,
                    onNavigate: () {},
                  ),
                  UINavigationLabel(
                    icon: UISvgs.logoutSvg,
                    title: context.logout,
                    onPressed: () {},
                    hasBottomBorder: false,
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
