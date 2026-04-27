import 'package:bloc/bloc.dart';
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/blog_content_response/blog_content_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/blog_posts_response/blog_posts_response.dart';
import 'package:flutter_boilerplate/features/find_ai/data/repositories/find_ai_repository_impl.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'blogs_state.dart';
part 'blogs_cubit.freezed.dart';

@Injectable()
class BlogsCubit extends Cubit<BlogsState> {
  BlogsCubit(this._findAiRepository) : super(const BlogsState.initial());

  final FindAiRepository _findAiRepository;

  Future<void> fetchBlogs() async {
    emit(const Loading());
    try {
      final response = await _findAiRepository.getBlogs();

      if (response case Success(data: final data)) {
        emit(Data(blogPostsResponse: data));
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

  Future<void> fetchBlogContent(String slug) async {
    emit(const Loading());
    try {
      final response = await _findAiRepository.getBlogContent(slug);

      if (response case Success(data: final data)) {
        emit(BlogContent(blogContentResponse: data));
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
