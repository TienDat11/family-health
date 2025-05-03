import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';

part 'technician_complain_event.dart';
part 'technician_complain_state.dart';

class TechnicianComplainBloc
    extends BaseBloc<TechnicianComplainEvent, TechnicianComplainState> {
  TechnicianComplainBloc() : super(TechnicianComplainState.initialize()) {}
}
