import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/wallets/customer/bloc/wallet_commission_customer_bloc.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_with_actions_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

@RoutePage()
class CustomerReferralListScreen extends StatefulWidget {
  const CustomerReferralListScreen({super.key});

  @override
  State<CustomerReferralListScreen> createState() =>
      _CustomerReferralListScreenState();
}

class _CustomerReferralListScreenState extends State<CustomerReferralListScreen>
    with AccumulateListFilterDelegate {
  late WalletCommissionCustomerBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<WalletCommissionCustomerBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(WalletCommissionCustomerInitialEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleWithActionsHeader(
        title: context.customerReferralList,
        actions: buildHeaderActions(),
      ),
      body: BlocSelector<WalletCommissionCustomerBloc,
          WalletCommissionCustomerState, List<AccumulateHistoryEntity>>(
        selector: (state) => state.histories,
        builder: (context, histories) {
          final isInitialLoading =
              context.select<WalletCommissionCustomerBloc, bool>(
                  (b) => b.state.isInitialLoading);

          if (isInitialLoading) {
            return Container(
              color: UIColors.white,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  vertical: UISizes.height.h16,
                  horizontal: UISizes.width.w16,
                ),
                itemBuilder: (_, idx) {
                  return LoadingSkeleton(
                    height: UISizes.height.h100,
                    width: double.maxFinite,
                    borderRadius: UISizes.square.r8,
                  );
                },
                separatorBuilder: (_, __) {
                  return SizedBox(height: UISizes.height.h12);
                },
                itemCount: 10,
              ),
            );
          }

          return Container(
            color: UIColors.white,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(
                vertical: UISizes.height.h16,
                horizontal: UISizes.width.w16,
              ),
              itemBuilder: (_, idx) {
                return _buildCustomerItem(
                  entity: histories.elementAt(idx),
                  onPressed: () {
                    onCustomerItemPressed.call(histories.elementAt(idx));
                  },
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.height.h16);
              },
              itemCount: histories.length,
            ),
          );
        },
      ),
    );
  }

  void onCustomerItemPressed(AccumulateHistoryEntity entity) {
    context.router.push(CustomerReferralDetailRoute(entity: entity));
  }

  Widget _buildCustomerItem({
    required AccumulateHistoryEntity entity,
    VoidCallback? onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: UIColors.white,
          borderRadius: BorderRadius.circular(UISizes.square.r8),
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        padding: EdgeInsets.all(UISizes.square.r12),
        child: Row(
          children: [
            BorderImage.network(
              url: entity.userEnterCode?.avatar,
              widthImage: UISizes.square.r60,
              heightImage: UISizes.square.r60,
              borderRadius: UISizes.square.r30,
            ),
            SizedBox(width: UISizes.square.r12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      UIText(
                        title:
                            entity.userEnterCode?.fullName ?? Constants.kEmpty,
                        titleSize: UISizes.font.sp16,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(width: UISizes.width.w4),
                      UIText(
                        title:
                            "(${DatetimeUtils.toFullDate(context, entity.createdAt)})",
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.italic,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h4),
                  if (!entity.orderServiceName.isNullOrEmpty) ...[
                    Row(
                      children: [
                        UIText(
                          title: context.serviceL,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w300,
                          titleColor: UIColors.title,
                        ),
                        SizedBox(width: UISizes.width.w4),
                        UIText(
                          title: entity.orderServiceName,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w600,
                          titleColor: UIColors.title,
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.height.h4),
                  ],
                  Row(
                    children: [
                      UIText(
                        title: context.statusL,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w300,
                        titleColor: UIColors.title,
                        fontStyle: FontStyle.italic,
                      ),
                      SizedBox(width: UISizes.width.w4),
                      getStatus(context, entity.status),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getStatus(BuildContext context, String status) {
    switch (status) {
      case "thanhCong":
        return UIText(
          title: context.pendingConfirmation,
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
          fontStyle: FontStyle.italic,
        );
      case "hoanThanh":
        return UIText(
          title: context.completed,
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
          fontStyle: FontStyle.italic,
        );
      case "dangXuly":
        return UIText(
          title: context.inProgress,
          titleColor: UIColors.lightBlue500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
          fontStyle: FontStyle.italic,
        );
      case "thatBai":
        return UIText(
          title: context.cancelled,
          titleColor: UIColors.red500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
          fontStyle: FontStyle.italic,
        );
      case "loi":
        return UIText(
          title: context.cancelled,
          titleColor: UIColors.red500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
          fontStyle: FontStyle.italic,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  List<Widget> buildHeaderActions() {
    return [
      GestureDetector(
        onTap: onOpenAccumulateFilterDialog,
        child: Container(
          height: UISizes.square.r40,
          width: UISizes.square.r40,
          padding: EdgeInsets.all(UISizes.square.r8),
          child: SvgPicture.asset(
            UISvgs.filterSvg,
            colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
          ),
        ),
      ),
    ];
  }

  void onOpenAccumulateFilterDialog() {
    AccumulateListFilterDialog(
      datetime: _bloc.state.datetime,
      status: _bloc.state.status,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onFilterConfirm(DateTime? datetime, String? status) {
    _bloc.add(WalletCommissionCustomerInitialEvent(
      datetime: datetime,
      status: status,
    ));
  }
}
