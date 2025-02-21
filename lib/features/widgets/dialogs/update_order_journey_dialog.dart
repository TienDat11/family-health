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
              title: context.orderJourney,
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
                      title: context.orderConfirm,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    UIText(
                      title: context.orderConfirm,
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
                      title: context.prepare,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    UIText(
                      title: context.orderBeingPrepared,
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
                      title: context.inProgress,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    UIText(
                      title: context.orderInProgress,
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
                      title: context.completed,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    UIText(
                      title: context.orderCompleted,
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
