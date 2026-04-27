import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/main_screen.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/saved_finds/cubit/saved_finds_cubit.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/scan/screens/product_web_view.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:share_plus/share_plus.dart';

@RoutePage()
class SavedFindsScreen extends StatelessWidget {
  const SavedFindsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SavedFindsCubit>()..fetchSavedFinds(),
      child: const _View(),
    );
  }
}

class _View extends StatelessWidget {
  const _View();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SavedFindsCubit, SavedFindsState>(
      builder: (context, state) {
        return switch (state) {
          Loading() => const Center(
              child: CircularProgressIndicator(),
            ),
          Error() => Center(
              child: buildEmptyWidget(),
            ),
          Data(savedItemsResponse: final savedItemsResponse) =>
            (savedItemsResponse.items ?? []).isEmpty
                ? Center(
                    child: buildEmptyWidget(),
                  )
                : RefreshIndicator(
                    onRefresh: () =>
                        context.read<SavedFindsCubit>().fetchSavedFinds(),
                    child: MasonryGridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 24.h,
                      crossAxisSpacing: 12.w,
                      // padding: EdgeInsets.zero,
                      padding: const EdgeInsets.all(16),
                      itemCount: savedItemsResponse.items!.length,
                      itemBuilder: (context, index) {
                        final data = savedItemsResponse.items![index];
                        return GestureDetector(
                          onTap: () {
                            if (data.link != null) {
                              // launchUrl(Uri.parse(data.link!));
                              context.router.root.pushWidget(
                                ProductWebView(
                                  productUrl: data.link!,
                                ),
                              );
                            }
                          },
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      color: AppColors.grey1,
                                    ),
                                    clipBehavior: Clip.antiAliasWithSaveLayer,
                                    child: CachedNetworkImage(
                                      imageUrl: data.image ?? '',
                                      fit: BoxFit.fill,
                                      placeholder: (context, url) => SizedBox(
                                        height: 150.h,
                                        width: double.infinity,
                                        child: Center(
                                          child: Assets.images.png.findsLogo
                                              .image(width: 80.w),
                                        ),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          SizedBox(
                                        height: 150.h,
                                        width: double.infinity,
                                        child: Center(
                                          child: Assets.images.png.findsLogo
                                              .image(width: 80.w),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Positioned(
                                  //   top: 0,
                                  //   right: 0,
                                  //   child: IconButton(
                                  //     onPressed: () {},
                                  //     icon: const Icon(Icons.favorite_outline),
                                  //   ),
                                  // ),
                                ],
                              ),
                              8.verticalSpace,
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        AppText(
                                          text: data.label ?? '',
                                          size: 10,
                                          maxLines: 1,
                                          color: AppColors.grey2,
                                        ),
                                        3.verticalSpace,
                                        AppText(
                                          text: data.productName ?? '',
                                          color: AppColors.black,
                                        ),
                                        2.verticalSpace,
                                        AppText(
                                          text: data.sellerName ?? '',
                                          size: 10,
                                          maxLines: 1,
                                          color: AppColors.darkTaupe,
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      if (data.link != null) {
                                        SharePlus.instance.share(
                                          ShareParams(
                                            uri: Uri.parse(data.link!),
                                          ),
                                        );
                                      }
                                    },
                                    child: Assets.images.svg.share.svg(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
          Initial() => const SizedBox(),
        };
      },
    );
  }

  EmptyStateWidget buildEmptyWidget() {
    return const EmptyStateWidget(
      title: 'No saves yet…',
      subtitle: 'Save an item, and come back here.',
      showAddButtton: false,
    );
  }
}
