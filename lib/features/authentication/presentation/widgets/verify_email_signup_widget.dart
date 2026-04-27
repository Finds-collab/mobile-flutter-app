import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/buttons/custom_button.dart';
import 'package:flutter_boilerplate/features/authentication/presentation/cubit/authentication_cubit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:formz/formz.dart';
import 'package:pinput/pinput.dart';

class VerifyEmailSignupWidget extends StatelessWidget {
  const VerifyEmailSignupWidget({
    required this.email,
    super.key,
  });
  final String email;

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<AuthenticationCubit>();
    return SizedBox(
      width: double.infinity,
      child: Stack(
        alignment: AlignmentDirectional.topCenter,
        children: [
          // inserted widget
          Padding(
            padding: const EdgeInsets.all(24).dg,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                15.verticalSpace,

                const AppText(
                  text: 'Verify your email',
                  textAlign: TextAlign.center,
                  size: 24,
                  color: AppColors.blackShade1,
                  fontWeight: FontWeight.bold,
                ),
                9.verticalSpace,

                const AppText(
                  text: 'Enter 4 digit code we sent to',
                  size: 14,
                  textAlign: TextAlign.center,
                  color: AppColors.darkTaupe,
                ),
                9.verticalSpace,
                AppText(
                  text: cubit.state.email.value,
                  size: 14,
                  textAlign: TextAlign.center,
                  color: AppColors.blackShade1,
                  fontWeight: FontWeight.w600,
                ),
                12.verticalSpace,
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
                      border: Border.all(color: AppColors.grey3, width: 2.w),
                      borderRadius: BorderRadius.circular(16).r,
                    ),
                  ),
                  onCompleted: cubit.otpChanged,
                  separatorBuilder: (index) => 16.horizontalSpace,
                ),

                15.verticalSpace,

                // button
                CustomButton(
                  isLoading: cubit.state.status.isInProgress,
                  onPressed: Formz.validate([cubit.state.otp])
                      ? cubit.verifySignup
                      : null,
                  title: 'Verify',
                ),
                12.verticalSpace,
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    cubit.resendOtp();
                  },
                  child: const AppText(
                    text: 'Resend OTP',
                    size: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
