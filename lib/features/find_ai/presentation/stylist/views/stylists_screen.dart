import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/main_screen.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/stylist/cubit/stylists_cubit.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

@RoutePage()
class StylistsScreen extends StatelessWidget {
  const StylistsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<StylistsCubit>()..fetchStylists(),
      child: const _View(),
    );
  }
}

class _View extends StatelessWidget {
  const _View();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StylistsCubit>();
    return BlocBuilder<StylistsCubit, StylistsState>(
      builder: (context, state) {
        return switch (state) {
          Loading() => const Center(
              child: CircularProgressIndicator(),
            ),
          Error() => Center(
              child: buildEmptyWidget(),
            ),
          Data(stylistsResponse: final stylistsResponse) =>
            (stylistsResponse.items ?? []).isEmpty
                ? Center(
                    child: buildEmptyWidget(),
                  )
                : RefreshIndicator(
                    onRefresh: () =>
                        context.read<StylistsCubit>().fetchStylists(),
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        final stylist = stylistsResponse.items![index];
                        return Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 35,
                                    foregroundImage: stylist.avatarUrl != null
                                        ? CachedNetworkImageProvider(
                                            stylist.avatarUrl!,
                                          )
                                        : null,
                                  ),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {
                                      if (stylist.isFollowing != null &&
                                          stylist.isFollowing!) {
                                        cubit.unFollowStylist(stylist.id!);
                                      } else {
                                        cubit.followStylist(stylist.id!);
                                      }
                                    },
                                    style: TextButton.styleFrom(
                                      backgroundColor: AppColors.blackShade1,
                                      foregroundColor: Colors.white,
                                      textStyle: GoogleFonts.bioRhyme(
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                      ),
                                      minimumSize: const Size(76, 40),
                                    ),
                                    child: stylist.isFollowing != null &&
                                            stylist.isFollowing!
                                        ? const Text('Unfollow')
                                        : const Text('Follow'),
                                  ),
                                  8.horizontalSpace,
                                  OutlinedButton(
                                    onPressed: () {},
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: AppColors.white,
                                      foregroundColor: AppColors.blackShade1,
                                      textStyle: GoogleFonts.bioRhyme(
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20.r),
                                      ),
                                      minimumSize: const Size(76, 40),
                                    ),
                                    child: const Text('View'),
                                  ),
                                ],
                              ),
                              12.verticalSpace,
                              AppText(
                                text: stylist.name ?? '',
                                size: 24,
                                style: GoogleFonts.bioRhyme(),
                                fontWeight: FontWeight.w500,
                              ),
                              AppText(
                                text: '${stylist.followersCount} Followers',
                                size: 12,
                                style: GoogleFonts.bioRhyme(),
                              ),
                              12.verticalSpace,
                              AppText(
                                text: stylist.rawBio ?? '',
                                size: 14,
                                style: GoogleFonts.bioRhyme(),
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Divider(
                        endIndent: 16,
                        indent: 16,
                      ),
                      itemCount: stylistsResponse.items!.length,
                    ),
                  ),
          Initial() => const SizedBox(),
        };
      },
    );
  }

  EmptyStateWidget buildEmptyWidget() {
    return const EmptyStateWidget(
      title: 'There are no stylists available',
      subtitle: 'Please check back later',
      showAddButtton: false,
    );
  }
}
