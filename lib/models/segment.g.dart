// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'segment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Segment _$SegmentFromJson(Map<String, dynamic> json) => Segment(
      index: (json['index'] as num).toInt(),
      from: Waypoint.fromJson(json['from'] as Map<String, dynamic>),
      to: Waypoint.fromJson(json['to'] as Map<String, dynamic>),
      distance: (json['distance'] as num).toDouble(),
      heading: (json['heading'] as num).toDouble(),
      speed: (json['speed'] as num).toDouble(),
      time: (json['time'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SegmentToJson(Segment instance) => <String, dynamic>{
      'index': instance.index,
      'from': instance.from,
      'to': instance.to,
      'distance': instance.distance,
      'heading': instance.heading,
      'speed': instance.speed,
      'time': instance.time,
    };
