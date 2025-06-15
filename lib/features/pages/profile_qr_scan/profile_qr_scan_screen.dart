import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/pages/profile_qr_scan/bloc/profile_qr_scan_bloc.dart';
import 'package:glasses/features/pages/profile_qr_scan/widgets/qr_scan_view.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

@RoutePage()
class ProfileQrScanScreen extends StatefulWidget {
  const ProfileQrScanScreen({super.key});

  @override
  State<ProfileQrScanScreen> createState() => _ProfileQrScanScreenState();
}

class _ProfileQrScanScreenState extends State<ProfileQrScanScreen> {
  late ProfileQrScanBloc _bloc;
  @override
  void initState() {
    _bloc = featureLocator.get<ProfileQrScanBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.qrCode),
      body: Stack(
        children: [
          QrScanView(
            onQRListener: _onQRListener,
          ),
        ],
      ),
    );
  }

  void _showProfileDialog() {
    if (_bloc.state.user == null) {
      return;
    }
    UserProfileDialog(entity: _bloc.state.user!)
      ..initialize(context: context)
      ..show();
  }

  void _onQRListener(QRViewController? controller, String qrCode) {
    LogUtils.methodIn(message: qrCode);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(GetUserProfileByQRCodeEvent(
        qrCode: qrCode,
        onSuccess: _showProfileDialog,
        onFailure: () {
          ToastUtils.show(
            context,
            message: "QR không tương thích. Vui lòng kiểm tra lại!",
          );
        },
      ));
    });
  }
}
