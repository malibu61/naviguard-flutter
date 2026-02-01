import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/hourly_position.dart';
import '../../models/weather_data.dart';
import '../../utils/constants.dart';

class HourlyPositionMarker extends StatelessWidget {
  final int hour;
  final HourlyPosition position;
  final List<WeatherData> weatherData;
  
  const HourlyPositionMarker({
    super.key,
    required this.hour,
    required this.position,
    required this.weatherData,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showPositionDetails(context);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.purple.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Center(
          child: Text(
            '+${hour}h',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 10,
            ),
          ),
        ),
      ),
    );
  }
  
  void _showPositionDetails(BuildContext context) {
    final dateFormat = DateFormat('dd.MM.yyyy HH:mm');
    
    // Position'a karşılık gelen weather data'yı bul
    final weather = weatherData.firstWhere(
      (w) => w.time.substring(0, 16) == position.time.toIso8601String().substring(0, 16),
      orElse: () => WeatherData(time: position.time.toIso8601String()),
    );
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppConstants.secondaryDark,
        title: Text(
          '+$hour Saat Sonra',
          style: const TextStyle(color: AppConstants.primaryBlue),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow('Tarih & Saat (UTC)', dateFormat.format(position.time)),
              _buildInfoRow('Enlem', '${position.lat.toStringAsFixed(4)}°'),
              _buildInfoRow('Boylam', '${position.lng.toStringAsFixed(4)}°'),
              _buildInfoRow('Mesafe', '${position.distance.toStringAsFixed(2)} NM'),
              
              // Hava Durumu
              if (weather.temperature2m != null ||
                  weather.windspeed10m != null ||
                  weather.waveHeight != null) ...[
                const SizedBox(height: 16),
                const Divider(color: Colors.white24),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Icon(Icons.wb_sunny, size: 16, color: AppConstants.primaryBlue),
                    SizedBox(width: 8),
                    Text(
                      'Hava Durumu',
                      style: TextStyle(
                        color: AppConstants.primaryBlue,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (weather.temperature2m != null)
                  _buildInfoRow('Sıcaklık (2m)', '${weather.temperature2m!.toStringAsFixed(1)}°C'),
                if (weather.windspeed10m != null)
                  _buildInfoRow('Rüzgar Hızı (10m)', '${weather.windspeed10m!.toStringAsFixed(1)} m/s'),
                if (weather.winddirection10m != null)
                  _buildInfoRow('Rüzgar Yönü', '${weather.winddirection10m!.toStringAsFixed(0)}°'),
                if (weather.visibility != null)
                  _buildInfoRow('Görüş Mesafesi', '${weather.visibility!.toStringAsFixed(1)} km'),
                if (weather.cloudcover != null)
                  _buildInfoRow('Bulut Örtüsü', '${weather.cloudcover!.toStringAsFixed(0)}%'),
                if (weather.surfacePressure != null)
                  _buildInfoRow('Yüzey Basıncı', '${weather.surfacePressure!.toStringAsFixed(1)} hPa'),
                if (weather.waveHeight != null)
                  _buildInfoRow('Dalga Yüksekliği', '${weather.waveHeight!.toStringAsFixed(2)} m'),
                if (weather.wavePeriod != null)
                  _buildInfoRow('Dalga Periyodu', '${weather.wavePeriod!.toStringAsFixed(1)} s'),
                if (weather.waveDirection != null)
                  _buildInfoRow('Dalga Yönü', '${weather.waveDirection!.toStringAsFixed(0)}°'),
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
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
