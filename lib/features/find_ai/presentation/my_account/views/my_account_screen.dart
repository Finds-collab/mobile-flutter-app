import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/cubit/auth_cubit.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class MyAccountScreen extends StatelessWidget {
  const MyAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final fullName = authState.user.fullName;
    final email = authState.user.email;
    final initials = fullName != null
        ? '${fullName.split(' ').first[0]}${fullName.split(' ').last[0]}'
        : '';

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          35.verticalSpace,
          CircleAvatar(
            radius: 35,
            backgroundColor: AppColors.blackShade1,
            child: AppText(
              text: initials,
              color: AppColors.white,
            ),
          ),
          12.verticalSpace,
          AppText(
            text: fullName ?? 'N/A',
            size: 20,
            fontWeight: FontWeight.bold,
          ),
          AppText(text: email ?? 'N/A'),
          25.verticalSpace,
          const Divider(),
          ListTile(
            onTap: () {
              context.read<AuthCubit>().onLogout();
            },
            title: const AppText(
              text: 'Sign out',
              size: 14,
              fontWeight: FontWeight.w600,
            ),
            leading: const Icon(Icons.logout),
          ),
        ],
      ),
    );
  }
}
