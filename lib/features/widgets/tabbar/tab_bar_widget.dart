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
    if (oldWidget.selected != widget.selected) {
      _scrollToSelected();
    }
  }

  void _scrollToSelected() {
    final selectedIndex = widget.tabItems.indexOf(widget.selected);
    if (selectedIndex != -1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        double offset = 0;

        // Calculate cumulative width of previous items.
        for (int i = 0; i < selectedIndex; i++) {
          final keyContext = _itemKeys[i].currentContext;
          if (keyContext != null) {
            final width = keyContext.size?.width ?? 0;
            offset += width;
          }
        }

        // Calculate the width of the selected item.
        final selectedItemContext = _itemKeys[selectedIndex].currentContext;
        final selectedItemWidth = selectedItemContext?.size?.width ?? 0;
        final screenWidth =
            MediaQuery.of(context).size.width - UISizes.width.w32;

        // Calculate offset to center the selected item.
        final targetOffset =
            offset - (screenWidth / 2) + (selectedItemWidth / 2);

        // Ensure offset stays within the scroll range.
        final clampedOffset = targetOffset.clamp(
          0.0,
          _scrollController.position.maxScrollExtent,
        );

        _scrollController.animateTo(
          clampedOffset,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      });
    }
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
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w8),
            child: TabItem<T>(
              key: _itemKeys[index],
              value: widget.tabItems[index],
              isSelected: widget.tabItems[index] == widget.selected,
              onChanged: widget.onChanged,
            ),
          );
        },
        itemCount: widget.tabItems.length,
      ),
    );
  }
}

class TabItem<T> extends StatelessWidget {
  final T value;
  final bool isSelected;
  final OnTabBarChanged<T>? onChanged;

  const TabItem({
    super.key,
    required this.value,
    required this.isSelected,
    this.onChanged,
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
        child: UIText(
          title: (value is Localizable)
              ? (value as Localizable).localized(context)
              : value.toString(),
          titleColor: isSelected ? UIColors.primaryColor : UIColors.title,
          fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
      ),
    );
  }
}
