import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/features/pages/accumulated_point/bloc/accumulate_point_bloc.dart';
import 'package:glasses/features/pages/accumulated_point/widgets/phone_search_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';

class AccumulateHistoriesWidget extends StatelessWidget {
  final AccumulatePointBloc bloc;
  const AccumulateHistoriesWidget({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildPhoneSearch(context),
        SizedBox(height: UISizes.height.h16),
        Expanded(
          child: BlocSelector<AccumulatePointBloc, AccumulatePointState,
              AccumulateEntity?>(
            selector: (state) => state.accumulate,
            builder: (_, accumulate) => Container(
              color: UIColors.white,
              child: ListView.separated(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom,
                ),
                itemBuilder: (_, idx) {
                  return _buildHistoryItem(
                    context,
                    entity: accumulate!.histories.elementAt(idx),
                  );
                },
                separatorBuilder: (_, idx) {
                  return _buildHistoryDivider(context);
                },
                itemCount: (accumulate?.histories.length ?? 0),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryDivider(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: UISizes.height.h16,
        horizontal: UISizes.width.w16,
      ),
      height: 1,
      width: double.maxFinite,
      color: UIColors.packageDot,
    );
  }

  Widget _buildHistoryItem(
    BuildContext context, {
    required AccumulateHistoryEntity entity,
  }) {
    return Container(
      color: UIColors.white,
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.width.w16,
        vertical: UISizes.height.h8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: UISizes.square.r40,
                width: UISizes.square.r40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: UIColors.enableBorder,
                ),
                padding: EdgeInsets.all(UISizes.square.r8),
                child: SvgPicture.asset(
                  UISvgs.profileActiveSvg,
                  colorFilter: ColorFilter.mode(
                    UIColors.packageTime,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              SizedBox(width: UISizes.width.w12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: entity.user?.fullName ?? Constants.kEmpty,
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.text,
                    ),
                    UIText(
                      title: entity.user?.phoneNumber ?? Constants.kEmpty,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w300,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
              ),
              SizedBox(width: UISizes.width.w12),
              if (entity.hasUsingVoucher)
                SizedBox(
                  height: UISizes.square.r24,
                  width: UISizes.square.r24,
                  child: SvgPicture.asset(UISvgs.redXClose),
                ),
              if (entity.isCheckedOut)
                SizedBox(
                  height: UISizes.square.r24,
                  width: UISizes.square.r24,
                  child: SvgPicture.asset(UISvgs.greenDoubleCheck),
                ),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Stack(
            children: [
              RotatedBox(
                quarterTurns: 1,
                child: Container(
                  height: MediaQuery.of(context).size.width * 2 / 3 - 32,
                  margin: EdgeInsets.only(
                    left: UISizes.height.h8,
                    bottom: MediaQuery.of(context).size.width * 1 / 6,
                  ),
                  width: 1,
                  child: Image.asset(
                    UIImages.dottedLine,
                    color: UIColors.hint,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          height: UISizes.square.r16,
                          width: UISizes.square.r16,
                          decoration: BoxDecoration(
                            color: (entity.isRegistration)
                                ? UIColors.blue100
                                : UIColors.enableBorder,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: (entity.isRegistration)
                                  ? UIColors.primary
                                  : UIColors.title,
                            ),
                          ),
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UIText(
                          title: "Đăng ký",
                          titleColor: (entity.isRegistration)
                              ? UIColors.primary
                              : UIColors.title,
                          titleSize: UISizes.font.sp12,
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          height: UISizes.square.r16,
                          width: UISizes.square.r16,
                          decoration: BoxDecoration(
                            color: (entity.isOrdered)
                                ? UIColors.blue100
                                : UIColors.enableBorder,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: (entity.isOrdered)
                                  ? UIColors.primary
                                  : UIColors.title,
                            ),
                          ),
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UIText(
                          title: "Đặt dịch vụ",
                          titleColor: (entity.isOrdered)
                              ? UIColors.primary
                              : UIColors.title,
                          titleSize: UISizes.font.sp12,
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          height: UISizes.square.r16,
                          width: UISizes.square.r16,
                          decoration: BoxDecoration(
                            color: (entity.isCheckedOut)
                                ? UIColors.blue100
                                : UIColors.enableBorder,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: (entity.isCheckedOut)
                                  ? UIColors.primary
                                  : UIColors.title,
                            ),
                          ),
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UIText(
                          title: "Thanh toán đơn",
                          titleColor: (entity.isCheckedOut)
                              ? UIColors.primary
                              : UIColors.title,
                          titleSize: UISizes.font.sp12,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          if (entity.hasUsingVoucher)
            UIText(
              title: "Khách hàng đã sử dụng voucher",
              titleSize: UISizes.font.sp14,
              titleColor: UIColors.red500,
              fontStyle: FontStyle.italic,
            )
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
                    title: "Hướng dẫn giới thiệu",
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
                    title: "Hướng dẫn đổi điểm lấy voucher",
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
                    title: "Thời gian diễn ra chương trình",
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
            title: "Nhập mã giới thiệu",
            titleSize: UISizes.square.r14,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primary,
          ),
          SizedBox(height: UISizes.height.h8),
          Row(
            children: [
              const Expanded(child: UITextField()),
              SizedBox(width: UISizes.width.w16),
              UIOutlinedButton(
                onPressed: () {},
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
            title:
                "Mã giới thiệu chỉ được nhập 1 lần duy nhất cho 1 tài khoản!",
            titleSize: UISizes.square.r12,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.red500,
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneSearch(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: UIColors.white),
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.width.w16,
      ),
      child: Column(
        children: [
          const PhoneSearchWidget(),
          SizedBox(height: UISizes.height.h16),
          UIRichText(
            title:
                "*Lưu ý:* Chỉ khách hàng được giới thiệu sử dụng dịch vụ thành công và không dùng bất cứ voucher nào mới tính là giới thiệu thành công!",
            titleColor: UIColors.red500,
            fontWeight: FontWeight.w400,
            titleSize: UISizes.font.sp14,
            fontStyle: FontStyle.italic,
          ),
          SizedBox(height: UISizes.height.h16),
        ],
      ),
    );
  }

  Widget _buildCurrentPoint(BuildContext context) {
    return Column(
      children: [
        UIText(
          title: "Điểm hiện tại",
          titleColor: UIColors.title,
          fontWeight: FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
        SizedBox(height: UISizes.height.h4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UIText(
              title: "40",
              titleColor: UIColors.yellow500,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp18,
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
          title: "Mời thành công",
          titleColor: UIColors.title,
          fontWeight: FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
        SizedBox(height: UISizes.height.h4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UIText(
              title: "40",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp18,
            ),
            SizedBox(width: UISizes.width.w8),
            UIText(
              title: "lượt",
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
          title: "Đang chờ",
          titleColor: UIColors.title,
          fontWeight: FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
        SizedBox(height: UISizes.height.h4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UIText(
              title: "40",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp18,
            ),
            SizedBox(width: UISizes.width.w8),
            UIText(
              title: "lượt",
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
