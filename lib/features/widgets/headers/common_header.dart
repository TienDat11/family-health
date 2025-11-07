import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/carts/ui_badge.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

class CommonHeader<B extends BaseBloc<BaseEvent, BaseBlocState>>
    extends StatelessWidget {
  final UserModel? profile;
  final AccumulateEntity? accumulate;
  final VoidCallback? onOpenCart;
  final VoidCallback? onOpenNotification;
  final bool showNotification;

  const CommonHeader({
    super.key,
    this.profile,
    this.accumulate,
    this.onOpenCart,
    this.onOpenNotification,
    this.showNotification = true,
  });

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      color: UIColors.background,
      padding: EdgeInsets.only(top: statusBarHeight),
      height: UISizes.square.r56 + statusBarHeight,
      width: screenWidth,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Row(
          children: <Widget>[
            _buildAvatar(),
            SizedBox(width: UISizes.width.w12),
            Expanded(
              child: Wrap(
                direction: Axis.vertical,
                runSpacing: UISizes.height.h4,
                children: [
                  BlocSelector<B, BaseBlocState, bool>(
                    selector: (state) => state.isInitialLoading,
                    builder: (_, isLoading) {
                      if (isLoading) {
                        return LoadingSkeleton(
                          height: UISizes.height.h24,
                          width: UISizes.width.w174,
                        );
                      }
                      if (profile == null) {
                        return GestureDetector(
                          onTap: () {
                            AutoRouter.of(context).push(const SignInRoute());
                          },
                          child: UIText(
                            title: context.signInNow,
                            titleColor: UIColors.primary,
                            titleSize: UISizes.font.sp16,
                            fontWeight: FontWeight.w800,
                            decoration: TextDecoration.underline,
                          ),
                        );
                      }
                      return UIText(
                        title: context.greeting(profile!.fullName ?? ''),
                        titleColor: UIColors.text,
                        titleSize: UISizes.font.sp16,
                        fontWeight: FontWeight.w800,
                      );
                    },
                  ),
                  BlocSelector<B, BaseBlocState, bool>(
                    selector: (state) => state.isInitialLoading,
                    builder: (_, isLoading) {
                      if (isLoading) {
                        return LoadingSkeleton(
                          height: UISizes.height.h16,
                          width: UISizes.width.w48,
                        );
                      }
                      if (profile == null) {
                        return UIText(
                          title: context.loginToUseService,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp12,
                          fontWeight: FontWeight.w400,
                          fontStyle: FontStyle.italic,
                        );
                      }
                      return Row(
                        children: [
                          UIText(
                            title: context.referralCodee,
                            titleColor: UIColors.title,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w400,
                          ),
                          UIText(
                            title: accumulate?.referralCode ?? Constants.kEmpty,
                            titleColor: UIColors.primaryColor,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(width: UISizes.width.w4),
                          GestureDetector(
                            onTap: () {
                              if (accumulate == null ||
                                  accumulate!.referralCode.isNullOrEmpty) {
                                return;
                              }
                              Clipboard.setData(ClipboardData(
                                text: accumulate!.referralCode,
                              )).then((_) {
                                ToastUtils.show(
                                  context,
                                  title: context.copySuccessful,
                                  message:
                                      "Mã giới thiệu (${accumulate!.referralCode}) đã được sao chép!",
                                  bgColor: UIColors.green300,
                                  prColor: UIColors.green500,
                                );
                              });
                            },
                            child: SvgPicture.asset(UISvgs.clipboardsSvg),
                          )
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            if (onOpenCart != null)
              Row(children: [
                SizedBox(width: UISizes.width.w12),
                BlocSelector<CartBloc, CartState, int>(
                  selector: (state) => state.entities.length,
                  builder: (_, numOfItems) {
                    return Stack(
                      children: [
                        UIIconButton(
                          onPressed: onOpenCart,
                          child: Align(child: SvgPicture.asset(UISvgs.cartSvg)),
                        ),
                        Visibility(
                          visible: numOfItems != 0,
                          child: UIBadge(numOfItems: numOfItems),
                        ),
                      ],
                    );
                  },
                ),
              ]),
            if (onOpenNotification != null && showNotification)
              Row(
                children: [
                  SizedBox(width: UISizes.width.w12),
                  UIIconButton(
                    onPressed: onOpenNotification,
                    child: Stack(
                      children: [
                        Align(child: SvgPicture.asset(UISvgs.notificationSvg)),
                      ],
                    ),
                  )
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    if (profile?.avatar != null &&
        profile!.avatar!.isNotEmpty &&
        profile?.role != UserType.technician.value) {
      return Container(
        height: UISizes.square.r44,
        width: UISizes.square.r44,
        decoration: BoxDecoration(
          color: UIColors.white,
          shape: BoxShape.circle,
        ),
        clipBehavior: Clip.hardEdge,
        child: BorderImage.network(
          url: "${RemoteConfig().kBaseURL}/${profile!.avatar}",
        ),
      );
    }
    if ((profile?.technicianImages ?? []).isNotEmpty &&
        profile?.role == UserType.technician.value) {
      return Container(
        height: UISizes.square.r44,
        width: UISizes.square.r44,
        decoration: BoxDecoration(
          color: UIColors.white,
          shape: BoxShape.circle,
        ),
        clipBehavior: Clip.hardEdge,
        child: BorderImage.network(
          url:
              "${RemoteConfig().kBaseURL}/${profile?.technicianImages!.first.url}",
        ),
      );
    }
    return Container(
      height: UISizes.square.r44,
      width: UISizes.square.r44,
      decoration: BoxDecoration(
        color: UIColors.white,
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(UISvgs.profileOffSvg),
    );
  }
}
