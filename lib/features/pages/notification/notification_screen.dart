import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/notification/bloc/notification_bloc.dart';
import 'package:glasses/features/pages/notification/widget/notification_item_widget.dart';
import 'package:glasses/features/pages/notification/notification_extensions.dart';
import 'package:glasses/features/shared/services/notification_service.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late final NotificationBloc _notificationBloc;
  late final NotificationService _notificationService;

  @override
  void initState() {
    super.initState();
    _notificationBloc = featureLocator();
    _notificationService = featureLocator();
    _notificationBloc.add(InitialNotificationEvent());
    _initializeNotificationService();
  }

  Future<void> _initializeNotificationService() async {
    await _notificationService.initialize();
  }

  @override
  void dispose() {
    _notificationBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _notificationBloc,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BackTitleHeader(title: context.notificationTitle),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocBuilder<NotificationBloc, NotificationState>(
                    builder: (context, state) {
                      if (state.notifications == null) return const SizedBox.shrink();
                      
                      final unreadCount = state.notifications!.data.where((notification) => !notification.isReaded).length;
                      return UIText(
                        title: context.notificationWithCount(unreadCount),
                        titleColor: UIColors.primaryColor,
                        fontWeight: FontWeight.w500,
                      );
                    },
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
              child: BlocBuilder<NotificationBloc, NotificationState>(
                builder: (context, state) {
                  if (state.isInitialLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.errorMessage != null) {
                    return Center(
                      child: UIText(
                        title: state.errorMessage!,
                        titleColor: UIColors.red500,
                      ),
                    );
                  }

                  if (state.notifications == null) {
                    return const SizedBox.shrink();
                  }

                  return ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: state.notifications!.data.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 0),
                    itemBuilder: (context, index) {
                      final notification = state.notifications!.data[index];
                      return NotificationItemWidget(notification: notification);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
