import 'package:equatable/equatable.dart';
import 'package:tagdoc/core/domain/entities/movie.dart';
import 'package:tagdoc/core/error/result.dart';
import 'package:tagdoc/core/usecase/new_base_usecase.dart';
import 'package:tagdoc/features/metadata_edit/domain/repositories/base_metadata_edit_repository.dart';

class ApplyMovieMetadataUseCase
    extends BaseUsecase<void, ApplyMovieMetadataParams> {
  final BaseMetadataEditRepository repository;

  ApplyMovieMetadataUseCase({required this.repository});

  @override
  Future<Result<void>> call(ApplyMovieMetadataParams params) async {
    return await repository.applyMovieMetadata(params.movie);
  }
}

class ApplyMovieMetadataParams extends Equatable {
  final Movie movie;
  const ApplyMovieMetadataParams({required this.movie});

  @override
  List<Object?> get props => [movie];
}
