import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

typedef OnTabBarChanged<T> = void Function(dynamic);

enum TabBarType {
  floating,
  fixed,
}

class TabBarWidget<T> extends StatefulWidget {
  final List<T> tabItems;
  final T? selected;
  final OnTabBarChanged<T>? onChanged;
  final TabBarType type;

  const TabBarWidget({
    super.key,
    required this.tabItems,
    this.selected,
    this.onChanged,
    this.type = TabBarType.floating,
  });

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState<T>();
}

class _TabBarWidgetState<T> extends State<TabBarWidget> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _itemKeys = [];
  @override
  void initState() {
    super.initState();
    // Initialize keys for each item.
    _itemKeys.addAll(widget.tabItems.map((_) => GlobalKey()).toList());
    _scrollToSelected();
  }

  @override
  void didUpdateWidget(TabBarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tabItems.length != widget.tabItems.length) {
      _itemKeys.clear();
      _itemKeys.addAll(widget.tabItems.map((_) => GlobalKey()).toList());
    }
    if (oldWidget.selected != widget.selected) {
      _scrollToSelected();
    }
  }

  void _scrollToSelected() {
    final selectedIndex = widget.tabItems.indexOf(widget.selected);
    if (selectedIndex == -1) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final key = _itemKeys[selectedIndex];
      final context = key.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 180),
          alignment: 0.5,
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.type == TabBarType.fixed) {
      return Container(
        color: UIColors.white,
        height: UISizes.height.h42,
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        child: Row(
          children: widget.tabItems.asMap().entries.map((entry) {
            return Expanded(
              child: TabItem<T>(
                padding: EdgeInsets.zero,
                key: _itemKeys[entry.key],
                value: entry.value,
                isSelected: entry.value == widget.selected,
                onChanged: widget.onChanged,
              ),
            );
          }).toList(),
        ),
      );
    }

    return Container(
      color: UIColors.white,
      height: UISizes.height.h42,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
        itemBuilder: (BuildContext context, int index) {
          return TabItem<T>(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w4),
            key: _itemKeys[index],
            value: widget.tabItems[index],
            isSelected: widget.tabItems[index] == widget.selected,
            onChanged: widget.onChanged,
          );
        },
        itemCount: widget.tabItems.length,
      ),
    );
  }
}

class TabItem<T> extends StatelessWidget {
  final T value;
  final EdgeInsets padding;
  final bool isSelected;
  final OnTabBarChanged<T>? onChanged;

  const TabItem({
    super.key,
    required this.value,
    required this.isSelected,
    this.onChanged,
    required this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onChanged?.call(value);
      },
      child: Container(
        padding: EdgeInsets.only(
          bottom: UISizes.height.h6,
          left: UISizes.width.w4,
          right: UISizes.width.w4,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? UIColors.primaryColor : UIColors.white,
              width: UISizes.square.r2,
            ),
          ),
        ),
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: padding,
          child: UIText(
            title: (value is Localizable)
                ? (value as Localizable).localized(context)
                : value.toString(),
            titleColor: isSelected ? UIColors.primaryColor : UIColors.title,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
            titleSize: UISizes.font.sp14,
          ),
        ),
      ),
    );
  }
}
