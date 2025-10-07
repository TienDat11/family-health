import 'package:flutter/material.dart';

class FlexibleScrollView extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? maxHeight;

  const FlexibleScrollView({
    super.key,
    required this.child,
    this.padding,
    this.maxHeight,
  });

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: padding ?? EdgeInsets.zero,
      child: child,
    );

    if (maxHeight == null) {
      return content;
    }

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight!),
      child: SingleChildScrollView(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => FocusScope.of(context).unfocus(),
          child: content,
        ),
      ),
    );
  }
}
