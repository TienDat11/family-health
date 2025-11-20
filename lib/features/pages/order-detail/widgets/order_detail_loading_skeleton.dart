import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';

class OrderDetailLoadingSkeleton extends StatefulWidget {
  const OrderDetailLoadingSkeleton({super.key});

  @override
  State<OrderDetailLoadingSkeleton> createState() =>
      _OrderDetailLoadingSkeletonState();
}

class _OrderDetailLoadingSkeletonState extends State<OrderDetailLoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _opacity = Tween<double>(begin: 0.3, end: 0.6).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          SizedBox(height: UISizes.height.h16),
          // Order information skeleton
          _buildSkeletonSection(),
          SizedBox(height: UISizes.height.h16),
          // Address skeleton
          _buildSkeletonSection(),
          SizedBox(height: UISizes.height.h16),
          // Package list skeleton
          _buildSkeletonSection(rows: 3),
          SizedBox(height: UISizes.height.h16),
          // Payment skeleton
          _buildSkeletonSection(rows: 2),
          SizedBox(height: UISizes.height.h16),
          // Usage history skeleton
          _buildSkeletonSection(rows: 4),
          SizedBox(height: UISizes.height.h16),
          // Actions skeleton
          _buildSkeletonButton(),
          SizedBox(height: UISizes.height.h16),
        ],
      ),
    );
  }

  Widget _buildSkeletonSection({int rows = 1}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      padding: EdgeInsets.all(UISizes.width.w16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: UIColors.white,
        border: Border.all(color: UIColors.gray50, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(
          rows,
          (index) => Column(
            children: [
              _buildSkeletonLine(width: 0.6),
              SizedBox(height: UISizes.height.h8),
              _buildSkeletonLine(width: 0.8),
              if (index < rows - 1) SizedBox(height: UISizes.height.h12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonLine({double width = 1.0}) {
    return FadeTransition(
      opacity: _opacity,
      child: Container(
        width: double.infinity * width,
        height: 12,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: UIColors.gray50,
        ),
      ),
    );
  }

  Widget _buildSkeletonButton() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: UIColors.gray50,
      ),
      child: FadeTransition(
        opacity: _opacity,
        child: Container(),
      ),
    );
  }
}
