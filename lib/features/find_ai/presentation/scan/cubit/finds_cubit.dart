import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/finds_ai_image_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/repositories/find_ai_repository_impl.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'finds_state.dart';
part 'finds_cubit.freezed.dart';

@Injectable()
class FindsCubit extends Cubit<FindsState> {
  FindsCubit(this._findAiRepository) : super(const FindsState.initial());

  final FindAiRepository _findAiRepository;

  Future<void> saveItem({
    required String scanId,
    required String clothingId,
  }) async {
    unawaited(Fluttertoast.showToast(
      msg: 'Saving item...',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      textColor: Colors.white,
    ),);
    try {
      final response = await _findAiRepository.saveItem(
        scanId: scanId,
        clothingId: clothingId,
      );

      if (response case Success(data: final data)) {
        // Item saved successfully, you can handle success state if needed
        unawaited(
          Fluttertoast.showToast(
            msg: 'Item saved successfully',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            textColor: Colors.white,
          ),
        );
      } else if (response case Failure(error: final error)) {
        // Handle error state if needed
        unawaited(
          Fluttertoast.showToast(
            msg: 'An error occurred',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            textColor: Colors.white,
          ),
        );
      }
    } catch (e) {
      // Handle exception if needed
    }
  }


  /// Group categories into main groups: upper, lower, shoes, outerwear
  String _getCategoryGroup(String? label) {
    if (label == null) return 'other';
    final normalizedLabel = label.toLowerCase().trim();
    
    // Formal outerwear
    if (normalizedLabel.contains('blazer')) return 'blazers';
    
    // Casual outerwear
    if (['jacket', 'bomber', 'denim jacket', 'trucker'].any((item) => normalizedLabel.contains(item))) {
      return 'jackets';
    }
    
    // Heavy outerwear
    if (['coat', 'overcoat', 'trench', 'peacoat', 'parka', 'puffer'].any((item) => normalizedLabel.contains(item))) {
      return 'coats';
    }
    
    // Casual tops
    if (['top', 't-shirt', 'tshirt', 'tee', 'tank', 'camisole'].any((item) => normalizedLabel.contains(item))) {
      return 'tops';
    }
    
    // Dress shirts
    if (['shirt', 'blouse', 'button-up', 'button down', 'dress shirt'].any((item) => normalizedLabel.contains(item))) {
      return 'shirts';
    }
    
    // Sweaters
    if (['sweater', 'pullover', 'crewneck', 'turtleneck'].any((item) => normalizedLabel.contains(item))) {
      return 'sweaters';
    }
    
    // Cardigans
    if (normalizedLabel.contains('cardigan')) return 'cardigans';
    
    // Hoodies
    if (['hoodie', 'sweatshirt', 'sweat'].any((item) => normalizedLabel.contains(item))) {
      return 'hoodies';
    }
    
    // Vests
    if (['vest', 'waistcoat'].any((item) => normalizedLabel.contains(item))) {
      return 'vests';
    }
    
    // Formal pants
    if (['pants', 'trousers', 'slacks', 'chinos', 'khakis'].any((item) => normalizedLabel.contains(item))) {
      return 'pants';
    }
    
    // Jeans
    if (['jean', 'denim'].any((item) => normalizedLabel.contains(item))) {
      return 'jeans';
    }
    
    // Shorts
    if (['shorts', 'bermuda'].any((item) => normalizedLabel.contains(item))) {
      return 'shorts';
    }
    
    // Skirts
    if (normalizedLabel.contains('skirt')) return 'skirts';
    
    // Leggings
    if (['legging', 'tights'].any((item) => normalizedLabel.contains(item))) {
      return 'leggings';
    }
    
    // Formal shoes
    if (['dress shoe', 'oxford', 'loafer', 'derby', 'brogue', 'monk'].any((item) => normalizedLabel.contains(item))) {
      return 'dressshoes';
    }
    
    // Sneakers
    if (['sneaker', 'trainer', 'athletic', 'running shoe'].any((item) => normalizedLabel.contains(item))) {
      return 'sneakers';
    }
    
    // Boots
    if (['boot', 'ankle boot', 'combat boot', 'chelsea boot'].any((item) => normalizedLabel.contains(item))) {
      return 'boots';
    }
    
    // Sandals
    if (['sandal', 'flip flop', 'slide'].any((item) => normalizedLabel.contains(item))) {
      return 'sandals';
    }
    
    // Heels
    if (['heel', 'pump', 'stiletto', 'wedge'].any((item) => normalizedLabel.contains(item))) {
      return 'heels';
    }
    
    // General shoes
    if (normalizedLabel.contains('shoe') || normalizedLabel.contains('footwear')) {
      return 'shoes';
    }
    
    // Dresses
    if (['dress', 'gown'].any((item) => normalizedLabel.contains(item))) {
      return 'dresses';
    }
    
    // Jumpsuits
    if (['jumpsuit', 'romper', 'onesie'].any((item) => normalizedLabel.contains(item))) {
      return 'jumpsuits';
    }
    
    // Bags
    if (['bag', 'handbag', 'purse', 'tote', 'clutch', 'crossbody', 'backpack'].any((item) => normalizedLabel.contains(item))) {
      return 'bags';
    }
    
    // Accessories
    if (['belt', 'hat', 'cap', 'scarf', 'tie', 'glove', 'watch', 'jewelry', 'sunglass', 'glasses'].any((item) => normalizedLabel.contains(item))) {
      return 'accessories';
    }
    
    return 'other';
  }

