import 'package:auto_route/auto_route.dart';
import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/presentation/main_screen.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/my_finds/cubit/my_finds_cubit.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/scan/screens/product_web_view.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class MyFindsScreen extends StatelessWidget {
  const MyFindsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyFindsCubit, MyFindsState>(
      builder: (context, state) {
        return switch (state) {
          Loading() => const Center(
              child: CircularProgressIndicator(),
            ),
          Error() => Center(
              child: buildEmptyWidget(),
            ),
          Data(myFindsResponse: final myFindsResponse) =>
            (myFindsResponse.items ?? []).isEmpty
                ? Center(
                    child: buildEmptyWidget(),
                  )
                : RefreshIndicator(
                    onRefresh: () =>
                        context.read<MyFindsCubit>().fetchMyFinds(),
                    child: MasonryGridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 24.h,
                      crossAxisSpacing: 12.w,
                      // padding: EdgeInsets.zero,
                      padding: const EdgeInsets.all(16),
                      itemCount: myFindsResponse.items!.length,
                      itemBuilder: (context, index) {
                        final data = myFindsResponse.items![index];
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
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child: IconButton(
                                      onPressed: () {
                                        final scanId = data.scanId;
                                        final clothingId = data.clothingId;
                                        if (scanId == null ||
                                            scanId.isEmpty ||
                                            clothingId == null ||
                                            clothingId.isEmpty) {
                                          unawaited(
                                            Fluttertoast.showToast(
                                              msg:
                                                  'Could not save this item',
                                              toastLength: Toast.LENGTH_SHORT,
                                              gravity: ToastGravity.BOTTOM,
                                              textColor: Colors.white,
                                            ),
                                          );
                                          return;
                                        }
                                        context.read<MyFindsCubit>().saveItem(
                                              scanId: scanId,
                                              clothingId: clothingId,
                                            );
                                      },
                                      icon: const Icon(Icons.favorite_outline),
                                    ),
                                  ),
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
      title: 'Welcome!',
      subtitle: 'Upload or take a photo to search items',
    );
  }
}
