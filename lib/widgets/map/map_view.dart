import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../../providers/route_provider.dart';
import '../../providers/navtex_provider.dart';
import '../../providers/analysis_provider.dart';
import '../../services/calculation_service.dart';
import '../../utils/constants.dart';
import 'waypoint_marker.dart';
import 'hourly_position_marker.dart';
import 'midpoint_marker.dart';
import 'route_polyline.dart';
import 'navtex_marker.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});
  
  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  final MapController _mapController = MapController();
  LatLng? _mousePosition;
  
  @override
  Widget build(BuildContext context) {
    return Consumer3<RouteProvider, NavtexProvider, AnalysisProvider>(
      builder: (context, routeProvider, navtexProvider, analysisProvider, child) {
        return Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: AppConstants.defaultMapCenter,
                initialZoom: AppConstants.defaultMapZoom,
                onTap: (tapPosition, point) {
                  // Waypoint ekle
                  routeProvider.addWaypoint(point.latitude, point.longitude);
                },
                onPointerHover: (event, point) {
                  setState(() {
                    _mousePosition = point;
                  });
                },
              ),
              children: [
                // Base tile layer
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.naviguard.app',
                ),
                
                // OpenSeaMap overlay (denizcilik detayları)
                TileLayer(
                  urlTemplate: 'https://tiles.openseamap.org/seamark/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.naviguard.app',
                ),
                
                // Route polyline
                if (routeProvider.waypoints.length > 1)
                  RoutePolyline(waypoints: routeProvider.waypoints),
                
                // Navtex markers (turuncu warning markers)
                if (navtexProvider.selectedMapPoints.isNotEmpty)
                  MarkerLayer(
                    markers: navtexProvider.selectedMapPoints.map((point) {
                      return Marker(
                        point: LatLng(point.lat, point.lng),
                        width: 32,
                        height: 32,
                        child: NavtexMarker(point: point),
                      );
                    }).toList(),
                  ),
                
                // Midpoint markers (araya waypoint ekleme butonları)
                if (routeProvider.waypoints.length > 1)
                  MarkerLayer(
                    markers: _buildMidpointMarkers(routeProvider),
                  ),
                
                // Waypoint markers
                MarkerLayer(
                  markers: _buildWaypointMarkers(routeProvider),
                ),
                
                // Hourly position markers (with weather data)
                if (routeProvider.hourlyPositions.isNotEmpty)
                  MarkerLayer(
                    markers: _buildHourlyPositionMarkers(routeProvider, analysisProvider),
                  ),
              ],
            ),
            
            // Mouse position display
            if (_mousePosition != null)
              Positioned(
                right: 16,
                bottom: 16,
                child: _MousePositionCard(
                  position: _mousePosition!,
                  lastWaypoint: routeProvider.waypoints.isNotEmpty
                      ? routeProvider.waypoints.last
                      : null,
                ),
              ),
          ],
        );
      },
    );
  }
  
  List<Marker> _buildWaypointMarkers(RouteProvider routeProvider) {
    return routeProvider.waypoints.asMap().entries.map((entry) {
      final index = entry.key;
      final waypoint = entry.value;
      
      return Marker(
        point: waypoint.position,
        width: AppConstants.markerSize,
        height: AppConstants.markerSize,
        child: WaypointMarker(
          number: index + 1,
          onMove: () {
            // Taşıma işlemi için dialog aç
            _showMoveDialog(context, routeProvider, index);
          },
          onDelete: () {
            routeProvider.removeWaypoint(index);
          },
        ),
      );
    }).toList();
  }
  
  List<Marker> _buildMidpointMarkers(RouteProvider routeProvider) {
    final markers = <Marker>[];
    for (int i = 0; i < routeProvider.waypoints.length - 1; i++) {
      final from = routeProvider.waypoints[i];
      final to = routeProvider.waypoints[i + 1];
      final midpoint = LatLng(
        (from.lat + to.lat) / 2,
        (from.lng + to.lng) / 2,
      );
      
      markers.add(
        Marker(
          point: midpoint,
          width: 32,
          height: 32,
          child: MidpointMarker(
            onTap: () {
              routeProvider.insertWaypoint(
                i + 1,
                midpoint.latitude,
                midpoint.longitude,
              );
            },
          ),
        ),
      );
    }
    return markers;
  }
  
  List<Marker> _buildHourlyPositionMarkers(RouteProvider routeProvider, AnalysisProvider analysisProvider) {
    return routeProvider.hourlyPositions.map((pos) {
      return Marker(
        point: pos.position,
        width: AppConstants.hourlyMarkerSize,
        height: AppConstants.hourlyMarkerSize,
        child: HourlyPositionMarker(
          hour: pos.hour,
          position: pos,
          weatherData: analysisProvider.weatherData,
        ),
      );
    }).toList();
  }
  
  void _showMoveDialog(BuildContext context, RouteProvider routeProvider, int index) {
    final waypoint = routeProvider.waypoints[index];
    final latController = TextEditingController(text: waypoint.lat.toStringAsFixed(6));
    final lngController = TextEditingController(text: waypoint.lng.toStringAsFixed(6));
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppConstants.secondaryDark,
        title: Text(
          'Waypoint #${index + 1} Düzenle',
          style: const TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: latController,
              decoration: const InputDecoration(
                labelText: 'Enlem (Latitude)',
                labelStyle: TextStyle(color: Colors.white70),
              ),
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: lngController,
              decoration: const InputDecoration(
                labelText: 'Boylam (Longitude)',
                labelStyle: TextStyle(color: Colors.white70),
              ),
              style: const TextStyle(color: Colors.white),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          TextButton(
            onPressed: () {
              final lat = double.tryParse(latController.text);
              final lng = double.tryParse(lngController.text);
              
              if (lat != null && lng != null) {
                routeProvider.updateWaypoint(index, lat, lng);
                Navigator.pop(context);
              }
            },
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
  }
}

class _MousePositionCard extends StatelessWidget {
  final LatLng position;
  final dynamic lastWaypoint;
  
  const _MousePositionCard({
    required this.position,
    this.lastWaypoint,
  });
  
  @override
  Widget build(BuildContext context) {
    double? distanceFromLast;
    if (lastWaypoint != null) {
      final calcService = CalculationService();
      distanceFromLast = calcService.calculateDistance(
        lastWaypoint!.lat,
        lastWaypoint!.lng,
        position.latitude,
        position.longitude,
      );
    }
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppConstants.secondaryDark.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Koordinatlar',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Lat: ${position.latitude.toStringAsFixed(4)}°',
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          Text(
            'Lon: ${position.longitude.toStringAsFixed(4)}°',
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          if (distanceFromLast != null) ...[
            const Divider(color: Colors.white24, height: 16),
            const Text(
              'Son WP\'den Mesafe',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${distanceFromLast.toStringAsFixed(2)} NM',
              style: const TextStyle(
                color: AppConstants.primaryBlue,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
