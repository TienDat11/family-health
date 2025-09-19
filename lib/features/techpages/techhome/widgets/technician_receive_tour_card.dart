import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/techhome/bloc/technician_home_bloc.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/features/shared/ui_strings.dart';

class TechnicianReceiveTourCard extends StatelessWidget {
  const TechnicianReceiveTourCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TechnicianHomeBloc, TechnicianHomeState>(
      buildWhen: (p, c) =>
          p.isReceiveTourOn != c.isReceiveTourOn ||
          p.isReceiveTourUpdating != c.isReceiveTourUpdating,
      builder: (_, state) {
        final isOn = state.isReceiveTourOn;
        final isUpdating = state.isReceiveTourUpdating;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(UISizes.square.r16),
          decoration: BoxDecoration(
            color: UIColors.white,
            boxShadow: [
              BoxShadow(
                color: UIColors.black.withOpacity(0.04),
                blurRadius: UISizes.square.r12,
                offset: const Offset(0, -4),
              ),
            ],
            borderRadius: BorderRadius.circular(UISizes.square.r12),
            border: Border.all(color: UIColors.enableBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _Dot(color: isOn ? UIColors.green500 : UIColors.red500),
                    SizedBox(width: UISizes.width.w8),
                    UIText(
                      title: isOn
                          ? context.receiveTourOnStatus
                          : context.receiveTourOffStatus,
                      textAlign: TextAlign.center,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                      titleColor: isOn ? UIColors.green500 : UIColors.red500,
                    ),
                  ],
                ),
              ),
              SizedBox(height: UISizes.height.h12),
              if (!isOn)
                UIFullFillButton(
                  backgroundColor: UIColors.primaryColor,
                  isFullWidth: true,
                  isEnabled: !isUpdating,
                  onPressed: isUpdating
                      ? null
                      : () async {
                          final gate = await LocationServices().ensureReady();
                          if (gate == LocationGateResult.granted) {
                            if (context.mounted) {
                              context
                                  .read<TechnicianHomeBloc>()
                                  .add(TechnicianToggleReceiveTourEvent(true));
                            }
                          } else {
                            if (context.mounted) {
                              TechnicianLocationPermissionDialog.show(
                                context,
                                onReadyToEnable: () {
                                  context.read<TechnicianHomeBloc>().add(
                                      TechnicianToggleReceiveTourEvent(true));
                                },
                              );
                            }
                          }
                        },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(UISvgs.powerSvg, color: UIColors.white),
                      SizedBox(width: UISizes.width.w8),
                      UIText(
                        title: isUpdating
                            ? context.turningOn
                            : context.turnOnReceiveTour,
                        titleColor: UIColors.white,
                        fontWeight: FontWeight.w500,
                        titleSize: UISizes.font.sp14,
                      ),
                    ],
                  ),
                )
              else
                UIOutlinedButton(
                  isFullWidth: true,
                  style: AppButtonStyle.primaryOutlineButtonStyle,
                  onPressed: isUpdating
                      ? null
                      : () => context
                          .read<TechnicianHomeBloc>()
                          .add(TechnicianToggleReceiveTourEvent(false)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        UISvgs.powerSvg,
                        color: UIColors.primaryColor,
                      ),
                      SizedBox(width: UISizes.width.w8),
                      UIText(
                        title: isUpdating
                            ? context.turningOff
                            : context.turnOffReceiveTour,
                        fontWeight: FontWeight.w500,
                        titleSize: UISizes.font.sp14,
                        titleColor: UIColors.primaryColor,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: UISizes.square.r10,
      height: UISizes.square.r10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
