import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/splash/bloc/splash_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/generated/l10n.dart';

part 'splash_screen_mixin.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SplashScreenMixin, WidgetsBindingObserver {
  late SplashBloc _bloc;
  @override
  void initState() {
    super.initState();
    _bloc = featureLocator();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(SplashInitialEvent(
        onInitialSuccess: onNavigateToMainScreen,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView<SplashBloc>.bloc(
      bloc: _bloc,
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
              Container(
                width: double.maxFinite,
                margin: EdgeInsets.only(top: UISizes.height.h220),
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
              const Spacer(),
              Padding(
                padding: EdgeInsets.all(UISizes.square.r16),
                child: BlocSelector<SplashBloc, BaseBlocState, bool>(
                  selector: (state) => state.isInitialLoading,
                  builder: (_, isInitialLoading) {
                    if (isInitialLoading) {
                      return Container(
                        margin: EdgeInsets.only(bottom: UISizes.height.h20),
                        child: CircularProgressIndicator(
                          color: UIColors.white,
                        ),
                      );
                    }
                    return Column(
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
                    );
                  },
                ),
              ),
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

  @override
  void onNavigateToMainScreen() {
    AutoRouter.of(context).replaceAll([const MainRoute()]);
  }
}
