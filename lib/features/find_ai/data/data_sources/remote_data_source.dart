// Remote data operations for find_ai
import 'package:dio/dio.dart';
import 'package:flutter_boilerplate/core/data/datasources/base_remote_source.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/core/network/http_service.dart';
import 'package:flutter_boilerplate/core/utils/environment/environment.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/blog_content_response/blog_content_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/blog_posts_response/blog_posts_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/finds_ai_image_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/my_finds_response/my_finds_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/saved_items_response/saved_items_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/stylists_response/stylists_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/trending_feed_response/trending_feed_response.dart';
import 'package:injectable/injectable.dart' hide Environment;

// ignore: one_member_abstracts
abstract class FindsAiRemoteDataSource {
  Future<ApiResult<FindsAiImageResponse>> find(String imagePath);
  Future<ApiResult<bool>> saveItem({
    required String scanId,
    required String clothingId,
  });
  Future<ApiResult<MyFindsResponse>> getMyFinds();
  Future<ApiResult<SavedItemsResponse>> getSavedItems();
  Future<ApiResult<TrendingFeedResponse>> getTrendingItemsFeed();
  Future<ApiResult<BlogPostsResponse>> getBlogs({int page = 1, int limit = 10});
  Future<ApiResult<BlogContentResponse>> getBlogContent(String slur);
  Future<ApiResult<StylistsResponse>> getStylists();
  Future<ApiResult<bool>> followStylist(String id);
  Future<ApiResult<bool>> unFollowStylist(String id);
  Future<ApiResult<bool>> submitFeedback({
    required String email,
    required String name,
    required String message,
  });
}

class FindsAiEndpoints {
  static String get _prefix => Environment().config.apiPathPrefix;
  static String get scanPhoto => '$_prefix/analyse/scan-photo';
  static String get saveItem => '$_prefix/analyse/save-item';
  static String get getSavedItems => '$_prefix/analyse/saved-items';
  static String get getTrendingItemsFeed => '$_prefix/analyse/trending-feed';
  static String get getMyFinds => '$_prefix/analyse/my-finds';
  static String get blogs => '$_prefix/user/blogs';
  static String get stylists => '$_prefix/user/stylists';
  static String get submitFeedback => '$_prefix/feedback/submit';
}

