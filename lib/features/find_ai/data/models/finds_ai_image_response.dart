import 'package:freezed_annotation/freezed_annotation.dart';

part 'finds_ai_image_response.freezed.dart';
part 'finds_ai_image_response.g.dart';

@freezed
sealed class FindsAiImageResponse with _$FindsAiImageResponse {
  const factory FindsAiImageResponse({
    String? imageUrl,
    String? scanId,
    List<Clothe>? clothes,
    String? source, // "google" for Google Custom Search, "ai" for Python service
  }) = _FindsAiImageResponse;

  factory FindsAiImageResponse.fromJson(Map<String, dynamic> json) =>
      _$FindsAiImageResponseFromJson(json);
}

@freezed
sealed class Clothe with _$Clothe {
  const factory Clothe({
    String? label,
    List<Point>? points,
    Point? labelPosition, // Precise label position from SAM mask
    List<Product>? products,
    String? color,
    List<String>? colors,
    String? gender,
    String? id,
  }) = _Clothe;

  factory Clothe.fromJson(Map<String, dynamic> json) => _$ClotheFromJson(json);
}

@freezed
sealed class Point with _$Point {
  const factory Point({
    double? x,
    double? y,
    String? id,
  }) = _Point;

  factory Point.fromJson(Map<String, dynamic> json) => _$PointFromJson(json);
}

@freezed
sealed class Product with _$Product {
  const factory Product({
    String? link,
    String? imageLink,
    String? productName,
    String? description,
    String? sellerName,
    String? id,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}
