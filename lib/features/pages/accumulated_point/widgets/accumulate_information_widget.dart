import 'dart:math';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/features/pages/accumulated_point/bloc/accumulate_point_bloc.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

class AccumulateInformationWidget extends StatefulWidget {
  final AccumulatePointBloc bloc;

  const AccumulateInformationWidget({
    super.key,
    required this.bloc,
  });

  @override
  State<AccumulateInformationWidget> createState() =>
      _AccumulateInformationWidgetState();
}

class _AccumulateInformationWidgetState
    extends State<AccumulateInformationWidget> {
  late TextEditingController _codeController;
  @override
  void initState() {
    _codeController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FlexibleScrollView(
      child: Column(
        children: [
          _buildAccumulate(context),
          SizedBox(height: UISizes.height.h16),
          _buildInputReferral(context),
          SizedBox(height: UISizes.height.h16),
          _buildGuideline(context),
          Padding(
            padding: EdgeInsets.only(
              top: UISizes.height.h16,
              left: UISizes.width.w16,
              right: UISizes.width.w16,
              bottom: max(
                UISizes.height.h16,
                MediaQuery.of(context).padding.bottom,
              ),
            ),
            child: UIFullFillButton(
              onPressed: () {},
              isFullWidth: true,
              isEnabled: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.navigateToRedeemPointsForVoucherPage,
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuideline(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r16),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: UISizes.width.w16,
              vertical: UISizes.height.h12,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              border: Border.all(
                color: UIColors.primary,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.guideIntroduction,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w500,
                    titleColor: UIColors.text,
                    lineHeight: 1.0,
                  ),
                ),
                RotatedBox(
                  quarterTurns: 3,
                  child: SvgPicture.asset(
                    UISvgs.arrowLeftSvg,
                    colorFilter: ColorFilter.mode(
                      UIColors.text,
                      BlendMode.srcIn,
                    ),
                    width: UISizes.width.w24,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: UISizes.height.h12),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: UISizes.width.w16,
              vertical: UISizes.height.h12,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              border: Border.all(
                color: UIColors.primary,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.guideRedeemPointsForVoucher,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w500,
                    titleColor: UIColors.text,
                    lineHeight: 1.0,
                  ),
                ),
                RotatedBox(
                  quarterTurns: 3,
                  child: SvgPicture.asset(
                    UISvgs.arrowLeftSvg,
                    colorFilter: ColorFilter.mode(
                      UIColors.text,
                      BlendMode.srcIn,
                    ),
                    width: UISizes.width.w24,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: UISizes.height.h12),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: UISizes.width.w16,
              vertical: UISizes.height.h12,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              border: Border.all(
                color: UIColors.primary,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: UIText(
                    title: context.programDuration,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w500,
                    titleColor: UIColors.text,
                    lineHeight: 1.0,
                  ),
                ),
                RotatedBox(
                  quarterTurns: 3,
                  child: SvgPicture.asset(
                    UISvgs.arrowLeftSvg,
                    colorFilter: ColorFilter.mode(
                      UIColors.text,
                      BlendMode.srcIn,
                    ),
                    width: UISizes.width.w24,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputReferral(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r16),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: context.enterReferralCode,
            titleSize: UISizes.square.r14,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primary,
          ),
          SizedBox(height: UISizes.height.h8),
          Row(
            children: [
              Expanded(
                child: UITextField(controller: _codeController),
              ),
              SizedBox(width: UISizes.width.w16),
              UIOutlinedButton(
                onPressed: _onSubmitAccumulate,
                style: AppButtonStyle.primaryOutlineButtonStyle,
                isFullWidth: false,
                child: UIText(
                  title: context.confirm,
                  titleColor: UIColors.primary,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w500,
                ),
              )
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          UIRichText(
            title: context.referralCodeCanOnlyBeEnteredOncePerAccount,
            titleSize: UISizes.square.r12,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.red500,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
    );
  }

  void _onSubmitAccumulate() {
    if (_codeController.text.isEmpty) {
      ToastUtils.show(context, message: context.pleaseEnterReferralCode);
      return;
    }

    if (_codeController.text.trim() ==
        widget.bloc.state.accumulate?.referralCode) {
      ToastUtils.show(context, message: context.pleaseEnterCorrectReferralCode);
      return;
    }

    widget.bloc.add(AddAccumulateCodeEvent(
      code: _codeController.text.trim(),
      onFailure: (errorMessage) {
        if (errorMessage == "HistoryAccumulateExisted") {
          ToastUtils.show(
            context,
            message: context.referralCodeAlreadyUsed,
          );
        } else {
          ToastUtils.show(
            context,
            message: context.pleaseEnterCorrectReferralCode,
          );
        }
      },
      onSuccess: () {
        ToastUtils.show(
          context,
          title: context.enterReferralCodeSuccessful,
          message: context.referralCodeEnteredSuccessfully,
          bgColor: UIColors.green300,
          prColor: UIColors.green500,
        );
      },
    ));
  }

  Widget _buildAccumulate(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: UIColors.white),
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.width.w16,
        vertical: UISizes.height.h16,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Flexible(child: _buildCurrentPoint(context)),
              Flexible(child: _buildSuccessInvitation(context)),
              Flexible(child: _buildWaitingInvitation(context)),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Stack(
            children: [
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(UISizes.square.r16),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Image.asset(
                    UIImages.accumulateBackground,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(UISizes.square.r16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: UISizes.square.r160,
                        width: UISizes.square.r160,
                        decoration: BoxDecoration(
                          color: UIColors.white,
                          borderRadius: BorderRadius.circular(
                            UISizes.square.r12,
                          ),
                        ),
                        child: BlocSelector<AccumulatePointBloc,
                            AccumulatePointState, AccumulateEntity?>(
                          selector: (state) => state.accumulate,
                          builder: (_, accumulate) => QrImageView(
                            data: accumulate?.referralCode ?? Constants.kEmpty,
                            version: QrVersions.auto,
                            size: 200.0,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: UISizes.square.r16,
                      ),
                      child: Image.asset(UIImages.dottedLine),
                    ),
                    Column(
                      children: [
                        UIText(
                          title: context.referralCode,
                          titleColor: UIColors.white,
                          titleSize: UISizes.font.sp14,
                        ),
                        SizedBox(height: UISizes.height.h4),
                        BlocSelector<AccumulatePointBloc, AccumulatePointState,
                            AccumulateEntity?>(
                          selector: (state) => state.accumulate,
                          builder: (_, accumulate) => UIText(
                            title: accumulate?.referralCode ?? Constants.kEmpty,
                            titleColor: UIColors.white,
                            titleSize: UISizes.font.sp24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: UISizes.height.h4),
                        BlocSelector<AccumulatePointBloc, AccumulatePointState,
                            AccumulateEntity?>(
                          selector: (state) => state.accumulate,
                          builder: (_, accumulate) => UIFullFillButton(
                            onPressed: () async {
                              LogUtils.methodIn(
                                  message:
                                      "accumulate.referralCode: ${accumulate?.referralCode}");
                              if (accumulate == null ||
                                  accumulate.referralCode.isNullOrEmpty) {
                                return;
                              }
                              Clipboard.setData(ClipboardData(
                                text: accumulate.referralCode,
                              )).then((_) {
                                ToastUtils.show(
                                  context,
                                  title: context.copySuccessful,
                                  message:
                                      "Mã giới thiệu (${accumulate.referralCode}) đã được sao chép!",
                                  bgColor: UIColors.green300,
                                  prColor: UIColors.green500,
                                );
                              });
                            },
                            isFullWidth: false,
                            isEnabled: true,
                            backgroundColor: UIColors.white,
                            child: UIText(
                              title: context.copy,
                              titleColor: UIColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentPoint(BuildContext context) {
    return Column(
      children: [
        UIText(
          title: context.currentPoints,
          titleColor: UIColors.title,
          fontWeight: FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
        SizedBox(height: UISizes.height.h4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            BlocSelector<AccumulatePointBloc, AccumulatePointState,
                AccumulateEntity?>(
              selector: (state) => state.accumulate,
              builder: (_, accumulate) => UIText(
                title: (accumulate?.currentPoint ?? 0).toString(),
                titleColor: UIColors.yellow500,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp18,
              ),
            ),
            SizedBox(width: UISizes.width.w8),
            SizedBox(
              height: UISizes.square.r20,
              width: UISizes.square.r20,
              child: SvgPicture.asset(UISvgs.coin),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSuccessInvitation(BuildContext context) {
    return Column(
      children: [
        UIText(
          title: context.inviteSuccessful,
          titleColor: UIColors.title,
          fontWeight: FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
        SizedBox(height: UISizes.height.h4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocSelector<AccumulatePointBloc, AccumulatePointState,
                AccumulateEntity?>(
              selector: (state) => state.accumulate,
              builder: (_, accumulate) => UIText(
                title: (accumulate?.successInvitation ?? 0).toString(),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp18,
              ),
            ),
            SizedBox(width: UISizes.width.w8),
            UIText(
              title: context.turn,
              titleColor: UIColors.text,
              fontWeight: FontWeight.w300,
              titleSize: UISizes.font.sp18,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWaitingInvitation(BuildContext context) {
    return Column(
      children: [
        UIText(
          title: context.pending,
          titleColor: UIColors.title,
          fontWeight: FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
        SizedBox(height: UISizes.height.h4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocSelector<AccumulatePointBloc, AccumulatePointState,
                AccumulateEntity?>(
              selector: (state) => state.accumulate,
              builder: (_, accumulate) => UIText(
                title: (accumulate?.waitingInvitation ?? 0).toString(),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp18,
              ),
            ),
            SizedBox(width: UISizes.width.w8),
            UIText(
              title: context.turn,
              titleColor: UIColors.text,
              fontWeight: FontWeight.w300,
              titleSize: UISizes.font.sp18,
            ),
          ],
        ),
      ],
    );
  }
}
