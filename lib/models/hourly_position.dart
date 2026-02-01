import 'package:json_annotation/json_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'hourly_position.g.dart';

@JsonSerializable()
class HourlyPosition {
  final int hour;
  final DateTime time; // UTC
  final double lat;
  final double lng;
  final double distance; // Deniz mili
  
  HourlyPosition({
    required this.hour,
    required this.time,
    required this.lat,
    required this.lng,
    required this.distance,
  });
  
  LatLng get position => LatLng(lat, lng);
  
  factory HourlyPosition.fromJson(Map<String, dynamic> json) => _$HourlyPositionFromJson(json);
  Map<String, dynamic> toJson() => _$HourlyPositionToJson(this);
}
