import 'package:flutter/material.dart';
import '../../models/waypoint.dart';
import '../../utils/constants.dart';

class WaypointPopup extends StatelessWidget {
  final Waypoint waypoint;
  final int index;
  final VoidCallback onDelete;

  const WaypointPopup({
    super.key,
    required this.waypoint,
    required this.index,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Waypoint ${index + 1}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoRow('Latitude', waypoint.lat.toStringAsFixed(6)),
          const SizedBox(height: 8),
          _buildInfoRow('Longitude', waypoint.lng.toStringAsFixed(6)),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onDelete();
          },
          child: const Text(
            'Sil',
            style: TextStyle(color: AppConstants.redColor),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Kapat'),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
