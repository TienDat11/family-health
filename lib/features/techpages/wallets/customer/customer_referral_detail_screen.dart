import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

@RoutePage()
class CustomerReferralDetailScreen extends StatefulWidget {
  final AccumulateHistoryEntity entity;
  const CustomerReferralDetailScreen({
    super.key,
    required this.entity,
  });

  @override
  State<CustomerReferralDetailScreen> createState() =>
      _CustomerReferralDetailScreenState();
}

class _CustomerReferralDetailScreenState
    extends State<CustomerReferralDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(
        title: context.customerReferralDetails,
      ),
      body: Container(
        decoration: BoxDecoration(
          color: UIColors.white,
        ),
        margin: EdgeInsets.symmetric(
          vertical: UISizes.height.h16,
        ),
        child: Column(
          children: [
            SizedBox(height: UISizes.height.h16),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: UIColors.primary, width: 2),
              ),
              padding: EdgeInsets.all(UISizes.square.r4),
              child: BorderImage.network(
                url: widget.entity.userEnterCode?.avatar,
                borderRadius: UISizes.square.r44,
                widthImage: UISizes.square.r88,
                heightImage: UISizes.square.r88,
              ),
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: widget.entity.userEnterCode?.fullName ?? Constants.kEmpty,
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: UISizes.height.h24),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w16,
              ),
              child: Column(
                children: [
                  if (!widget.entity.orderCode.isNullOrEmpty) ...[
                    Row(
                      children: [
                        Expanded(
                          child: UIText(
                            title: context.orderCode,
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp14,
                          ),
                        ),
                        UIText(
                          title: "#${widget.entity.orderCode}",
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.height.h16),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.phoneNumber,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: widget.entity.userEnterCode?.phoneNumber ??
                            Constants.kEmpty,
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.serviceBookingTime,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: DatetimeUtils.formatDateTime(
                          date: widget.entity.createdAt,
                        ),
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  if (!widget.entity.orderServiceName.isNullOrEmpty) ...[
                    Row(
                      children: [
                        Expanded(
                          child: UIText(
                            title: context.services,
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp14,
                          ),
                        ),
                        UIText(
                          title: widget.entity.orderServiceName,
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.height.h16),
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.serviceFee,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      UIText(
                        title: context.vnd(MoneyUtils.getServiceMoney(
                          price: widget.entity.serviceAmount,
                          discount: 0,
                        )),
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.commissionReceived75LNR,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      getCommissionAmount(
                        context,
                        widget.entity.status,
                        widget.entity.commissionAmount,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.commissionRewardStatus,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp14,
                        ),
                      ),
                      getCommissionStatus(
                        context,
                        widget.entity.status,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: UISizes.height.h24),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w16,
              ),
              child: UIText(
                title:
                    "Lưu ý: Hoa hồng sẽ không được áp dụng khi khách hàng do KTV giới thiệu có sử dụng voucher giảm giá hoặc free gói.",
                titleColor: UIColors.red500,
                titleSize: UISizes.font.sp12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getCommissionAmount(BuildContext context, String status, int amount) {
    switch (status) {
      case "thanhCong":
        return UIText(
          title: context.vnd(MoneyUtils.getServiceMoney(
            price: widget.entity.commissionAmount,
            discount: 0,
          )),
          titleColor: UIColors.yellow500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case "hoanThanh":
        return UIText(
          title: context.vnd(MoneyUtils.getServiceMoney(
            price: widget.entity.commissionAmount,
            discount: 0,
          )),
          titleColor: UIColors.green500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case "dangXuly":
        return UIText(
          title: context.vnd(MoneyUtils.getServiceMoney(
            price: widget.entity.commissionAmount,
            discount: 0,
          )),
          titleColor: UIColors.lightBlue500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case "thatBai":
        return UIText(
          title: context.vnd(MoneyUtils.getServiceMoney(
            price: widget.entity.commissionAmount,
            discount: 0,
          )),
          titleColor: UIColors.red500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      case "loi":
        return UIText(
          title: context.vnd(MoneyUtils.getServiceMoney(
            price: widget.entity.commissionAmount,
            discount: 0,
          )),
          titleColor: UIColors.red500,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget getCommissionStatus(BuildContext context, String status) {
    switch (status) {
      case "thanhCong":
        return Container(
          padding: EdgeInsets.symmetric(
            vertical: UISizes.square.r8,
            horizontal: UISizes.square.r16,
          ),
          decoration: BoxDecoration(
            color: UIColors.yellow50,
            borderRadius: BorderRadius.circular(UISizes.square.r100),
          ),
          child: UIText(
            title: context.pendingConfirmation,
            titleColor: UIColors.yellow500,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
        );
      case "hoanThanh":
        return Container(
          padding: EdgeInsets.symmetric(
            vertical: UISizes.square.r8,
            horizontal: UISizes.square.r16,
          ),
          decoration: BoxDecoration(
            color: UIColors.green50,
            borderRadius: BorderRadius.circular(UISizes.square.r100),
          ),
          child: UIText(
            title: context.completed,
            titleColor: UIColors.green500,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
        );
      case "dangXuly":
        return Container(
          padding: EdgeInsets.symmetric(
            vertical: UISizes.square.r8,
            horizontal: UISizes.square.r16,
          ),
          decoration: BoxDecoration(
            color: UIColors.lightBlue50,
            borderRadius: BorderRadius.circular(UISizes.square.r100),
          ),
          child: UIText(
            title: context.inProgress,
            titleColor: UIColors.lightBlue500,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
        );
      case "thatBai":
        return Container(
          padding: EdgeInsets.symmetric(
            vertical: UISizes.square.r8,
            horizontal: UISizes.square.r16,
          ),
          decoration: BoxDecoration(
            color: UIColors.red50,
            borderRadius: BorderRadius.circular(UISizes.square.r100),
          ),
          child: UIText(
            title: context.cancelled,
            titleColor: UIColors.red500,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
        );
      case "loi":
        return Container(
          padding: EdgeInsets.symmetric(
            vertical: UISizes.square.r8,
            horizontal: UISizes.square.r16,
          ),
          decoration: BoxDecoration(
            color: UIColors.red50,
            borderRadius: BorderRadius.circular(UISizes.square.r100),
          ),
          child: UIText(
            title: context.cancelled,
            titleColor: UIColors.red500,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp14,
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
