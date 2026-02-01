import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class AppConstants {
  // Mesafe hesaplama
  static const double earthRadiusNauticalMiles = 3440.065;
  
  // Varsayılan değerler
  static const double defaultSpeed = 12.0; // Knots
  static const double defaultMapZoom = 6.0;
  static const LatLng defaultMapCenter = LatLng(39.0, 35.0); // Akdeniz
  
  // Limits
  static const double minSpeed = 0.0;
  static const double maxSpeed = 50.0;
  
  // Colors
  static const Color primaryBlue = Color(0xFF3B82F6);
  static const Color darkBackground = Color(0xFF1A202C);
  static const Color secondaryDark = Color(0xFF2D3748);
  static const Color redColor = Color(0xFFEF4444);
  static const Color greenColor = Color(0xFF10B981);
  
  // Marker sizes
  static const double markerSize = 40.0;
  static const double hourlyMarkerSize = 24.0;
}
