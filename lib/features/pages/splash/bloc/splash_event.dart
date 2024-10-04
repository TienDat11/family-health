part of 'splash_bloc.dart';

class SplashEvent extends BaseEvent {}

class SplashInitialEvent extends SplashEvent {
  final VoidCallback? onInitialSuccess;
  SplashInitialEvent({
    this.onInitialSuccess,
  });
}
