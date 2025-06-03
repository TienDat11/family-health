import 'package:auto_route/annotations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/pages/notification/widget/notification_item_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class TechnicianNotificationScreen extends StatefulWidget {
  const TechnicianNotificationScreen({super.key});

  @override
  State<TechnicianNotificationScreen> createState() =>
      _TechnicianNotificationScreenState();
}

class _TechnicianNotificationScreenState
    extends State<TechnicianNotificationScreen> {
  final List<Map<String, dynamic>> notifications = List.generate(10, (index) {
    return {
      'title': 'Khuyến mãi ${index + 1}',
      'description': 'Nhận ngay ưu đãi đặc biệt cho đơn hàng ${index + 1}.',
      'time': 'Hôm nay lúc ${17 + index}:10, 15/08/2024',
      'icon': UISvgs.handMoneySvg,
      'isSeen': index % 2 == 0,
    };
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UIColors.white,
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        BackTitleHeader(title: context.notificationTitle),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UIText(
                title: context.notificationWithCount(notifications.length),
                titleColor: UIColors.primaryColor,
                fontWeight: FontWeight.w500,
              ),
              Row(
                children: [
                  UIText(
                    title: context.markIsRead,
                    titleColor: UIColors.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                  SvgPicture.asset(UISvgs.checkSvg)
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: notifications.length,
            separatorBuilder: (context, index) => const SizedBox(height: 0),
            itemBuilder: (context, index) {
              final item = notifications[index];
              return NotificationItemWidget(
                title: item['title'],
                description: item['description'],
                time: item['time'],
                icon: item['icon'],
                isSeen: item['isSeen'],
              );
            },
          ),
        ),
      ]),
    );
  }
}
