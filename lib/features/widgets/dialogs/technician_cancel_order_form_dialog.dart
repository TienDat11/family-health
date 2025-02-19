part of 'dialogs.dart';

mixin TechnicianCancelOrderFormDialogDelegate {
  void onCancelOrderRequest({
    required String reason,
    required int penalty,
    String? note,
  });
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

  late TextEditingController _controller;
  late String reason;
  late int penalty;

  TechnicianCancelOrderFormDialog() {
    _controller = TextEditingController();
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
                        title: "Huỷ đơn hàng",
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
                      title: "Lý do huỷ đơn",
                      titleColor: UIColors.primaryColor,
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                    ),
                    Row(
                      children: [
                        UICheckboxButton(isSelected: false),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: "Có việc gấp",
                          price: "20.000 đ",
                        ),
                      ],
                    ),
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Row(
                      children: [
                        const UICheckboxButton(isSelected: true),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: "Sức khỏe không đảm bảo",
                          price: "50.000 đ",
                        ),
                      ],
                    ),
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Row(
                      children: [
                        const UICheckboxButton(isSelected: false),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: "Sự cố về lịch trình",
                          price: "100.000 đ",
                        ),
                      ],
                    ),
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Row(
                      children: [
                        const UICheckboxButton(isSelected: false),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: "Không muốn nhận",
                          price: "200.000 đ",
                        ),
                      ],
                    ),
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Row(
                      children: [
                        const UICheckboxButton(isSelected: false),
                        SizedBox(width: UISizes.square.r8),
                        _buildReason(
                          title: "Lý do khác",
                          price: "100.000 đ",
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
                      title: "Chi tiết vấn đề gặp phải",
                      titleColor: UIColors.primaryColor,
                      titleSize: UISizes.font.sp16,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: UISizes.height.h16),
                    UIText(
                      title: "Mô tả",
                      titleColor: UIColors.title,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: UISizes.height.h8),
                    UITextArea(controller: _controller),
                  ],
                ),
                SizedBox(height: UISizes.height.h28),
                UIFullFillButton(
                  onPressed: () {
                    context.router.popForced();
                    delegate?.onCancelOrderRequest(
                      reason: reason,
                      penalty: penalty,
                      note: _controller.text,
                    );
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.red500,
                  child: UIText(
                    title: "Xác nhận huỷ đơn hàng",
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReason({required String title, required String price}) {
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
              title: "Mức phạt: ",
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
