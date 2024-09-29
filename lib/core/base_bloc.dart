import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseBloc<BaseEvent, BaseBlocState>
    extends Bloc<BaseEvent, BaseBlocState>
    implements StateStreamable<BaseBlocState> {
  BaseBloc(super.initialState);
}
