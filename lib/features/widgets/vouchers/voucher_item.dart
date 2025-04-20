part of 'vouchers.dart';

class VoucherItem extends StatelessWidget {
  final UserVoucherEntity? userVoucherEntity;
  final VoucherEntity? voucherEntity;
  final VoucherType type;
  final VoidCallback? onItemPressed;
  final bool hasBorder;
  final bool useImmediately;

  const VoucherItem.discount({
    super.key,
    this.type = VoucherType.discount,
    this.userVoucherEntity,
    this.onItemPressed,
    this.voucherEntity,
    this.hasBorder = true,
    this.useImmediately = true,
  });

  const VoucherItem.lucky({
    super.key,
    this.type = VoucherType.lucky,
    this.onItemPressed,
    this.hasBorder = true,
    this.useImmediately = true,
    this.voucherEntity,
  }) : userVoucherEntity = null;

  const VoucherItem.preorder({
    super.key,
    this.type = VoucherType.preorder,
    this.userVoucherEntity,
    this.voucherEntity,
    this.onItemPressed,
    this.hasBorder = true,
    this.useImmediately = true,
  });

  const VoucherItem.point({
    super.key,
    this.type = VoucherType.point,
    this.userVoucherEntity,
    this.voucherEntity,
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
    this.voucherEntity,
  }) : userVoucherEntity = null;

  Widget _buildDiscountVoucher(BuildContext context) {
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

  Widget _buildLuckyVoucher(BuildContext context) {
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

  Widget _buildFreeVoucher(BuildContext context) {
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

  @override
  Widget build(BuildContext context) {
    if (type == VoucherType.discount) return _buildDiscountVoucher(context);
    if (type == VoucherType.lucky) return _buildLuckyVoucher(context);
    if (type == VoucherType.free) return _buildFreeVoucher(context);

    final isUserVoucher = userVoucherEntity != null;
    final voucher = isUserVoucher ? userVoucherEntity!.voucher : voucherEntity!;
    final percent = voucher.percent;
    final name = voucher.name;
    final description = voucher.description;
    final updatedAt = voucher.updatedAt;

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
            if (type == VoucherType.preorder || type == VoucherType.point)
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
                    title: name.capitalize() ?? '',
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.green500,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: description ?? '',
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.height.h8),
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
                        title: DatetimeUtils.toDate(updatedAt),
                        titleSize: UISizes.font.sp12,
                        titleColor: UIColors.title,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w400,
                      ),
                      const Spacer(),
                      if (useImmediately)
                        GestureDetector(
                          onTap: onItemPressed,
                          child: UIText(
                            title: context.useNow,
                            titleSize: UISizes.font.sp12,
                            titleColor: UIColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
