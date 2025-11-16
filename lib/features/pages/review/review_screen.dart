import 'dart:math';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/rating_entity.dart';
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

class ReviewScreenContent extends StatefulWidget {
  const ReviewScreenContent({super.key});

  @override
  State<ReviewScreenContent> createState() => _ReviewScreenContentState();
}

class _ReviewScreenContentState extends State<ReviewScreenContent> {
  List<GlobalKey<ReviewItemWidgetState>> serviceKeys = [];
  GlobalKey<ReviewComboItemWidgetState>? comboKey;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReviewBloc, ReviewState>(
      listener: (context, state) {
        if (state.submitSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gửi thành công ${state.successfulSubmissions} đánh giá!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pop();
        } else if (state.submitError != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${state.submitError}\nChi tiết lỗi: ${state.submissionErrors.join(", ")}',
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        if (state.isInitialLoading) {
          return const ReviewScreenLoading();
        }

        if (state.isSubmitting) {
          return const ReviewScreenLoading();
        }

        OrderEntity? entity = state.entity;
        if (entity == null) {
          return Center(child: Text(context.notAvailable));
        }

        serviceKeys = (entity.services ?? [])
            .map((_) => GlobalKey<ReviewItemWidgetState>())
            .toList();
        comboKey = entity.combo != null
            ? GlobalKey<ReviewComboItemWidgetState>()
            : null;

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Services -> mỗi cái là 1 khối riêng
                    ...entity.services!.asMap().entries.map((entry) {
                      int index = entry.key;
                      OrderPackageServiceEntity service = entry.value;
                      return Padding(
                        padding: EdgeInsets.only(bottom: UISizes.square.r16),
                        child: ReviewItemWidget(
                          key: serviceKeys[index],
                          entity: service,
                        ),
                      );
                    }).toList(),
                    // Combo (nếu có)
                    if (entity.combo != null)
                      Padding(
                        padding: EdgeInsets.only(bottom: UISizes.square.r16),
                        child: ReviewComboItemWidget(
                          key: comboKey,
                          entity: entity,
                        ),
                      ),
                    SizedBox(height: UISizes.square.r8),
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
                onPressed: state.isSubmitting
                    ? null
                    : () {
                  List<RatingEntity> ratings = [];
                  for (var key in serviceKeys) {
                    final rating = key.currentState!.getRating();
                    if (rating.star > 0) {
                      ratings.add(rating);
                    }
                  }
                  if (comboKey != null) {
                    final rating = comboKey!.currentState!.getRating();
                    if (rating.star > 0) {
                      ratings.add(rating);
                    }
                  }
                  if (ratings.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Vui lòng đánh giá ít nhất một mục!'),
                        backgroundColor: Colors.orange,
                      ),
                    );
                    return;
                  }
                  context.read<ReviewBloc>().add(SubmitReviewEvent(ratings));
                },
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: state.isSubmitting ? "Đang gửi..." : "Gửi đánh giá",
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
