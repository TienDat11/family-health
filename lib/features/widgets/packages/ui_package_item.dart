part of 'packages.dart';

class UIPackageItem extends StatelessWidget {
  final ComboListEntity entity;
  final OnComboItemClick? onClicked;

  const UIPackageItem({
    super.key,
    required this.entity,
    this.onClicked,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onClicked?.call(entity);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.width.w4,
          vertical: UISizes.height.h4,
        ),
        decoration: BoxDecoration(
          color: UIColors.white,
          borderRadius: BorderRadius.circular(UISizes.square.r16),
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            BorderImage.network(
              url: entity.thumbnail,
              heightImage: UISizes.height.h96,
              widthImage: UISizes.width.w120,
              borderRadius: UISizes.square.r12,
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
                      title: entity.title.toUpperCase(),
                      maxLines: 2,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp12,
                      titleColor: UIColors.text,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: UISizes.height.h4),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              UIText(
                                title:
                                    context.numOfMinutes(entity.numOfMinutes),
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
                                title: context.used(entity.numOfUsed),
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
                        SizedBox(width: UISizes.width.w4),
                        UIText(
                          title: entity.rating.toString(),
                          fontWeight: FontWeight.w400,
                          titleSize: UISizes.font.sp10,
                          titleColor: UIColors.text,
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.height.h10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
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
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                UIText(
                                  title: context.vnd(MoneyUtils.getServiceMoney(
                                    price: entity.packages.firstOrNull?.price,
                                    discount:
                                        entity.packages.firstOrNull?.discount,
                                  )),
                                  titleColor: UIColors.primaryColor,
                                  titleSize: UISizes.font.sp16,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(width: UISizes.width.w8),
                                UIText(
                                  title: context.vnd(MoneyUtils.getServiceMoney(
                                    price: entity.packages.firstOrNull?.price,
                                    discount: 0,
                                  )),
                                  titleColor: UIColors.discountPrice,
                                  fontWeight: FontWeight.w300,
                                  titleSize: UISizes.font.sp14,
                                  fontStyle: FontStyle.italic,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: UISizes.width.w8),
                        const Spacer(),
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
      ),
    );
  }
}
