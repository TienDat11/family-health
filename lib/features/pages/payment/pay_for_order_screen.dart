import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/order_created_entity.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class PayForOrderScreen extends StatefulWidget {
  final OrderCreatedEntity entity;
  final PaymentMethod method;
  const PayForOrderScreen({
    super.key,
    required this.entity,
    required this.method,
  });

  @override
  State<PayForOrderScreen> createState() => _PayForOrderScreenState();
}

class OwnerPaymentAccount {
  final String stk;
  final String bank;
  final String owner;

  OwnerPaymentAccount({
    required this.stk,
    required this.bank,
    required this.owner,
  });
}

class _PayForOrderScreenState extends State<PayForOrderScreen> {
  OwnerPaymentAccount? vi;
  OwnerPaymentAccount? ko;
  OwnerPaymentAccount? en;
  late OwnerPaymentAccount? current;
  UserModel? profile;

  static const int countdownDuration = 30 * 60; // 30 minutes in seconds
  int remainingTime = countdownDuration;
  Timer? _timer;
  late PaymentBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<PaymentBloc>();
    super.initState();
    profile = featureLocator.get<HomeBloc>().state.profile;
    if (profile?.nationality == "VN") {
      vi = OwnerPaymentAccount(
        stk: "468486868",
        bank: "MB Bank",
        owner: "CONG TY TNHH MTV NAM TONG LUXURY",
      );
      current = vi;
    } else if (profile?.nationality == "KO") {
      ko = OwnerPaymentAccount(
        stk: "5374302964616",
        bank: "MB Bank",
        owner: "CONG TY TNHH MTV NAM TONG LUXURY",
      );
      current = ko;
    } else {
      en = OwnerPaymentAccount(
        stk: "6362867610970",
        bank: "MB Bank",
        owner: "CONG TY TNHH MTV NAM TONG LUXURY",
      );
      current = en;
    }
    _bloc.add(FetchPaymentDetailsEvent(orderId: widget.entity.id));
    startCountdown();
  }

  void startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime > 0) {
        setState(() {
          remainingTime--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return "$minutes:${secs.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: TitleHeader(title: context.scanQRCodeToPay),
      body: BlocListener<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state.paymentDetails?.isPayment == true) {
            context.router.replaceAll([
              PaymentSuccessRoute(
                entity: widget.entity,
              ),
            ]);
          }
        },
        child: BlocBuilder<PaymentBloc, PaymentState>(
          builder: (context, state) {
            final paymentDetails = state.paymentDetails;
            final totalPrice = state.totalPrice;
            if (paymentDetails == null) {
              return Center(child: CircularProgressIndicator());
            }
            return Container(
              color: UIColors.white,
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.square.r16,
              ),
              margin: EdgeInsets.only(top: UISizes.height.h16),
              child: Column(
                children: [
                  SizedBox(height: UISizes.height.h16),
                  if (current == vi) ...[
                    SizedBox(
                      height: UISizes.square.r260,
                      width: UISizes.square.r260,
                      child: Image.asset(UIImages.paymentQR),
                    ),
                    SizedBox(height: UISizes.height.h12),
                  ],
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      UIText(
                        title: "${context.availableTime}: ",
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        titleColor: UIColors.title,
                      ),
                      UIText(
                        title: formatTime(remainingTime),
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h12),
                  Row(
                    children: [
                      UIText(
                        title: context.accountNumber,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        titleColor: UIColors.title,
                      ),
                      const Spacer(),
                      SizedBox(width: UISizes.width.w16),
                      UIText(
                        title: current?.stk ?? '',
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h12),
                  Row(
                    children: [
                      UIText(
                        title: context.bankTitle,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        titleColor: UIColors.title,
                      ),
                      const Spacer(),
                      SizedBox(width: UISizes.width.w16),
                      UIText(
                        title: current?.bank ?? '',
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIText(
                        title: context.accountOwner,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        titleColor: UIColors.title,
                      ),
                      SizedBox(width: UISizes.width.w16),
                      Expanded(
                        child: UIText(
                          title: current?.owner ?? '',
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w600,
                          titleColor: UIColors.text,
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h12),
                  Row(
                    children: [
                      UIText(
                        title: context.orderAmount,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        titleColor: UIColors.title,
                      ),
                      // o day
                      const Spacer(),
                      SizedBox(width: UISizes.width.w16),
                      UIText(
                        title: context.vnd(MoneyUtils.getServiceMoney(
                          price: paymentDetails.totalPrice,
                          discount: 0,
                        )),
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.primary,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h12),
                  Row(
                    children: [
                      UIText(
                        title: context.payContent,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        titleColor: UIColors.title,
                      ),
                      const Spacer(),
                      SizedBox(width: UISizes.width.w16),
                      UIText(
                        title: paymentDetails.paymentContent,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h24),
                  Column(
                    children: [
                      UIText(
                        title: context.scanQRCodeMessage,
                        titleSize: UISizes.font.sp18,
                        fontWeight: FontWeight.w700,
                        titleColor: UIColors.text,
                      ),
                      SizedBox(height: UISizes.height.h12),
                      UIText(
                        title: context.scanQRCodeToPayMessage,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w400,
                        titleColor: UIColors.title,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h24),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).padding.bottom,
                      top: UISizes.height.h16,
                    ),
                    child: Row(
                      children: [
                        Flexible(
                          child: UIFullFillButton(
                            onPressed: () {
                              _bloc.add(ConfirmPaymentEvent(
                                orderId: widget.entity.id,
                                onSuccess: () {
                                  context.router.replaceAll([
                                    PaymentSuccessRoute(
                                      entity: widget.entity,
                                    )
                                  ]);
                                  ToastUtils.show(
                                    context,
                                    title: "Thanh toán thành công",
                                    message:
                                        "Bạn đã thanh toán thành công, hệ thống sẽ kiểm tra và xác nhận đơn hàng.",
                                    bgColor: UIColors.green300,
                                    prColor: UIColors.green500,
                                  );
                                },
                                onFailure: () {
                                  ToastUtils.show(
                                    context,
                                    message:
                                        "Xác nhận thanh toán thất bại. Vui lòng thử lại.",
                                  );
                                },
                              ));
                            },
                            isFullWidth: true,
                            backgroundColor: UIColors.primary,
                            child: UIText(
                              title: context.confirmScanQRToPay,
                              titleColor: UIColors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