@Injectable(as: FindsAiRemoteDataSource)
class FindsAiRemoteDataSourceImpl extends BaseRemoteSource
    implements FindsAiRemoteDataSource {
  @override
  Future<ApiResult<FindsAiImageResponse>> find(String imagePath) {
    return run(() async {
      final client = getIt<HttpService>().client(isFormDataRequest: true);
      final formData =
          FormData.fromMap({'image': await MultipartFile.fromFile(imagePath)});
      final response = await client.post<Map<String, dynamic>>(
        FindsAiEndpoints.scanPhoto,
        data: formData,
      );
      final normalizedPayload = _normalizeScanPayload(response.data ?? const {});
      return ApiResult.success(
        data: FindsAiImageResponse.fromJson(normalizedPayload),
      );
    });
  }

  @override
  Future<ApiResult<BlogContentResponse>> getBlogContent(String slur) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.get<Map<String, dynamic>>(
        '${FindsAiEndpoints.blogs}/$slur',
        // queryParameters: {'slur': slur},
      );
      return ApiResult.success(
        data: BlogContentResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<BlogPostsResponse>> getBlogs({
    int page = 1,
    int limit = 10,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.get<Map<String, dynamic>>(
        FindsAiEndpoints.blogs,
        queryParameters: {'page': page, 'limit': limit},
      );
      return ApiResult.success(
        data: BlogPostsResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<MyFindsResponse>> getMyFinds() {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.get<Map<String, dynamic>>(
        FindsAiEndpoints.getMyFinds,
      );
      final normalizedPayload = _normalizeItemsPayload(
        payload: response.data ?? const {},
        includeCursor: true,
      );
      return ApiResult.success(
        data: MyFindsResponse.fromJson(normalizedPayload),
      );
    });
  }

  @override
  Future<ApiResult<SavedItemsResponse>> getSavedItems() {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.get<Map<String, dynamic>>(
        FindsAiEndpoints.getSavedItems,
      );
      final normalizedPayload = _normalizeItemsPayload(
        payload: response.data ?? const {},
        includeCursor: false,
      );
      return ApiResult.success(
        data: SavedItemsResponse.fromJson(normalizedPayload),
      );
    });
  }

  @override
  Future<ApiResult<TrendingFeedResponse>> getTrendingItemsFeed() {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.get<Map<String, dynamic>>(
        FindsAiEndpoints.getTrendingItemsFeed,
      );
      return ApiResult.success(
        data: TrendingFeedResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<bool>> saveItem(
      {required String scanId, required String clothingId,}) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        FindsAiEndpoints.saveItem,
        data: {
          'scanId': scanId,
          'clothingId': clothingId,
        },
      );
      return ApiResult.success(
        data: response.data?['success'] as bool? ?? false,
      );
    });
  }

  @override
  Future<ApiResult<bool>> followStylist(String id) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.put<Map<String, dynamic>>(
        '${FindsAiEndpoints.stylists}/$id/follow',
      );
      return ApiResult.success(
        data: response.data?['success'] as bool? ?? false,
      );
    });
  }

  @override
  Future<ApiResult<StylistsResponse>> getStylists() {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.get<Map<String, dynamic>>(
        FindsAiEndpoints.stylists,
      );
      return ApiResult.success(
        data: StylistsResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<bool>> unFollowStylist(String id) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.put<Map<String, dynamic>>(
        '${FindsAiEndpoints.stylists}/$id/follow',
      );
      return ApiResult.success(
        data: response.data?['success'] as bool? ?? false,
      );
    });
  }

  @override
  Future<ApiResult<bool>> submitFeedback({
    required String email,
    required String name,
    required String message,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        FindsAiEndpoints.submitFeedback,
        data: {
          'email': email,
          'name': name,
          'message': message,
        },
      );
      return ApiResult.success(
        data: response.data?['success'] as bool? ?? false,
      );
    });
  }

  Map<String, dynamic> _normalizeScanPayload(Map<String, dynamic> payload) {
    final rawClothes = payload['clothes'];
    final clothes = rawClothes is List ? rawClothes : <dynamic>[];

    final normalizedClothes = <Map<String, dynamic>>[];
    for (var i = 0; i < clothes.length; i++) {
      final cloth = clothes[i] as Map<String, dynamic>? ?? const {};
      final normalizedLabel = _asString(cloth['label'])?.replaceAll(' ', '_');
      final clothId =
          _asString(cloth['id']) ??
          _asString(cloth['clothingId']) ??
          (normalizedLabel != null ? '${normalizedLabel}_$i' : 'cloth_$i');
      final productsRaw = cloth['products'];
      final products = productsRaw is List ? productsRaw : <dynamic>[];
      normalizedClothes.add({
        ...cloth,
        'id': clothId,
        'products': products.map(_normalizeProduct).toList(),
        'points': _normalizePoints(cloth['points']),
        'labelPosition': _normalizePoint(cloth['labelPosition']),
      });
    }

    final scanId = _asString(payload['scanId']) ??
        _asString(payload['scan_id']) ??
        _asString(payload['id']) ??
        'scan_${DateTime.now().millisecondsSinceEpoch}';

    return {
      ...payload,
      'scanId': scanId,
      'source': _asString(payload['source']) ?? 'ai',
      'clothes': normalizedClothes,
    };
  }

  Map<String, dynamic> _normalizeItemsPayload({
    required Map<String, dynamic> payload,
    required bool includeCursor,
  }) {
    final itemsRaw = payload['items'] ?? payload['cards'];
    final rawItems = itemsRaw is List ? itemsRaw : <dynamic>[];
    final normalizedItems = rawItems
        .map((raw) {
          final item = raw as Map<String, dynamic>? ?? const {};
          return <String, dynamic>{
            ...item,
            'id': _asString(item['id']) ?? _asString(item['_id']) ?? '',
            'scanId': _asString(item['scanId']) ?? _asString(item['scan_id']),
            'clothingId': _asString(item['clothingId']) ?? _asString(item['clothing_id']),
            'productName': _asString(item['productName']) ?? _asString(item['title']),
            'image': _asString(item['image']) ?? _asString(item['imageLink']) ?? _asString(item['image_url']),
            'link': _asString(item['link']) ?? _asString(item['href']) ?? _asString(item['url']),
            'points': _normalizePoints(item['points']),
          };
        })
        .cast<Map<String, dynamic>>()
        .toList();

    final normalized = <String, dynamic>{
      ...payload,
      'success': payload['success'] ?? true,
      'items': normalizedItems,
    };
    if (includeCursor) {
      normalized['nextCursor'] = _asString(payload['nextCursor']);
    }
    return normalized;
  }

  Map<String, dynamic> _normalizeProduct(dynamic raw) {
    final product = raw as Map<String, dynamic>? ?? const {};
    return {
      ...product,
      'productName':
          _asString(product['productName']) ??
          _asString(product['title']) ??
          _asString(product['name']),
      'imageLink':
          _asString(product['imageLink']) ??
          _asString(product['image']) ??
          _asString(product['image_url']),
      'link':
          _asString(product['link']) ??
          _asString(product['href']) ??
          _asString(product['url']),
    };
  }

  List<Map<String, dynamic>> _normalizePoints(dynamic rawPoints) {
    if (rawPoints is! List) return <Map<String, dynamic>>[];
    return rawPoints.map(_normalizePoint).toList();
  }

  Map<String, dynamic> _normalizePoint(dynamic rawPoint) {
    final point = rawPoint as Map<String, dynamic>? ?? const {};
    return {
      ...point,
      'x': _asDouble(point['x']),
      'y': _asDouble(point['y']),
    };
  }

  String? _asString(dynamic value) {
    if (value == null) return null;
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }

  double? _asDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }
}
