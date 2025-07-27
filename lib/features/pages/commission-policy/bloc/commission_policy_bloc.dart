import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/usecases/faq_commission_policy_usecases.dart';

part 'commission_policy_event.dart';
part 'commission_policy_state.dart';

class CommissionPolicyBloc
    extends BaseBloc<CommissionPolicyEvent, CommissionPolicyState> {
  final FaqCommissionPolicyUsecases faqCommissionPolicyUsecases;

  CommissionPolicyBloc({required this.faqCommissionPolicyUsecases})
      : super(CommissionPolicyState.initial()) {
    on<LoadCommissionPolicyEvent>((event, emit) async {
      emit(state.copyWith(
          isInitialLoading: false, isLoading: true, errorMessage: null));
      try {
        final faqList = await faqCommissionPolicyUsecases.exec();
        emit(state.copyWith(isLoading: false, faqList: faqList));
      } catch (e) {
        emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      }
    });
  }
}
