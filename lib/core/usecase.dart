abstract class UseCase<T> {
  Future<T> exec();
}

abstract class UseCaseParams<T, P> extends UseCase<T> {
  void setParams(P params);
}

abstract class StatelessUseCase<T, P> {
  Future<T> exec(P params);
}
