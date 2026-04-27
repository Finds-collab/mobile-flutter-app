// Repository implementation for find_ai
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/features/find_ai/data/data_sources/index.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/blog_content_response/blog_content_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/blog_posts_response/blog_posts_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/finds_ai_image_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/my_finds_response/my_finds_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/saved_items_response/saved_items_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/stylists_response/stylists_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/trending_feed_response/trending_feed_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class FindAiRepository implements FindsAiRemoteDataSource {
  FindAiRepository(this.remoteDataSource);

  final FindsAiRemoteDataSource remoteDataSource;
  @override
  Future<ApiResult<FindsAiImageResponse>> find(String imagePath) =>
      remoteDataSource.find(imagePath);

  @override
  Future<ApiResult<BlogContentResponse>> getBlogContent(String slur) =>
      remoteDataSource.getBlogContent(slur);

  @override
  Future<ApiResult<BlogPostsResponse>> getBlogs({
    int page = 1,
    int limit = 10,
  }) =>
      remoteDataSource.getBlogs(page: page, limit: limit);

  @override
  Future<ApiResult<MyFindsResponse>> getMyFinds() =>
      remoteDataSource.getMyFinds();

  @override
  Future<ApiResult<SavedItemsResponse>> getSavedItems() =>
      remoteDataSource.getSavedItems();

  @override
  Future<ApiResult<TrendingFeedResponse>> getTrendingItemsFeed() =>
      remoteDataSource.getTrendingItemsFeed();

  @override
  Future<ApiResult<bool>> saveItem({
    required String scanId,
    required String clothingId,
  }) =>
      remoteDataSource.saveItem(scanId: scanId, clothingId: clothingId);

  @override
  Future<ApiResult<bool>> followStylist(String id) =>
      remoteDataSource.followStylist(id);
  @override
  Future<ApiResult<StylistsResponse>> getStylists() =>
      remoteDataSource.getStylists();

  @override
  Future<ApiResult<bool>> unFollowStylist(String id) =>
      remoteDataSource.unFollowStylist(id);

  @override
  Future<ApiResult<bool>> submitFeedback({
    required String email,
    required String name,
    required String message,
  }) =>
      remoteDataSource.submitFeedback(
        email: email,
        name: name,
        message: message,
      );
}
