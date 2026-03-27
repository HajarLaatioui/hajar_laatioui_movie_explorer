// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Movie _$MovieFromJson(Map<String, dynamic> json) => Movie(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  year: json['release_date'] as String,
  poster: json['poster_path'] as String,
  description: json['overview'] as String,
  rating: (json['vote_average'] as num).toDouble(),
);

Map<String, dynamic> _$MovieToJson(Movie instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'release_date': instance.year,
  'poster_path': instance.poster,
  'overview': instance.description,
  'vote_average': instance.rating,
};
