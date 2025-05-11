import 'dart:math';
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/models/accumulate_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/wallets/family/bloc/family_wallet_management_bloc.dart';
import 'package:glasses/features/techpages/wallets/widgets/wallet_commission_chart.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/log_utils.dart';

@RoutePage()
class WalletFamilyManagementScreen extends StatefulWidget {
  const WalletFamilyManagementScreen({super.key});

  @override
  State<WalletFamilyManagementScreen> createState() =>
      _WalletFamilyManagementScreenState();
}

class _WalletFamilyManagementScreenState
    extends State<WalletFamilyManagementScreen> {
  late FamilyWalletManagementBloc _bloc;
  late ProfileBloc _profileBloc;

  @override
  void initState() {
    _bloc = featureLocator.get<FamilyWalletManagementBloc>();
    _profileBloc = featureLocator.get<ProfileBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialFamilyWalletManagementEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _profileBloc,
      header: BackTitleHeader(
        title: context.familyHealthWallet,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: UISizes.height.h16),
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: UIColors.white,
                  boxShadow: [
                    BoxShadow(
                      color: UIColors.black.withOpacity(0.04),
                      blurRadius: UISizes.square.r12,
                    ),
                  ],
                  borderRadius: BorderRadius.circular(UISizes.square.r12),
                ),
                padding: EdgeInsets.symmetric(
                  vertical: UISizes.height.h16,
                  horizontal: UISizes.width.w16,
                ),
                clipBehavior: Clip.hardEdge,
                child: Column(
                  children: [
                    Image.asset(
                      UIImages.walletIcon,
                      width: UISizes.square.r48,
                      height: UISizes.square.r48,
                    ),
                    SizedBox(height: UISizes.height.h16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            UIText(
                              title: context.availableBalance,
                              titleSize: UISizes.font.sp14,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: UISizes.height.h4),
                            BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                              selector: (state) => state.profile,
                              builder: (_, profile) {
                                if (profile?.accumulate?.id != null) {
                                  return UIText(
                                    title:
                                        context.vnd(MoneyUtils.getServiceMoney(
                                      price: 0,
                                      discount: 0,
                                    )),
                                    titleSize: UISizes.font.sp32,
                                    titleColor: UIColors.primary,
                                    fontWeight: FontWeight.w700,
                                  );
                                }
                                return UIText(
                                  title: context.vnd(MoneyUtils.getServiceMoney(
                                    price: (profile?.accumulate?.model
                                            as AccumulateModel)
                                        .amount,
                                    discount: 0,
                                  )),
                                  titleSize: UISizes.font.sp32,
                                  titleColor: UIColors.primary,
                                  fontWeight: FontWeight.w700,
                                );
                              },
                            ),
                          ],
                        ),
                        // Column(
                        //   crossAxisAlignment: CrossAxisAlignment.end,
                        //   children: [
                        //     UIText(
                        //       title: context.availableBalance,
                        //       titleSize: UISizes.font.sp14,
                        //       titleColor: UIColors.title,
                        //       fontWeight: FontWeight.w400,
                        //     ),
                        //     SizedBox(height: UISizes.height.h4),
                        //     UIText(
                        //       title: "500.000 VND",
                        //       titleSize: UISizes.font.sp18,
                        //       titleColor: UIColors.primary,
                        //       fontWeight: FontWeight.w700,
                        //     ),
                        //   ],
                        // )
                      ],
                    ),
                    SizedBox(height: UISizes.height.h16),
                    UIFullFillButton(
                      onPressed: () {
                        context.router.push(const FamilyWalletDepositRoute());
                      },
                      isFullWidth: true,
                      backgroundColor: UIColors.primary,
                      child: UIText(
                        title: context.topUpNow,
                        titleColor: UIColors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: UISizes.height.h16),
              _buildCommissionChart(),
              SizedBox(height: UISizes.height.h16),
              _buildCommissionReferral(
                onCustomerList: onNavigateToCustomerList,
                onTechnicianList: onNavigateToTechnicianList,
              ),
              SizedBox(height: UISizes.height.h16),
              _buildCommissionRating(),
              SizedBox(height: UISizes.height.h28),
              _buildCommissionActions(),
            ],
          ),
        ),
      ),
    );
  }

  void onNavigateToCustomerList() {
    context.router.push(const CustomerReferralListRoute());
  }

  void onNavigateToTechnicianList() {
    context.router.push(const TechnicianReferralListRoute());
  }

  Widget _buildCommissionActions() {
    return Container(
      margin: EdgeInsets.only(
        top: UISizes.square.r12,
        bottom: max(
          MediaQuery.of(context).padding.bottom,
          UISizes.square.r12,
        ),
      ),
      child: Row(
        children: [
          Flexible(
            child: UIOutlinedButton(
              onPressed: () {
                context.router
                    .push(const TechnicianTransactionManagementRoute());
              },
              style: AppButtonStyle.primaryOutlineButtonStyle,
              isFullWidth: true,
              child: UIText(
                title: context.transactionHistory,
                titleColor: UIColors.primary,
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(width: UISizes.width.w16),
          Flexible(
            child: UIFullFillButton(
              onPressed: () {
                context.router.push(const FamilyWalletWithdrawRoute());
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.withdrawMoney,
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommissionRating() {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: UISizes.height.h16,
        horizontal: UISizes.width.w16,
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          ),
        ],
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          UIText(
            title: context.customerReferralCommissionRate,
            titleSize: UISizes.font.sp14,
            titleColor: UIColors.text,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: UISizes.height.h12),
          Column(
            children: [
              Row(
                children: [
                  UIText(
                    title: context.from1to99Customers,
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  const Spacer(),
                  UIText(
                    title: "55%",
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: UISizes.square.r12),
              Row(
                children: [
                  UIText(
                    title: context.from100To249Customers,
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  const Spacer(),
                  UIText(
                    title: "60%",
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: UISizes.square.r12),
              Row(
                children: [
                  UIText(
                    title: context.moreCustomers250Or,
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  const Spacer(),
                  UIText(
                    title: "65%",
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildCommissionReferral({
    VoidCallback? onCustomerList,
    VoidCallback? onTechnicianList,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title: context.totalReferrals,
          titleSize: UISizes.font.sp14,
          titleColor: UIColors.text,
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: UISizes.height.h12),
        Row(
          children: [
            Flexible(
              child: GestureDetector(
                onTap: onCustomerList,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: UISizes.height.h12,
                    horizontal: UISizes.width.w24,
                  ),
                  decoration: BoxDecoration(
                    color: UIColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: UIColors.black.withOpacity(0.04),
                        blurRadius: UISizes.square.r12,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(UISizes.square.r12),
                  ),
                  child: Column(
                    children: [
                      UIText(
                        title: context.client,
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.text,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: UISizes.height.h12),
                      UIText(
                        title: "500",
                        titleSize: UISizes.font.sp32,
                        titleColor: UIColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: UISizes.height.h12),
                      UIText(
                        title: context.successfulCustomerReferrals,
                        titleSize: UISizes.font.sp10,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: UISizes.width.w14),
            Flexible(
              child: GestureDetector(
                onTap: onTechnicianList,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: UISizes.height.h12,
                    horizontal: UISizes.width.w24,
                  ),
                  decoration: BoxDecoration(
                    color: UIColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: UIColors.black.withOpacity(0.04),
                        blurRadius: UISizes.square.r12,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(UISizes.square.r12),
                  ),
                  child: Column(
                    children: [
                      UIText(
                        title: context.technician,
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.text,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: UISizes.height.h12),
                      UIText(
                        title: "10",
                        titleSize: UISizes.font.sp32,
                        titleColor: UIColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: UISizes.height.h12),
                      UIText(
                        title: context.successfulTechnicianReferrals,
                        titleSize: UISizes.font.sp10,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCommissionChart() {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: UISizes.height.h12,
        horizontal: UISizes.width.w8,
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          ),
        ],
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: context.transactionOverview,
            titleSize: UISizes.font.sp14,
            titleColor: UIColors.text,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: UISizes.height.h12),
          Row(
            children: [
              SizedBox(
                height: UISizes.height.h204,
                child: WalletCommissionChart(
                  size: UISizes.square.r158,
                ),
              ),
              const Spacer(),
              Container(
                constraints: BoxConstraints(
                  minWidth: UISizes.width.w100,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAnnotation(
                      color: UIColors.primary,
                      title: context.succeed,
                      numOfTimes: 100,
                    ),
                    SizedBox(height: UISizes.height.h16),
                    _buildAnnotation(
                      color: UIColors.cyan500,
                      title: context.processing,
                      numOfTimes: 100,
                    ),
                    SizedBox(height: UISizes.height.h16),
                    _buildAnnotation(
                      color: UIColors.red500,
                      title: context.failed,
                      numOfTimes: 100,
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnnotation({
    required Color color,
    required String title,
    required int numOfTimes,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          width: UISizes.square.r10,
          height: UISizes.square.r10,
          margin: EdgeInsets.all(UISizes.square.r4),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: title,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp12,
            ),
            SizedBox(height: UISizes.height.h8),
            UIText(
              title: context.numOfTimes(numOfTimes),
              titleColor: UIColors.text,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp14,
            ),
          ],
        ),
      ],
    );
  }
}
