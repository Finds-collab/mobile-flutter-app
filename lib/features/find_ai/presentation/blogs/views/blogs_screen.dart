import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/main_screen.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.gr.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/blog_posts_response/item.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/blogs/cubit/blogs_cubit.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

@RoutePage()
class BlogsScreen extends StatelessWidget {
  const BlogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<BlogsCubit>()..fetchBlogs(),
      child: const _View(),
    );
  }
}

class _View extends StatelessWidget {
  const _View();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BlogsCubit, BlogsState>(
      builder: (context, state) {
        return switch (state) {
          Loading() => const Center(
              child: CircularProgressIndicator(),
            ),
          Error() => Center(
              child: buildEmptyWidget(),
            ),
          Data(blogPostsResponse: final blogPostsResponse) =>
            (blogPostsResponse.items ?? []).isEmpty
                ? Center(
                    child: buildEmptyWidget(),
                  )
                : RefreshIndicator(
                    onRefresh: () => context.read<BlogsCubit>().fetchBlogs(),
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        final post = blogPostsResponse.items![index];
                        if (index.isEven && index > 1) {
                          return GestureDetector(
                            onTap: () {
                              context.router.push(
                                BlogContentRoute(blogSlug: post.slug!),
                              );

                              MainScreenState.of(context)
                                  .addToNavigationStack(DrawerItem.blogs);
                            },
                            child: BlogCardTypeB(post: post),
                          );
                        }
                        return GestureDetector(
                          onTap: () {
                            MainScreenState.of(context)
                                .addToNavigationStack(DrawerItem.blogs);
                            context.router
                                .push(BlogContentRoute(blogSlug: post.slug!));
                          },
                          child: BlogCardTypeA(post: post),
                        );
                      },
                      separatorBuilder: (context, index) => const Divider(),
                      itemCount: blogPostsResponse.items!.length,
                    ),
                  ),
          Initial() => const SizedBox(),
          BlogContent() => const SizedBox(),
        };
      },
    );
  }

  EmptyStateWidget buildEmptyWidget() {
    return const EmptyStateWidget(
      title: 'There are no blog posts',
      subtitle: 'Please check back later',
      showAddButtton: false,
    );
  }
}

class BlogCardTypeA extends StatelessWidget {
  const BlogCardTypeA({
    required this.post, super.key,
  });

  final Item post;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  20.verticalSpace,
                  AppText(
                    text: post.title ?? '',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Assets.images.svg.date.svg(),
                      2.horizontalSpace,
                      AppText(
                        text: post.date != null
                            ? DateFormat.yMMMEd().format(post.date!)
                            : 'N/A',
                        color: AppColors.grey2,
                        size: 12,
                      ),
                      8.horizontalSpace,
                      Assets.images.svg.blogReads.svg(),
                      2.horizontalSpace,
                      AppText(
                        text: post.likes?.toString() ?? '',
                        color: AppColors.grey2,
                        size: 12,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            12.horizontalSpace,
            Container(
              width: 137.w,
              height: 110.w,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(8),
                image: post.coverImageUrl != null
                    ? DecorationImage(
                        image: CachedNetworkImageProvider(post.coverImageUrl!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BlogCardTypeB extends StatelessWidget {
  const BlogCardTypeB({
    required this.post, super.key,
  });

  final Item post;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 234.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              image: post.coverImageUrl != null
                  ? DecorationImage(
                      image: CachedNetworkImageProvider(post.coverImageUrl!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
          ),
          12.verticalSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(text: post.title ?? ''),
                12.verticalSpace,
                Row(
                  children: [
                    Assets.images.svg.date.svg(),
                    2.horizontalSpace,
                    AppText(
                      text: post.date != null
                          ? DateFormat.yMMMEd().format(post.date!)
                          : 'N/A',
                      color: AppColors.grey2,
                      size: 12,
                    ),
                    8.horizontalSpace,
                    Assets.images.svg.blogReads.svg(),
                    2.horizontalSpace,
                    AppText(
                      text: post.likes?.toString() ?? '',
                      color: AppColors.grey2,
                      size: 12,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
