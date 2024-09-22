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
              title: "Chi tiết Voucher",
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
                    "Bạn được khuyến mãi 10% giá dịch vụ cho mỗi lần sử dụng. Nếu không sử dụng khuyến mãi ở lần sử dụng dịch vụ này, khuyến mãi sẽ tự động cộng dồn vào lần dùng dịch vụ tiếp theo.",
              ),
              SizedBox(height: UISizes.height.h12),
              PromotionItemLine(
                dotColor: UIColors.savingDot,
                promotionContent:
                    "Tích trữ 4 lần khuyến mãi sẽ được MIỄN PHÍ gói dịch vụ cho lần sử dụng thứ 5.",
              ),
              SizedBox(height: UISizes.height.h12),
              PromotionItemLine(
                dotColor: UIColors.savingDot,
                promotionContent:
                    "Ví dụ: Lần 1 bạn không dùng khuyến mãi 10% trên giá gói. Lần tiếp theo bạn sẽ được khuyến mãi 20%, tương tự 30%, 40% cho các lần tiếp theo. Lần thứ 5 được Miễn phí gói dịch vụ.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
