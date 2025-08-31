part of 'vouchers.dart';

class VoucherChoosenItem extends StatelessWidget {
  final VoucherType type;
  final VoidCallback? onChoose;
  final VoidCallback? onDetailInfo;
  final VoucherEntity? voucherEntity;

  const VoucherChoosenItem.discount({
    super.key,
    this.type = VoucherType.discount,
    this.onChoose,
    this.onDetailInfo,
    this.voucherEntity,
  });
  const VoucherChoosenItem.lucky({
    super.key,
    this.type = VoucherType.lucky,
    this.onChoose,
    this.onDetailInfo,
    this.voucherEntity,
  });
  const VoucherChoosenItem.preorder({
    super.key,
    this.type = VoucherType.preorder,
    this.onChoose,
    this.onDetailInfo,
    this.voucherEntity,
  });

  const VoucherChoosenItem.free({
    super.key,
    this.type = VoucherType.free,
    this.onChoose,
    this.onDetailInfo,
    this.voucherEntity,
  });

  const VoucherChoosenItem.exchangeVouchers({
    super.key,
    this.type = VoucherType.exchangeVouchers,
    this.onChoose,
    this.onDetailInfo,
    this.voucherEntity,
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
                          title: voucherEntity?.name.toUpperCase() ?? '',
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.green500,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: UISizes.width.w4),
                      // GestureDetector(
                      //   onTap: onDetailInfo,
                      //   child: SvgPicture.asset(UISvgs.filledInfoSvg),
                      // ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: voucherEntity?.description.capitalize() ?? '',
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
                          title: (voucherEntity?.name ?? '').toUpperCase(),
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
                    title: voucherEntity?.description ?? '',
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
              title: context.free,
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
                    title: context.useMonthlyComboNormal60ForThisService,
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
    if (type == VoucherType.exchangeVouchers) {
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
                          title: voucherEntity?.name.capitalize() ??
                              Constants.kEmpty,
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.green500,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: UISizes.width.w4),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: voucherEntity?.description ?? Constants.kEmpty,
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  Row(
                    children: [
                      UIText(
                        title: voucherEntity!.point.toString(),
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.orange400,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(width: UISizes.width.w2),
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: UISizes.height.h3,
                        ),
                        child: SvgPicture.asset(
                          width: 12,
                          UISvgs.icGroup,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            Column(
              children: [
                GestureDetector(
                  onTap: onChoose,
                  child: Container(
                    height: UISizes.square.r56,
                    width: UISizes.square.r84,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: UIColors.lightBlue50,
                      borderRadius: BorderRadius.circular(UISizes.square.r12),
                    ),
                    child: UIText(
                      title: "Đổi ngay",
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: UISizes.height.h10),
                Row(
                  children: [
                    SizedBox(
                      width: UISizes.square.r16,
                      height: UISizes.square.r16,
                      child: SvgPicture.asset(
                        UISvgs.timerSvg,
                        colorFilter: ColorFilter.mode(
                          UIColors.title,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    SizedBox(width: UISizes.width.w4),
                    UIText(
                      title: "HSD: 30 ngày",
                      titleSize: UISizes.font.sp12,
                      titleColor: UIColors.title,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
              ],
            ),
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