  /// Process and group clothes by category
  /// Backend already handles deduplication and limiting, so we just group here
  /// Ensures each product appears only in one category
  List<Clothe> _processAndGroupClothes(List<Clothe> clothes) {
    if (clothes.isEmpty) return [];
    
    // Track all products globally to ensure they only appear in one category
    final globalProductKeys = <String>{};
    final Map<String, Clothe> groupedMap = {};
    
    for (final cloth in clothes) {
      // Skip if no products
      if (cloth.products == null || cloth.products!.isEmpty) {
        print('[Frontend] Skipping ${cloth.label} - no products');
        continue;
      }
      
      final categoryGroup = _getCategoryGroup(cloth.label);
      final groupLabel = categoryGroup == 'other' 
          ? (cloth.label ?? 'other') 
          : categoryGroup;
      
      print('[Frontend] Processing ${cloth.label} -> group: $groupLabel, products: ${cloth.products?.length ?? 0}');
      
      // Filter products - only keep products that haven't been assigned to another category
      final uniqueProducts = <Product>[];
      for (final product in cloth.products!) {
        final productKey = product.link ?? product.productName ?? 'product_${globalProductKeys.length}';
        
        if (productKey.isNotEmpty && !globalProductKeys.contains(productKey)) {
          // This product hasn't been seen before - assign it to this category
          globalProductKeys.add(productKey);
          uniqueProducts.add(product);
        } else {
          print('[Frontend] Skipping duplicate product: $productKey (already in another category)');
        }
      }
      
      // Skip if no unique products left after filtering
      if (uniqueProducts.isEmpty) {
        print('[Frontend] Skipping $groupLabel - all products were duplicates');
        continue;
      }
      
      if (groupedMap.containsKey(groupLabel)) {
        // Merge products from duplicate categories (e.g., two "shoe" items -> same "shoes" group)
        final existing = groupedMap[groupLabel]!;
        final existingProducts = existing.products ?? [];
        
        // Combine products from same group, removing duplicates
        final productMap = <String, Product>{};
        
        // Add existing products
        for (final product in existingProducts) {
          final key = product.link ?? product.productName ?? 'product_${productMap.length}';
          if (key.isNotEmpty && !productMap.containsKey(key)) {
            productMap[key] = product;
          }
        }
        
        // Add new unique products
        for (final product in uniqueProducts) {
          final key = product.link ?? product.productName ?? 'product_${productMap.length}';
          if (key.isNotEmpty && !productMap.containsKey(key)) {
            productMap[key] = product;
          }
        }
        
        print('[Frontend] Merged $groupLabel: ${existingProducts.length} + ${uniqueProducts.length} = ${productMap.length} products');
        
        // Update with merged products
        groupedMap[groupLabel] = existing.copyWith(
          products: productMap.values.toList(),
          label: groupLabel,
        );
      } else {
        // First occurrence of this group - use filtered unique products
        print('[Frontend] New category $groupLabel with ${uniqueProducts.length} unique products');
        groupedMap[groupLabel] = cloth.copyWith(
          label: groupLabel,
          products: uniqueProducts,
        );
      }
    }
    
    final result = groupedMap.values.toList();
    print('[Frontend] Final grouped result: ${result.length} categories');
    for (final cloth in result) {
      print('[Frontend]   Final: ${cloth.label} - ${cloth.products?.length ?? 0} products');
    }
    
    // Return grouped clothes - each product appears only once
    return result;
  }

  Future<void> scanImage(String imagePath) async {
    emit(const Loading());
    final response = await _findAiRepository.find(imagePath);

    if (response case Success(data: final data)) {
      final clothes = (data.clothes ?? []).asMap().entries.map((entry) {
        final index = entry.key;
        final cloth = entry.value;
        final fallbackId = '${(cloth.label ?? 'cloth').replaceAll(' ', '_')}_$index';
        return cloth.copyWith(id: cloth.id ?? fallbackId);
      }).toList();
      final source = data.source ?? 'ai'; // Default to 'ai' if not specified
      final safeScanId =
          data.scanId ??
          'scan_${DateTime.now().millisecondsSinceEpoch}';
      
      print('[Frontend] Received ${clothes.length} categories from backend (source: $source):');
      for (final cloth in clothes) {
        print('[Frontend]   - ${cloth.label}: ${cloth.products?.length ?? 0} products');
      }
      
      // Only group clothes if using Python AI service
      // For Google Custom Search, keep original labels and structure
      final List<Clothe> processedClothes;
      if (source == 'google') {
        // Google Custom Search - keep original labels, no grouping
        processedClothes = clothes.where((c) => 
          c.products != null && c.products!.isNotEmpty
        ).toList();
        print('[Frontend] Using Google Custom Search - keeping original labels');
      } else {
        // Python AI service - group by category
        processedClothes = _processAndGroupClothes(clothes);
        print('[Frontend] Using Python AI - grouping labels');
      }
      
      print('[Frontend] After processing: ${processedClothes.length} categories');
      for (final cloth in processedClothes) {
        print('[Frontend]   - ${cloth.label}: ${cloth.products?.length ?? 0} products');
      }
      
      if (processedClothes.isEmpty) {
        emit(const Error('No products found'));
        return;
      }
      
      emit(Data(
        scanId: safeScanId,
        clothes: processedClothes,
        selectedIndex: 0,
        source: source,
      ));
    } else if (response case Failure(error: final error)) {
      emit(Error(error.errorResponse?.message ?? 'Unknown error occurred'));
    }
  }

  void selectIndex(int index) {
    emit((state as Data).copyWith(selectedIndex: index));
  }
}
