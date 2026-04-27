// Main screen for find_ai feature
// ignore_for_file: prefer_final_locals, omit_local_variable_types

import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/main_screen.dart';
import 'package:flutter_boilerplate/core/presentation/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/app_text.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/buttons/custom_button.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/feedback_rating_modal.dart';
import 'package:flutter_boilerplate/core/presentation/widgets/modal_pill.dart';
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/finds_ai_image_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/repositories/find_ai_repository_impl.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/scan/cubit/finds_cubit.dart';
import 'package:flutter_boilerplate/features/find_ai/presentation/scan/screens/product_web_view.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:string_ext/string_ext.dart';

@RoutePage()
class FindAiScreen extends StatelessWidget implements AutoRouteWrapper {
  const FindAiScreen({required this.imagePath, super.key});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return _View(imagePath: imagePath);
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FindsCubit>()..scanImage(imagePath),
      child: this,
    );
  }
}

class _View extends StatefulWidget {
  const _View({
    required this.imagePath,
  });

  final String imagePath;

  @override
  State<_View> createState() => _ViewState();
}

class _ViewState extends State<_View> {
  final PanelController _panelController = PanelController();

  Future<void> _submitFeedback({
    required String email,
    required String message,
  }) async {
    final repository = getIt<FindAiRepository>();
    // Use email as name if it's a real email, otherwise use a default
    final name = email.contains('@') ? email.split('@')[0] : 'User';
    final result = await repository.submitFeedback(
      email: email,
      name: name,
      message: message,
    );

    if (result case Success()) {
      return;
    } else if (result case Failure(error: final error)) {
      throw Exception(
          error.errorResponse?.message ?? 'Failed to submit feedback');
    }
  }

  Future<void> _handleBackButton() async {
    context.router.pop();
  }

