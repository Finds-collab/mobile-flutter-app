import 'dart:async';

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
import 'package:flutter_boilerplate/core/presentation/widgets/dialogs.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/keyboard_dismisser.dart';
import 'package:flutter_boilerplate/core/utils/app_helper.dart';
import 'package:flutter_boilerplate/core/utils/base/base_stateless_page.dart';
import 'package:flutter_boilerplate/features/authentication/presentation/cubit/authentication_cubit.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:formz/formz.dart';

@RoutePage()
class CreatePasswordScreen extends BaseStatelessPage<AuthenticationCubit>
    implements AutoRouteWrapper {
  const CreatePasswordScreen(this.email, {super.key});

  final String email;

  @override
  Widget buildPage(BuildContext context) {
    final cubit = context.watch<AuthenticationCubit>();
    return BlocListener<AuthenticationCubit, AuthenticationState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) async {
        final router = context.router;
        if (state.status.isSuccess) {
          await AppHelper.showAppDialog<dynamic>(
            context,
            const OnSuccessDialogContent(
              subtext: 'Your password is updated',
            ),
          );
          unawaited(router.pushAndPopUntil(
            const AuthenticationRoute(),
            predicate: (_) => false,
          ),);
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
                  text: 'Create new password',
                  textAlign: TextAlign.center,
                  size: 24,
                  color: AppColors.blackShade1,
                  fontWeight: FontWeight.bold,
                ),
                52.verticalSpace,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16).dg,
                  child: const AppText(
                    text: 'Choose a new, secure password to sign in',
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
                              horizontal: 16, vertical: 24,)
                          .dg,
                      child: Column(
                        children: [
                          35.verticalSpace,
                          CustomTextField(
                            hint: 'New Password',
                            prefixIcon: Assets.images.svg.lock
                                .svg(width: 24.w, height: 24.w),
                            obscure: !cubit.state.showPassword,
                            onChanged: cubit.passwordChanged,
                            isError: cubit.state.password.isNotValid,
                            inputType: TextInputType.visiblePassword,
                            descriptionText:
                                cubit.state.password.displayError?.message,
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
                          CustomTextField(
                            hint: 'Confirm password',
                            prefixIcon: Assets.images.svg.lock
                                .svg(width: 24.w, height: 24.h),
                            obscure: !cubit.state.showPassword,
                            onChanged: cubit.confirmPasswordChanged,
                            isError: cubit.state.confirmPassword.isNotValid,
                            inputType: TextInputType.visiblePassword,
                            descriptionText: cubit
                                .state.confirmPassword.displayError?.message,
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
                          CustomButton(
                            isLoading: cubit.state.status.isInProgress,
                            title: 'Submit',
                            onPressed: Formz.validate([
                              cubit.state.password,
                              cubit.state.confirmPassword,
                            ])
                                ? () => cubit.createPassword(email)
                                : null,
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
