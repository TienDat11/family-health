part of 'dialogs.dart';

mixin TechnicianCancelOrderFormDialogDelegate {
  void onCancelOrderRequest({
    required String technicianOrderId,
    required String orderId,
    required String reason,
    required int penalty,
    String? note,
  });
}

class TechnicianOrderCancelController extends ValueNotifier<String?> {
  TechnicianOrderCancelController() : super(null);
}

class TechnicianOrderCancelPenaltyController extends ValueNotifier<int?> {
  TechnicianOrderCancelPenaltyController() : super(null);
}

enum CancelReasonEnum {
  urgentWork,
  badHealth,
  scheduleIssue,
  wontReceive,
  other,
}

class TechnicianCancelOrderFormDialog extends BaseDialog {
  TechnicianCancelOrderFormDialogDelegate? delegate;
  late TechnicianOrderCancelController _controller;
  late TechnicianOrderCancelPenaltyController _penaltyController;
  late TextEditingController _otherReasonController;

  final String technicianOrderId;
  final String orderId;
  TechnicianCancelOrderFormDialog({
    required this.technicianOrderId,
    required this.orderId,
  }) {
    _controller = TechnicianOrderCancelController();
    _penaltyController = TechnicianOrderCancelPenaltyController();
    _otherReasonController = TextEditingController();
  }

  @override
  Dialog build(BuildContext context) {
    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Padding(
          padding: EdgeInsets.all(UISizes.square.r16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: UIText(
                        title: context.cancelOrderForm,
                        titleSize: UISizes.font.sp16,
                        fontWeight: FontWeight.w600,
                        titleColor: UIColors.text,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.router.popForced();
                      },
                      child: SvgPicture.asset(UISvgs.closeSvg),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h16),
                Divider(
                  color: UIColors.enableBorder,
                  height: UISizes.height.h1,
                ),
                SizedBox(height: UISizes.height.h16),
                Wrap(
                  runSpacing: UISizes.height.h16,
                  children: [
                    UIText(
                      title: context.cancelOrderReason,
                      titleColor: UIColors.primaryColor,
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                    ),
                    Row(
                      children: [
                        ValueListenableBuilder<String?>(
                          valueListenable: _controller,
                          builder: (context, value, child) {
                            return UICheckboxButton(
                              isSelected: (_controller.value == context.urgent),
                              onChanged: (isSelected) {
                                if (isSelected) {
                                  _controller.value = context.urgent;
                                  _penaltyController.value = 20000;
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: context.urgent,
                          price: "20.000 đ",
                          context: context,
                        ),
                      ],
                    ),
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Row(
                      children: [
                        ValueListenableBuilder<String?>(
                          valueListenable: _controller,
                          builder: (context, value, child) {
                            return UICheckboxButton(
                              isSelected: (_controller.value ==
                                  context.healthNotGuaranteed),
                              onChanged: (isSelected) {
                                if (isSelected) {
                                  _controller.value =
                                      context.healthNotGuaranteed;
                                  _penaltyController.value = 50000;
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: context.healthNotGuaranteed,
                          price: "50.000 đ",
                          context: context,
                        ),
                      ],
                    ),
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Row(
                      children: [
                        ValueListenableBuilder<String?>(
                          valueListenable: _controller,
                          builder: (context, value, child) {
                            return UICheckboxButton(
                              isSelected:
                                  (_controller.value == context.scheduleIssue),
                              onChanged: (isSelected) {
                                if (isSelected) {
                                  _controller.value = context.scheduleIssue;
                                  _penaltyController.value = 100000;
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: context.scheduleIssue,
                          price: "100.000 đ",
                          context: context,
                        ),
                      ],
                    ),
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Row(
                      children: [
                        ValueListenableBuilder<String?>(
                          valueListenable: _controller,
                          builder: (context, value, child) {
                            return UICheckboxButton(
                              isSelected: (_controller.value == context.optOut),
                              onChanged: (isSelected) {
                                if (isSelected) {
                                  _controller.value = context.optOut;
                                  _penaltyController.value = 200000;
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: context.optOut,
                          price: "200.000 đ",
                          context: context,
                        ),
                      ],
                    ),
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Row(
                      children: [
                        ValueListenableBuilder<String?>(
                          valueListenable: _controller,
                          builder: (context, value, child) {
                            return UICheckboxButton(
                              isSelected:
                                  (_controller.value == context.otherReason),
                              onChanged: (isSelected) {
                                if (isSelected) {
                                  _controller.value = context.otherReason;
                                  _penaltyController.value = 100000;
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: context.otherReason,
                          price: "100.000 đ",
                          context: context,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: context.reasonDetail,
                      titleColor: UIColors.primaryColor,
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: UISizes.height.h16),
                    UIText(
                      title: context.description,
                      titleColor: UIColors.title,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: UISizes.height.h8),
                    ValueListenableBuilder<String?>(
                      valueListenable: _controller,
                      builder: (context, value, child) {
                        LogUtils.d('value: $value');
                        if (!(_controller.value != context.changeCoupon &&
                            _controller.value != context.urgent &&
                            _controller.value != context.dontWannaUseService)) {
                          _otherReasonController = TextEditingController();
                        }
                        LogUtils.d(
                            '_otherReasonController: ${_otherReasonController.text}');
                        return UITextArea(
                          controller: _otherReasonController,
                          onChanged: (s) {
                            _controller.value = s;
                          },
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h28),
                ValueListenableBuilder<String?>(
                  valueListenable: _controller,
                  builder: (context, value, child) {
                    return UIFullFillButton(
                      onPressed: () {
                        context.router.popForced();
                        delegate?.onCancelOrderRequest(
                          technicianOrderId: technicianOrderId,
                          orderId: orderId,
                          reason: value ?? '',
                          penalty: _penaltyController.value ?? 0,
                          note: _otherReasonController.text,
                        );
                      },
                      isEnabled: !value.isNullOrEmpty,
                      isFullWidth: true,
                      backgroundColor: UIColors.red500,
                      child: UIText(
                        title: context.confirmCancelOrder,
                        titleColor: UIColors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReason({
    required String title,
    required String price,
    required BuildContext context,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title: title,
          titleColor: UIColors.text,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
        ),
        Row(
          children: [
            UIText(
              title: context.penaltyAmount,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              fontStyle: FontStyle.italic,
            ),
            UIText(
              title: price,
              titleColor: UIColors.red500,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ],
    );
  }
}
