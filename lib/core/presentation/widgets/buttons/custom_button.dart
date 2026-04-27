import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/presentation/theme/theme.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/buttons/animation_button_effect.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.title,
    required this.onPressed,
    super.key,
    this.isLoading = false,
    this.background = AppColors.primaryColor,
    this.textColor = AppColors.grey5,
    this.width = double.infinity,
    this.radius = 30,
    this.icon,
    this.borderColor = AppColors.transparent,
    this.iconIsTrailing = false,
  });
  final Icon? icon;
  final String title;
  final bool isLoading;
  final void Function()? onPressed;
  final Color background;
  final Color borderColor;
  final Color textColor;
  final double width;
  final double radius;
  final bool iconIsTrailing;

  @override
  Widget build(BuildContext context) {
    return AnimationButtonEffect(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          disabledBackgroundColor: background.withOpacity(0.4),
          disabledForegroundColor: textColor.withOpacity(0.8),
          side: BorderSide(
            color:
                borderColor == AppColors.transparent ? background : borderColor,
            width: 2,
          ),
          elevation: 0,
          shadowColor: AppColors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius.r),
          ),
          minimumSize: Size(width.w, 57.h),
          backgroundColor: background,
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                width: 20.sp,
                height: 20.sp,
                child: CircularProgressIndicator(
                  color: background,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon == null || iconIsTrailing)
                    const SizedBox()
                  else
                    Row(
                      children: [
                        icon!,
                        10.horizontalSpace,
                      ],
                    ),
                  Text(
                    title,
                    style: AppTextStyle.body1.copyWith(
                      fontSize: 15.sp,
                      color: textColor,
                      // letterSpacing: -14 * 0.01,
                    ),
                  ),
                  if (icon == null || !iconIsTrailing)
                    const SizedBox()
                  else
                    Row(
                      children: [
                        10.horizontalSpace,
                        icon!,
                      ],
                    ),
                ],
              ),
      ),
    );
  }
}
