part of 'packages.dart';

class UIPackageItem extends StatelessWidget {
  const UIPackageItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.width.w4,
        vertical: UISizes.height.h4,
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
            ),
            clipBehavior: Clip.hardEdge,
            child: CachedNetworkImage(
              imageUrl:
                  "https://images.unsplash.com/photo-1529927066849-79b791a69825?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxleHBsb3JlLWZlZWR8MXx8fGVufDB8fHx8fA%3D%3D",
              height: UISizes.height.h96,
              width: UISizes.width.w120,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: UISizes.width.w10),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.square.r4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UIText(
                    title: "Gói Massage tháng 90Gói Massage tháng 90",
                    maxLines: 1,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp12,
                    titleColor: UIColors.text,
                  ),
                  SizedBox(height: UISizes.height.h4),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            UIText(
                              title: "60p",
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp10,
                              titleColor: UIColors.packageTime,
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: UISizes.square.r4,
                              ),
                              height: UISizes.square.r4,
                              width: UISizes.square.r4,
                              decoration: BoxDecoration(
                                color: UIColors.packageDot,
                                shape: BoxShape.circle,
                              ),
                            ),
                            UIText(
                              title: "10 lần sử dụng",
                              fontWeight: FontWeight.w400,
                              titleSize: UISizes.font.sp10,
                              titleColor: UIColors.packageTime,
                            ),
                          ],
                        ),
                      ),
                      SvgPicture.asset(
                        UISvgs.starSvg,
                        height: UISizes.square.r12,
                        width: UISizes.square.r12,
                      ),
                      UIText(
                        title: "4,8",
                        fontWeight: FontWeight.w400,
                        titleSize: UISizes.font.sp10,
                        titleColor: UIColors.text,
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h8),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UIText(
                              title: context.onlyFrom,
                              titleColor: UIColors.discountPrice,
                              titleSize: UISizes.font.sp10,
                              fontWeight: FontWeight.w300,
                              fontStyle: FontStyle.italic,
                            ),
                            Row(
                              children: [
                                UIText(
                                  title: context.vnd("1000"),
                                  titleColor: UIColors.primaryColor,
                                  titleSize: UISizes.font.sp16,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(width: UISizes.width.w8),
                                UIText(
                                  title: context.vnd("1000"),
                                  titleColor: UIColors.discountPrice,
                                  titleSize: UISizes.font.sp14,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.italic,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: UISizes.square.r24,
                        width: UISizes.square.r24,
                        decoration: BoxDecoration(
                          color: UIColors.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: UIColors.primary.withOpacity(0.3),
                              blurRadius: UISizes.square.r12,
                            )
                          ],
                        ),
                        padding: EdgeInsets.all(UISizes.square.r4),
                        child: SvgPicture.asset(UISvgs.plusSvg),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
