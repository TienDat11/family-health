part of 'dialogs.dart';

class UpdateOrderJourneyDialog extends BaseDialog {
  final OrderStatus status;

  UpdateOrderJourneyDialog({required this.status});

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: "Hành trình đơn hàng",
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      color: UIColors.white,
      child: Column(
        children: [
          SizedBox(height: UISizes.height.h16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: "Xác nhận đơn hàng",
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    UIText(
                      title: "Xác nhận đơn hàng",
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
              ),
              UIRadioButton(
                  isSelected: (status == OrderStatus.received ||
                      status == OrderStatus.progress ||
                      status == OrderStatus.prepare ||
                      status == OrderStatus.completed)),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: "Đang chuẩn bị",
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    UIText(
                      title: "Đơn hàng đang được chuẩn bị",
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
              ),
              UIRadioButton(
                  isSelected: (status == OrderStatus.progress ||
                      status == OrderStatus.prepare ||
                      status == OrderStatus.completed)),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: "Đang thực hiện",
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    UIText(
                      title: "Đơn hàng đang được thực hiện",
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
              ),
              UIRadioButton(
                  isSelected: status == OrderStatus.progress ||
                      status == OrderStatus.completed),
            ],
          ),
          SizedBox(height: UISizes.height.h16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: "Hoàn thành",
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    UIText(
                      title: "Đơn hàng đã hoàn thành",
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.title,
                    ),
                  ],
                ),
              ),
              UIRadioButton(isSelected: status == OrderStatus.completed),
            ],
          ),
        ],
      ),
    );
  }
}
