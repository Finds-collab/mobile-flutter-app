/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/services.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  $AssetsImagesPngGen get png => const $AssetsImagesPngGen();
  $AssetsImagesSvgGen get svg => const $AssetsImagesSvgGen();
}

class $AssetsImagesPngGen {
  const $AssetsImagesPngGen();

  /// File path: assets/images/png/empty.png
  AssetGenImage get empty => const AssetGenImage('assets/images/png/empty.png');

  /// File path: assets/images/png/finds.png
  AssetGenImage get finds => const AssetGenImage('assets/images/png/finds.png');

  /// File path: assets/images/png/finds_logo.png
  AssetGenImage get findsLogo =>
      const AssetGenImage('assets/images/png/finds_logo.png');

  /// File path: assets/images/png/intro_image_a.png
  AssetGenImage get introImageA =>
      const AssetGenImage('assets/images/png/intro_image_a.png');

  /// File path: assets/images/png/intro_image_b.png
  AssetGenImage get introImageB =>
      const AssetGenImage('assets/images/png/intro_image_b.png');

  /// File path: assets/images/png/intro_image_c.png
  AssetGenImage get introImageC =>
      const AssetGenImage('assets/images/png/intro_image_c.png');

  /// File path: assets/images/png/intro_image_d.png
  AssetGenImage get introImageD =>
      const AssetGenImage('assets/images/png/intro_image_d.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        empty,
        finds,
        findsLogo,
        introImageA,
        introImageB,
        introImageC,
        introImageD
      ];
}

class $AssetsImagesSvgGen {
  const $AssetsImagesSvgGen();

  /// File path: assets/images/svg/blog-reads.svg
  SvgGenImage get blogReads =>
      const SvgGenImage('assets/images/svg/blog-reads.svg');

  /// File path: assets/images/svg/date.svg
  SvgGenImage get date => const SvgGenImage('assets/images/svg/date.svg');

  /// File path: assets/images/svg/finds_logo.svg
  SvgGenImage get findsLogo =>
      const SvgGenImage('assets/images/svg/finds_logo.svg');

  /// File path: assets/images/svg/lock.svg
  SvgGenImage get lock => const SvgGenImage('assets/images/svg/lock.svg');

  /// File path: assets/images/svg/main.svg
  SvgGenImage get main => const SvgGenImage('assets/images/svg/main.svg');

  /// File path: assets/images/svg/menu.svg
  SvgGenImage get menu => const SvgGenImage('assets/images/svg/menu.svg');

  /// File path: assets/images/svg/search.svg
  SvgGenImage get search => const SvgGenImage('assets/images/svg/search.svg');

  /// File path: assets/images/svg/search_visual.svg
  SvgGenImage get searchVisual =>
      const SvgGenImage('assets/images/svg/search_visual.svg');

  /// File path: assets/images/svg/share.svg
  SvgGenImage get share => const SvgGenImage('assets/images/svg/share.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
        blogReads,
        date,
        findsLogo,
        lock,
        main,
        menu,
        search,
        searchVisual,
        share
      ];
}

class Assets {
  Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName);

  final String _assetName;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider() => AssetImage(_assetName);

  String get path => _assetName;

  String get keyName => _assetName;
}

class SvgGenImage {
  const SvgGenImage(this._assetName);

  final String _assetName;

  SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    SvgTheme theme = const SvgTheme(),
    ColorFilter? colorFilter,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated Clip? clipBehavior,
    @deprecated bool cacheColorFilter = false,
  }) {
    return SvgPicture.asset(
      _assetName,
      key: key,
      matchTextDirection: matchTextDirection,
      bundle: bundle,
      package: package,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      theme: theme,
      colorFilter: colorFilter,
      color: color,
      colorBlendMode: colorBlendMode,
      // clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
