import 'dart:math';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/payment/widgets/ui_payment_package_item.dart';
import 'package:glasses/features/pages/review/bloc/review_bloc.dart';
import 'package:glasses/features/pages/review/widgets/review_combo_item_widget.dart';
import 'package:glasses/features/pages/review/widgets/review_item_widget.dart';
import 'package:glasses/features/pages/review/widgets/review_screen_loading.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/widgets/ui_order_package_item.dart';
import 'package:glasses/shared/utils/log_utils.dart';

@RoutePage()
class ReviewScreen extends StatefulWidget {
  final String orderId;
  const ReviewScreen({super.key, required this.orderId});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  late ReviewBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<ReviewBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialReviewEvent(widget.orderId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.takeReview),
      body: const ReviewScreenContent(),
    );
  }
}

class ReviewScreenContent extends StatelessWidget {
  const ReviewScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ReviewBloc, ReviewState, bool>(
      selector: (state) => state.isInitialLoading,
      builder: (_, isLoading) {
        if (isLoading) {
          return const ReviewScreenLoading();
        }

        OrderEntity? entity = context.read<ReviewBloc>().state.entity;

        if (entity == null) {
          return Center(
            child: Text(context.notAvailable),
          );
        }

        LogUtils.i("entity.services.length::: ${entity.services?.length}");

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
                child: Wrap(
                  runSpacing: UISizes.square.r16,
                  children: [
                    Column(
                      children: (entity.services ?? []).map((e) {
                        return ReviewItemWidget(entity: e);
                      }).toList(),
                    ),
                    if (entity.combo != null) ...[
                      ReviewComboItemWidget(entity: entity),
                    ],
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                left: UISizes.square.r16,
                right: UISizes.square.r16,
                top: UISizes.square.r16,
                bottom: max(
                  MediaQuery.of(context).padding.bottom,
                  UISizes.square.r16,
                ),
              ),
              decoration: BoxDecoration(
                color: UIColors.white,
              ),
              child: UIFullFillButton(
                onPressed: () {},
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: "Gửi đánh giá",
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
