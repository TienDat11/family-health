part of 'dialogs.dart';

class VoucherDetailDialog extends BaseDialog {
  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title:  context.voucherDetails,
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
      margin: EdgeInsets.only(top: UISizes.height.h16),
      padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Wrap(
        runSpacing: UISizes.square.r12,
        children: [
          const VoucherItem.discount(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.savingTitle,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w900,
                titleColor: UIColors.savingTitle,
              ),
              SizedBox(height: UISizes.height.h12),
              PromotionItemLine(
                dotColor: UIColors.savingDot,
                promotionContent:
                      context.youGot10PercentDiscount,
              ),
              SizedBox(height: UISizes.height.h12),
              PromotionItemLine(
                dotColor: UIColors.savingDot,
                promotionContent:
                     context.accumulate4DiscountsGet5thFree,
              ),
              SizedBox(height: UISizes.height.h12),
              PromotionItemLine(
                dotColor: UIColors.savingDot,
                promotionContent:
                    context.exampleProgressiveDiscounts,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
