import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/pages/qr_scan/bloc/qr_scan_bloc.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/pages/profile_qr_scan/widgets/qr_scan_view.dart';
import 'package:glasses/features/feature_locator.dart';

@RoutePage()
class QrScanScreen extends StatelessWidget {
  const QrScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<QrScanBloc>(
      create: (_) => featureLocator.get<QrScanBloc>(),
      child: Builder(
        builder: (context) {
          return BlocListener<QrScanBloc, QrScanState>(
            listener: (context, state) {
              if (state is QrScanSuccess) {
                Navigator.of(context).pop(state.referralCode);
              } else if (state is QrScanFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
              }
            },
            child: BaseView.bloc(
              bloc: context.read<QrScanBloc>(),
              header: const BackTitleHeader(title: 'Quét mã QR'),
              body: Stack(
                children: [
                  QrScanView(
                    onQRListener: (ctrl, code) {
                      if (code.isNotEmpty) {
                        context.read<QrScanBloc>().add(QrScanCodeDetected(code));
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
