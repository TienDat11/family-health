part of 'technicians.dart';

class UITechnicianHalfItem extends StatelessWidget {
  final OnTechnicianDetailPressed? onDetailPressed;
  final OnSelectedPressed? onSelectedPressed;
  final OnDeleteFavoriteItemClick? onDeleteFavorite;
  final OnAddFavoriteItemClick? onAddFavorite;
  final Border? border;
  final Border? selectedBorder;
  final bool isSelected;
  final dynamic entity; // TechnicianEntity hoặc ExpertiseTechnicianDistanceEntity
  final double? distance;
  final String? unit;
  final bool? isFavorite;

  const UITechnicianHalfItem({
    super.key,
    this.onDetailPressed,
    this.onSelectedPressed,
    this.border,
    this.selectedBorder,
    this.isSelected = false,
    this.onAddFavorite,
    this.onDeleteFavorite,
    required this.entity,
    this.distance,
    this.unit,
    this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    // Lấy thông tin từ entity, fallback nếu null
    final String name = entity is TechnicianEntity
        ? (entity.name ?? '')
        : (entity.technician.name ?? '');
    final String thumbnail = entity is TechnicianEntity
        ? (entity.thumbnail ?? '')
        : (entity.technician.thumbnail ?? '');
    final bool favorite = isFavorite ?? (entity is TechnicianEntity ? (entity.isFavorite ?? false) : false);
    final double? dist = distance ?? (entity is ExpertiseTechnicianDistanceEntity ? entity.distance : null);
    final String? distUnit = unit ?? (entity is ExpertiseTechnicianDistanceEntity ? entity.unit : null);

    return GestureDetector(
      onTap: () {
        if (onSelectedPressed != null) {
          onSelectedPressed?.call(entity);
          return;
        }
        onDetailPressed?.call();
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: UISizes.width.w4,
          vertical: UISizes.height.h4,
        ),
        decoration: BoxDecoration(
          color: isSelected ? UIColors.lightBlue50 : UIColors.white,
          borderRadius: BorderRadius.circular(UISizes.square.r16),
          border: isSelected ? selectedBorder : border,
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
              offset: const Offset(0, -4),
            )
          ],
        ),
        child: Column(children: [
          Stack(
            children: [
              BorderImage.network(
                url: thumbnail,
                heightImage: UISizes.height.h100,
                widthImage: double.infinity,
                borderRadius: UISizes.square.r12,
              ),
              Positioned(
                top: UISizes.square.r4,
                right: UISizes.square.r4,
                child: GestureDetector(
                  onTap: favorite ? onDeleteFavorite : onAddFavorite,
                  child: Container(
                    decoration: BoxDecoration(
                      color: UIColors.white.withOpacity(0.56),
                      shape: BoxShape.circle,
                    ),
                    height: UISizes.square.r32,
                    width: UISizes.square.r32,
                    padding: EdgeInsets.all(UISizes.square.r6),
                    child: SvgPicture.asset(
                      favorite ? UISvgs.activeHeartSvg : UISvgs.heartSvg,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: name,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp12,
                  titleColor: UIColors.text,
                ),
                SizedBox(height: UISizes.height.h4),
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: context.massage ,
                        fontWeight: FontWeight.w400,
                        titleSize: UISizes.font.sp10,
                        titleColor: UIColors.text,
                      ),
                    ),
                    SvgPicture.asset(
                      UISvgs.starSvg,
                      height: UISizes.square.r12,
                      width: UISizes.square.r12,
                    ),
                    UIText(
                      title: "4,8 (320)",
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp10,
                      titleColor: UIColors.text,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.height.h12),
                Row(
                  children: [
                    SvgPicture.asset(
                      UISvgs.pinSvg,
                      height: UISizes.square.r16,
                      width: UISizes.square.r16,
                    ),
                    SizedBox(width: UISizes.width.w8),
                    UIText(
                      title: (dist != null && distUnit != null)
                          ? "${dist.toStringAsFixed(1)} $distUnit"
                          : "",
                      fontWeight: FontWeight.w500,
                      titleSize: UISizes.font.sp12,
                      titleColor: UIColors.text,
                    ),
                    const Spacer(),
                    if (onDetailPressed != null)
                      GestureDetector(
                        onTap: onDetailPressed,
                        child: UIText(
                          title: context.details ,
                          fontWeight: FontWeight.w500,
                          titleSize: UISizes.font.sp12,
                          titleColor: UIColors.primaryColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: UISizes.height.h4),
              ],
            ),
          )
        ]),
      ),
    );
  }
}
