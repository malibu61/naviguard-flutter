import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/navtex_announcement.dart';
import '../../utils/constants.dart';

class NavtexMarker extends StatelessWidget {
  final NavtexMapPoint point;
  
  const NavtexMarker({
    super.key,
    required this.point,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showDetails(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.orange,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 4,
            ),
          ],
        ),
        child: const Center(
          child: Icon(
            Icons.warning_amber_rounded,
            color: Colors.white,
            size: 16,
          ),
        ),
      ),
    );
  }
  
  void _showDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppConstants.secondaryDark,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                point.navtexId,
                style: const TextStyle(
                  color: Colors.orange,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (point.navtexTitle != null) ...[
                Text(
                  point.navtexTitle!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              if (point.navtexContent != null) ...[
                Text(
                  point.navtexContent!,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              _buildInfoRow('Enlem', '${point.lat.toStringAsFixed(4)}°'),
              _buildInfoRow('Boylam', '${point.lng.toStringAsFixed(4)}°'),
              if (point.navtexDetailUrl != null) ...[
                const SizedBox(height: 16),
                InkWell(
                  onTap: () => _launchUrl(point.navtexDetailUrl!),
                  child: const Row(
                    children: [
                      Icon(Icons.open_in_new, size: 16, color: AppConstants.primaryBlue),
                      SizedBox(width: 8),
                      Text(
                        'Detay sayfasına git',
                        style: TextStyle(
                          color: AppConstants.primaryBlue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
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
  
  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
