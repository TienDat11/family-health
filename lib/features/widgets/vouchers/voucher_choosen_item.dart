part of 'vouchers.dart';

class VoucherChoosenItem extends StatelessWidget {
  final VoucherType type;
  final VoidCallback? onChoose;
  final VoidCallback? onDetailInfo;

  const VoucherChoosenItem.discount({
    super.key,
    this.type = VoucherType.discount,
    this.onChoose,
    this.onDetailInfo,
  });
  const VoucherChoosenItem.lucky({
    super.key,
    this.type = VoucherType.lucky,
    this.onChoose,
    this.onDetailInfo,
  });
  const VoucherChoosenItem.preorder({
    super.key,
    this.type = VoucherType.preorder,
    this.onChoose,
    this.onDetailInfo,
  });

  const VoucherChoosenItem.free({
    super.key,
    this.type = VoucherType.free,
    this.onChoose,
    this.onDetailInfo,
  });

  @override
  Widget build(BuildContext context) {
    if (type == VoucherType.discount) {
      return Container(
        decoration: BoxDecoration(
          color: UIColors.white,
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          border: Border.all(color: UIColors.enableBorder),
        ),
        padding: EdgeInsets.all(UISizes.square.r12),
        child: Row(
          children: [
            Image.asset(
              UIImages.discount,
              height: UISizes.square.r40,
              width: UISizes.square.r40,
            ),
            SizedBox(width: UISizes.width.w12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.percentPackageDiscountCode10,
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.green500,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: UISizes.width.w4),
                      GestureDetector(
                        onTap: onDetailInfo,
                        child: SvgPicture.asset(UISvgs.filledInfoSvg),
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title:
                       context.accumulatedEachTimeYouDoNotUseThisPromotion,
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            GestureDetector(
              onTap: onChoose,
              child: Container(
                height: UISizes.square.r56,
                width: UISizes.square.r56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: UIColors.lightBlue50,
                  borderRadius: BorderRadius.circular(UISizes.square.r12),
                ),
                child: UIText(
                  title: context.choose,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          ],
        ),
      );
    }

    if (type == VoucherType.lucky) {
      return Container(
        decoration: BoxDecoration(
          color: UIColors.white,
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          border: Border.all(color: UIColors.enableBorder),
        ),
        padding: EdgeInsets.all(UISizes.square.r12),
        child: Row(
          children: [
            Image.asset(
              UIImages.seven,
              height: UISizes.square.r40,
              width: UISizes.square.r40,
            ),
            SizedBox(width: UISizes.width.w12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.luckySpinCount,
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.yellow500,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: UISizes.width.w4),
                      GestureDetector(
                        onTap: onDetailInfo,
                        child: SvgPicture.asset(UISvgs.filledInfoSvg),
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: context.onlyApplicableWithAdvanceBookingDiscount,
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            GestureDetector(
              onTap: onChoose,
              child: Container(
                height: UISizes.square.r56,
                width: UISizes.square.r56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: UIColors.lightBlue50,
                  borderRadius: BorderRadius.circular(UISizes.square.r12),
                ),
                child: UIText(
                  title: context.choose,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          ],
        ),
      );
    }

    if (type == VoucherType.free) {
      return Container(
        decoration: BoxDecoration(
          color: UIColors.white,
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          border: Border.all(color: UIColors.enableBorder),
        ),
        padding: EdgeInsets.all(UISizes.square.r12),
        child: Row(
          children: [
            UIText(
              title: context.free ,
              titleSize: UISizes.font.sp20,
              fontFamily: UIFonts.oswald,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.cyan500,
            ),
            SizedBox(width: UISizes.width.w12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: context.monthlyComboNormal60,
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.cyan500,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: UISizes.width.w4),
                      GestureDetector(
                        onTap: onDetailInfo,
                        child: SvgPicture.asset(UISvgs.filledInfoSvg),
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title:
                       context.useMonthlyComboNormal60ForThisService,
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  UIText(
                    title: context.remainingUses07,
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            GestureDetector(
              onTap: onChoose,
              child: Container(
                height: UISizes.square.r56,
                width: UISizes.square.r56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: UIColors.lightBlue50,
                  borderRadius: BorderRadius.circular(UISizes.square.r12),
                ),
                child: UIText(
                  title: context.choose,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r12),
        border: Border.all(color: UIColors.enableBorder),
      ),
      padding: EdgeInsets.all(UISizes.square.r12),
      child: Row(
        children: [
          Image.asset(
            UIImages.tenPercent,
            height: UISizes.square.r20,
            width: UISizes.square.r46,
          ),
          SizedBox(width: UISizes.width.w12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: context.percentDiscountForAdvanceBooking10,
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.green500,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: UISizes.width.w4),
                    GestureDetector(
                      onTap: onDetailInfo,
                      child: SvgPicture.asset(UISvgs.filledInfoSvg),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h4),
                UIText(
                  title: context.appliesToOrdersBookedMoreThan3DaysInAdvance,
                  titleSize: UISizes.font.sp12,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
          ),
          SizedBox(width: UISizes.width.w12),
          GestureDetector(
            onTap: onChoose,
            child: Container(
              height: UISizes.square.r56,
              width: UISizes.square.r56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: UIColors.lightBlue50,
                borderRadius: BorderRadius.circular(UISizes.square.r12),
              ),
              child: UIText(
                title: context.choose,
                titleSize: UISizes.font.sp14,
                titleColor: UIColors.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          )
        ],
      ),
    );
  }
}
