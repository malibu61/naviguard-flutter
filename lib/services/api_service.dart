import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/waypoint.dart';
import '../models/segment.dart';
import '../models/hourly_position.dart';
import '../models/weather_data.dart';
import '../models/analysis_result.dart';
import '../models/navtex_announcement.dart';

class ApiService {
  final http.Client _client = http.Client();
  
  /// Rota analizi yap
  Future<AnalysisResult> analyzeRoute({
    required List<Waypoint> waypoints,
    required List<double> segmentSpeeds,
    required double totalDistance,
    required double estimatedTime,
    required List<Segment> segments,
    required List<HourlyPosition> hourlyPositions,
  }) async {
    final url = Uri.parse(ApiConfig.getFullUrl(ApiConfig.analyzeRoute));
    
    final requestBody = {
      'waypoints': waypoints.map((wp) => {
        'lat': wp.lat,
        'lng': wp.lng,
      }).toList(),
      'segmentSpeeds': segmentSpeeds,
      'totalDistance': totalDistance,
      'estimatedTime': estimatedTime,
      'segments': segments.map((seg) => {
        'segmentNumber': seg.index + 1,
        'fromWaypoint': seg.index + 1,
        'toWaypoint': seg.index + 2,
        'distance': seg.distance,
        'speed': seg.speed,
        'heading': seg.heading.round(),
        'duration': seg.time ?? 0,
      }).toList(),
      'hourlyPositions': hourlyPositions.map((pos) => {
        'latitude': pos.lat,
        'longitude': pos.lng,
        'timestamp': pos.time.toIso8601String(),
        'hour': pos.hour,
        'distance': pos.distance,
      }).toList(),
    };
    
    try {
      final response = await _client.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return AnalysisResult.fromJson(data);
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      throw Exception('Analiz API hatası: $e');
    }
  }
  
  /// Hava durumu verileri al
  Future<List<WeatherData>> getWeatherData(
    List<HourlyPosition> hourlyPositions,
  ) async {
    final url = Uri.parse(ApiConfig.getFullUrl(ApiConfig.weatherCoordinates));
    
    final requestBody = hourlyPositions.map((pos) => {
      'latitude': pos.lat,
      'longitude': pos.lng,
      'timestamp': pos.time.toIso8601String(),
    }).toList();
    
    try {
      final response = await _client.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => WeatherData.fromJson(item)).toList();
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      throw Exception('Hava durumu API hatası: $e');
    }
  }
  
  /// Karasuyu tespiti
  Future<List<WaterZoneResult>> detectWaterZones(
    List<Waypoint> waypoints,
  ) async {
    final url = Uri.parse(ApiConfig.getFullUrl(ApiConfig.waterZoneDetect));
    
    final requestBody = {
      'coordinates': waypoints.map((wp) => {
        'lat': wp.lat,
        'lng': wp.lng,
      }).toList(),
    };
    
    try {
      final response = await _client.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final results = data['results'] as List<dynamic>;
        return results.map((item) => WaterZoneResult.fromJson(item)).toList();
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      throw Exception('Karasuyu API hatası: $e');
    }
  }
  
  /// NAVTEX duyuruları
  Future<List<NavtexAnnouncement>> getNavtexAnnouncements() async {
    final url = Uri.parse(ApiConfig.getFullUrl(ApiConfig.navtex));
    
    try {
      final response = await _client.get(url);
      
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((item) => NavtexAnnouncement.fromJson(item)).toList();
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      throw Exception('NAVTEX API hatası: $e');
    }
  }
  
  void dispose() {
    _client.close();
  }
}
