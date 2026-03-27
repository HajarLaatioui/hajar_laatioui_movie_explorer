import 'package:json_annotation/json_annotation.dart';
part 'movie.g.dart';

@JsonSerializable()
class Movie {
  final int id;
  final String title;

  @JsonKey(name: 'release_date')
  final String year;

  @JsonKey(name: 'poster_path')
  final String poster;

  @JsonKey(name: 'overview')
  final String description;

  @JsonKey(name: 'vote_average')
  final double rating;

  Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.poster,
    required this.description,
    required this.rating,
  });

  factory Movie.fromJson(Map<String, dynamic> json) =>_$MovieFromJson(json);
  Map<String, dynamic> toJson() => _$MovieToJson(this);
}