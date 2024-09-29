import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/app_bloc_builder.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/features/shared/ui_colors.dart';

class BaseView<B extends BaseBloc<BaseEvent, BaseBlocState>>
    extends StatelessWidget {
  final Widget? header;
  final B? bloc;
  final Widget body;

  /// allow check keyboard
  final bool? resizeToAvoidBottomInset;
  final bool safeArea;

  const BaseView({
    super.key,
    this.header,
    required this.body,
    this.resizeToAvoidBottomInset,
    this.safeArea = false,
  }) : bloc = null;

  const BaseView.bloc({
    super.key,
    this.header,
    required this.body,
    this.resizeToAvoidBottomInset,
    this.safeArea = false,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    if (bloc != null) {
      return AppBlocBuilder<B>(
        bloc: bloc!,
        builder: (context, state) {
          final bool isLoading = state.isLoading;
          return Scaffold(
            resizeToAvoidBottomInset: resizeToAvoidBottomInset,
            backgroundColor: UIColors.background,
            // GestureDetector to dismiss keyboard when click outside
            body: Stack(
              children: [
                GestureDetector(
                  // [HitTestBehavior.opaque] Ensures taps are detected on the entire screen
                  behavior: HitTestBehavior.opaque,
                  onTap: () => FocusScope.of(context).unfocus(),
                  child: _getContent(),
                ),
                Visibility(
                  visible: isLoading,
                  child: Container(
                    color: UIColors.black.withOpacity(0.35),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: UIColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: UIColors.background,
      // GestureDetector to dismiss keyboard when click outside
      body: BlocSelector<B, BaseBlocState, bool>(
        selector: (state) => state.isLoading,
        builder: (_, isLoading) {
          return Stack(
            children: [
              GestureDetector(
                // [HitTestBehavior.opaque] Ensures taps are detected on the entire screen
                behavior: HitTestBehavior.opaque,
                onTap: () => FocusScope.of(context).unfocus(),
                child: _getContent(),
              ),
              Visibility(
                child: Container(color: UIColors.white),
                visible: isLoading,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _getContent() {
    if (header == null) {
      if (safeArea) {
        return SafeArea(child: body);
      }
      return body;
    }

    return Column(children: [header!, Expanded(child: body)]);
  }
}
