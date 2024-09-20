import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';

class BaseView extends StatelessWidget {
  final Widget? header;
  final Widget body;
  final PreferredSizeWidget? appBar;

  /// allow check keyboard
  final bool? resizeToAvoidBottomInset;
  final bool safeArea;

  const BaseView({
    super.key,
    this.header,
    required this.body,
    this.resizeToAvoidBottomInset,
    this.safeArea = false,
    this.appBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: UIColors.background,
      appBar: appBar,
      // GestureDetector to dismiss keyboard when click outside
      body: GestureDetector(
        // [HitTestBehavior.opaque] Ensures taps are detected on the entire screen
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: _getContent(),
      ),
    );
  }

  Widget _getContent() {
    if (header == null) {
      if (safeArea) {
        return SafeArea(child: body);
      }
      return body;
    }

    return Column(children: [header!, Expanded(child: body)]);
  }
}
