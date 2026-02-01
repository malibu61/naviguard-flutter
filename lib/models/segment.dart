import 'package:json_annotation/json_annotation.dart';
import 'waypoint.dart';

part 'segment.g.dart';

@JsonSerializable()
class Segment {
  final int index;
  final Waypoint from;
  final Waypoint to;
  final double distance; // Deniz mili (Nautical Miles)
  final double heading; // Derece (0-360)
  final double speed; // Knots
  final double? time; // Saat
  
  Segment({
    required this.index,
    required this.from,
    required this.to,
    required this.distance,
    required this.heading,
    required this.speed,
    this.time,
  });
  
  factory Segment.fromJson(Map<String, dynamic> json) => _$SegmentFromJson(json);
  Map<String, dynamic> toJson() => _$SegmentToJson(this);
}
