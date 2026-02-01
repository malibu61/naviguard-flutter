import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class WaypointMarker extends StatelessWidget {
  final int number;
  final VoidCallback onMove;
  final VoidCallback onDelete;
  
  const WaypointMarker({
    super.key,
    required this.number,
    required this.onMove,
    required this.onDelete,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showContextMenu(context);
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Shadow
          Positioned(
            top: 32,
            child: Container(
              width: 12,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
          
          // Pin
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppConstants.primaryBlue,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
            ],
          ),
        ],
      ),
    );
  }
  
  void _showContextMenu(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppConstants.secondaryDark,
        title: Text(
          'Waypoint #$number',
          style: const TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.open_with, color: AppConstants.primaryBlue),
              title: const Text('Taşı', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                onMove();
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: AppConstants.redColor),
              title: const Text('Sil', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                onDelete();
              },
            ),
          ],
        ),
      ),
    );
  }
}
