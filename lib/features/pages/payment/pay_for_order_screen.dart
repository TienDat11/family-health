import 'dart:async';
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gal/gal.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/responses/month_combo_order_response.dart';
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
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class PayForOrderScreen extends StatefulWidget {
  final MonthComboOrderResponse entity;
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
  OwnerPaymentAccount(
      {required this.stk, required this.bank, required this.owner});
}

class _PayForOrderScreenState extends State<PayForOrderScreen> {
  OwnerPaymentAccount? vi;
  OwnerPaymentAccount? ko;
  OwnerPaymentAccount? en;
  late OwnerPaymentAccount? current;
  UserModel? profile;

  static const int countdownDuration = 30 * 60;
  int remainingTime = countdownDuration;
  Timer? _timer;
  late PaymentBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<PaymentBloc>();
    super.initState();
    profile = featureLocator.get<HomeBloc>().state.profile;
    if (profile?.nationality == "vi") {
      vi = OwnerPaymentAccount(
          stk: "468486868",
          bank: "MB Bank",
          owner: "CONG TY TNHH MTV NAM TONG LUXURY");
      current = vi;
    } else if (profile?.nationality == "ko") {
      ko = OwnerPaymentAccount(
          stk: "5374302964616",
          bank: "MB Bank",
          owner: "CONG TY TNHH MTV NAM TONG LUXURY");
      current = ko;
    } else {
      en = OwnerPaymentAccount(
          stk: "6362867610970",
          bank: "MB Bank",
          owner: "CONG TY TNHH MTV NAM TONG LUXURY");
      current = en;
    }
    startCountdown();
  }

  void startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime > 0) {
        setState(() => remainingTime--);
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
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return "$m:${s.toString().padLeft(2, '0')}";
  }

  Future<void> _saveQrToGallery() async {
    try {
      bool hasAccess = await Gal.hasAccess();
      if (!hasAccess) {
        await Gal.requestAccess();
      }

      final ByteData bytes = await rootBundle.load(UIImages.paymentQR);
      final Uint8List list = bytes.buffer.asUint8List();

      await Gal.putImageBytes(list,
          name: "payment_qr_${DateTime.now().millisecondsSinceEpoch}");

      if (mounted) {
        ToastUtils.show(
          context,
          title: context.succeed,
          message: context.saveQRImageSuccess,
          bgColor: UIColors.green300,
          prColor: UIColors.green500,
        );
      }
    } catch (e) {
      if (mounted) {
        ToastUtils.show(
          context,
          message: "Lỗi khi lưu ảnh: $e",
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final amount = widget.entity.totalMoneyAllOrder;
    final paymentContent = widget.entity.paymentContent ?? '';

    return BaseView.bloc(
      bloc: _bloc,
      header: TitleHeader(title: context.scanQRCodeToPay),
      body: BlocBuilder<PaymentBloc, PaymentState>(
        builder: (context, state) {
          return Container(
            color: UIColors.white,
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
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
                    const Spacer(),
                    SizedBox(width: UISizes.width.w16),
                    UIText(
                      title: context.vnd(MoneyUtils.getServiceMoney(
                          price: amount, discount: 0)),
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
                      title: paymentContent,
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
                      Expanded(
                        child: UIOutlinedButton(
                          style: OutlinedButton.styleFrom(
                            fixedSize: Size(double.infinity, UISizes.height.h40),
                          ).merge(AppButtonStyle.primaryOutlineButtonStyle),
                          onPressed: _saveQrToGallery,
                          child: UIText(
                            title: context.saveQRCode,
                            titleColor: UIColors.primary,
                            fontWeight: FontWeight.w600,
                            titleSize: UISizes.font.sp14,
                          ),
                        ),
                      ),
                      SizedBox(width: UISizes.width.w16),
                      Expanded(
                        child: UIFullFillButton(
                          onPressed: () {
                            final clientId = profile?.id ?? '';
                            if (clientId.isEmpty || paymentContent.isEmpty) {
                              ToastUtils.show(context,
                                  message:
                                      "Thiếu thông tin xác nhận thanh toán.");
                              return;
                            }
                            _bloc.add(ConfirmPaymentEvent(
                              clientId: clientId,
                              paymentContent: paymentContent,
                              onSuccess: () {
                                context.router.replaceAll([
                                  PaymentSuccessRoute(
                                    entity: OrderCreatedEntity(
                                      id: '',
                                      orderCode: '',
                                      totalPrice: amount,
                                    ),
                                  ),
                                ]);
                                ToastUtils.show(
                                  context,
                                  title: "Thanh toán thành công",
                                  message:
                                      "Bạn đã xác nhận chuyển khoản. Hệ thống sẽ kiểm tra và duyệt.",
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
                            titleSize: UISizes.font.sp14,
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
    );
  }
}
