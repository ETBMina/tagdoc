import 'package:tagdoc/core/domain/entities/movie.dart';
import 'package:tagdoc/core/domain/entities/movie_metadata.dart';
import 'package:tagdoc/core/error/result.dart';

abstract class BaseMetadataEditRepository {
  Future<Result<Movie>> selectMovieFromFilePicker();

  Future<Result<Movie>> loadMovieFromPath(String path);

  Future<Result<List<MovieMetadata>>> searchMetadata(String query);

  Future<Result<void>> applyMovieMetadata(Movie movie);
}
