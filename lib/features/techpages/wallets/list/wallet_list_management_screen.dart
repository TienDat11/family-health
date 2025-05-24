import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class WalletListManagementScreen extends StatefulWidget {
  const WalletListManagementScreen({super.key});

  @override
  State<WalletListManagementScreen> createState() =>
      _WalletListManagementScreenState();
}

class _WalletListManagementScreenState
    extends State<WalletListManagementScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(
        title: context.walletManagement,
      ),
      body: Container(
        margin: EdgeInsets.symmetric(vertical: UISizes.height.h16),
        child: Column(
          children: [
            _buildNavigationWidget(
              title: context.familyHealthWallet,
              svgIcon: UISvgs.familyHealthWalletSvg,
              onPressed: () {
                context.router.push(const WalletFamilyManagementRoute());
              },
            ),
            _buildNavigationWidget(
              title: context.commissionWallet,
              svgIcon: UISvgs.handMoneySvg,
              onPressed: () {
                context.router.push(const WalletCommissionManagementRoute());
              },
            ),
            _buildNavigationWidget(
              title: context.transactionHistories,
              svgIcon: UISvgs.transactionHistoriesSvg,
              onPressed: () {
                context.router
                    .push(const TechnicianTransactionManagementRoute());
              },
            ),
            _buildNavigationWidget(
              title: context.cashPayment,
              svgIcon: UISvgs.paymentManagementSvg,
              onPressed: () {
                context.router.push(const TechnicianCashManagementRoute());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationWidget({
    required String title,
    required String svgIcon,
    VoidCallback? onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: UIColors.white,
          border: Border(
            bottom: BorderSide(width: 1.0, color: UIColors.enableBorder),
          ),
        ),
        padding: EdgeInsets.symmetric(
          vertical: UISizes.height.h16,
          horizontal: UISizes.height.h16,
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: UIColors.blue100,
              ),
              height: UISizes.square.r32,
              width: UISizes.square.r32,
              padding: EdgeInsets.all(UISizes.square.r4),
              child: SvgPicture.asset(svgIcon),
            ),
            SizedBox(width: UISizes.width.w8),
            Expanded(
              child: UIText(
                title: title,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.text,
                titleSize: UISizes.font.sp14,
              ),
            ),
            SizedBox(
              width: UISizes.square.r24,
              height: UISizes.square.r24,
              child: SvgPicture.asset(
                UISvgs.arrowRightSvg,
                colorFilter: ColorFilter.mode(
                  UIColors.text,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
