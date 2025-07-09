import 'dart:math';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/accumulate_commission_statistic_entity.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/collaborator_wallet_commission_management/bloc/collaborator_wallet_commission_management_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/wallets/widgets/wallet_commission_chart.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

@RoutePage()
class CollaboratorWalletCommissionManagementScreen extends StatefulWidget {
  const CollaboratorWalletCommissionManagementScreen({super.key});

  @override
  State<CollaboratorWalletCommissionManagementScreen> createState() => _CollaboratorWalletCommissionManagementScreenState();
}

class _CollaboratorWalletCommissionManagementScreenState extends State<CollaboratorWalletCommissionManagementScreen> {
  late CollaboratorWalletCommissionManagementBloc _bloc;
  @override
  void initState() {
    _bloc = featureLocator.get<CollaboratorWalletCommissionManagementBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(CollaboratorWalletCommissionManagementInitialEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: context.commissionWallet,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: UISizes.height.h40),
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          child: Column(
            children: [
              Image.asset(
                UIImages.walletIcon,
                width: UISizes.square.r48,
                height: UISizes.square.r48,
              ),
              SizedBox(height: UISizes.height.h16),
              UIText(
                title: context.commissionWalletBalance,
                titleSize: UISizes.font.sp14,
                titleColor: UIColors.title,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: UISizes.height.h8),
              BlocSelector<CollaboratorWalletCommissionManagementBloc, CollaboratorWalletCommissionManagementState,
                  AccumulateCommissionStatisticEntity?>(
                selector: (state) => state.statistic,
                builder: (context, entity) {
                  final isLoading = context.select<CollaboratorWalletCommissionManagementBloc, bool>(
                        (bloc) => bloc.state.isInitialLoading,
                  );
                  if (isLoading) {
                    return LoadingSkeleton(
                      height: UISizes.height.h45,
                      width: UISizes.width.w100,
                    );
                  }
                  return UIText(
                    title: context.vnd(MoneyUtils.getServiceMoney(
                      price: entity?.amount ?? 0,
                      discount: 0,
                    )),
                    titleSize: UISizes.font.sp32,
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w700,
                  );
                },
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
                context.router.push(const WalletCommissionTransactionRoute());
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
                context.router.push(const WalletCommissionWithdrawRoute());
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
          BlocSelector<CollaboratorWalletCommissionManagementBloc, CollaboratorWalletCommissionManagementState,
              AccumulateCommissionStatisticEntity?>(
            selector: (state) => state.statistic,
            builder: (context, entity) {
              final isLoading = context.select<CollaboratorWalletCommissionManagementBloc, bool>(
                    (bloc) => bloc.state.isInitialLoading,
              );
              if (isLoading) {
                return LoadingSkeleton(
                  height: UISizes.height.h204,
                  width: double.maxFinite,
                  borderRadius: UISizes.square.r16,
                );
              }
              return Column(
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
                        title: entity?.rateClient_1_99 ?? '0%',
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
                        title: entity?.rateClient_100_249 ?? '0%',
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
                        title: entity?.rateClient_250_plus ?? '0%',
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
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
        BlocSelector<CollaboratorWalletCommissionManagementBloc, CollaboratorWalletCommissionManagementState,
            AccumulateCommissionStatisticEntity?>(
          selector: (state) => state.statistic,
          builder: (context, entity) {
            final isLoading = context.select<CollaboratorWalletCommissionManagementBloc, bool>(
                  (bloc) => bloc.state.isInitialLoading,
            );
            if (isLoading) {
              return LoadingSkeleton(
                height: UISizes.height.h204,
                width: double.maxFinite,
                borderRadius: UISizes.square.r16,
              );
            }
            return Row(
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
                            title: "${entity?.countClient ?? 0}",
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
                            title: "${entity?.countTechnician ?? 0}",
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
            );
          },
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
          BlocSelector<CollaboratorWalletCommissionManagementBloc, CollaboratorWalletCommissionManagementState,
              AccumulateCommissionStatisticEntity?>(
            selector: (state) => state.statistic,
            builder: (context, entity) {
              final isLoading = context.select<CollaboratorWalletCommissionManagementBloc, bool>(
                    (bloc) => bloc.state.isInitialLoading,
              );
              if (isLoading) {
                return LoadingSkeleton(
                  height: UISizes.height.h204,
                  width: double.maxFinite,
                  borderRadius: UISizes.square.r16,
                );
              }
              return Row(
                children: [
                  SizedBox(
                    height: UISizes.height.h204,
                    child: WalletCommissionChart(
                      size: UISizes.square.r158,
                      entity: entity,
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
                          numOfTimes: entity?.countStatusSuccess ?? 0,
                        ),
                        SizedBox(height: UISizes.height.h16),
                        _buildAnnotation(
                          color: UIColors.cyan500,
                          title: context.processing,
                          numOfTimes: entity?.countStatusProcessing ?? 0,
                        ),
                        SizedBox(height: UISizes.height.h16),
                        _buildAnnotation(
                          color: UIColors.red500,
                          title: context.failed,
                          numOfTimes: entity?.countStatusFailed ?? 0,
                        )
                      ],
                    ),
                  ),
                ],
              );
            },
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