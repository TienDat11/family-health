part of 'commission_policy_bloc.dart';

abstract class CommissionPolicyEvent extends BaseEvent {
  CommissionPolicyEvent();
}

class LoadCommissionPolicyEvent extends CommissionPolicyEvent {}
