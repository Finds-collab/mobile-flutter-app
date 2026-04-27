import 'package:bloc/bloc.dart';
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/saved_items_response/saved_items_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/repositories/find_ai_repository_impl.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'saved_finds_state.dart';
part 'saved_finds_cubit.freezed.dart';

@Injectable()
class SavedFindsCubit extends Cubit<SavedFindsState> {
  SavedFindsCubit(this._findAiRepository) : super(const SavedFindsState.initial());

  final FindAiRepository _findAiRepository;

  Future<void> fetchSavedFinds() async {
    emit(const Loading());
    try {
      final response = await _findAiRepository.getSavedItems();

      if (response case Success(data: final data)) {
        emit(Data(savedItemsResponse: data));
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
