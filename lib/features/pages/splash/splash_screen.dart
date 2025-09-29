import 'package:auto_route/auto_route.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/common/languages/language_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/splash/bloc/splash_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/generated/l10n.dart';
import 'package:glasses/shared/utils/log_utils.dart';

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
  late LanguageBloc _languageBloc;
  @override
  void initState() {
    super.initState();
    _bloc = featureLocator();
    _languageBloc = featureLocator();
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
          child: Stack(
            children: [
              BlocBuilder<LanguageBloc, LanguageState>(
                builder: (context, state) {
                  MenuItem selectedItem = MenuItems.items.firstWhere(
                    (e) => e.locale == state.locale,
                    orElse: () => MenuItems.vi,
                  );
                  return Positioned(
                    top: UISizes.height.h16,
                    right: UISizes.width.w8,
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton2(
                        customButton: Container(
                          height: 40,
                          width: UISizes.width.w100,
                          padding: EdgeInsets.symmetric(
                            vertical: UISizes.height.h4,
                            horizontal: UISizes.width.w8,
                          ),
                          decoration: BoxDecoration(
                            color: UIColors.white,
                            borderRadius:
                                BorderRadius.circular(UISizes.square.r8),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                selectedItem.icon,
                                width: UISizes.square.r24,
                                height: UISizes.square.r24,
                              ),
                              SizedBox(width: UISizes.width.w8),
                              Expanded(
                                child: UIText(
                                  title: selectedItem.title,
                                  titleSize: UISizes.font.sp14,
                                ),
                              ),
                              RotatedBox(
                                quarterTurns: 1,
                                child: Container(
                                  width: UISizes.square.r24,
                                  height: UISizes.square.r24,
                                  padding: EdgeInsets.all(UISizes.square.r4),
                                  child: SvgPicture.asset(
                                    UISvgs.arrowRightSvg,
                                    colorFilter: ColorFilter.mode(
                                      UIColors.text,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        items: [
                          ...MenuItems.items.map(
                            (item) => DropdownMenuItem<MenuItem>(
                              value: item,
                              child: MenuItems.buildItem(item),
                            ),
                          ),
                        ],
                        onChanged: (MenuItem? value) {
                          if (value != null) {
                            _languageBloc
                                .add(LanguageChanged(locale: value.locale));
                          }
                        },
                        dropdownStyleData: DropdownStyleData(
                          width: UISizes.width.w94,
                          decoration: BoxDecoration(
                            color: UIColors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          offset: const Offset(0, -4),
                        ),
                        menuItemStyleData: MenuItemStyleData(
                          customHeights: [
                            ...List<double>.filled(MenuItems.items.length, 40),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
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
                            Row(
                              children: [
                                Flexible(
                                  child: UIFullFillButton(
                                    onPressed: onLoginPressed,
                                    isFullWidth: true,
                                    child: UIText(
                                      title: context.login,
                                      titleColor: UIColors.primary,
                                    ),
                                  ),
                                ),
                                SizedBox(width: UISizes.width.w16),
                                Flexible(
                                  child: UIOutlinedButton(
                                    onPressed: onRegisterPressed,
                                    isFullWidth: true,
                                    child: UIText(
                                      title: S.of(context).register,
                                      titleColor: UIColors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: UISizes.height.h16),
                            UIOutlinedButton(
                              onPressed: onSkipPressed,
                              style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: UISizes.width.w16,
                                  vertical: UISizes.height.h8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(UISizes.square.r12),
                                ),
                                elevation: 0,
                                shadowColor: Colors.transparent,
                                side: const BorderSide(
                                  width: 1.0,
                                  color: Colors.transparent,
                                ),
                                fixedSize: Size(
                                  double.infinity,
                                  UISizes.height.h48,
                                ),
                              ),
                              isFullWidth: true,
                              child: UIText(
                                title: context.skip,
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
  void onSkipPressed() {
    AutoRouter.of(context).push(const HomeRoute());
  }

  @override
  void onNavigateToMainScreen() {
    UserType uRole = featureLocator.get<StorageRepository>().getProfileRole();
    String? uId = featureLocator.get<StorageRepository>().getProfileId();
    int techNumOfJobs = featureLocator.get<StorageRepository>().getNumOfJobs();
    if (uRole == UserType.technician && uId != null && techNumOfJobs == 0) {
      context.router.replaceAll([
        ServiceRegistrationRoute(technicianId: uId, prevRoute: '/sign-in'),
      ]);
    } else {
      context.router.replaceAll([
        const MainRoute(),
      ]);
    }
  }
}

class MenuItem {
  const MenuItem({
    required this.title,
    required this.icon,
    required this.locale,
  });

  final String title;
  final String icon;
  final Locale locale;
}

abstract class MenuItems {
  static const List<MenuItem> items = [vi, en, ko, ja, cn];

  static const vi = MenuItem(
    title: 'VI',
    icon: UISvgs.vi,
    locale: Locale('vi'),
  );
  static const en = MenuItem(
    title: 'EN',
    icon: UISvgs.en,
    locale: Locale('en'),
  );
  static const ko = MenuItem(
    title: 'KO',
    icon: UISvgs.ko,
    locale: Locale('ko'),
  );
  static const ja = MenuItem(
    title: 'JA',
    icon: UISvgs.ja,
    locale: Locale('ja'),
  );
  static const cn = MenuItem(
    title: 'ZH',
    icon: UISvgs.cn,
    locale: Locale('zh'),
  );

  static Widget buildItem(MenuItem item) {
    return Row(
      children: [
        SvgPicture.asset(
          item.icon,
          width: UISizes.square.r24,
          height: UISizes.square.r24,
        ),
        SizedBox(width: UISizes.width.w8),
        Expanded(
          child: UIText(
            title: item.title,
            titleSize: UISizes.font.sp14,
          ),
        ),
      ],
    );
  }
}
