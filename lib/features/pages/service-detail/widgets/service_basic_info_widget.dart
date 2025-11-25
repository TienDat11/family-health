import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/constants/constants.dart';

class ServiceBasicInfoWidget extends StatelessWidget {
  const ServiceBasicInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<ServiceDetailBloc, bool>(
      (b) => b.state.isInitialLoading,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocSelector<ServiceDetailBloc, ServiceDetailState, ServiceEntity?>(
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
        Row(
          children: [
            BlocSelector<ServiceDetailBloc, ServiceDetailState, ServiceEntity?>(
              selector: (state) => state.entity,
              builder: (_, entity) {
                if (isInitialLoading) {
                  return LoadingSkeleton(
                    height: UISizes.height.h22,
                    width: UISizes.width.w100,
                  );
                }
                return UIText(
                  title: context.used(entity?.numOfUsed.toInt() ?? 0),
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
            BlocSelector<ServiceDetailBloc, ServiceDetailState, ServiceEntity?>(
              selector: (state) => state.entity,
              builder: (_, entity) {
                if (isInitialLoading) {
                  return LoadingSkeleton(
                    height: UISizes.height.h22,
                    width: UISizes.width.w100,
                  );
                }

                return UIText(
                  title: context.entityRating(entity?.rating ?? 0, entity?.countRating ?? 0),
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h12),
        BlocSelector<ServiceDetailBloc, ServiceDetailState, ServiceEntity?>(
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
      ],
    );
  }
}
