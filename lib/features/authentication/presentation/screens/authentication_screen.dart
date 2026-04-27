import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/cubit/auth_cubit.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.gr.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/buttons/buttons.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/custom_appbar.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/custom_text_field.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/dialogs.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/keyboard_dismisser.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/toggle_tab/toggle_tab.dart';
import 'package:flutter_boilerplate/core/utils/base/base_stateless_page.dart';
import 'package:flutter_boilerplate/core/utils/utils.dart';
import 'package:flutter_boilerplate/features/authentication/presentation/cubit/authentication_cubit.dart';
import 'package:flutter_boilerplate/features/authentication/presentation/widgets/verify_email_signup_widget.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:formz/formz.dart';
import 'package:google_fonts/google_fonts.dart';

@RoutePage()
class AuthenticationScreen extends BaseStatelessPage<AuthenticationCubit>
    implements AutoRouteWrapper {
  const AuthenticationScreen({super.key});

  @override
  Widget buildPage(BuildContext context) {
    final cubit = context.watch<AuthenticationCubit>();
    return BlocListener<AuthenticationCubit, AuthenticationState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) async {
        final authCubit = context.read<AuthCubit>();
        if (state.status.isSuccess && state.pageIndex == 0) {
          authCubit.onLogin();
          return;
        }

        if (state.status.isSuccess) {
          if (state.signupStage == SignupStage.create) {
            await AppHelper.showAppDialog<dynamic>(
              context,
              const OnSuccessDialogContent(
                subtext: 'Your account has been created',
              ),
              barrierDismissible: true,
            );
            authCubit.onLogin();
            return;
          }

          if (state.signupStage == SignupStage.code) {
            // Show verify email
            unawaited(
              AppHelper.showAppDialog<void>(
                context,
                BlocProvider.value(
                  value: context.read<AuthenticationCubit>(),
                  child: VerifyEmailSignupWidget(
                    email: state.email.value,
                  ),
                ),
                barrierDismissible: true,
              ),
            );
          }
        }
      },
      child: IgnorePointer(
        ignoring: cubit.state.status.isInProgress,
        child: KeyboardDismisser(
          child: Scaffold(
            appBar: CustomAppBar(),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AppText(
                  text: 'Welcome!',
                  textAlign: TextAlign.center,
                  size: 24,
                  color: AppColors.blackShade1,
                  fontWeight: FontWeight.bold,
                ),
                52.verticalSpace,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: AppText(
                    text: cubit.state.pageIndex == 0
                        ? 'Sign in or Sign up to start searching...'
                        : 'Sign up to start searching... ',
                    size: 14,
                    textAlign: TextAlign.center,
                    color: AppColors.darkTaupe,
                  ),
                ),
                22.verticalSpace,
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      color: AppColors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 24,
                      ).dg,
                      child: Column(
                        children: [
                          25.verticalSpace,
                          ToggleTab(
                            width: double.infinity, // width in percent
                            borderRadius: 30.r,
                            height: 50.h,
                            selectedIndex: cubit.state.pageIndex,
                            selectedBackgroundColors: const [
                              Colors.white,
                            ],
                            unSelectedBackgroundColors: const [
                              Color(0xffFDFAF8),
                            ],
                            selectedTextStyle: GoogleFonts.bioRhyme(
                              color: AppColors.black,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                            ),
                            unSelectedTextStyle: GoogleFonts.bioRhyme(
                              color: AppColors.darkTaupe,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            dataTabs: [
                              DataTab(title: 'Login'),
                              DataTab(title: 'Create account'),
                            ],
                            selectedLabelIndex: (index) {
                              cubit.changePage(index);
                            },

                            isScroll: false,
                          ),
                          50.verticalSpace,
                          IndexedStack(
                            index: cubit.state.pageIndex,
                            children: const [_SignInView(), _SignUpView()],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthenticationCubit>(),
      child: this,
    );
  }
}

class _SignInView extends StatelessWidget {
  const _SignInView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<AuthenticationCubit>();

    return Column(
      children: [
        CustomTextField(
          hint: 'johndoe@gmail.com',
          prefixIcon: Assets.images.svg.main.svg(width: 24.w, height: 24.h),
          onChanged: cubit.emailChanged,
          isError: cubit.state.email.isNotValid,
          descriptionText: cubit.state.email.displayError?.message,
          inputType: TextInputType.emailAddress,
        ),
        16.verticalSpace,
        CustomTextField(
          hint: 'P@55w0rdfinD!%',
          prefixIcon: Assets.images.svg.lock.svg(width: 24.w, height: 24.h),
          obscure: !cubit.state.showPassword,
          onChanged: cubit.passwordChanged,
          isError: cubit.state.password.isNotValid,
          inputType: TextInputType.visiblePassword,
          descriptionText: cubit.state.password.displayError?.message,
          suffixIcon: IconButton(
            onPressed: cubit.togglePasswordVisibility,
            icon: Icon(
              !cubit.state.showPassword
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: AppColors.black,
            ),
          ),
        ),
        16.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(),
            GestureDetector(
              onTap: () {
                context.router.push(const ForgotPasswordRoute());
              },
              child: const AppText(
                text: 'Forgot password',
                size: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        16.verticalSpace,
        CustomButton(
          isLoading: cubit.state.status.isInProgress,
          title: 'Login',
          onPressed: cubit.state.canSigin ? cubit.signIn : null,
        ),
      ],
    );
  }
}

class _SignUpView extends StatelessWidget {
  const _SignUpView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<AuthenticationCubit>();
    return Column(
      children: [
        CustomTextField(
          hint: 'John Doe',
          prefixIcon: SizedBox(width: 24.w, height: 24.h),
          onChanged: cubit.nameChanged,
          isError: cubit.state.name.isNotValid,
          descriptionText: cubit.state.name.displayError?.message,
        ),
        16.verticalSpace,
        CustomTextField(
          hint: 'johndoe@gmail.com',
          prefixIcon: Assets.images.svg.main.svg(width: 24.w, height: 24.h),
          onChanged: cubit.emailChanged,
          isError: cubit.state.email.isNotValid,
          descriptionText: cubit.state.email.displayError?.message,
        ),
        16.verticalSpace,
        CustomTextField(
          hint: 'P@55w0rdfinD!%',
          prefixIcon: Assets.images.svg.lock.svg(width: 24.w, height: 24.h),
          obscure: !cubit.state.showPassword,
          onChanged: cubit.passwordChanged,
          isError: cubit.state.password.isNotValid,
          descriptionText: cubit.state.password.displayError?.message,
          suffixIcon: IconButton(
            onPressed: cubit.togglePasswordVisibility,
            icon: Icon(
              !cubit.state.showPassword
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: AppColors.black,
            ),
          ),
        ),
        24.verticalSpace,
        CustomButton(
          isLoading: cubit.state.status.isInProgress,
          title: 'Create account',
          onPressed: cubit.state.canSignup ? cubit.signUp : null,
        ),
      ],
    );
  }
}
