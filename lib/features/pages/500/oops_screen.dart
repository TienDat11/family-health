import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/common/base_view.dart';

@RoutePage()
class OopsScreen extends StatefulWidget {
  const OopsScreen({super.key});

  @override
  State<OopsScreen> createState() => _OopsScreenState();
}

class _OopsScreenState extends State<OopsScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              UIColors.splashGradientTop,
              UIColors.splashGradientBottom,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  Container(
                    width: double.maxFinite,
                    margin: EdgeInsets.only(top: UISizes.height.h220),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: UISizes.square.r158,
                          width: UISizes.square.r158,
                          child: Image.asset(UIImages.oops),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
