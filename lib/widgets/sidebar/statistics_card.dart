import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class StatisticsCard extends StatelessWidget {
  final double totalDistance;
  final double estimatedTime;
  
  const StatisticsCard({
    super.key,
    required this.totalDistance,
    required this.estimatedTime,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppConstants.secondaryDark,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildStat(
              label: 'Toplam Mesafe',
              value: totalDistance.toStringAsFixed(2),
              unit: 'NM',
              icon: Icons.straighten,
            ),
          ),
          if (estimatedTime > 0 && totalDistance > 0) ...[
            const SizedBox(width: 16),
            Expanded(
              child: _buildStat(
                label: 'Tahmini Süre',
                value: estimatedTime.toStringAsFixed(1),
                unit: 'saat',
                icon: Icons.schedule,
              ),
            ),
          ],
        ],
      ),
    );
  }
  
  Widget _buildStat({
    required String label,
    required String value,
    required String unit,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: Colors.white70),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value,
                style: const TextStyle(
                  color: AppConstants.primaryBlue,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: ' $unit',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
