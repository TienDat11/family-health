import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/techpages/techorder/widgets/technician_order_item.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class TechnicianOrderListContentWidget extends StatefulWidget {
  final RefreshCallback? onRefresh;
  final Function(TechnicianOrderEntity)? onCancel;
  final Function(TechnicianOrderEntity)? onConfirm;

  const TechnicianOrderListContentWidget({
    super.key,
    this.onRefresh,
    this.onCancel,
    this.onConfirm,
  });

  @override
  State<TechnicianOrderListContentWidget> createState() =>
      _TechnicianOrderListContentWidgetState();
}

class _TechnicianOrderListContentWidgetState
    extends State<TechnicianOrderListContentWidget> {
  final _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    await widget.onRefresh?.call();
  }

  void _onScroll() {
    final bloc = context.read<TechnicianOrderBloc>();
    final max = _controller.position.maxScrollExtent;
    final curr = _controller.position.pixels;
    final threshold = UISizes.height.h196;
    final isLoadingMore = bloc.state.isLoadingMore;
    final hasMore = bloc.state.hasMoreByStatus[bloc.state.tabSelected] ?? false;

    if (!isLoadingMore && hasMore && curr + threshold >= max) {
      bloc.add(LoadMoreOrdersEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context
        .select<TechnicianOrderBloc, bool>((b) => b.state.isInitialLoading);

    if (isInitialLoading) {
      return ListView.separated(
        controller: _controller,
        padding: EdgeInsets.all(UISizes.square.r16),
        itemBuilder: (_, __) => LoadingSkeleton(
          height: UISizes.height.h214,
          width: double.maxFinite,
          borderRadius: UISizes.square.r12,
        ),
        separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h16),
        itemCount: 4,
      );
    }

    final entities =
        context.select<TechnicianOrderBloc, List<TechnicianOrderEntity>>(
            (b) => b.state.entities);

    if (entities.isEmpty) {
      return RefreshIndicator(
        onRefresh: _onRefresh,
        child: ListView(
          controller: _controller,
          padding: EdgeInsets.symmetric(vertical: UISizes.height.h54),
          children: [
            UIText(
              title: context.sorryNoMatchingDataAvailable,
              titleColor: UIColors.text,
              titleSize: UISizes.font.sp14,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    final isLoadingMore =
        context.select<TechnicianOrderBloc, bool>((b) => b.state.isLoadingMore);

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView.separated(
        controller: _controller,
        padding: EdgeInsets.all(UISizes.square.r16),
        itemBuilder: (_, idx) {
          if (idx == entities.length) {
            return Padding(
              padding: EdgeInsets.only(
                  top: UISizes.height.h8, bottom: UISizes.height.h8),
              child: isLoadingMore
                  ? LoadingSkeleton(
                      height: UISizes.height.h56,
                      width: double.maxFinite,
                      borderRadius: UISizes.square.r12,
                    )
                  : const SizedBox.shrink(),
            );
          }
          final e = entities[idx];
          return TechnicianOrderItem(
            entity: e,
            onItemPressed: () async {
              await context.router.push(TechnicianOrderDetailRoute(
                orderId: e.orderId,
                technicianOrderId: e.id,
              ));
              _onRefresh();
            },
            onCancel: () => widget.onCancel?.call(e),
            onConfirm: () => widget.onConfirm?.call(e),
          );
        },
        separatorBuilder: (_, __) => SizedBox(height: UISizes.height.h16),
        itemCount: entities.length + 1,
      ),
    );
  }
}
