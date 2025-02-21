part of 'technicians.dart';

class UITechnicianFullItem extends StatelessWidget {
  const UITechnicianFullItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(UISizes.square.r4),
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      height: 190,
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
              height: double.infinity,
              width: 170,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: UISizes.height.h8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.square.r4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: "Nguyễn Thị Thu Hồng",
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp12,
                  titleColor: UIColors.text,
                ),
                SizedBox(height: UISizes.height.h4),
                Row(
                  children: [
                    UIText(
                      title: context.massage ,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp10,
                      titleColor: UIColors.text,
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
                      title: "1,1 km",
                      fontWeight: FontWeight.w500,
                      titleSize: UISizes.font.sp12,
                      titleColor: UIColors.text,
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
