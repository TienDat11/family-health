import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techhome/bloc/technician_home_bloc.dart';
import 'package:glasses/features/techpages/upgrading_account/bloc/upgrading_account_bloc.dart';
import 'package:glasses/features/techpages/upgrading_account/widgets/iam_list_page_view.dart';
import 'package:glasses/features/techpages/upgrading_account/widgets/iam_list_tabbar.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class UpgradingAccountScreen extends StatefulWidget {
  const UpgradingAccountScreen({super.key});

  @override
  State<UpgradingAccountScreen> createState() => _UpgradingAccountScreenState();
}

class _UpgradingAccountScreenState extends State<UpgradingAccountScreen>
    with SingleTickerProviderStateMixin, UpgradeAccountConfirmDialogDelegate {
  late final TabController _tabController;
  late UpgradingAccountBloc _bloc;
  UserModel? _profile;
  FhWalletEntity? _wallet;
  @override
  void initState() {
    _bloc = featureLocator.get<UpgradingAccountBloc>();
    _profile = featureLocator.get<TechnicianHomeBloc>().state.profile;
    _wallet = _profile?.wallet?.model?.toEntity();
    super.initState();
    _initializeControllers();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(FetchAccountPackagesEvent());
    });
  }

  void _initializeControllers() {
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(
        title: "Nâng cấp tài khoản",
      ),
      body: Container(
        color: UIColors.white,
        child: Column(
          children: [
            IAMListTabBar(
              tabController: _tabController,
              tabItems: const ["Gói tháng", "Gói năm"],
            ),
            IAMListPageView(
              tabController: _tabController,
              onPurchase: (entity) {
                UpgradeAccountConfirmDialog(entity: entity)
                  ..initialize(context: context)
                  ..delegate = this
                  ..show();
              },
              onViewHistories: () {
                context.router.push(const UpgradingAccountHistoriesRoute());
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onConfirmPressed(UpgradeAccountEntity entity) {
    LogUtils.methodIn(message: "_profile::: $_profile");
    if (_profile == null) {
      return;
    }

    if (_wallet == null || _wallet!.amount < entity.currency) {
      ToastUtils.show(
        context,
        message:
            "Số dư không đủ, vui lòng nạp thêm để duy trì tài khoản ít nhất ${context.vnd(MoneyUtils.getServiceMoney(
          price: entity.currency - _wallet!.amount,
          discount: 0,
        ))}!",
      );
      return;
    }

    _bloc.add(UpgradeAccountPackagesEvent(
      entity: entity,
      userId: _wallet!.userId,
      walletId: _wallet!.id,
      onFailure: () {
        ToastUtils.show(
          context,
          message: "Đã có sự cố giao dịch, vui lòng chờ kiểm tra lại!.",
        );
        UpgradeAccountFailureDialog()
          ..initialize(context: context)
          ..show();
      },
      onSuccess: (manipulate) {
        ToastUtils.show(
          context,
          title: "Thanh toán thành công",
          message:
              "Bạn đã thực hiện thanh toán bằng Ví Family Health thành công!",
          bgColor: UIColors.green300,
          prColor: UIColors.green500,
        );
        context.router.push(UpgradeAccountSuccessRoute(
          entity: entity,
          manipulate: manipulate,
        ));
      },
    ));
    // _bloc.add(CashPaymentEvent(
    //   userId: _wallet!.userId,
    //   walletId: _wallet!.id,
    //   orderTechnicianId: widget.entity.id,
    //   amount: widget.entity.serviceAmount,

    // ));
  }
}
