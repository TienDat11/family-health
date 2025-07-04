import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/order_created_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/open_app_utils.dart';
import 'package:glasses/features/pages/payment/widgets/lucky_wheel/lucky_wheel_dialog.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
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
  @override
  Widget build(BuildContext context) {
    return BaseView(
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
          Column(
            children: [
              if (widget.entity.promotionCode != null) ...[
                Row(
                  children: [
                    UIText(
                      title: context.raffleNumber,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                      titleColor: UIColors.title,
                    ),
                    const Spacer(),
                    SizedBox(width: UISizes.width.w16),
                    UIText(
                      title: context.promotionCode(
                          widget.entity.promotionCode.toString()),
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.text,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h12),
              ],
              if (widget.entity.promotionDate != null) ...[
                Row(
                  children: [
                    UIText(
                      title: context.expectedDrawDate,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                      titleColor: UIColors.title,
                    ),
                    const Spacer(),
                    SizedBox(width: UISizes.width.w16),
                    if (widget.entity.promotionDate != null)
                      UIText(
                        title: DatetimeUtils.formatDateTime(
                          date: widget.entity.promotionDate!,
                        ),
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    if (widget.entity.promotionDate == null)
                      UIText(
                        title: "HH:mm dd/MM/yyyy",
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      )
                  ],
                ),
                SizedBox(height: UISizes.height.h12),
              ],
              Row(
                children: [
                  UIText(
                    title: context.liveStreamingPlatform,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.title,
                  ),
                  const Spacer(),
                  SizedBox(width: UISizes.width.w16),
                  GestureDetector(
                    onTap: () {
                      OpenAppUtils.openUrl(
                        url: "https://www.facebook.com/contact.familyhealth/",
                      );
                    },
                    child: Image.asset(
                      UIImages.facebookLogo,
                      width: UISizes.square.r32,
                      height: UISizes.square.r32,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: UISizes.width.w16),
                  GestureDetector(
                    onTap: () {
                      OpenAppUtils.openUrl(
                        url: "https://www.tiktok.com/@contact.familyhealth",
                      );
                    },
                    child: Image.asset(
                      UIImages.tiktokLogo,
                      width: UISizes.square.r32,
                      height: UISizes.square.r32,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: UISizes.width.w16),
                  GestureDetector(
                    onTap: () {
                      OpenAppUtils.openUrl(
                        url: "https://www.youtube.com/@contact.familyhealth",
                      );
                    },
                    child: Image.asset(
                      UIImages.youtubeLogo,
                      width: UISizes.square.r32,
                      height: UISizes.square.r32,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h44),
          Row(
            children: [
              Flexible(
                child: UIOutlinedButton(
                  onPressed: () {},
                  style: AppButtonStyle.primaryOutlineButtonStyle,
                  isFullWidth: true,
                  child: UIText(
                    title: context.viewOrderJourneyy,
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
                    final minDuration = Duration(seconds: 3);
                    showDialog(
                      context: context,
                      builder: (_) {
                        final paymentBloc = featureLocator<PaymentBloc>();
                        paymentBloc.emit(paymentBloc.state.copyWith(
                          luckyNumberIds: widget.entity.luckyNumberIds,
                          spinsLeft: widget.entity.totalNumberTurnPrize,
                        ));
                        return BlocProvider.value(
                          value: paymentBloc,
                          child: LuckyWheelDialog(
                            packageId: '',
                            bloc: paymentBloc,
                          ),
                        );
                      },
                    );
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.luckyRotation,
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
              title: context.backToHome,
              titleColor: UIColors.white,
              fontWeight: FontWeight.w500,
            ),
          )
        ]),
      ),
    );
  }
}
