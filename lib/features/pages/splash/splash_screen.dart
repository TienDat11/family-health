import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/generated/l10n.dart';

part 'splash_screen_mixin.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SplashScreenMixin {
  @override
  void initState() {
    super.initState();
    context.router.replaceAll([const MainRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: UISizes.square.r158,
                        width: UISizes.square.r158,
                        child: SvgPicture.asset(UISvgs.healthLogoSvg),
                      ),
                      SizedBox(
                        width: UISizes.width.w224,
                        child: SvgPicture.asset(UISvgs.textLogoSvg),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(UISizes.square.r16),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    UIFullFillButton(
                      onPressed: onLoginPressed,
                      isFullWidth: true,
                      child: UIText(
                        title: S.of(context).login,
                        titleColor: UIColors.primary,
                      ),
                    ),
                    SizedBox(height: UISizes.height.h16),
                    UIOutlinedButton(
                      onPressed: onRegisterPressed,
                      isFullWidth: true,
                      child: UIText(
                        title: S.of(context).register,
                        titleColor: UIColors.white,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void onLoginPressed() {
    AutoRouter.of(context).push(const SignInRoute());
  }

  @override
  void onRegisterPressed() {
    AutoRouter.of(context).push(const UserTypeRoute());
  }
}
