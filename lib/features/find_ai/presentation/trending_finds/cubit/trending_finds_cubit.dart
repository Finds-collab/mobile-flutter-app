import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/trending_feed_response/trending_feed_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/repositories/find_ai_repository_impl.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'trending_finds_state.dart';
part 'trending_finds_cubit.freezed.dart';

@Injectable()
class TrendingFindsCubit extends Cubit<TrendingFindsState> {
  TrendingFindsCubit(this._findAiRepository)
      : super(const TrendingFindsState.initial());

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

  Future<void> fetchTrendingFinds() async {
    emit(const Loading());
    try {
      final response = await _findAiRepository.getTrendingItemsFeed();

      if (response case Success(data: final data)) {
        emit(Data(trendingFeedResponse: data));
      } else if (response case Failure(error: final error)) {
        emit(
          Error(
            error.errorResponse?.message ?? 'Unknown error occurred',
          ),
        );
      }
    } catch (e) {
      emit(
        Error(
          e.toString(),
        ),
      );
    }
  }
}
