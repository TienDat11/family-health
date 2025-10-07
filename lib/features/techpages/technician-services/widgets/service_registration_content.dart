import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/technician-services/bloc/technician_services_bloc.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/string_utils.dart';

class ServiceRegistrationContent extends StatelessWidget {
  final TechnicianServicesBloc bloc;

  const ServiceRegistrationContent({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<TechnicianServicesBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
      return Column(
        children: [
          Container(
            width: double.maxFinite,
            padding: EdgeInsets.symmetric(
              horizontal: UISizes.width.w16,
              vertical: UISizes.height.h16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                UIText(
                  title: context.technicalExpertise,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                ),
                SizedBox(height: UISizes.height.h8),
                UIText(
                  title: context.noteOnlyAddExpertiseYouProvide,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.red500,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              itemBuilder: (_, idx) {
                return LoadingSkeleton(
                  height: UISizes.height.h128,
                  width: double.maxFinite,
                  borderRadius: UISizes.square.r12,
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.height.h16);
              },
              itemCount: 10,
            ),
          ),
        ],
      );
    }

    final entities =
        context.select<TechnicianServicesBloc, List<PackageServiceEntity>>(
      (b) => b.state.entities,
    );

    final ids = context.select<TechnicianServicesBloc, Set<String>>(
      (b) => b.state.selectedIds,
    );

    return Column(
      children: [
        Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(
            horizontal: UISizes.width.w16,
            vertical: UISizes.height.h16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              UIText(
                title: context.technicalExpertise,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
                titleColor: UIColors.text,
              ),
              SizedBox(height: UISizes.height.h8),
              UIText(
                title: context.noteOnlyAddExpertiseYouProvide,
                fontWeight: FontWeight.w400,
                titleSize: UISizes.font.sp14,
                titleColor: UIColors.red500,
                fontStyle: FontStyle.italic,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            itemBuilder: (_, idx) {
              PackageServiceEntity entity = entities.elementAt(idx);
              return Container(
                padding: EdgeInsets.all(UISizes.square.r12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(UISizes.square.r12),
                  color: UIColors.white,
                  boxShadow: [
                    BoxShadow(
                      color: UIColors.black.withOpacity(0.04),
                      blurRadius: UISizes.square.r12,
                      offset: const Offset(0, -4),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        UICheckboxButton(
                          isSelected: ids.contains(entity.id),
                          onChanged: (newVal) {
                            if (newVal) {
                              bloc.add(SelectServiceRegistrationEvent(
                                serviceId: entity.id,
                              ));
                            } else {
                              bloc.add(UnselectServiceRegistrationEvent(
                                serviceId: entity.id,
                              ));
                            }
                          },
                        ),
                        SizedBox(width: UISizes.width.w8),
                        Expanded(
                          child: UIText(
                            title: entity.title.toUpperCase(),
                            fontWeight: FontWeight.w600,
                            titleSize: UISizes.font.sp14,
                            titleColor: UIColors.text,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.height.h12),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemBuilder: (_, idx) {
                        PackageServiceOptionEntity e =
                            entity.options.elementAt(idx);
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  UICheckboxButton(
                                    isSelected: ids.contains(e.id),
                                    onChanged: (newVal) {
                                      if (newVal) {
                                        bloc.add(SelectServiceRegistrationEvent(
                                          serviceId: entity.id,
                                          packageServiceId: e.id,
                                        ));
                                      } else {
                                        bloc.add(
                                            UnselectServiceRegistrationEvent(
                                          serviceId: entity.id,
                                          packageServiceId: e.id,
                                        ));
                                      }
                                    },
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: e.title
                                        .withMinutesSuffix()
                                        .toUpperCase(),
                                    fontWeight: FontWeight.w600,
                                    titleSize: UISizes.font.sp14,
                                    titleColor: UIColors.text,
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    SvgPicture.asset(UISvgs.commission),
                                    SizedBox(width: UISizes.width.w8),
                                    UIText(
                                      title: context.percent(e.percent),
                                      fontWeight: FontWeight.w600,
                                      titleSize: UISizes.font.sp14,
                                      titleColor: UIColors.text,
                                    ),
                                  ],
                                ),
                                SizedBox(height: UISizes.height.h4),
                                UIText(
                                  title:
                                      "${context.vnd(MoneyUtils.getServiceMoney(price: e.price, discount: e.discount))} - ${context.vnd(MoneyUtils.getServiceMoney(price: e.price, discount: 0))}",
                                  fontWeight: FontWeight.w600,
                                  titleSize: UISizes.font.sp12,
                                  titleColor: UIColors.green500,
                                  fontStyle: FontStyle.italic,
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (_, __) {
                        return SizedBox(height: UISizes.height.h8);
                      },
                      itemCount: entity.options.length,
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (_, __) {
              return SizedBox(height: UISizes.height.h16);
            },
            itemCount: entities.length,
          ),
        ),
      ],
    );
  }
}
