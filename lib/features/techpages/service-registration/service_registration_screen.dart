import 'dart:math';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/service-registration/bloc/service_registration_bloc.dart';
import 'package:glasses/features/techpages/service-registration/widgets/service_registration_content.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class ServiceRegistrationScreen extends StatefulWidget {
  final String technicianId;
  final String prevRoute;

  const ServiceRegistrationScreen({
    super.key,
    required this.technicianId,
    required this.prevRoute,
  });

  @override
  State<ServiceRegistrationScreen> createState() =>
      _ServiceRegistrationScreenState();
}

class _ServiceRegistrationScreenState extends State<ServiceRegistrationScreen>
    with WidgetsBindingObserver, ServiceRegistrationSuccessDialogDelegate {
  late ServiceRegistrationBloc _bloc;
  @override
  void initState() {
    _bloc = featureLocator.get<ServiceRegistrationBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialServiceRegistrationEvent(
        technicianId: widget.technicianId,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: TitleHeader(
        title: context.registerExpertise,
      ),
      body: Column(
        children: [
          Expanded(child: ServiceRegistrationContent(bloc: _bloc)),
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
            child: BlocSelector<ServiceRegistrationBloc,
                ServiceRegistrationState, List<String>>(
              selector: (state) => state.selectedIds,
              builder: (_, selectedIds) {
                return UIFullFillButton(
                  isEnabled: selectedIds.isNotEmpty,
                  onPressed: () {
                    _bloc.add(UpdateServiceRegistrationEvent(
                      technicianId: widget.technicianId,
                      onSuccess: _onRegisterServiceSuccess,
                      onFailure: _onRegisterServiceFailure,
                    ));
                  },
                  backgroundColor: UIColors.primary,
                  isFullWidth: true,
                  child: UIText(
                    title: context.completeRegistration,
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
    if (widget.prevRoute == '/sign-in') {
      context.router.replaceAll([
        const MainRoute(),
      ]);
      return;
    }

    ServiceRegistrationSuccessDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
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
