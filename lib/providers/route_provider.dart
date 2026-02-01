import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/waypoint.dart';
import '../models/segment.dart';
import '../models/hourly_position.dart';
import '../services/calculation_service.dart';
import '../utils/constants.dart';

class RouteProvider with ChangeNotifier {
  final CalculationService _calculationService = CalculationService();
  
  // State
  List<Waypoint> _waypoints = [];
  Map<int, double?> _segmentSpeeds = {}; // Segment index -> speed
  double _defaultSpeed = AppConstants.defaultSpeed;
  bool _useDefaultSpeed = false;
  DateTime? _startTime;
  List<HourlyPosition> _hourlyPositions = [];
  
  // Getters
  List<Waypoint> get waypoints => List.unmodifiable(_waypoints);
  Map<int, double?> get segmentSpeeds => Map.unmodifiable(_segmentSpeeds);
  double get defaultSpeed => _defaultSpeed;
  bool get useDefaultSpeed => _useDefaultSpeed;
  DateTime? get startTime => _startTime;
  List<HourlyPosition> get hourlyPositions => List.unmodifiable(_hourlyPositions);
  
  double get totalDistance {
    return _calculationService.calculateTotalDistance(_waypoints);
  }
  
  double get estimatedTime {
    return _calculationService.calculateTotalTime(
      _waypoints,
      _segmentSpeeds,
      _useDefaultSpeed,
      _defaultSpeed,
    );
  }
  
  List<Segment> get segmentDetails {
    return _calculationService.calculateSegmentDetails(
      _waypoints,
      _segmentSpeeds,
      _useDefaultSpeed,
      _defaultSpeed,
    );
  }
  
  // Actions
  void addWaypoint(double lat, double lng) {
    final waypoint = Waypoint(
      id: const Uuid().v4(),
      lat: lat,
      lng: lng,
    );
    _waypoints.add(waypoint);
    _recalculateHourlyPositions();
    notifyListeners();
  }
  
  void removeWaypoint(int index) {
    _waypoints.removeAt(index);
    _updateSegmentSpeedsAfterRemove(index);
    _recalculateHourlyPositions();
    notifyListeners();
  }
  
  void updateWaypoint(int index, double lat, double lng) {
    _waypoints[index] = _waypoints[index].copyWith(lat: lat, lng: lng);
    _recalculateHourlyPositions();
    notifyListeners();
  }
  
  void insertWaypoint(int index, double lat, double lng) {
    final waypoint = Waypoint(
      id: const Uuid().v4(),
      lat: lat,
      lng: lng,
    );
    _waypoints.insert(index, waypoint);
    _updateSegmentSpeedsAfterInsert(index);
    _recalculateHourlyPositions();
    notifyListeners();
  }
  
  void clearAll() {
    _waypoints.clear();
    _segmentSpeeds.clear();
    _hourlyPositions.clear();
    _defaultSpeed = AppConstants.defaultSpeed;
    _useDefaultSpeed = false;
    _startTime = null;
    notifyListeners();
  }
  
  void setSegmentSpeed(int segmentIndex, double? speed) {
    _segmentSpeeds[segmentIndex] = speed;
    _recalculateHourlyPositions();
    notifyListeners();
  }
  
  void setDefaultSpeed(double speed) {
    _defaultSpeed = speed;
    _recalculateHourlyPositions();
    notifyListeners();
  }
  
  void setUseDefaultSpeed(bool value) {
    _useDefaultSpeed = value;
    _recalculateHourlyPositions();
    notifyListeners();
  }
  
  void setStartTime(DateTime? time) {
    _startTime = time;
    _recalculateHourlyPositions();
    notifyListeners();
  }
  
  void _recalculateHourlyPositions() {
    if (_startTime != null && _waypoints.length >= 2) {
      _hourlyPositions = _calculationService.calculateHourlyPositions(
        _waypoints,
        _segmentSpeeds,
        _useDefaultSpeed,
        _defaultSpeed,
        _startTime!,
      );
    } else {
      _hourlyPositions.clear();
    }
  }
  
  void _updateSegmentSpeedsAfterRemove(int index) {
    // Segment speed güncellemesi
    // İlk waypoint silinirse: ilk segment kaybolur
    // Son waypoint silinirse: son segment kaybolur
    // Ortadaki waypoint silinirse: iki segment birleşir
    Map<int, double?> newSpeeds = {};
    if (index == 0) {
      // İlk waypoint silindi
      _segmentSpeeds.forEach((key, value) {
        if (key > 0) newSpeeds[key - 1] = value;
      });
    } else if (index == _waypoints.length) {
      // Son waypoint silindi
      _segmentSpeeds.forEach((key, value) {
        if (key < index - 1) newSpeeds[key] = value;
      });
    } else {
      // Ortadaki waypoint silindi
      _segmentSpeeds.forEach((key, value) {
        if (key < index - 1) {
          newSpeeds[key] = value;
        } else if (key > index) {
          newSpeeds[key - 1] = value;
        }
      });
    }
    _segmentSpeeds = newSpeeds;
  }
  
  void _updateSegmentSpeedsAfterInsert(int index) {
    // Araya waypoint eklendiğinde segment'ler kayar
    Map<int, double?> newSpeeds = {};
    final oldSpeed = index > 0 ? _segmentSpeeds[index - 1] : null;
    
    _segmentSpeeds.forEach((key, value) {
      if (key < index - 1) {
        newSpeeds[key] = value;
      } else if (key == index - 1) {
        newSpeeds[key] = oldSpeed;
        newSpeeds[key + 1] = oldSpeed;
      } else {
        newSpeeds[key + 1] = value;
      }
    });
    _segmentSpeeds = newSpeeds;
  }
}
