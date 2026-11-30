import 'package:equatable/equatable.dart';
import 'package:tagdoc/core/domain/entities/movie.dart';
import 'package:tagdoc/core/error/result.dart';
import 'package:tagdoc/core/usecase/new_base_usecase.dart';
import 'package:tagdoc/features/metadata_edit/domain/repositories/base_metadata_edit_repository.dart';

class LoadMovieFromPathUseCase
    extends BaseUsecase<Movie, LoadMovieFromPathParams> {
  final BaseMetadataEditRepository repository;

  LoadMovieFromPathUseCase({required this.repository});

  @override
  Future<Result<Movie>> call(LoadMovieFromPathParams params) async {
    return await repository.loadMovieFromPath(params.path);
  }
}

class LoadMovieFromPathParams extends Equatable {
  final String path;
  const LoadMovieFromPathParams({required this.path});

  @override
  List<Object?> get props => [path];
}
