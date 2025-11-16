import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class ReviewScreenLoading extends StatelessWidget {
  const ReviewScreenLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: UISizes.square.r16, horizontal: UISizes.square.r16),
      itemBuilder: (_, __) {
        return LoadingSkeleton(
          height: UISizes.height.h204,
          width: double.maxFinite,
          borderRadius: UISizes.square.r12,
        );
      },
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h16);
      },
      itemCount: 4,
    );
  }
}
