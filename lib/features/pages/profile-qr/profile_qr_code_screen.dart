import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class ProfileQrCodeScreen extends StatefulWidget {
  const ProfileQrCodeScreen({super.key});

  @override
  State<ProfileQrCodeScreen> createState() => _ProfileQrCodeScreenState();
}

class _ProfileQrCodeScreenState extends State<ProfileQrCodeScreen> {
  late ProfileBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<ProfileBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.qrCode),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h24),
        child: Column(
          children: [
            Stack(
              children: [
                Positioned.fill(
                  top: UISizes.height.h48,
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                    width: double.infinity,
                    height: 440.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(UISizes.square.r16),
                      gradient: LinearGradient(
                        colors: [
                          UIColors.splashGradientTop,
                          UIColors.splashGradientBottom,
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Column(
                    children: [
                      _getProfileAvatar(),
                      SizedBox(height: UISizes.height.h16),
                      BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                        selector: (state) => state.profile,
                        builder: (_, profile) {
                          return UIText(
                            title: profile?.fullName ?? '',
                            titleColor: UIColors.white,
                            titleSize: UISizes.font.sp18,
                            fontWeight: FontWeight.w700,
                          );
                        },
                      ),
                      SizedBox(height: UISizes.height.h4),
                      BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                        selector: (state) => state.profile,
                        builder: (_, profile) {
                          if (profile == null) {
                            return const SizedBox.shrink();
                          }
                          if (profile.role == UserType.technician.value) {
                            return UIText(
                              title: context.technician,
                              titleColor: UIColors.white,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w400,
                            );
                          }
                          if (profile.role == UserType.client.value) {
                            return UIText(
                              title: context.client,
                              titleColor: UIColors.white,
                              titleSize: UISizes.font.sp14,
                              fontWeight: FontWeight.w400,
                            );
                          }
                          return UIText(
                            title: context.collaborator,
                            titleColor: UIColors.white,
                            titleSize: UISizes.font.sp14,
                            fontWeight: FontWeight.w400,
                          );
                        },
                      ),
                      SizedBox(height: UISizes.height.h12),
                      BlocSelector<ProfileBloc, ProfileState, QRCodeEntity?>(
                        selector: (state) => state.qrCode,
                        builder: (_, qrCode) {
                          return SizedBox(
                            width: 262.r,
                            height: 262.r,
                            child: CachedNetworkImage(
                              imageUrl: qrCode?.path ?? '',
                              width: 262.r,
                              height: 262.r,
                              fit: BoxFit.cover,
                              errorWidget: (_, __, ___) {
                                return Image.asset(
                                  UIImages.defaultImage,
                                  fit: BoxFit.cover,
                                  width: 262.r,
                                  height: 262.r,
                                );
                              },
                            ),
                          );
                        },
                      ),
                      SizedBox(height: UISizes.height.h44),
                    ],
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: UISizes.height.h36),
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: Row(
                children: [
                  Flexible(
                    child: UIOutlinedButton(
                      onPressed: () {
                        _bloc.add(DownloadQRCodeEvent(
                          onDownloadSuccess: () {
                            ToastUtils.show(
                              context,
                              title: 'Tải thành công',
                              message:
                                  'Mã QR của bạn đã được tải về và lưu ở máy!',
                              bgColor: UIColors.green300,
                              prColor: UIColors.green500,
                            );
                          },
                          onDownloadFailure: () {
                            ToastUtils.show(
                              context,
                              message:
                                  'Tải mã QR thất bại. Vui lòng thử lại sau!',
                            );
                          },
                        ));
                      },
                      style: AppButtonStyle.primaryOutlineButtonStyle,
                      isFullWidth: true,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(UISvgs.qrDownloadSvg),
                          SizedBox(width: UISizes.width.w4),
                          UIText(
                            title: context.downloadQRCode,
                            titleColor: UIColors.primary,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: UISizes.width.w16),
                  Flexible(
                    child: UIFullFillButton(
                      onPressed: () {
                        context.router.push(const ProfileQrScanRoute());
                      },
                      isFullWidth: true,
                      backgroundColor: UIColors.primary,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(UISvgs.qrScanSvg),
                          SizedBox(width: UISizes.width.w4),
                          UIText(
                            title: context.scanQRCode,
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getProfileAvatar() {
    return BlocSelector<ProfileBloc, ProfileState, UserModel?>(
      selector: (state) => state.profile,
      builder: (_, profile) {
        if (profile?.avatar != null &&
            profile!.avatar!.isNotEmpty &&
            profile.role == UserType.client.value) {
          return Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: UIColors.primary, width: 2),
            ),
            padding: EdgeInsets.all(UISizes.square.r4),
            child: ClipOval(
              clipBehavior: Clip.hardEdge,
              child: BorderImage.network(
                heightImage: UISizes.square.r88,
                widthImage: UISizes.square.r88,
                url: "${RemoteConfig().kBaseURL}/${profile.avatar}",
              ),
            ),
          );
        }

        if ((profile?.technicianImages ?? []).isNotEmpty &&
            profile?.role == UserType.technician.value) {
          return Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: UIColors.primary, width: 2),
            ),
            padding: EdgeInsets.all(UISizes.square.r4),
            child: ClipOval(
              clipBehavior: Clip.hardEdge,
              child: BorderImage.network(
                heightImage: UISizes.square.r88,
                widthImage: UISizes.square.r88,
                url:
                    "${RemoteConfig().kBaseURL}/${profile?.technicianImages!.first.url}",
              ),
            ),
          );
        }

        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: UIColors.white,
            border: Border.all(color: UIColors.primary, width: 2),
          ),
          padding: EdgeInsets.all(UISizes.square.r4),
          child: ClipOval(
            clipBehavior: Clip.hardEdge,
            child: SvgPicture.asset(
              UISvgs.profileOffSvg,
              height: UISizes.square.r88,
              width: UISizes.square.r88,
            ),
          ),
        );
      },
    );
  }
}
