import 'dart:math';
import 'package:latlong2/latlong.dart';
import '../models/waypoint.dart';
import '../models/segment.dart';
import '../models/hourly_position.dart';
import '../utils/constants.dart';

class CalculationService {
  /// Haversine formülü ile iki nokta arası mesafe (Deniz Mili)
  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const R = AppConstants.earthRadiusNauticalMiles;
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) * cos(_toRadians(lat2)) *
        sin(dLon / 2) * sin(dLon / 2);
    
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }
  
  /// Başlangıç yönü (heading/pruva) hesaplama (0-360 derece)
  double calculateHeading(double lat1, double lon1, double lat2, double lon2) {
    final dLon = _toRadians(lon2 - lon1);
    final y = sin(dLon) * cos(_toRadians(lat2));
    final x = cos(_toRadians(lat1)) * sin(_toRadians(lat2)) -
        sin(_toRadians(lat1)) * cos(_toRadians(lat2)) * cos(dLon);
    
    final bearing = _toDegrees(atan2(y, x));
    return (bearing + 360) % 360;
  }
  
  /// Toplam rota mesafesi
  double calculateTotalDistance(List<Waypoint> waypoints) {
    if (waypoints.length < 2) return 0;
    
    double total = 0;
    for (int i = 0; i < waypoints.length - 1; i++) {
      total += calculateDistance(
        waypoints[i].lat,
        waypoints[i].lng,
        waypoints[i + 1].lat,
        waypoints[i + 1].lng,
      );
    }
    return total;
  }
  
  /// Toplam süre hesaplama (saat cinsinden)
  double calculateTotalTime(
    List<Waypoint> waypoints,
    Map<int, double?> segmentSpeeds,
    bool useDefaultSpeed,
    double defaultSpeed,
  ) {
    if (waypoints.length < 2) return 0;
    
    double totalTime = 0;
    for (int i = 0; i < waypoints.length - 1; i++) {
      final dist = calculateDistance(
        waypoints[i].lat,
        waypoints[i].lng,
        waypoints[i + 1].lat,
        waypoints[i + 1].lng,
      );
      
      final speed = useDefaultSpeed
          ? defaultSpeed
          : (segmentSpeeds[i] ?? AppConstants.defaultSpeed);
      
      if (speed > 0) {
        totalTime += dist / speed;
      }
    }
    return totalTime;
  }
  
  /// Segment detayları
  List<Segment> calculateSegmentDetails(
    List<Waypoint> waypoints,
    Map<int, double?> segmentSpeeds,
    bool useDefaultSpeed,
    double defaultSpeed,
  ) {
    if (waypoints.length < 2) return [];
    
    final segments = <Segment>[];
    for (int i = 0; i < waypoints.length - 1; i++) {
      final from = waypoints[i];
      final to = waypoints[i + 1];
      
      final distance = calculateDistance(from.lat, from.lng, to.lat, to.lng);
      final heading = calculateHeading(from.lat, from.lng, to.lat, to.lng);
      final speed = useDefaultSpeed
          ? defaultSpeed
          : (segmentSpeeds[i] ?? AppConstants.defaultSpeed);
      final time = speed > 0 ? distance / speed : null;
      
      segments.add(Segment(
        index: i,
        from: from,
        to: to,
        distance: distance,
        heading: heading,
        speed: speed,
        time: time,
      ));
    }
    return segments;
  }
  
  /// Saatlik konumları hesapla
  List<HourlyPosition> calculateHourlyPositions(
    List<Waypoint> waypoints,
    Map<int, double?> segmentSpeeds,
    bool useDefaultSpeed,
    double defaultSpeed,
    DateTime startTime,
  ) {
    if (waypoints.length < 2) return [];
    
    final positions = <HourlyPosition>[];
    double accumulatedDistance = 0;
    double accumulatedTime = 0;
    
    // Segment bilgilerini hazırla
    final segments = <_SegmentInfo>[];
    for (int i = 0; i < waypoints.length - 1; i++) {
      final dist = calculateDistance(
        waypoints[i].lat,
        waypoints[i].lng,
        waypoints[i + 1].lat,
        waypoints[i + 1].lng,
      );
      
      final speed = useDefaultSpeed
          ? defaultSpeed
          : (segmentSpeeds[i] ?? AppConstants.defaultSpeed);
      
      final time = speed > 0 ? dist / speed : 0.0;
      
      segments.add(_SegmentInfo(
        from: waypoints[i],
        to: waypoints[i + 1],
        distance: dist,
        speed: speed,
        time: time,
        accumulatedDistance: accumulatedDistance,
        accumulatedTime: accumulatedTime,
      ));
      
      accumulatedDistance += dist;
      accumulatedTime += time;
    }
    
    // Her saat için konum hesapla
    final maxHours = (accumulatedTime.ceil() + 1);
    
    for (int hour = 1; hour <= maxHours; hour++) {
      final timeAtHour = hour.toDouble();
      
      // Toplam süreyi aştıysa, son waypoint'i kullan
      if (timeAtHour >= accumulatedTime) {
        final timeAtPosition = startTime.add(Duration(hours: hour));
        positions.add(HourlyPosition(
          hour: hour,
          time: timeAtPosition,
          lat: waypoints.last.lat,
          lng: waypoints.last.lng,
          distance: accumulatedDistance,
        ));
        break;
      }
      
      // Hangi segmentte olduğunu bul
      bool foundSegment = false;
      for (final seg in segments) {
        if (timeAtHour >= seg.accumulatedTime &&
            timeAtHour < seg.accumulatedTime + seg.time) {
          // Bu segmentte
          final timeInSegment = timeAtHour - seg.accumulatedTime;
          final distanceInSegment = timeInSegment * seg.speed;
          final ratio = seg.distance > 0 ? distanceInSegment / seg.distance : 0;
          
          final lat = seg.from.lat + (seg.to.lat - seg.from.lat) * ratio;
          final lng = seg.from.lng + (seg.to.lng - seg.from.lng) * ratio;
          
          final timeAtPosition = startTime.add(Duration(hours: hour));
          
          positions.add(HourlyPosition(
            hour: hour,
            time: timeAtPosition,
            lat: lat,
            lng: lng,
            distance: seg.accumulatedDistance + distanceInSegment,
          ));
          
          foundSegment = true;
          break;
        }
      }
      
      if (!foundSegment) break;
    }
    
    return positions;
  }
  
  double _toRadians(double degrees) => degrees * pi / 180;
  double _toDegrees(double radians) => radians * 180 / pi;
}

class _SegmentInfo {
  final Waypoint from;
  final Waypoint to;
  final double distance;
  final double speed;
  final double time;
  final double accumulatedDistance;
  final double accumulatedTime;
  
  _SegmentInfo({
    required this.from,
    required this.to,
    required this.distance,
    required this.speed,
    required this.time,
    required this.accumulatedDistance,
    required this.accumulatedTime,
  });
}
