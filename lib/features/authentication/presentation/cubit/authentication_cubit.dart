import 'package:flutter_boilerplate/core/utils/base/base_cubit.dart';
import 'package:flutter_boilerplate/core/utils/base/base_state.dart';
import 'package:flutter_boilerplate/core/utils/input/input.dart';
import 'package:flutter_boilerplate/features/authentication/data/repositories/index.dart';
import 'package:formz/formz.dart';
import 'package:injectable/injectable.dart';

part 'authentication_state.dart';

@injectable
class AuthenticationCubit extends BaseCubit<AuthenticationState> {
  AuthenticationCubit(this._authenticationRepository)
      : super(AuthenticationState.initial());

  final AuthenticationRepository _authenticationRepository;

  void changePage(int index) {
    emit(state.copyWith(pageIndex: index));
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(showPassword: !state.showPassword));
  }

  void emailChanged(String email) {
    final emailInput = EmailInput.dirty(email);
    emit(state.copyWith(email: emailInput));
  }

  void passwordChanged(String password) {
    final passwordInput =
        PasswordInput.dirty(value: password.trim(), pinLenght: 8);
    emit(
      state.copyWith(
        password: passwordInput,
        confirmPassword: ConfirmPasswordInput.dirty(
          passwordInput,
          state.confirmPassword.value,
        ),
      ),
    );
  }

  void confirmPasswordChanged(String password) {
    final passwordInput =
        ConfirmPasswordInput.dirty(state.password, password.trim());
    emit(state.copyWith(confirmPassword: passwordInput));
  }

  void nameChanged(String name) {
    final nameInput = StringInput.dirty(name);
    emit(state.copyWith(name: nameInput));
  }

  void otpChanged(String otp) {
    final otpInput = OtpInput.dirty(otp);
    emit(state.copyWith(otp: otpInput));
  }

  Future<void> signIn() async {
    await launchApiCall(
      () => _authenticationRepository.login(
        email: state.email.value,
        password: state.password.value,
      ),
      doOnSuccess: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.success,
        ),
      ),
      doOnError: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.failure,
        ),
      ),
      doOnLoading: () => emit(
        state.copyWith(
          status: FormzSubmissionStatus.inProgress,
        ),
      ),
    );
  }

  Future<void> signUp() async {
    await launchApiCall(
      () => _authenticationRepository.signUp(
        fullname: state.name.value,
        email: state.email.value,
        password: state.password.value,
      ),
      doOnSuccess: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.success,
          signupStage: SignupStage.code,
        ),
      ),
      doOnError: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.failure,
        ),
      ),
      doOnLoading: () => emit(
        state.copyWith(
          status: FormzSubmissionStatus.inProgress,
          signupStage: SignupStage.email,
        ),
      ),
    );
  }

  Future<void> resendOtp() async {
    await launchApiCall(
      () => _authenticationRepository.resendSignupVerifyCode(
        email: state.email.value,
      ),
      doOnSuccess: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.success,
          signupStage: SignupStage.code,
        ),
      ),
      doOnError: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.failure,
        ),
      ),
      doOnLoading: () => emit(
        state.copyWith(
          status: FormzSubmissionStatus.inProgress,
          signupStage: SignupStage.email,
        ),
      ),
    );
  }

  Future<void> verifySignup() async {
    await launchApiCall(
      () => _authenticationRepository.verifySignup(
        email: state.email.value,
        code: state.otp.value,
      ),
      doOnSuccess: (p0) => emit(
        state.copyWith(
          signupStage: SignupStage.create,
          status: FormzSubmissionStatus.success,
        ),
      ),
      doOnError: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.failure,
        ),
      ),
      doOnLoading: () => emit(
        state.copyWith(
          status: FormzSubmissionStatus.inProgress,
        ),
      ),
    );
  }

  Future<void> forgotPasswordInitiate() async {
    await launchApiCall(
      () => _authenticationRepository.requestPasswordReset(
        email: state.email.value,
      ),
      doOnSuccess: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.success,
          forgotPasswordStage: ForgotPasswordStage.code,
        ),
      ),
      doOnError: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.failure,
        ),
      ),
      doOnLoading: () => emit(
        state.copyWith(
          status: FormzSubmissionStatus.inProgress,
        ),
      ),
    );
  }

  Future<void> forgotPasswordConfirm() async {
    await launchApiCall(
      () => _authenticationRepository.verifyPasswordReset(
        email: state.email.value,
        code: state.otp.value,
      ),
      doOnSuccess: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.success,
          forgotPasswordStage: ForgotPasswordStage.create,
        ),
      ),
      doOnError: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.failure,
        ),
      ),
      doOnLoading: () => emit(
        state.copyWith(
          status: FormzSubmissionStatus.inProgress,
        ),
      ),
    );
  }

  Future<void> createPassword(String email) async {
    await launchApiCall(
      () => _authenticationRepository.resetPassword(
        email: email,
        password: state.password.value,
        confirmPassword: state.confirmPassword.value,
      ),
      doOnSuccess: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.success,
        ),
      ),
      doOnError: (p0) => emit(
        state.copyWith(
          status: FormzSubmissionStatus.failure,
        ),
      ),
      doOnLoading: () => emit(
        state.copyWith(
          status: FormzSubmissionStatus.inProgress,
        ),
      ),
    );
  }
}
