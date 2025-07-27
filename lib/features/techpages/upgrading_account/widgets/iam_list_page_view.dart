import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/techpages/upgrading_account/bloc/upgrading_account_bloc.dart';
import 'package:glasses/features/techpages/upgrading_account/widgets/monthly_iap_page_view.dart';
import 'package:glasses/features/techpages/upgrading_account/widgets/yearly_iap_page_view.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class IAMListPageView extends StatelessWidget {
  final TabController tabController;
  final Function(UpgradeAccountEntity) onPurchase;
  final VoidCallback? onViewHistories;
  const IAMListPageView({
    super.key,
    required this.tabController,
    required this.onPurchase,
    this.onViewHistories,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: tabController,
        children: [
          BlocBuilder<UpgradingAccountBloc, UpgradingAccountState>(
            buildWhen: (prev, next) {
              return prev.isInitialLoading != next.isInitialLoading;
            },
            builder: (_, state) {
              if (state.isInitialLoading) {
                return const IAPPageLoading();
              }
              return MonthlyIAPPageView(
                entities: state.months,
                onPurchase: onPurchase,
                onViewHistories: onViewHistories,
              );
            },
          ),
          BlocBuilder<UpgradingAccountBloc, UpgradingAccountState>(
            buildWhen: (prev, next) {
              return prev.isInitialLoading != next.isInitialLoading;
            },
            builder: (_, state) {
              if (state.isInitialLoading) {
                return const IAPPageLoading();
              }
              return YearlyIAPPageView(
                entities: state.years,
                onPurchase: onPurchase,
                onViewHistories: onViewHistories,
              );
            },
          ),
        ],
      ),
    );
  }
}

class IAPPageLoading extends StatelessWidget {
  const IAPPageLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      itemBuilder: (_, __) {
        return LoadingSkeleton(
          borderRadius: UISizes.square.r16,
          height: UISizes.height.h204,
          width: double.maxFinite,
        );
      },
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h16);
      },
      itemCount: 3,
    );
  }
}
