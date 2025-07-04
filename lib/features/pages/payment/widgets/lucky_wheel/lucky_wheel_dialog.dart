import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/pages/payment/widgets/lucky_wheel/lucky_wheel_content_custom.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/dialogs/lucky_wheel_prize_dialog.dart';

class LuckyWheelDialog extends StatefulWidget {
  final String packageId;
  final PaymentBloc bloc;

  const LuckyWheelDialog({
    super.key,
    required this.packageId,
    required this.bloc,
  });

  @override
  State<LuckyWheelDialog> createState() => _LuckyWheelDialogState();
}

class _LuckyWheelDialogState extends State<LuckyWheelDialog> {
  PrizeEntity? _lastShownPrize;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PaymentBloc>.value(
      value: widget.bloc,
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetAnimationDuration: const Duration(milliseconds: 180),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r16),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Container(
          width: 358,
          height: 542,
          constraints: const BoxConstraints(
            maxWidth: 358,
            maxHeight: 542,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [UIColors.blue500, UIColors.blue300],
            ),
            borderRadius: BorderRadius.circular(UISizes.square.r16),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
            child: BlocBuilder<PaymentBloc, PaymentState>(
              builder: (context, state) {
                if (state.currentPrize != null && state.currentPrize != _lastShownPrize) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    showDialog(
                      context: context,
                      builder: (_) => LuckyWheelPrizeDialog(
                        title: 'XIN CHÚC MỪNG!!!',
                        description: 'Bạn đã trúng ${state.currentPrize!.name}',
                        imageUrl: state.currentPrize!.image,
                        hotline: '0989877879',
                        onConfirm: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    );
                  });
                  _lastShownPrize = state.currentPrize;
                }
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: UISizes.height.h4),
                    Expanded(
                      child: LuckyWheelContentCustom(
                        spinsLeft: state.spinsLeft,
                        isSpinning: state.isSpinning,
                        onSpin: () => context.read<PaymentBloc>().add(SpinLuckyWheelEvent()),
                        currentPrize: state.currentPrize,
                        spinError: state.spinError,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
