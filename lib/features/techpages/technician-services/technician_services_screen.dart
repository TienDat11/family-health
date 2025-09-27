import 'dart:math';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/technician-services/bloc/technician_services_bloc.dart';
import 'package:glasses/features/techpages/technician-services/widgets/service_registration_content.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class TechnicianServicesScreen extends StatefulWidget {
  final String expertiseId;
  final String technicianId;

  const TechnicianServicesScreen({
    super.key,
    required this.expertiseId,
    required this.technicianId,
  });

  @override
  State<TechnicianServicesScreen> createState() =>
      _TechnicianServicesScreenState();
}

class _TechnicianServicesScreenState extends State<TechnicianServicesScreen>
    with WidgetsBindingObserver, ServiceRegistrationSuccessDialogDelegate {
  late TechnicianServicesBloc _bloc;
  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianServicesBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialServiceRegistrationEvent(
        technicianId: widget.expertiseId,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: "Dịch vụ của tôi"),
      body: Column(
        children: [
          Expanded(
            child: ServiceRegistrationContent(
              bloc: _bloc,
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              right: UISizes.width.w16,
              left: UISizes.width.w16,
              bottom: max(
                MediaQuery.of(context).padding.bottom,
                UISizes.height.h16,
              ),
              top: UISizes.height.h16,
            ),
            child: BlocSelector<TechnicianServicesBloc, TechnicianServicesState,
                List<String>>(
              selector: (state) => state.selectedIds,
              builder: (_, selectedIds) {
                return UIFullFillButton(
                  isEnabled: selectedIds.isNotEmpty,
                  onPressed: () {
                    _bloc.add(UpdateServiceRegistrationEvent(
                      expertiseId: widget.expertiseId,
                      technicianId: widget.technicianId,
                      onSuccess: _onRegisterServiceSuccess,
                      onFailure: _onRegisterServiceFailure,
                    ));
                  },
                  backgroundColor: UIColors.primary,
                  isFullWidth: true,
                  child: UIText(
                    title: "Cập nhận dịch vụ",
                    titleColor: UIColors.white,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w500,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _onRegisterServiceSuccess() {
    context.router.popForced();
    ToastUtils.showSuccess(
      context,
      message: "Đã cập nhật danh sách dịch thành công.",
    );
  }

  void _onRegisterServiceFailure() {
    ToastUtils.show(
      context,
      message: context.serviceRegistrationFailedPleaseTryAgain,
    );
  }

  @override
  void onRegistrationSuccessConfirm() {
    context.router.replaceAll([
      const SignInRoute(),
    ]);
  }
}
