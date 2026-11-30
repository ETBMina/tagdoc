import 'package:equatable/equatable.dart';

/// Model representing the full details of a movie from the TMDB Movie Details API.
class TmdbMovieDetailsModel extends Equatable {
  final bool adult;
  final String? backdropPath;
  final TmdbCollectionModel? belongsToCollection;
  final int budget;
  final List<TmdbGenreModel> genres;
  final String? homepage;
  final int id;
  final String? imdbId;
  final List<String> originCountry;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String? posterPath;
  final List<TmdbProductionCompanyModel> productionCompanies;
  final List<TmdbProductionCountryModel> productionCountries;
  final String releaseDate;
  final int revenue;
  final int? runtime;
  final List<TmdbSpokenLanguageModel> spokenLanguages;
  final String status;
  final String? tagline;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;

  const TmdbMovieDetailsModel({
    required this.adult,
    this.backdropPath,
    this.belongsToCollection,
    required this.budget,
    required this.genres,
    this.homepage,
    required this.id,
    this.imdbId,
    required this.originCountry,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    this.posterPath,
    required this.productionCompanies,
    required this.productionCountries,
    required this.releaseDate,
    required this.revenue,
    this.runtime,
    required this.spokenLanguages,
    required this.status,
    this.tagline,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  factory TmdbMovieDetailsModel.fromJson(Map<String, dynamic> json) {
    return TmdbMovieDetailsModel(
      adult: json['adult'] as bool? ?? false,
      backdropPath: json['backdrop_path'] as String?,
      belongsToCollection: json['belongs_to_collection'] != null
          ? TmdbCollectionModel.fromJson(
              json['belongs_to_collection'] as Map<String, dynamic>,
            )
          : null,
      budget: json['budget'] as int? ?? 0,
      genres:
          (json['genres'] as List<dynamic>?)
              ?.map((e) => TmdbGenreModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      homepage: json['homepage'] as String?,
      id: json['id'] as int? ?? 0,
      imdbId: json['imdb_id'] as String?,
      originCountry:
          (json['origin_country'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      originalLanguage: json['original_language'] as String? ?? '',
      originalTitle: json['original_title'] as String? ?? '',
      overview: json['overview'] as String? ?? '',
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      posterPath: json['poster_path'] as String?,
      releaseDate: json['release_date'] as String? ?? '',
      revenue: json['revenue'] as int? ?? 0,
      runtime: json['runtime'] as int?,
      productionCompanies:
          (json['production_companies'] as List<dynamic>?)
              ?.map(
                (e) => TmdbProductionCompanyModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
      productionCountries:
          (json['production_countries'] as List<dynamic>?)
              ?.map(
                (e) => TmdbProductionCountryModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
      spokenLanguages:
          (json['spoken_languages'] as List<dynamic>?)
              ?.map(
                (e) =>
                    TmdbSpokenLanguageModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      status: json['status'] as String? ?? '',
      tagline: json['tagline'] as String?,
      title: json['title'] as String? ?? '',
      video: json['video'] as bool? ?? false,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      voteCount: json['vote_count'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'adult': adult,
      'backdrop_path': backdropPath,
      'belongs_to_collection': belongsToCollection?.toJson(),
      'budget': budget,
      'genres': genres.map((e) => e.toJson()).toList(),
      'homepage': homepage,
      'id': id,
      'imdb_id': imdbId,
      'origin_country': originCountry,
      'original_language': originalLanguage,
      'original_title': originalTitle,
      'overview': overview,
      'popularity': popularity,
      'poster_path': posterPath,
      'production_companies': productionCompanies
          .map((e) => e.toJson())
          .toList(),
      'production_countries': productionCountries
          .map((e) => e.toJson())
          .toList(),
      'release_date': releaseDate,
      'revenue': revenue,
      'runtime': runtime,
      'spoken_languages': spokenLanguages.map((e) => e.toJson()).toList(),
      'status': status,
      'tagline': tagline,
      'title': title,
      'video': video,
      'vote_average': voteAverage,
      'vote_count': voteCount,
    };
  }

  @override
  List<Object?> get props => [
    adult,
    backdropPath,
    belongsToCollection,
    budget,
    genres,
    homepage,
    id,
    imdbId,
    originCountry,
    originalLanguage,
    originalTitle,
    overview,
    popularity,
    posterPath,
    productionCompanies,
    productionCountries,
    releaseDate,
    revenue,
    runtime,
    spokenLanguages,
    status,
    tagline,
    title,
    video,
    voteAverage,
    voteCount,
  ];
}

/// Model representing a genre in the TMDB details response.
class TmdbGenreModel extends Equatable {
  final int id;
  final String name;

  const TmdbGenreModel({required this.id, required this.name});

  factory TmdbGenreModel.fromJson(Map<String, dynamic> json) {
    return TmdbGenreModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }

  @override
  List<Object?> get props => [id, name];
}

/// Model representing a collection to which the movie belongs.
class TmdbCollectionModel extends Equatable {
  final int id;
  final String name;
  final String? posterPath;
  final String? backdropPath;

  const TmdbCollectionModel({
    required this.id,
    required this.name,
    this.posterPath,
    this.backdropPath,
  });

  factory TmdbCollectionModel.fromJson(Map<String, dynamic> json) {
    return TmdbCollectionModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'poster_path': posterPath,
      'backdrop_path': backdropPath,
    };
  }

  @override
  List<Object?> get props => [id, name, posterPath, backdropPath];
}

/// Model representing a production company in TMDB details response.
class TmdbProductionCompanyModel extends Equatable {
  final int id;
  final String? logoPath;
  final String name;
  final String originCountry;

  const TmdbProductionCompanyModel({
    required this.id,
    this.logoPath,
    required this.name,
    required this.originCountry,
  });

  factory TmdbProductionCompanyModel.fromJson(Map<String, dynamic> json) {
    return TmdbProductionCompanyModel(
      id: json['id'] as int? ?? 0,
      logoPath: json['logo_path'] as String?,
      name: json['name'] as String? ?? '',
      originCountry: json['origin_country'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'logo_path': logoPath,
      'name': name,
      'origin_country': originCountry,
    };
  }

  @override
  List<Object?> get props => [id, logoPath, name, originCountry];
}

/// Model representing a production country in TMDB details response.
class TmdbProductionCountryModel extends Equatable {
  final String iso31661;
  final String name;

  const TmdbProductionCountryModel({
    required this.iso31661,
    required this.name,
  });

  factory TmdbProductionCountryModel.fromJson(Map<String, dynamic> json) {
    return TmdbProductionCountryModel(
      iso31661: json['iso_3166_1'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'iso_3166_1': iso31661, 'name': name};
  }

  @override
  List<Object?> get props => [iso31661, name];
}

/// Model representing a spoken language in TMDB details response.
class TmdbSpokenLanguageModel extends Equatable {
  final String englishName;
  final String iso6391;
  final String name;

  const TmdbSpokenLanguageModel({
    required this.englishName,
    required this.iso6391,
    required this.name,
  });

  factory TmdbSpokenLanguageModel.fromJson(Map<String, dynamic> json) {
    return TmdbSpokenLanguageModel(
      englishName: json['english_name'] as String? ?? '',
      iso6391: json['iso_639_1'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'english_name': englishName, 'iso_639_1': iso6391, 'name': name};
  }

  @override
  List<Object?> get props => [englishName, iso6391, name];
}
