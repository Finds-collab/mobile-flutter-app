import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.gr.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/buttons/custom_button.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/custom_appbar.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/custom_text_field.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/keyboard_dismisser.dart';
import 'package:flutter_boilerplate/core/utils/base/base_stateless_page.dart';
import 'package:flutter_boilerplate/features/authentication/presentation/cubit/authentication_cubit.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:formz/formz.dart';
import 'package:pinput/pinput.dart';

@RoutePage()
class ForgotPasswordScreen extends BaseStatelessPage<AuthenticationCubit>
    implements AutoRouteWrapper {
  const ForgotPasswordScreen({super.key});

  @override
  Widget buildPage(BuildContext context) {
    final cubit = context.watch<AuthenticationCubit>();
    return BlocListener<AuthenticationCubit, AuthenticationState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status.isSuccess) {
          switch (state.forgotPasswordStage) {
            case ForgotPasswordStage.email:
              // Do nothing;
              break;
            case ForgotPasswordStage.code:
              // Do nothing;
              break;
            case ForgotPasswordStage.create:
              context.pushRoute(CreatePasswordRoute(email: state.email.value));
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
                  text: 'Forgot password?',
                  textAlign: TextAlign.center,
                  size: 24,
                  color: AppColors.blackShade1,
                  fontWeight: FontWeight.bold,
                ),
                9.verticalSpace,
                if (cubit.state.forgotPasswordStage == ForgotPasswordStage.code)
                  Padding(
                    padding: const EdgeInsets.all(16).dg,
                    child: Column(
                      children: [
                        const AppText(
                          text: 'We sent a reset code to',
                          size: 14,
                          textAlign: TextAlign.center,
                          color: AppColors.darkTaupe,
                        ),
                        9.verticalSpace,
                        AppText(
                          text: '{${cubit.state.email.value}}',
                          size: 14,
                          textAlign: TextAlign.center,
                          color: AppColors.blackShade1,
                          fontWeight: FontWeight.w600,
                        ),
                        24.verticalSpace,
                        Pinput(
                          defaultPinTheme: PinTheme(
                            width: 60.w,
                            height: 60.h,
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.grey2),
                              borderRadius: BorderRadius.circular(16).r,
                            ),
                          ),
                          focusedPinTheme: PinTheme(
                            width: 60.w,
                            height: 60.h,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: AppColors.grey3, width: 2.w,),
                              borderRadius: BorderRadius.circular(16).r,
                            ),
                          ),
                          onCompleted: cubit.otpChanged,
                          separatorBuilder: (index) => 16.horizontalSpace,
                        ),
                      ],
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.all(16).dg,
                    child: Column(
                      children: [
                        const AppText(
                          text: 'Enter your email',
                          size: 14,
                          textAlign: TextAlign.center,
                          color: AppColors.darkTaupe,
                        ),
                        52.verticalSpace,
                        CustomTextField(
                          hint: 'johndoe@gmail.com',
                          prefixIcon: Assets.images.svg.main
                              .svg(width: 24.w, height: 24.h),
                          onChanged: cubit.emailChanged,
                          isError: cubit.state.email.isNotValid,
                          descriptionText:
                              cubit.state.email.displayError?.message,
                          inputType: TextInputType.emailAddress,
                        ),
                      ],
                    ),
                  ),
                50.verticalSpace,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16).dg,
                  child: CustomButton(
                    isLoading: cubit.state.status.isInProgress,
                    title: 'Submit',
                    onPressed: Formz.validate([cubit.state.email])
                        ? () {
                            switch (cubit.state.forgotPasswordStage) {
                              case ForgotPasswordStage.email:
                                cubit.forgotPasswordInitiate();
                              case ForgotPasswordStage.code:
                                cubit.forgotPasswordConfirm();
                              case ForgotPasswordStage.create:
                              //Do nothing
                            }
                          }
                        : null,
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
