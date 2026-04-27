import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/stylists_response/stylists_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/repositories/find_ai_repository_impl.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'stylists_state.dart';
part 'stylists_cubit.freezed.dart';

@Injectable()
class StylistsCubit extends Cubit<StylistsState> {
  StylistsCubit(this._findAiRepository) : super(const StylistsState.initial());

  final FindAiRepository _findAiRepository;

  Future<void> followStylist(String id) async {
    try {
      final response = await _findAiRepository.followStylist(id);
      if (response case Success(data: final data)) {
        if (data) {
          unawaited(fetchStylists());
          unawaited(
            Fluttertoast.showToast(
              msg: 'Followed Stylist',
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              textColor: Colors.white,
            ),
          );
        }
      }
    } catch (e) {
      // Handle exception if needed
    }
  }

  Future<void> unFollowStylist(String id) async {
    try {
      final response = await _findAiRepository.unFollowStylist(id);
      if (response case Success(data: final data)) {
        if (data) {
          unawaited(fetchStylists());
          unawaited(
            Fluttertoast.showToast(
              msg: 'Un-followed Stylist',
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              textColor: Colors.white,
            ),
          );
        }
      }
    } catch (e) {
      // Handle exception if needed
    }
  }

  Future<void> fetchStylists() async {
    emit(const Loading());
    try {
      final response = await _findAiRepository.getStylists();

      if (response case Success(data: final data)) {
        emit(Data(stylistsResponse: data));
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
