part of 'fh_wallet_bloc.dart';

class FhWalletEvent extends BaseEvent {}

class InitialFhWalletEvent extends FhWalletEvent {
  InitialFhWalletEvent();
}

class UpdateFhWalletEvent extends FhWalletEvent {
  FhWalletEntity? entity;

  UpdateFhWalletEvent({required this.entity});
}
