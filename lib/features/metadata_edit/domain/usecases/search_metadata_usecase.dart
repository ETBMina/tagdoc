import 'package:equatable/equatable.dart';
import 'package:tagdoc/core/domain/entities/movie_metadata.dart';
import 'package:tagdoc/core/error/result.dart';
import 'package:tagdoc/core/usecase/new_base_usecase.dart';
import 'package:tagdoc/features/metadata_edit/domain/repositories/base_metadata_edit_repository.dart';

class SearchMetadataUseCase
    extends BaseUsecase<List<MovieMetadata>, SearchMetadataParams> {
  final BaseMetadataEditRepository repository;

  SearchMetadataUseCase({required this.repository});

  @override
  Future<Result<List<MovieMetadata>>> call(SearchMetadataParams params) async {
    return await repository.searchMetadata(params.query);
  }
}

class SearchMetadataParams extends Equatable {
  final String query;
  const SearchMetadataParams({required this.query});

  @override
  List<Object?> get props => [query];
}
