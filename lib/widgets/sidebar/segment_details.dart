import 'package:flutter/material.dart';
import '../../models/segment.dart';
import '../../utils/constants.dart';

class SegmentDetails extends StatelessWidget {
  final List<Segment> segments;
  
  const SegmentDetails({
    super.key,
    required this.segments,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.route, size: 18, color: Colors.white70),
            const SizedBox(width: 8),
            const Text(
              'Segment Detayları',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...segments.map((segment) {
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppConstants.secondaryDark,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppConstants.primaryBlue.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '#${segment.index + 1} → #${segment.index + 2}',
                    style: const TextStyle(
                      color: AppConstants.primaryBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                _buildDetailRow('Mesafe', '${segment.distance.toStringAsFixed(2)} NM'),
                _buildDetailRow('Hız', '${segment.speed.toStringAsFixed(1)} kn'),
                _buildDetailRow('Pruva', '${segment.heading.toStringAsFixed(0)}°'),
                if (segment.time != null)
                  _buildDetailRow('Süre', '${segment.time!.toStringAsFixed(2)} saat'),
              ],
            ),
          );
        }),
      ],
    );
  }
  
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
