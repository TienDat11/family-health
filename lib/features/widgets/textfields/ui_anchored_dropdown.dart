import 'dart:async';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

typedef UIDropdownLabel<T> = String Function(T item);
typedef UIDropdownSelected<T> = bool Function(T item);

Future<T?> showUiAnchoredDropdown<T>({
  required BuildContext context,
  required GlobalKey anchorKey,
  required List<T> items,
  required UIDropdownLabel<T> labelBuilder,
  UIDropdownSelected<T>? isSelected,
  double? maxHeight,
}) {
  final renderBox = anchorKey.currentContext!.findRenderObject() as RenderBox;
  final overlayBox =
      Overlay.of(context).context.findRenderObject() as RenderBox;

  final fieldOffset =
      renderBox.localToGlobal(Offset.zero, ancestor: overlayBox);
  final fieldSize = renderBox.size;

  final completer = Completer<T?>();
  late OverlayEntry entry;

  void close([T? value]) {
    entry.remove();
    completer.complete(value);
  }

  entry = OverlayEntry(
    builder: (_) => Stack(
      children: [
        // click outside to dismiss
        Positioned.fill(
          child: GestureDetector(
            onTap: () => close(),
            behavior: HitTestBehavior.translucent,
          ),
        ),
        Positioned(
          left: fieldOffset.dx,
          top: fieldOffset.dy + fieldSize.height,
          width: fieldSize.width,
          child: Material(
            color: Colors.transparent,
            child: Container(
              constraints: BoxConstraints(
                maxHeight: maxHeight ?? UISizes.height.h280,
              ),
              decoration: BoxDecoration(
                color: UIColors.white,
                borderRadius: BorderRadius.circular(UISizes.square.r12),
                border: Border.all(color: UIColors.enableBorder),
                boxShadow: [
                  BoxShadow(
                    color: UIColors.black.withOpacity(0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ListView.separated(
                padding: EdgeInsets.symmetric(
                  vertical: UISizes.height.h8,
                  horizontal: UISizes.width.w12,
                ),
                shrinkWrap: true,
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                    SizedBox(height: UISizes.height.h4),
                itemBuilder: (_, i) {
                  final it = items[i];
                  final selected = isSelected?.call(it) ?? false;
                  return InkWell(
                    onTap: () => close(it),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: UISizes.height.h8),
                      child: Row(
                        children: [
                          Expanded(
                            child: UIText(
                              title: labelBuilder(it),
                              titleColor:
                                  selected ? UIColors.primary : UIColors.text,
                              fontWeight:
                                  selected ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                          if (selected)
                            Icon(Icons.check,
                                size: UISizes.square.r18,
                                color: UIColors.primary),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Overlay.of(context).insert(entry);
  return completer.future;
}
