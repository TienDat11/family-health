import 'dart:math';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/pages/payment/pay_for_order_screen.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/techhome/bloc/technician_home_bloc.dart';
import 'package:glasses/features/techpages/wait_payment_orders/bloc/wait_payment_order_bloc.dart';
import 'package:glasses/features/techpages/wait_payment_orders/payment_bloc/wait_payment_bloc.dart';
import 'package:glasses/features/techpages/wait_payment_orders/wait_payment_withdraw_success_screen.dart';
import 'package:glasses/features/techpages/wait_payment_orders/widgets/info_block_widget.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class WaitPaymentOrderPaymentScreen extends StatefulWidget {
  final TechnicianOrderEntity entity;

  const WaitPaymentOrderPaymentScreen({
    super.key,
    required this.entity,
  });

  @override
  State<WaitPaymentOrderPaymentScreen> createState() =>
      _WaitPaymentOrderPaymentScreenState();
}

class _WaitPaymentOrderPaymentScreenState
    extends State<WaitPaymentOrderPaymentScreen>
    with WaitPaymentConfirmDialogDelegate {
  TextEditingController? _moneyController;
  TextEditingController? _ownerController;
  TextEditingController? _stkController;
  TextEditingController? _bankController;
  TextEditingController? _contentController;
  late OwnerPaymentAccount current;
  late WaitPaymentBloc _bloc;
  UserModel? _profile;
  FhWalletEntity? _wallet;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<WaitPaymentBloc>();
    _profile = featureLocator.get<TechnicianHomeBloc>().state.profile;
    _wallet = _profile?.wallet?.model?.toEntity();
    if (_profile?.nationality == "VN") {
      current = OwnerPaymentAccount(
        stk: "468486868",
        bank: "MB Bank",
        owner: "CONG TY TNHH MTV NAM TONG LUXURY",
      );
    } else if (_profile?.nationality == "KO") {
      current = OwnerPaymentAccount(
        stk: "5374302964616",
        bank: "MB Bank",
        owner: "CONG TY TNHH MTV NAM TONG LUXURY",
      );
    } else {
      current = OwnerPaymentAccount(
        stk: "6362867610970",
        bank: "MB Bank",
        owner: "CONG TY TNHH MTV NAM TONG LUXURY",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    _moneyController = TextEditingController(
      text: context.vnd(MoneyUtils.getServiceMoney(
        price: widget.entity.serviceAmount,
        discount: 0,
      )),
    );
    _ownerController = TextEditingController(text: current.owner);
    _stkController = TextEditingController(text: current.stk);
    _bankController = TextEditingController(text: current.bank);
    _contentController = TextEditingController(
      text: "TTDH - ${widget.entity.technicianOrderCode}",
    );
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: "Thanh toán"),
      body: FlexibleScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: UISizes.height.h16,
            bottom: max(
              UISizes.height.h16,
              MediaQuery.of(context).padding.bottom,
            ),
          ),
          child: Column(
            children: [
              InfoBlockWidget(
                header: Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: "Thông tin đơn hàng",
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ),
                  ],
                ),
                content: Wrap(
                  runSpacing: UISizes.height.h12,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: UIText(
                            title: context.orderCode,
                            titleColor: UIColors.title,
                            fontWeight: FontWeight.w400,
                            titleSize: UISizes.font.sp14,
                          ),
                        ),
                        UIText(
                          title: "#${widget.entity.technicianOrderCode}",
                          titleColor: UIColors.red500,
                          fontWeight: FontWeight.w500,
                          titleSize: UISizes.font.sp14,
                        ),
                        SizedBox(width: UISizes.width.w8),
                        GestureDetector(
                          onTap: () {
                            Clipboard.setData(ClipboardData(
                              text: widget.entity.technicianOrderCode ?? '',
                            )).then((_) {
                              ToastUtils.show(
                                context,
                                title: context.copySuccessful,
                                message:
                                    "Mã đơn hàng (${widget.entity.technicianOrderCode}) đã được sao chép!",
                                bgColor: UIColors.green300,
                                prColor: UIColors.green500,
                              );
                            });
                          },
                          child: SvgPicture.asset(UISvgs.clipboardsSvg),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: UISizes.height.h16),
              InfoBlockWidget(
                header: Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: "Thông tin nạp tiền",
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ),
                  ],
                ),
                content: Wrap(
                  runSpacing: UISizes.height.h12,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UIText(
                          title: "Số tiền cần nạp",
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          titleSize: UISizes.font.sp14,
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UITextField(
                          enabled: false,
                          controller: _moneyController,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UIText(
                          title: "Người hưởng thụ",
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          titleSize: UISizes.font.sp14,
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UITextField(
                          enabled: false,
                          controller: _ownerController,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UIText(
                          title: "Ngân hàng",
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          titleSize: UISizes.font.sp14,
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UITextField(
                          enabled: false,
                          controller: _bankController,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UIText(
                          title: "Số tài khoản",
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          titleSize: UISizes.font.sp14,
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UITextField(
                          enabled: false,
                          controller: _stkController,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UIText(
                          title: "Nội dung",
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          titleSize: UISizes.font.sp14,
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UITextField(
                          enabled: false,
                          controller: _contentController,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: UISizes.height.h16),
              InfoBlockWidget(
                header: Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: "Hình thức thanh toán",
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.primary,
                      ),
                    ),
                  ],
                ),
                content: Wrap(
                  runSpacing: UISizes.height.h12,
                  children: [
                    PaymentMethodWallet(entity: _wallet),
                  ],
                ),
              ),
              SizedBox(height: UISizes.height.h16),
              Container(
                padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                child: UIFullFillButton(
                  onPressed: () {
                    WaitPaymentConfirmDialog(
                      technicianOrderCode:
                          widget.entity.technicianOrderCode ?? '',
                      totalPrice: widget.entity.serviceAmount,
                      transactionDescription: _contentController?.text ?? '',
                    )
                      ..initialize(context: context)
                      ..delegate = this
                      ..show();
                  },
                  isFullWidth: true,
                  isEnabled: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: "Xác nhận nạp tiền",
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void onConfirmPressed() {
    LogUtils.methodIn(message: "_profile::: $_profile");
    if (_profile == null) {
      return;
    }

    if (_wallet == null || _wallet!.amount < widget.entity.serviceAmount) {
      ToastUtils.show(
        context,
        message:
            "Số dư không đủ, vui lòng nạp thêm để duy trì tài khoản ít nhất ${context.vnd(MoneyUtils.getServiceMoney(
          price: widget.entity.serviceAmount - _wallet!.amount,
          discount: 0,
        ))}!",
      );
      return;
    }

    _bloc.add(CashPaymentEvent(
      userId: _wallet!.userId,
      walletId: _wallet!.id,
      orderTechnicianId: widget.entity.id,
      amount: widget.entity.serviceAmount,
      onFailure: () {
        ToastUtils.show(
          context,
          message: "Đã có sự cố giao dịch, vui lòng chờ kiểm tra lại!.",
        );
      },
      onSuccess: (entity) {
        context.router.push(WaitPaymentWithdrawSuccessRoute(
          entity: entity,
        ));
        ToastUtils.show(
          context,
          title: "Thanh toán thành công",
          message:
              "Bạn đã thực hiện thanh toán bằng Ví Family Health thành công!",
          bgColor: UIColors.green300,
          prColor: UIColors.green500,
        );
      },
    ));
  }
}
