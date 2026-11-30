import 'package:tagdoc/core/domain/entities/movie.dart';
import 'package:tagdoc/core/error/result.dart';
import 'package:tagdoc/core/usecase/new_base_usecase.dart';
import 'package:tagdoc/features/metadata_edit/domain/repositories/base_metadata_edit_repository.dart';

class SelectMovieFromPickerUseCase extends BaseUsecase<Movie, NoParams> {
  final BaseMetadataEditRepository repository;

  SelectMovieFromPickerUseCase({required this.repository});

  @override
  Future<Result<Movie>> call(NoParams params) async {
    return repository.selectMovieFromFilePicker();
  }
}
