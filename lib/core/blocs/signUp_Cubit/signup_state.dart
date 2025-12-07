class SignUpState {
  final bool isLoading;
  final String? message;

  SignUpState({this.isLoading = false, this.message});

  SignUpState copyWith({bool? isLoading, String? message}) {
    return SignUpState(
      isLoading: isLoading ?? this.isLoading,
      message: message,
    );
  }
}