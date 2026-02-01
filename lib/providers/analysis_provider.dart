import 'package:flutter/foundation.dart';
import '../models/analysis_result.dart';
import '../models/weather_data.dart';
import '../models/waypoint.dart';
import '../models/segment.dart';
import '../models/hourly_position.dart';
import '../services/api_service.dart';

class AnalysisProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  AnalysisResult? _analysisResult;
  List<WeatherData> _weatherData = [];
  bool _isAnalyzing = false;
  String? _error;
  
  AnalysisResult? get analysisResult => _analysisResult;
  List<WeatherData> get weatherData => List.unmodifiable(_weatherData);
  bool get isAnalyzing => _isAnalyzing;
  String? get error => _error;
  
  Future<void> analyzeRoute({
    required List<Waypoint> waypoints,
    required List<double> segmentSpeeds,
    required double totalDistance,
    required double estimatedTime,
    required List<Segment> segments,
    required List<HourlyPosition> hourlyPositions,
  }) async {
    _isAnalyzing = true;
    _error = null;
    notifyListeners();
    
    try {
      // Rota analizi
      final result = await _apiService.analyzeRoute(
        waypoints: waypoints,
        segmentSpeeds: segmentSpeeds,
        totalDistance: totalDistance,
        estimatedTime: estimatedTime,
        segments: segments,
        hourlyPositions: hourlyPositions,
      );
      
      _analysisResult = result;
      
      // Hava durumu verilerini al
      if (hourlyPositions.isNotEmpty) {
        try {
          final weather = await _apiService.getWeatherData(hourlyPositions);
          _weatherData = weather;
        } catch (e) {
          debugPrint('Hava durumu hatası: $e');
        }
      }
      
      _isAnalyzing = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isAnalyzing = false;
      notifyListeners();
    }
  }
  
  void clearAnalysis() {
    _analysisResult = null;
    _weatherData = [];
    _error = null;
    notifyListeners();
  }
  
  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}
