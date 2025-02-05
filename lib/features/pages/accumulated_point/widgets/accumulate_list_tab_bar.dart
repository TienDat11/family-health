import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class AccumulateListTabBar extends StatefulWidget {
  final TabController? tabController;
  final List<String> tabItems;

  const AccumulateListTabBar({
    super.key,
    this.tabController,
    required this.tabItems,
  });

  @override
  State<AccumulateListTabBar> createState() => _AccumulateListTabBarState();
}

class _AccumulateListTabBarState extends State<AccumulateListTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _tabController = widget.tabController ??
        TabController(length: widget.tabItems.length, vsync: this);
    _currentIndex = _tabController.index;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: UISizes.height.h8),
      padding: EdgeInsets.all(UISizes.square.r16),
      decoration: BoxDecoration(
        color: UIColors.white,
      ),
      child: Container(
        padding: EdgeInsets.all(UISizes.square.r2),
        decoration: BoxDecoration(
          color: UIColors.background,
          borderRadius: BorderRadius.circular(UISizes.height.h20),
        ),
        child: Row(
          children: widget.tabItems.asMap().entries.map((entry) {
            return _buildTabItem(entry.key, entry.value);
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildTabItem(int idx, String title) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          _tabController.animateTo(idx);
          setState(() {
            _currentIndex = idx;
          });
        },
        child: Container(
          height: UISizes.height.h40,
          decoration: BoxDecoration(
            color: _currentIndex == idx
                ? UIColors.lightBlue50
                : UIColors.background,
            borderRadius: BorderRadius.circular(UISizes.height.h20),
          ),
          alignment: Alignment.center,
          child: UIText(
            title: title,
            titleSize: UISizes.font.sp14,
            fontWeight: FontWeight.w500,
            titleColor:
                (_currentIndex == idx) ? UIColors.primaryColor : UIColors.title,
          ),
        ),
      ),
    );
  }
}
