class BaseBlocState {
  final bool isInitialLoading;
  final bool isLoading;
  final String? errorMessage;

  BaseBlocState({
    this.isInitialLoading = false,
    this.isLoading = false,
    this.errorMessage,
  });
}
