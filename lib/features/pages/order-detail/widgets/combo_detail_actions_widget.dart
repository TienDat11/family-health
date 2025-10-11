import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_complain_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ComboDetailActionsWidget extends StatelessWidget {
  const ComboDetailActionsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<OrderDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return const SizedBox.shrink();
    }

    final entity = context.select<OrderDetailBloc, OrderEntity?>(
      (b) => b.state.entity,
    );

    if (entity == null) {
      return const SizedBox.shrink();
    }

    if (entity.status == OrderStatus.cancelled) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            OrderDetailComplainWidget(
              onComplain: () {},
            ),
          ],
        ),
      );
    }

    if (entity.status == OrderStatus.completed) {
      return Container(
        margin: EdgeInsets.only(
          top: UISizes.square.r12,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            OrderDetailComplainWidget(
              onComplain: () {},
            ),
          ],
        ),
      );
    }

    return Container(
      margin: EdgeInsets.only(
        top: UISizes.square.r12,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        children: [
          OrderDetailComplainWidget(
            onComplain: () {},
          ),
        ],
      ),
    );
  }
}
