import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/main_screen.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/blogs/cubit/blogs_cubit.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

@RoutePage()
class BlogContentScreen extends StatelessWidget {
  const BlogContentScreen({required this.blogSlug, super.key});

  final String blogSlug;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<BlogsCubit>()..fetchBlogContent(blogSlug),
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
          BlogContent(blogContentResponse: final post) => post.bodyHtml == null
              ? Center(
                  child: buildEmptyWidget(),
                )
              : RefreshIndicator(
                  onRefresh: () => context.read<BlogsCubit>().fetchBlogs(),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(text: post.title ?? ''),
                              12.verticalSpace,
                              Row(
                                children: [
                                  Assets.images.svg.date.svg(),
                                  2.horizontalSpace,
                                  AppText(
                                    text: post.publishedAt != null
                                        ? DateFormat.yMMMEd()
                                            .format(post.publishedAt!)
                                        : 'N/A',
                                    color: AppColors.grey2,
                                    size: 12,
                                  ),
                                  8.horizontalSpace,
                                  Assets.images.svg.blogReads.svg(),
                                  2.horizontalSpace,
                                  AppText(
                                    text: post.stats?.toString() ?? '',
                                    color: AppColors.grey2,
                                    size: 12,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          12.verticalSpace,
                          Container(
                            width: double.infinity,
                            height: 234.w,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              image: post.coverImageUrl != null
                                  ? DecorationImage(
                                      image: CachedNetworkImageProvider(
                                          post.coverImageUrl!,),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                          ),
                          12.verticalSpace,
                          Html(data: post.bodyHtml),
                        ],
                      ),
                    ),
                  ),),
          Initial() => const SizedBox(),
          Data() => const SizedBox(),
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
