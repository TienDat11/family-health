import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';

typedef AppBlocWidgetBuilder = Widget Function(
  BuildContext context,
  BaseBlocState state,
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
      child: BlocBuilder<B, BaseBlocState>(
        bloc: bloc,
        builder: (context, state) => builder(context, state),
      ),
    );
  }
}
