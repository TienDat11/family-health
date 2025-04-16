part of 'dialogs.dart';

mixin OrderCancelFormDialogDelegate {
  void onCancelOrderRequest(OrderEntity entity, String reason);
}
//dialog huỷ đơn hàng
class OrderCancelController extends ValueNotifier<String?> {
  OrderCancelController() : super(null);
}

class OrderCancelFormDialog extends BaseDialog {
  OrderCancelFormDialogDelegate? delegate;

  late OrderCancelController _controller;
  late TextEditingController _otherReasonController;
  late OrderEntity _entity;

  OrderCancelFormDialog({required OrderEntity entity}) {
    _entity = entity;
    _controller = OrderCancelController();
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
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        UIText(
                          title: context.urgent,
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w500,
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
                                  context.dontWannaUseService),
                              onChanged: (isSelected) {
                                if (isSelected) {
                                  _controller.value =
                                      context.dontWannaUseService;
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        UIText(
                          title: context.dontWannaUseService,
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w500,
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
                                  (_controller.value == context.changeCoupon),
                              onChanged: (isSelected) {
                                if (isSelected) {
                                  _controller.value = context.changeCoupon;
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        UIText(
                          title: context.changeCoupon,
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w500,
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
                                  (_controller.value != context.changeCoupon &&
                                      _controller.value != context.urgent &&
                                      _controller.value !=
                                          context.dontWannaUseService),
                              onChanged: (isSelected) {
                                if (isSelected) {
                                  _controller.value = null;
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(width: UISizes.square.r8),
                        UIText(
                          title: context.other,
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w500,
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
                          _entity,
                          _controller.value!,
                        );
                      },
                      isEnabled: !_controller.value.isNullOrEmpty,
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
}
