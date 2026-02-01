// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hourly_position.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HourlyPosition _$HourlyPositionFromJson(Map<String, dynamic> json) =>
    HourlyPosition(
      hour: (json['hour'] as num).toInt(),
      time: DateTime.parse(json['time'] as String),
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      distance: (json['distance'] as num).toDouble(),
    );

Map<String, dynamic> _$HourlyPositionToJson(HourlyPosition instance) =>
    <String, dynamic>{
      'hour': instance.hour,
      'time': instance.time.toIso8601String(),
      'lat': instance.lat,
      'lng': instance.lng,
      'distance': instance.distance,
    };
