import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/features/pages/technician-detail/bloc/technician_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class TechnicianDetailInfoWidget extends StatelessWidget {
  const TechnicianDetailInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<TechnicianDetailBloc, bool>(
      (bloc) => bloc.state.isInitialLoading,
    );

    if (!isLoading) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(UISizes.square.r16),
            ),
            clipBehavior: Clip.hardEdge,
            child: LayoutBuilder(builder: (context, constraints) {
              return LoadingSkeleton(
                height: UISizes.height.h100,
                width: double.maxFinite,
                borderRadius: UISizes.square.r16,
              );
            }),
          ),
          SizedBox(height: UISizes.height.h12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              LoadingSkeleton(
                height: UISizes.height.h28,
                width: UISizes.width.w88,
              ),
              const Spacer(),
              SvgPicture.asset(
                UISvgs.starSvg,
                height: UISizes.square.r20,
                width: UISizes.square.r20,
              ),
              SizedBox(width: UISizes.width.w4),
              UIText(
                title: "5.0".toString(),
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w500,
                titleColor: UIColors.text,
              ),
              SizedBox(width: UISizes.width.w4),
              UIText(
                title: context.numOfReviews(1),
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.text,
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                UISvgs.pinSvg,
                height: UISizes.square.r24,
                width: UISizes.square.r24,
              ),
              SizedBox(width: UISizes.width.w8),
              LoadingSkeleton(
                height: UISizes.height.h28,
                width: UISizes.width.w88,
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                UISvgs.shield,
                height: UISizes.square.r24,
                width: UISizes.square.r24,
              ),
              SizedBox(width: UISizes.width.w8),
              UIText(
                title: context.certifiedByFamilyHealth,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.green500,
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          UIText(
            title: context.description,
            titleSize: UISizes.font.sp14,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primary,
          ),
          SizedBox(height: UISizes.height.h4),
          LoadingSkeleton(
            height: UISizes.height.h100,
            width: double.maxFinite,
            borderRadius: UISizes.square.r16,
          ),
        ],
      );
    }

    return Column(
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(UISizes.square.r16),
              ),
              clipBehavior: Clip.hardEdge,
              child: (true)
                  ? Image.asset(
                      UIImages.defaultImage,
                      fit: BoxFit.cover,
                    )
                  : CachedNetworkImage(
                      width: double.maxFinite,
                      imageUrl: "",
                      fit: BoxFit.cover,
                    ),
            ),
            Positioned(
              right: UISizes.square.r12,
              top: UISizes.square.r12,
              child: Container(
                height: UISizes.square.r44,
                width: UISizes.square.r44,
                decoration: BoxDecoration(
                  color: UIColors.black.withOpacity(0.8),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: UIColors.black.withOpacity(0.04),
                      blurRadius: UISizes.square.r12,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                padding: EdgeInsets.all(UISizes.square.r10),
                child: SvgPicture.asset(UISvgs.heartSvg),
              ),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            BlocSelector<TechnicianDetailBloc, TechnicianDetailState,
                TechnicianEntity?>(
              selector: (state) => state.technician,
              builder: (context, technician) {
                if (isLoading) {
                  return LoadingSkeleton(
                    height: UISizes.height.h28,
                    width: UISizes.width.w88,
                  );
                }

                return UIText(
                  title: technician?.name ?? Constants.kEmpty,
                  titleSize: UISizes.font.sp16,
                  fontWeight: FontWeight.w600,
                  titleColor: UIColors.text,
                );
              },
            ),
            const Spacer(),
            SvgPicture.asset(
              UISvgs.starSvg,
              height: UISizes.square.r20,
              width: UISizes.square.r20,
            ),
            SizedBox(width: UISizes.width.w4),
            UIText(
              title: "5.0".toString(),
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w500,
              titleColor: UIColors.text,
            ),
            SizedBox(width: UISizes.width.w4),
            UIText(
              title: context.numOfReviews(1),
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              titleColor: UIColors.text,
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              UISvgs.pinSvg,
              height: UISizes.square.r24,
              width: UISizes.square.r24,
            ),
            SizedBox(width: UISizes.width.w8),
            BlocSelector<TechnicianDetailBloc, TechnicianDetailState,
                TechnicianEntity?>(
              selector: (state) => state.technician,
              builder: (context, technician) {
                final isLoading = context.select<TechnicianDetailBloc, bool>(
                  (bloc) => bloc.state.isInitialLoading,
                );

                if (isLoading) {
                  return LoadingSkeleton(
                    height: UISizes.height.h28,
                    width: UISizes.width.w88,
                  );
                }

                final address = StringUtils.address(
                  address: technician?.address,
                  w: technician?.ward,
                  d: technician?.district,
                  p: technician?.province,
                );

                return Expanded(
                  child: UIText(
                    title: address,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w400,
                    titleColor: UIColors.text,
                  ),
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              UISvgs.shield,
              height: UISizes.square.r24,
              width: UISizes.square.r24,
            ),
            SizedBox(width: UISizes.width.w8),
            UIText(
              title: context.certifiedByFamilyHealth,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              titleColor: UIColors.green500,
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        UIText(
          title: context.description,
          titleSize: UISizes.font.sp14,
          fontWeight: FontWeight.w600,
          titleColor: UIColors.primary,
        ),
        SizedBox(height: UISizes.height.h4),
        BlocSelector<TechnicianDetailBloc, TechnicianDetailState,
            TechnicianEntity?>(
          selector: (state) => state.technician,
          builder: (context, technician) {
            final isLoading = context.select<TechnicianDetailBloc, bool>(
              (bloc) => bloc.state.isInitialLoading,
            );

            if (isLoading) {
              return LoadingSkeleton(
                height: UISizes.height.h28,
                width: UISizes.width.w88,
              );
            }

            return UIText(
              title: technician?.description ?? Constants.kEmpty,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              titleColor: UIColors.title,
            );
          },
        ),
      ],
    );
  }
}
