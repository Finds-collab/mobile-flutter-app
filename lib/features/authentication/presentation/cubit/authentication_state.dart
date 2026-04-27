part of 'authentication_cubit.dart';

class AuthenticationState extends BaseState {
  AuthenticationState._({
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.name,
    required this.otp,
    required this.pageIndex,
    required this.showPassword,
    required this.status,
    required this.forgotPasswordStage,
    required this.signupStage,
    super.exception,
    super.isLoading,
  });

  factory AuthenticationState.initial() {
    return AuthenticationState._(
      email: const EmailInput.pure(),
      password: const PasswordInput.pure(pinLenght: 8),
      confirmPassword:
          const ConfirmPasswordInput.pure(PasswordInput.pure(pinLenght: 8)),
      name: const StringInput.pure(),
      otp: const OtpInput.pure(),
      pageIndex: 0,
      showPassword: false,
      status: FormzSubmissionStatus.initial,
      forgotPasswordStage: ForgotPasswordStage.email,
      signupStage: SignupStage.email,
    );
  }
  final EmailInput email;
  final PasswordInput password;
  final ConfirmPasswordInput confirmPassword;
  final StringInput name;
  final OtpInput otp;
  final FormzSubmissionStatus status;
  final int pageIndex; // 0 - Sign In, 1 - Sign Up,
  final bool showPassword;
  final ForgotPasswordStage forgotPasswordStage;
  final SignupStage signupStage;

  bool get canSignup => Formz.validate([name, email, password]);
  bool get canSigin => Formz.validate([email, password]);

  @override
  AuthenticationState copyWith({
    EmailInput? email,
    PasswordInput? password,
    ConfirmPasswordInput? confirmPassword,
    StringInput? name,
    OtpInput? otp,
    int? pageIndex,
    FormzSubmissionStatus? status,
    ForgotPasswordStage? forgotPasswordStage,
    SignupStage? signupStage,
    bool? showPassword,
    bool? isLoading,
    Exception? exception,
  }) {
    return AuthenticationState._(
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      name: name ?? this.name,
      otp: otp ?? this.otp,
      showPassword: showPassword ?? this.showPassword,
      status: status ?? this.status,
      forgotPasswordStage: forgotPasswordStage ?? this.forgotPasswordStage,
      signupStage: signupStage ?? this.signupStage,
      pageIndex: pageIndex ?? this.pageIndex,
      isLoading: isLoading ?? this.isLoading,
      exception: exception,
    );
  }

  @override
  List<Object?> get props => [
        email,
        password,
        confirmPassword,
        name,
        otp,
        pageIndex,
        status,
        forgotPasswordStage,
        signupStage,
        showPassword,
        isLoading,
        exception,
      ];
}

enum ForgotPasswordStage { email, code, create }

enum SignupStage { email, code, create }
