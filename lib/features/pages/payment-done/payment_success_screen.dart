import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/domain/entities/order_created_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/payment-done/bloc/payment_success_bloc.dart';
import 'package:glasses/features/pages/payment-done/bloc/payment_success_event.dart';
import 'package:glasses/features/pages/payment-done/bloc/payment_success_state.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/open_app_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/feature_locator.dart';

@RoutePage()
class PaymentSuccessScreen extends StatefulWidget {
  final OrderCreatedEntity entity;
  const PaymentSuccessScreen({super.key, required this.entity});

  @override
  State<PaymentSuccessScreen> createState() => _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState extends State<PaymentSuccessScreen> {
  late PaymentSuccessBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.entity.luckyNumberIds.isNotEmpty) {
        _bloc.add(PaymentSuccessInitial(orderId: widget.entity.id));
      } else {
        _bloc.add(PaymentSuccessUnInitial());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      safeArea: true,
      resizeToAvoidBottomInset: false,
      body: Container(
        margin: EdgeInsets.only(top: UISizes.square.r54),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: Column(children: [
          SvgPicture.asset(
            UISvgs.succeedSvg,
            height: UISizes.square.r124,
            width: UISizes.square.r124,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: context.setServiceSuccessful,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h16),
          UIText(
            title: context.serviceBookingSuccessfulNotification,
            textAlign: TextAlign.center,
            titleColor: UIColors.title,
            titleSize: UISizes.font.sp14,
          ),
          SizedBox(height: UISizes.height.h32),
          Visibility(
            visible: widget.entity.luckyNumberIds.isNotEmpty,
            child: BlocSelector<PaymentSuccessBloc, PaymentSuccessState, bool>(
              selector: (state) => state.isInitialLoading,
              builder: (_, isInitialLoading) {
                if (isInitialLoading) {
                  return Column(
                    children: [
                      LoadingSkeleton(
                        height: UISizes.height.h22,
                        width: UISizes.width.w250,
                        borderRadius: UISizes.square.r8,
                      ),
                      SizedBox(height: UISizes.height.h8),
                      LoadingSkeleton(
                        height: UISizes.height.h44,
                        width: UISizes.width.w320,
                        borderRadius: UISizes.square.r8,
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    BlocSelector<PaymentSuccessBloc, PaymentSuccessState,
                        List<LuckyNumberEntity>>(
                      selector: (state) => state.luckyNumbers,
                      builder: (_, luckyNumbers) {
                        return UIRichText(
                          title:
                              "Bạn đã nhận được Số may mắn: *${luckyNumbers.map((e) => e.luckyNumberCode).join(', ')}*",
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w400,
                          titleColor: UIColors.title,
                          boldColor: UIColors.primary,
                          textAlign: TextAlign.center,
                        );
                      },
                    ),
                    SizedBox(height: UISizes.height.h8),
                    UIRichText(
                      title:
                          "Vòng quay may mắn sẽ được quay công khai tại fanpage Facebook: *Family Health*.",
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                      titleColor: UIColors.title,
                      boldColor: UIColors.text,
                      textAlign: TextAlign.center,
                      onTap: () {
                        OpenAppUtils.openUrl(
                          url: "https://www.facebook.com/contact.familyhealth/",
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
          SizedBox(height: UISizes.height.h44),
          Row(
            children: [
              Flexible(
                child: UIOutlinedButton(
                  onPressed: () {
                    context.router.replaceAll([
                      const MainRoute(),
                      const FamilyWalletRoute(),
                    ]);
                  },
                  style: AppButtonStyle.primaryOutlineButtonStyle,
                  isFullWidth: true,
                  child: UIText(
                    title: context.viewManagementWallet,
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
                    context.router.replaceAll([
                      const MainRoute(),
                      OrderDetailRoute(id: widget.entity.id),
                    ]);
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.viewOrderJourneyy,
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          UIFullFillButton(
            onPressed: () {
              context.router.replaceAll([const MainRoute()]);
            },
            isFullWidth: true,
            backgroundColor: UIColors.primary,
            child: UIText(
              title: context.confirm,
              titleColor: UIColors.white,
              fontWeight: FontWeight.w500,
            ),
          )
        ]),
      ),
    );
  }
}
