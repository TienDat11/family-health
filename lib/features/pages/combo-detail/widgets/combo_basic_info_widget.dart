import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/combo-detail/bloc/combo_detail_bloc.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';

class ComboBasicInfoWidget extends StatelessWidget {
  const ComboBasicInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<ComboDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocSelector<ComboDetailBloc, ComboDetailState, ComboEntity?>(
          selector: (state) => state.entity,
          builder: (_, entity) {
            if (isInitialLoading) {
              return LoadingSkeleton(
                height: UISizes.height.h30,
                width: UISizes.width.w224,
              );
            }
            return UIText(
              title: entity?.title.toUpperCase() ?? Constants.kEmpty,
              titleColor: UIColors.primaryColor,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp20,
            );
          },
        ),
        SizedBox(height: UISizes.height.h12),
        BlocSelector<ComboDetailBloc, ComboDetailState, ComboEntity?>(
          selector: (state) => state.entity,
          builder: (_, entity) {
            if (isInitialLoading) {
              return LoadingSkeleton(
                height: UISizes.height.h24,
                width: UISizes.width.w224,
              );
            }

            PackageComboEntity? firstPackage = entity?.packages.firstOrNull;

            if (firstPackage == null) {
              return const SizedBox.shrink();
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                UIText(
                  title: "Chỉ từ",
                  titleColor: UIColors.discountPrice,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp16,
                  fontStyle: FontStyle.italic,
                ),
                SizedBox(width: UISizes.width.w8),
                UIText(
                  title: context.vnd(MoneyUtils.getServiceMoney(
                    price: firstPackage.price,
                    discount: firstPackage.discount,
                  )),
                  titleColor: UIColors.green500,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp16,
                ),
                SizedBox(width: UISizes.width.w8),
                UIText(
                  title: context.vnd(MoneyUtils.getServiceMoney(
                    price: firstPackage.price,
                    discount: 0,
                  )),
                  titleColor: UIColors.discountPrice,
                  fontWeight: FontWeight.w300,
                  titleSize: UISizes.font.sp14,
                  fontStyle: FontStyle.italic,
                  decoration: TextDecoration.lineThrough,
                ),
              ],
            );
          },
        ),
        SizedBox(height: UISizes.height.h12),
        Row(
          children: [
            BlocSelector<ComboDetailBloc, ComboDetailState, ComboEntity?>(
              selector: (state) => state.entity,
              builder: (_, entity) {
                if (isInitialLoading) {
                  return LoadingSkeleton(
                    height: UISizes.height.h22,
                    width: UISizes.width.w100,
                  );
                }
                return UIText(
                  title: context.used(entity?.numOfUsed ?? 0),
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w300,
                  titleSize: UISizes.font.sp14,
                );
              },
            ),
            const Spacer(),
            SvgPicture.asset(
              UISvgs.starSvg,
              height: UISizes.square.r12,
              width: UISizes.square.r12,
            ),
            BlocSelector<ComboDetailBloc, ComboDetailState, ComboEntity?>(
              selector: (state) => state.entity,
              builder: (_, entity) {
                if (isInitialLoading) {
                  return LoadingSkeleton(
                    height: UISizes.height.h22,
                    width: UISizes.width.w100,
                  );
                }

                return UIText(
                  title: "${entity?.rating} (320)",
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        BlocSelector<ComboDetailBloc, ComboDetailState, ComboEntity?>(
          selector: (state) => state.entity,
          builder: (_, entity) {
            if (isInitialLoading) {
              return LoadingSkeleton(
                height: UISizes.height.h96,
                width: double.maxFinite,
                borderRadius: UISizes.square.r16,
              );
            }

            if (entity == null) {
              return const SizedBox.shrink();
            }
            return UIText(
              title: entity.description,
              titleColor: UIColors.text,
              fontWeight: FontWeight.w300,
              titleSize: UISizes.font.sp14,
            );
          },
        ),
        SizedBox(height: UISizes.height.h12),
        BlocSelector<ComboDetailBloc, ComboDetailState, ComboEntity?>(
          selector: (state) => state.entity,
          builder: (_, entity) {
            if (isInitialLoading) {
              return LoadingSkeleton(
                height: UISizes.height.h96,
                width: double.maxFinite,
                borderRadius: UISizes.square.r16,
              );
            }

            if (entity == null || entity.usageTime == 0) {
              return const SizedBox.shrink();
            }
            return UIRichText(
              title:
                  "Áp dụng cho tất cả các dịch vụ Massage *${entity.usageTime} phút* trong gói *${entity.title.toUpperCase()}*:",
              titleColor: UIColors.text,
              fontWeight: FontWeight.w300,
              titleSize: UISizes.font.sp14,
            );
          },
        ),
        BlocSelector<ComboDetailBloc, ComboDetailState, ComboEntity?>(
          selector: (state) => state.entity,
          builder: (_, entity) {
            if (isInitialLoading) {
              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(vertical: UISizes.height.h12),
                itemBuilder: (_, idx) {
                  return LoadingSkeleton(
                    height: UISizes.height.h22,
                    width: double.maxFinite,
                  );
                },
                separatorBuilder: (_, __) {
                  return SizedBox(height: UISizes.height.h12);
                },
                itemCount: 3,
              );
            }

            if (entity == null || entity.packages.isEmpty) {
              return const SizedBox.shrink();
            }
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: UISizes.height.h12),
              itemBuilder: (_, idx) {
                PackageComboEntity package = entity.packages.elementAt(idx);
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: UISizes.square.r16,
                      width: UISizes.square.r16,
                      child: SvgPicture.asset(UISvgs.directRight),
                    ),
                    SizedBox(width: UISizes.width.w8),
                    UIText(
                      title: "${package.title}:",
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                    SizedBox(width: UISizes.width.w8),
                    UIText(
                      title:
                          "${package.numberUse} + ${package.giveMore} lần sử dụng (tặng ${package.giveMore})",
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w300,
                      titleSize: UISizes.font.sp14,
                    ),
                  ],
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.height.h12);
              },
              itemCount: entity.packages.length,
            );
          },
        ),
      ],
    );
  }
}
