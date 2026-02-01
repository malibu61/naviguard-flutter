import 'package:json_annotation/json_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'waypoint.g.dart';

@JsonSerializable()
class Waypoint {
  final String id;
  final double lat;
  final double lng;
  
  Waypoint({
    required this.id,
    required this.lat,
    required this.lng,
  });
  
  LatLng get position => LatLng(lat, lng);
  
  factory Waypoint.fromJson(Map<String, dynamic> json) => _$WaypointFromJson(json);
  Map<String, dynamic> toJson() => _$WaypointToJson(this);
  
  Waypoint copyWith({double? lat, double? lng}) {
    return Waypoint(
      id: id,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }
}
