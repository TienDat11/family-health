import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';

typedef AppBlocWidgetBuilder = Widget Function(
  BuildContext context,
  bool isLoading,
);

class AppBlocBuilder<B extends BaseBloc<BaseEvent, BaseBlocState>>
    extends StatelessWidget {
  final B bloc;
  final AppBlocWidgetBuilder builder;

  const AppBlocBuilder({
    super.key,
    required this.bloc,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: BlocSelector<B, BaseBlocState, bool>(
        selector: (state) => state.isLoading,
        builder: (context, isLoading) => builder(context, isLoading),
      ),
    );
  }
}