  Future<void> _showFeedbackModal() async {
    await showDialog<void>(
      context: context,
      builder: (context) => FeedbackRatingModal(
        onSubmit: _submitFeedback,
        onDismiss: () {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<FindsCubit>();
    final minHeight = MediaQuery.of(context).size.height * 0.15;
    final maxHeight = MediaQuery.of(context).size.height * 0.7;
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          bottom: false,
          child: Container(
            decoration: const BoxDecoration(color: Colors.black45),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: _handleBackButton,
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xffFDFAF8),
                          width: 2,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Assets.images.svg.findsLogo.svg(
                    color: AppColors.white,
                    width: 97.w,
                  ),
                  SizedBox(
                    width: 50.w,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SlidingUpPanel(
        controller: _panelController,
        maxHeight: maxHeight,
        minHeight: minHeight,
        backdropEnabled: true,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        collapsed: switch (cubit.state) {
          Loading() => null,
          Error() => null,
          Data() => const IgnorePointer(child: _CollapsedPanel()),
          Initial() => null,
        },
        renderPanelSheet: switch (cubit.state) {
          Loading() => false,
          Error() => false,
          Data() => true,
          Initial() => false,
        },
        panel: switch (cubit.state) {
          Loading() => const SizedBox(),
          Error() => const SizedBox(),
          Data(
            scanId: final scanId,
            clothes: final clothes,
            selectedIndex: final selectedIndex,
            source: final source
          ) =>
            _ResultsPanel(
              clothes: clothes,
              scanId: scanId,
              selectedIndex: selectedIndex,
              onReSearch: () {
                _panelController.close();
                context.read<FindsCubit>().scanImage(widget.imagePath);
              },
              onFeedbackTap: _showFeedbackModal,
              source: source,
            ),
          Initial() => const SizedBox(),
        },
        body: SizedBox.expand(
          child: Stack(
            children: [
              Center(
                child: AspectRatio(
                  aspectRatio: 9 / 16,
                  child: Image.file(
                    File(widget.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Tags restored - Now using Google Vision API for accurate bounding boxes
              if (cubit.state case Data())
                _LabelsWidget(
                  imagePath: widget.imagePath,
                  clothes: (cubit.state as Data).clothes,
                  source: (cubit.state as Data).source,
                ),
              // ignore: constant_pattern_never_matches_value_type
              if (cubit.state case Loading())
                Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 154.w,
                        height: 154.h,
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xffFFF6F0)),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: AppText(
                            text: 'Finding...',
                            size: 20,
                            fontWeight: FontWeight.w700,
                            color: Color(0xffFFF6F0),
                          ),
                        ),
                      ),
                      CircularProgressIndicator(
                        valueColor: const AlwaysStoppedAnimation(Colors.white),
                        strokeWidth: 3,
                        constraints: BoxConstraints.tight(
                          Size(
                            154.w,
                            154.h,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              if (cubit.state case Error())
                Center(
                  child: Container(
                    width: 154.w,
                    height: 154.h,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.white,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Center(
                      child: AppText(
                        text: 'Cannot find any results at the moment',
                        textAlign: TextAlign.center,
                        size: 14,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LabelsWidget extends StatefulWidget {
  const _LabelsWidget({
    required this.imagePath,
    required this.clothes,
    required this.source,
  });

  final String imagePath;
  final List<Clothe> clothes;
  final String source; // "google" or "ai"

  @override
  State<_LabelsWidget> createState() => _LabelsWidgetState();
}

class _LabelsWidgetState extends State<_LabelsWidget> {
  /// Get display label for category - more granular categories for sophistication
  String _getDisplayLabel(String label) {
    if (label.isEmpty) return '';
    final normalizedLabel = label.toLowerCase().trim();

    // Blazers (formal)
    if (normalizedLabel.contains('blazer')) return 'Blazers';

    // Jackets (casual)
    if (['jacket', 'bomber', 'trucker']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Jackets';
    }

    // Coats (heavy outerwear)
    if (['coat', 'overcoat', 'trench', 'peacoat', 'parka', 'puffer']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Coats';
    }

    // Casual tops
    if (['top', 't-shirt', 'tshirt', 'tee', 'tank', 'camisole']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Tops';
    }

    // Shirts (formal)
    if (['shirt', 'blouse', 'button-up', 'button down', 'dress shirt']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Shirts';
    }

    // Sweaters
    if (['sweater', 'pullover', 'crewneck', 'turtleneck']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Sweaters';
    }

    // Cardigans
    if (normalizedLabel.contains('cardigan')) return 'Cardigans';

    // Hoodies
    if (['hoodie', 'sweatshirt', 'sweat']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Hoodies';
    }

    // Vests
    if (['vest', 'waistcoat'].any((item) => normalizedLabel.contains(item))) {
      return 'Vests';
    }

    // Pants (formal)
    if (['pants', 'trousers', 'slacks', 'chinos', 'khakis']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Pants';
    }

    // Jeans
    if (['jean', 'denim'].any((item) => normalizedLabel.contains(item))) {
      return 'Jeans';
    }

    // Shorts
    if (['shorts', 'bermuda'].any((item) => normalizedLabel.contains(item))) {
      return 'Shorts';
    }

    // Skirts
    if (normalizedLabel.contains('skirt')) return 'Skirts';

    // Leggings
    if (['legging', 'tights'].any((item) => normalizedLabel.contains(item))) {
      return 'Leggings';
    }

    // Dress Shoes
    if (['dress shoe', 'oxford', 'loafer', 'derby', 'brogue', 'monk']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Dress Shoes';
    }

    // Sneakers
    if (['sneaker', 'trainer', 'athletic', 'running shoe']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Sneakers';
    }

    // Boots
    if (['boot', 'ankle boot', 'combat boot', 'chelsea boot']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Boots';
    }

    // Sandals
    if (['sandal', 'flip flop', 'slide']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Sandals';
    }

    // Heels
    if (['heel', 'pump', 'stiletto', 'wedge']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Heels';
    }

    // General shoes
    if (normalizedLabel.contains('shoe') ||
        normalizedLabel.contains('footwear')) {
      return 'Shoes';
    }

    // Dresses
    if (['dress', 'gown'].any((item) => normalizedLabel.contains(item))) {
      return 'Dresses';
    }

    // Jumpsuits
    if (['jumpsuit', 'romper', 'onesie']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Jumpsuits';
    }

    // Bags
    if (['bag', 'handbag', 'purse', 'tote', 'clutch', 'crossbody', 'backpack']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Bags';
    }

    // Accessories
    if ([
      'belt',
      'hat',
      'cap',
      'scarf',
      'tie',
      'glove',
      'watch',
      'jewelry',
      'sunglass',
      'glasses'
    ].any((item) => normalizedLabel.contains(item))) {
      return 'Accessories';
    }

    // Lower body (fallback for old grouping)
    if (['pants', 'shorts', 'skirt']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Lower';
    }

    return label.firstToUpper();
  }

  Size imageSize = Size.zero;
  Size layoutSize = Size.zero;
  List<Offset> centerPoints = [];

  @override
  void initState() {
    super.initState();
    _calculateImageDimension();
  }

  Future<void> _calculateImageDimension() async {
    Completer<Size> completer = Completer();
    Image image = Image.file(File(widget.imagePath));
    image.image.resolve(ImageConfiguration.empty).addListener(
      ImageStreamListener(
        (ImageInfo image, bool synchronousCall) {
          var myImage = image.image;
          Size size = Size(myImage.width.toDouble(), myImage.height.toDouble());
          log('Image size: $size');
          completer.complete(size);
        },
      ),
    );
    imageSize = await completer.future;
    generateCenterPoints();
  }

  List<Offset> pixelCoordinates(List<Point> points) => points.map((point) {
        return Offset(
          (point.x!) * layoutSize.width,
          (point.y!) * layoutSize.height,
        );
      }).toList();

  Offset getCenter(List<Offset> points) {
    double centerX =
        points.map((p) => p.dx).reduce((a, b) => a + b) / points.length;
    double centerY =
        points.map((p) => p.dy).reduce((a, b) => a + b) / points.length;
    return Offset(centerX, centerY);
  }

  void generateCenterPoints() {
    if (widget.clothes.isEmpty) return;

    final points = widget.clothes.map((e) {
      // Use precise labelPosition from SAM if available, otherwise calculate from points
      if (e.labelPosition != null && e.labelPosition!.x != null && e.labelPosition!.y != null) {
        // labelPosition is already normalized (0-1), convert to pixel coordinates
        final center = Offset(
          e.labelPosition!.x! * layoutSize.width,
          e.labelPosition!.y! * layoutSize.height,
        );
        log('Center from labelPosition: $center');
        return center;
      } else if (e.points != null && e.points!.isNotEmpty) {
        final center = getCenter(pixelCoordinates(e.points!));
        log('Center from points: $center');
        return center;
      } else {
        // Fallback to center of screen
        log('Center fallback: center of layout');
        return Offset(layoutSize.width / 2, layoutSize.height / 2);
      }
    });

    centerPoints
      ..clear()
      ..addAll(points);
    setState(() {});
  }

  @override
  void reassemble() {
    super.reassemble();
    generateCenterPoints();
  }

  @override
  Widget build(BuildContext context) {
    log(imageSize.toString());
    return Center(
      child: AspectRatio(
        aspectRatio: 9 / 16,
        child: LayoutBuilder(
          builder: (context, constraints) {
            layoutSize = constraints.biggest;
            return Stack(
              children: List.generate(centerPoints.length, (index) {
                final center = centerPoints[index];
                final cloth = widget.clothes[index];
                return Positioned(
                  left: center.dx,
                  top: center.dy,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                    decoration: BoxDecoration(
                      color:
                          AppColors.darkTaupe.withAlpha((255.0 * 0.62).round()),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.circle,
                          color: AppColors.whiteShade1,
                          size: 19.dg,
                        ),
                        8.horizontalSpace,
                        AppText(
                          text: widget.source == 'google'
                              ? (cloth.label?.firstToUpper() ?? '')
                              : _getDisplayLabel(cloth.label ?? ''),
                          size: 12,
                          color: AppColors.white,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}

class _CollapsedPanel extends StatelessWidget {
  const _CollapsedPanel();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16).dg,
        child: Column(
          children: [
            const ModalPill(),
            16.verticalSpace,
            const Center(
              child: Text('View details'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultsPanel extends StatelessWidget {
  const _ResultsPanel({
    required this.clothes,
    required this.selectedIndex,
    required this.onReSearch,
    required this.scanId,
    required this.onFeedbackTap,
    required this.source,
  });

  final List<Clothe> clothes;
  final int selectedIndex;
  final VoidCallback onReSearch;
  final String scanId;
  final VoidCallback onFeedbackTap;
  final String source; // "google" or "ai"

  /// Get display label for category - more granular categories for sophistication
  String _getDisplayLabel(String label) {
    final normalizedLabel = label.toLowerCase().trim();

    // Blazers (formal)
    if (normalizedLabel.contains('blazer')) return 'Blazers';

    // Jackets (casual)
    if (['jacket', 'bomber', 'trucker']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Jackets';
    }

    // Coats (heavy outerwear)
    if (['coat', 'overcoat', 'trench', 'peacoat', 'parka', 'puffer']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Coats';
    }

    // Casual tops
    if (['top', 't-shirt', 'tshirt', 'tee', 'tank', 'camisole']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Tops';
    }

    // Shirts (formal)
    if (['shirt', 'blouse', 'button-up', 'button down', 'dress shirt']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Shirts';
    }

    // Sweaters
    if (['sweater', 'pullover', 'crewneck', 'turtleneck']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Sweaters';
    }

    // Cardigans
    if (normalizedLabel.contains('cardigan')) return 'Cardigans';

    // Hoodies
    if (['hoodie', 'sweatshirt', 'sweat']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Hoodies';
    }

    // Vests
    if (['vest', 'waistcoat'].any((item) => normalizedLabel.contains(item))) {
      return 'Vests';
    }

    // Pants (formal)
    if (['pants', 'trousers', 'slacks', 'chinos', 'khakis']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Pants';
    }

    // Jeans
    if (['jean', 'denim'].any((item) => normalizedLabel.contains(item))) {
      return 'Jeans';
    }

    // Shorts
    if (['shorts', 'bermuda'].any((item) => normalizedLabel.contains(item))) {
      return 'Shorts';
    }

    // Skirts
    if (normalizedLabel.contains('skirt')) return 'Skirts';

    // Leggings
    if (['legging', 'tights'].any((item) => normalizedLabel.contains(item))) {
      return 'Leggings';
    }

    // Dress Shoes
    if (['dress shoe', 'oxford', 'loafer', 'derby', 'brogue', 'monk']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Dress Shoes';
    }

    // Sneakers
    if (['sneaker', 'trainer', 'athletic', 'running shoe']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Sneakers';
    }

    // Boots
    if (['boot', 'ankle boot', 'combat boot', 'chelsea boot']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Boots';
    }

    // Sandals
    if (['sandal', 'flip flop', 'slide']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Sandals';
    }

    // Heels
    if (['heel', 'pump', 'stiletto', 'wedge']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Heels';
    }

    // General shoes
    if (normalizedLabel.contains('shoe') ||
        normalizedLabel.contains('footwear')) {
      return 'Shoes';
    }

    // Dresses
    if (['dress', 'gown'].any((item) => normalizedLabel.contains(item))) {
      return 'Dresses';
    }

    // Jumpsuits
    if (['jumpsuit', 'romper', 'onesie']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Jumpsuits';
    }

    // Bags
    if (['bag', 'handbag', 'purse', 'tote', 'clutch', 'crossbody', 'backpack']
        .any((item) => normalizedLabel.contains(item))) {
      return 'Bags';
    }

    // Accessories
    if ([
      'belt',
      'hat',
      'cap',
      'scarf',
      'tie',
      'glove',
      'watch',
      'jewelry',
      'sunglass',
      'glasses'
    ].any((item) => normalizedLabel.contains(item))) {
      return 'Accessories';
    }

    // Other - use original label
    return label.firstToUpper();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<FindsCubit>();
    if (clothes.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16).dg,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // image
              const Icon(
                Icons.not_interested,
                size: 100,
                color: AppColors.primaryColor,
              ),

              const AppText(
                text: 'Try again or search with a different photo.',
                size: 12,
                textAlign: TextAlign.center,
              ),
              12.verticalSpace,
              SizedBox(
                width: 200,
                height: 45,
                child: CustomButton(
                  onPressed: onReSearch,
                  title: 'Try again',
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(16).dg,
      child: Column(
        children: [
          const ModalPill(),
          30.verticalSpace,
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 30.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final cloth = clothes[index];
                      final selected = selectedIndex == index;
                      return GestureDetector(
                        key: ValueKey(index),
                        onTap: () {
                          cubit.selectIndex(index);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: selected ? AppColors.blackShade1 : null,
                            border: selected
                                ? null
                                : Border.all(color: AppColors.grey3),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ).dg,
                          child: Center(
                            child: AppText(
                              text: source == 'google'
                                  ? (cloth.label?.firstToUpper() ?? 'N/A')
                                  : _getDisplayLabel(cloth.label ?? 'N/A'),
                              size: 12,
                              color: selected
                                  ? AppColors.whiteShade1
                                  : AppColors.grey3,
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => 8.horizontalSpace,
                    itemCount: clothes.length,
                  ),
                ),
                16.verticalSpace,
                Expanded(
                  child: clothes.isEmpty ||
                          clothes[(cubit.state as Data).selectedIndex]
                              .products!
                              .isEmpty
                      ? const EmptyStateWidget(
                          title: 'No items found',
                          subtitle: '',
                          showAddButtton: false,
                        )
                      : MasonryGridView.count(
                          crossAxisCount: 2,
                          mainAxisSpacing: 24.h,
                          crossAxisSpacing: 12.w,
                          padding: EdgeInsets.zero,
                          // padding: const EdgeInsets.all(16),
                          itemCount: clothes.isEmpty
                              ? 0
                              : (clothes[(cubit.state as Data).selectedIndex]
                                      .products
                                      ?.length ??
                                  0),
                          itemBuilder: (context, index) {
                            final cloth =
                                clothes[(cubit.state as Data).selectedIndex];
                            final data =
                                clothes[(cubit.state as Data).selectedIndex]
                                    .products![index];
                            return GestureDetector(
                              onTap: () {
                                if (data.link != null) {
                                  // launchUrl(Uri.parse(data.link!));
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute<void>(
                                      builder: (context) {
                                        return ProductWebView(
                                          productUrl: data.link!,
                                        );
                                      },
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
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: AppColors.grey1,
                                        ),
                                        clipBehavior:
                                            Clip.antiAliasWithSaveLayer,
                                        child: CachedNetworkImage(
                                          imageUrl: data.imageLink ?? '',
                                          fit: BoxFit.fill,
                                          placeholder: (context, url) =>
                                              SizedBox(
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
                                            final clothingId = cloth.id;
                                            if (clothingId == null || clothingId.isEmpty) {
                                              unawaited(
                                                Fluttertoast.showToast(
                                                  msg: 'Could not save this item',
                                                  toastLength: Toast.LENGTH_SHORT,
                                                  gravity: ToastGravity.BOTTOM,
                                                  textColor: Colors.white,
                                                ),
                                              );
                                              return;
                                            }
                                            context.read<FindsCubit>().saveItem(
                                                  scanId: scanId,
                                                  clothingId: clothingId,
                                                );
                                          },
                                          icon: const Icon(
                                            Icons.favorite_outline,
                                          ),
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
                                              text: data.description ?? '',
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
                16.verticalSpace,
                GestureDetector(
                  onTap: onFeedbackTap,
                  child: const AppText(
                    text: 'How did we do?',
                    size: 12,
                    decoration: TextDecoration.underline,
                    color: Color(0xff686868),
                  ),
                ),
                16.verticalSpace,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
