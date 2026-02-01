import 'package:flutter/material.dart';
import '../../models/waypoint.dart';
import '../../utils/constants.dart';

class WaypointList extends StatelessWidget {
  final List<Waypoint> waypoints;
  final Map<int, double?> segmentSpeeds;
  final Function(int, double?) onSegmentSpeedChange;
  final Function(int) onWaypointRemove;
  final double defaultSpeed;
  final Function(double) onDefaultSpeedChange;
  final bool useDefaultSpeed;
  final Function(bool) onUseDefaultSpeedChange;
  
  const WaypointList({
    super.key,
    required this.waypoints,
    required this.segmentSpeeds,
    required this.onSegmentSpeedChange,
    required this.onWaypointRemove,
    required this.defaultSpeed,
    required this.onDefaultSpeedChange,
    required this.useDefaultSpeed,
    required this.onUseDefaultSpeedChange,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.location_on, size: 18, color: Colors.white70),
            const SizedBox(width: 8),
            const Text(
              'Waypoint Listesi',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        
        // Varsayılan Sürat
        if (waypoints.isNotEmpty) ...[
          CheckboxListTile(
            value: useDefaultSpeed,
            onChanged: (value) => onUseDefaultSpeedChange(value ?? false),
            title: const Text(
              'Tüm aralıklar için varsayılan sürat kullan',
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
            controlAffinity: ListTileControlAffinity.leading,
            dense: true,
            contentPadding: EdgeInsets.zero,
          ),
          if (useDefaultSpeed) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Text(
                  'Varsayılan Sürat:',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: TextEditingController(
                      text: defaultSpeed.toStringAsFixed(1),
                    ),
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      suffixText: 'knots',
                      isDense: true,
                    ),
                    style: const TextStyle(color: Colors.white),
                    onChanged: (value) {
                      final speed = double.tryParse(value);
                      if (speed != null) {
                        onDefaultSpeedChange(speed);
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
        ],
        
        // Waypoint'ler
        if (waypoints.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppConstants.secondaryDark,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text(
                'Haritaya tıklayarak waypoint ekleyin',
                style: TextStyle(color: Colors.white54),
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ...waypoints.asMap().entries.map((entry) {
            final index = entry.key;
            final waypoint = entry.value;
            final isLastWaypoint = index == waypoints.length - 1;
            
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: AppConstants.secondaryDark,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: AppConstants.primaryBlue,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lat: ${waypoint.lat.toStringAsFixed(4)}°',
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        Text(
                          'Lon: ${waypoint.lng.toStringAsFixed(4)}°',
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.close, color: AppConstants.redColor),
                      onPressed: () => onWaypointRemove(index),
                    ),
                  ),
                  
                  // Segment hızı (son waypoint değilse)
                  if (!isLastWaypoint)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Row(
                        children: [
                          const Text(
                            'Hız:',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: TextEditingController(
                                text: segmentSpeeds[index]?.toStringAsFixed(1) ?? '',
                              ),
                              enabled: !useDefaultSpeed,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                hintText: '12',
                                suffixText: 'knots',
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                              ),
                              style: TextStyle(
                                color: useDefaultSpeed ? Colors.white38 : Colors.white,
                                fontSize: 12,
                              ),
                              onChanged: (value) {
                                final speed = double.tryParse(value);
                                onSegmentSpeedChange(index, speed);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          }),
      ],
    );
  }
}
