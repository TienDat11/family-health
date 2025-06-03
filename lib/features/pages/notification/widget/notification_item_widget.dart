import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class NotificationItemWidget extends StatelessWidget {
  final String title;
  final String description;
  final String time;
  final String icon;
  final bool isSeen;

  const NotificationItemWidget({
    super.key,
    required this.title,
    required this.description,
    required this.time,
    required this.icon,
    required this.isSeen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: isSeen ? UIColors.white : UIColors.lightBlue50,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(icon),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: title,
                        titleColor: UIColors.primaryColor,
                        fontWeight: FontWeight.w700,
                        titleSize: UISizes.font.sp15,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (!isSeen)
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(left: 4),
                        decoration: BoxDecoration(
                          color: UIColors.primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                UIText(
                  title: description,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w400,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                UIText(
                  title: time,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
