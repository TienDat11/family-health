part of 'vouchers.dart';

class VoucherItem extends StatelessWidget {
  final VoucherEntity? entity;
  final VoucherType type;

  const VoucherItem.discount({
    super.key,
    this.type = VoucherType.discount,
    this.entity,
  });

  const VoucherItem.lucky({
    super.key,
    this.type = VoucherType.lucky,
  }) : entity = null;

  const VoucherItem.preorder({
    super.key,
    this.type = VoucherType.preorder,
    this.entity,
  });

  const VoucherItem.free({
    super.key,
    this.type = VoucherType.free,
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
                    title: "Mã giảm 10% gói",
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.green500,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title:
                        "Cộng dồn cho mỗi lần bạn không dùng khuyến mãi này.",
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
                    title: "Số vòng quay may mắn",
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.yellow500,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title: "Chỉ áp dụng đồng thời với ưu đãi đặt lịch trước.",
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
              title: "FREE",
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
                    title: "Combo tháng Normal 60",
                    titleSize: UISizes.font.sp14,
                    titleColor: UIColors.cyan500,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  UIText(
                    title:
                        "Sử dụng Combo tháng Normal 60 để dùng cho dịch vụ này.",
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  UIText(
                    title: "Còn lại: 07 lần sử dụng",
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
            title: "${entity?.percent ?? 0}%",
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
                  title: entity?.name.capitalize() ?? Constants.kEmpty,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.green500,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: UISizes.height.h4),
                UIText(
                  title: entity?.description ?? Constants.kEmpty,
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
                      title: "HSD: 17/12/2024",
                      titleSize: UISizes.font.sp12,
                      titleColor: UIColors.title,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w400,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: UIText(
                        title: "Dùng ngay",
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
    );
  }
}
