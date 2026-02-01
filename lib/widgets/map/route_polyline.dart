import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import '../../models/waypoint.dart';
import '../../utils/constants.dart';

class RoutePolyline extends StatelessWidget {
  final List<Waypoint> waypoints;
  
  const RoutePolyline({
    super.key,
    required this.waypoints,
  });
  
  @override
  Widget build(BuildContext context) {
    return PolylineLayer(
      polylines: [
        Polyline(
          points: waypoints.map((wp) => wp.position).toList(),
          strokeWidth: 3,
          color: AppConstants.primaryBlue,
        ),
      ],
    );
  }
}
