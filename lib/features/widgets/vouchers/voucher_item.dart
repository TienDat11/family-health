part of 'vouchers.dart';

class VoucherItem extends StatelessWidget {
  final UserVoucherEntity? entity;
  final VoucherType type;
  final VoidCallback? onItemPressed;
  final bool hasBorder;
  final bool useImmediately;

  const VoucherItem.discount({
    super.key,
    this.type = VoucherType.discount,
    this.entity,
    this.onItemPressed,
    this.hasBorder = true,
    this.useImmediately = true,
  });

  const VoucherItem.lucky({
    super.key,
    this.type = VoucherType.lucky,
    this.onItemPressed,
    this.hasBorder = true,
    this.useImmediately = true,
  }) : entity = null;

  const VoucherItem.preorder({
    super.key,
    this.type = VoucherType.preorder,
    this.entity,
    this.onItemPressed,
    this.hasBorder = true,
    this.useImmediately = true,
  });

  const VoucherItem.free({
    super.key,
    this.type = VoucherType.free,
    this.onItemPressed,
    this.hasBorder = true,
    this.useImmediately = true,
  }) : entity = null;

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
                  UIText(
                    title: context.percentPackageDiscountCode10,
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.green500,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: context.accumulatedEachTimeYouDoNotUseThisPromotion,
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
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
                  UIText(
                    title: context.luckySpinCount,
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.yellow500,
                    fontWeight: FontWeight.w600,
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
                  UIText(
                    title: context.monthlyComboNormal60,
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.cyan500,
                    fontWeight: FontWeight.w600,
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
          ],
        ),
      );
    }

    //voucher details
    return GestureDetector(
      onTap: onItemPressed,
      child: Container(
        decoration: BoxDecoration(
          color: UIColors.white,
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          border: hasBorder ? Border.all(color: UIColors.enableBorder) : null,
        ),
        padding: EdgeInsets.all(UISizes.square.r12),
        child: Row(
          children: [
            if (type == VoucherType.preorder)
              Image.asset(
                UIImages.discount,
                height: UISizes.square.r40,
                width: UISizes.square.r40,
              ),
            if (type == VoucherType.discount &&
                type == VoucherType.lucky &&
                type == VoucherType.free)
              UIText(
                title: context.percent(entity?.voucher.percent ?? 0),
                titleSize: UISizes.font.sp20,
                fontFamily: UIFonts.oswald,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.green500,
              ),
            SizedBox(width: UISizes.width.w12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(
                    title:
                        entity?.voucher.name.capitalize() ?? Constants.kEmpty,
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.green500,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: entity?.voucher.description ?? Constants.kEmpty,
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.height.h8),
                  Row(children: [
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
                      title: DatetimeUtils.toDate(entity!.voucher.updatedAt),
                      titleSize: UISizes.font.sp12,
                      titleColor: UIColors.title,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w400,
                    ),
                    const Spacer(),
                    ...useImmediately
                        ? [
                            GestureDetector(
                              onTap: onItemPressed,
                              child: UIText(
                                title: context.useNow,
                                titleSize: UISizes.font.sp12,
                                titleColor: UIColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ]
                        : [],
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
