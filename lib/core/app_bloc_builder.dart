import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef AppBlocWidgetBuilder<S> = Widget Function(
  BuildContext context,
  S state,
);

class AppBlocBuilder<B extends Bloc, S> extends StatelessWidget {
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
      child: BlocBuilder(
        bloc: bloc,
        builder: (context, state) => builder(context, state),
      ),
    );
  }
}
