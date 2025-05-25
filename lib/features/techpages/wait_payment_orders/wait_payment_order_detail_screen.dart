import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/wait_payment_orders/detail_bloc/wait_payment_detail_order_bloc.dart';
import 'package:glasses/features/techpages/wait_payment_orders/widgets/info_block_widget.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class WaitPaymentOrderDetailScreen extends StatefulWidget {
  final String id;

  const WaitPaymentOrderDetailScreen({
    super.key,
    required this.id,
  });

  @override
  State<WaitPaymentOrderDetailScreen> createState() =>
      _WaitPaymentOrderDetailScreenState();
}

class _WaitPaymentOrderDetailScreenState
    extends State<WaitPaymentOrderDetailScreen> {
  late WaitPaymentDetailOrderBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<WaitPaymentDetailOrderBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitializeWaitPaymentDetailOrderEvent(id: widget.id));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: "Chi tiết đơn hàng"),
      body: FlexibleScrollView(
        child: Column(
          children: [
            SizedBox(height: UISizes.height.h16),
            BlocSelector<WaitPaymentDetailOrderBloc,
                WaitPaymentDetailOrderState, TechnicianOrderEntity?>(
              selector: (state) => state.entity,
              builder: (_, entity) {
                final serviceEntity = entity?.services?.firstOrNull;
                final serviceType = serviceEntity?.serviceTypes.firstOrNull;
                return InfoBlockWidget(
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
                    runSpacing: UISizes.height.h16,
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
                          Row(
                            children: [
                              UIText(
                                title:
                                    "#${entity?.technicianOrderCode ?? Constants.kEmpty}",
                                titleColor: UIColors.red500,
                                fontWeight: FontWeight.w500,
                                titleSize: UISizes.font.sp14,
                              ),
                              SizedBox(width: UISizes.width.w8),
                              GestureDetector(
                                onTap: () {
                                  Clipboard.setData(ClipboardData(
                                    text: entity?.technicianOrderCode ?? '',
                                  )).then((_) {
                                    ToastUtils.show(
                                      context,
                                      title: context.copySuccessful,
                                      message:
                                          "Mã đơn hàng (${entity?.technicianOrderCode}) đã được sao chép!",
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
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Tên dịch vụ",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          UIText(
                            title:
                                serviceEntity?.service?.title?.toUpperCase() ??
                                    '',
                            titleColor: UIColors.text,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Số lượng",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          UIText(
                            title: serviceEntity
                                    ?.serviceTypes.firstOrNull?.quantity
                                    .toString() ??
                                '',
                            titleColor: UIColors.text,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Thời gian thực hiện",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          if (serviceType?.schedule != null &&
                              serviceType?.serveTime != null) ...[
                            SizedBox(height: UISizes.square.r8),
                            UIText(
                              title: context.serveTimeFormatted(
                                DatetimeUtils.serveTime(
                                  schedule: serviceType!.schedule!,
                                  serveTime: serviceType.serveTime!,
                                  durationMinutes: serviceType
                                          .serviceOption?.title
                                          .extractNumber() ??
                                      0,
                                ),
                                DatetimeUtils.toDate(serviceType.schedule!),
                              ),
                              titleColor: UIColors.text,
                              fontWeight: FontWeight.w500,
                              titleSize: UISizes.font.sp14,
                            ),
                          ],
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Tiền cần nộp thêm",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          UIText(
                            title: context.vnd(MoneyUtils.getServiceMoney(
                              price: entity?.serviceAmount ?? 0,
                              discount: 0,
                            )),
                            titleColor: UIColors.text,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Tiền kĩ thuật viên nhận",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          UIText(
                            title: context.vnd(MoneyUtils.getServiceMoney(
                              price: entity?.technicianAmount ?? 0,
                              discount: 0,
                            )),
                            titleColor: UIColors.text,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Trạng thái ",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          if (entity?.isApprovalPayment == true &&
                              entity?.isPayment == true) ...[
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h4,
                                horizontal: UISizes.width.w8,
                              ),
                              decoration: BoxDecoration(
                                color: UIColors.green50,
                                borderRadius: BorderRadius.circular(
                                  UISizes.square.r8,
                                ),
                              ),
                              child: UIText(
                                title: "Đã thanh toán",
                                fontWeight: FontWeight.w500,
                                titleSize: UISizes.font.sp12,
                                titleColor: UIColors.green500,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                          if (entity?.isPayment == false) ...[
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h4,
                                horizontal: UISizes.width.w8,
                              ),
                              decoration: BoxDecoration(
                                color: UIColors.blue50,
                                borderRadius: BorderRadius.circular(
                                  UISizes.square.r8,
                                ),
                              ),
                              child: UIText(
                                title: "Chờ thanh toán",
                                fontWeight: FontWeight.w500,
                                titleSize: UISizes.font.sp12,
                                titleColor: UIColors.blue500,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                          if (entity?.isApprovalPayment == false &&
                              entity?.isPayment == true) ...[
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h4,
                                horizontal: UISizes.width.w8,
                              ),
                              decoration: BoxDecoration(
                                color: UIColors.orange50,
                                borderRadius: BorderRadius.circular(
                                  UISizes.square.r8,
                                ),
                              ),
                              child: UIText(
                                title: "Chờ duyệt",
                                fontWeight: FontWeight.w500,
                                titleSize: UISizes.font.sp12,
                                titleColor: UIColors.orange500,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ]
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: UISizes.height.h16),
            BlocSelector<WaitPaymentDetailOrderBloc,
                WaitPaymentDetailOrderState, TechnicianOrderEntity?>(
              selector: (state) => state.entity,
              builder: (_, entity) {
                final client = entity?.client;
                final address = entity?.address;
                return InfoBlockWidget(
                  header: Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: "Thông tin khách hàng",
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w600,
                          titleColor: UIColors.text,
                        ),
                      ),
                    ],
                  ),
                  content: Wrap(
                    runSpacing: UISizes.height.h16,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Tên khách hàng",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          UIText(
                            title: client?.fullName ?? Constants.kEmpty,
                            titleColor: UIColors.text,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Giới tính",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          UIText(
                            title:
                                Gender.parse(client?.gender).localized(context),
                            titleColor: UIColors.text,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: "Quốc gia",
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp14,
                            ),
                          ),
                          UIText(
                            title: client?.countryCode ?? Constants.kEmpty,
                            titleColor: UIColors.text,
                            fontWeight: FontWeight.w500,
                            titleSize: UISizes.font.sp14,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          UIText(
                            title: "Địa chỉ",
                            titleColor: UIColors.title,
                            fontWeight: FontWeight.w400,
                            titleSize: UISizes.font.sp14,
                          ),
                          SizedBox(width: UISizes.width.w16),
                          Expanded(
                            child: UIText(
                              title: address?.address ?? Constants.kEmpty,
                              titleColor: UIColors.text,
                              fontWeight: FontWeight.w500,
                              titleSize: UISizes.font.sp14,
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: UISizes.height.h16),
            BlocSelector<WaitPaymentDetailOrderBloc,
                WaitPaymentDetailOrderState, TechnicianOrderEntity?>(
              selector: (state) => state.entity,
              builder: (_, entity) {
                if (entity?.isApprovalPayment == true ||
                    entity?.isPayment == true) {
                  return const SizedBox.shrink();
                }
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                  child: UIFullFillButton(
                    onPressed: () {
                      TechnicianOrderEntity? entity = _bloc.state.entity;
                      if (entity != null) {
                        context.router.push(WaitPaymentOrderPaymentRoute(
                          entity: entity,
                        ));
                      }
                    },
                    isFullWidth: true,
                    isEnabled: true,
                    backgroundColor: UIColors.primary,
                    child: UIText(
                      title: "Nạp tiền ngay!",
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
