import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/notification/widget/notification_item_widget.dart';
import 'package:glasses/features/shared/services/notification_service.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/techpages/notification/bloc/technician_notification_bloc.dart';
import 'package:glasses/shared/constants/constants.dart';

@RoutePage()
class TechnicianNotificationScreen extends StatefulWidget {
  const TechnicianNotificationScreen({super.key});

  @override
  State<TechnicianNotificationScreen> createState() =>
      _TechnicianNotificationScreenState();
}

class _TechnicianNotificationScreenState
    extends State<TechnicianNotificationScreen> {
  late final TechnicianNotificationBloc _notificationBloc;
  late final UnifiedNotificationService _notificationService;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _notificationBloc = featureLocator();
    _notificationService = featureLocator();
    _scrollController = ScrollController()..addListener(_onScroll);
    _notificationBloc.add(InitialTechnicianNotificationEvent());
    _initializeNotificationService();
  }

  Future<void> _initializeNotificationService() async {
    await _notificationService.initialize();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >=
        position.maxScrollExtent - Constants.notificationScrollThreshold) {
      _notificationBloc.add(LoadMoreTechnicianNotificationEvent());
    }
  }

  Future<void> _onRefresh() {
    _notificationBloc.add(RefreshTechnicianNotificationEvent());
    return _notificationBloc.stream
        .firstWhere(
          (state) => !state.isRefreshing && !state.isInitialLoading,
        )
        .then((_) {});
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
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
              padding: EdgeInsets.all(UISizes.width.w16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocBuilder<TechnicianNotificationBloc,
                      TechnicianNotificationState>(
                    builder: (context, state) {
                      if (state.isInitialLoading)
                        return const SizedBox.shrink();

                      final unreadCount = state.notifications
                          .where((notification) => !notification.isReaded)
                          .length;
                      return UIText(
                        title: context.notificationWithCount(unreadCount),
                        titleColor: UIColors.primaryColor,
                        fontWeight: FontWeight.w500,
                      );
                    },
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      if (_notificationBloc.state.notifications.isEmpty) {
                        return;
                      }
                      _notificationBloc
                          .add(MarkAllTechnicianNotificationsReadEvent());
                    },
                    child: Row(
                      children: [
                        UIText(
                          title: context.markIsRead,
                          titleColor: UIColors.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(width: UISizes.width.w8),
                        SvgPicture.asset(UISvgs.checkSvg)
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<TechnicianNotificationBloc,
                  TechnicianNotificationState>(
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

                  if (state.notifications.isEmpty) {
                    return RefreshIndicator(
                      onRefresh: _onRefresh,
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: UISizes.width.w16,
                            vertical: UISizes.height.h48,
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: UISizes.height.h120),
                                Image.asset(
                                  UIImages.ring,
                                  width: UISizes.square.r128,
                                  height: UISizes.square.r128,
                                ),
                                SizedBox(height: UISizes.height.h24),
                                UIText(
                                  title: context.notificationEmptyTitle,
                                  titleColor: UIColors.primaryColor,
                                  fontWeight: FontWeight.w700,
                                  titleSize: UISizes.font.sp16,
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: UISizes.height.h8),
                                UIText(
                                  title: context.notificationEmptySubtitle,
                                  titleColor: UIColors.gray500,
                                  fontWeight: FontWeight.w400,
                                  titleSize: UISizes.font.sp14,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }

                  final itemCount =
                      state.notifications.length + (state.isLoading ? 1 : 0);

                  return RefreshIndicator(
                    onRefresh: _onRefresh,
                    child: ListView.separated(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: itemCount,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 0),
                      itemBuilder: (context, index) {
                        if (index >= state.notifications.length) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: UISizes.height.h16,
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        final notification = state.notifications[index];
                        return NotificationItemWidget(
                            notification: notification);
                      },
                    ),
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
