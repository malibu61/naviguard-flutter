import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/route_provider.dart';
import '../../providers/analysis_provider.dart';
import '../../utils/constants.dart';
import 'waypoint_list.dart';
import 'segment_details.dart';
import 'statistics_card.dart';
import '../dialogs/analysis_dialog.dart';

class SidebarPanel extends StatefulWidget {
  const SidebarPanel({super.key});
  
  @override
  State<SidebarPanel> createState() => _SidebarPanelState();
}

class _SidebarPanelState extends State<SidebarPanel> {
  DateTime? _startTime;
  
  @override
  Widget build(BuildContext context) {
    return Consumer2<RouteProvider, AnalysisProvider>(
      builder: (context, routeProvider, analysisProvider, child) {
        return Column(
          children: [
            // Header - Title
            Container(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  const Icon(Icons.navigation, color: AppConstants.primaryBlue, size: 32),
                  const SizedBox(width: 12),
                  const Text(
                    'NaviGuard',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            
            const Divider(color: Colors.white24, thickness: 1),
            
            // Content - Scrollable
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Başlangıç Saati
                    _buildStartTimeSection(routeProvider),
                    
                    const SizedBox(height: 16),
                    const Divider(color: Colors.white24),
                    const SizedBox(height: 16),
                    
                    // İstatistikler
                    StatisticsCard(
                      totalDistance: routeProvider.totalDistance,
                      estimatedTime: routeProvider.estimatedTime,
                    ),
                    
                    const SizedBox(height: 16),
                    const Divider(color: Colors.white24),
                    const SizedBox(height: 16),
                    
                    // Saatlik Konumlar
                    if (_startTime != null && routeProvider.hourlyPositions.isNotEmpty)
                      _buildHourlyPositions(routeProvider),
                    
                    // Waypoint Listesi
                    WaypointList(
                      waypoints: routeProvider.waypoints,
                      segmentSpeeds: routeProvider.segmentSpeeds,
                      onSegmentSpeedChange: routeProvider.setSegmentSpeed,
                      onWaypointRemove: routeProvider.removeWaypoint,
                      defaultSpeed: routeProvider.defaultSpeed,
                      onDefaultSpeedChange: routeProvider.setDefaultSpeed,
                      useDefaultSpeed: routeProvider.useDefaultSpeed,
                      onUseDefaultSpeedChange: routeProvider.setUseDefaultSpeed,
                    ),
                    
                    // Segment Detayları
                    if (routeProvider.segmentDetails.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      const Divider(color: Colors.white24),
                      const SizedBox(height: 16),
                      SegmentDetails(segments: routeProvider.segmentDetails),
                    ],
                  ],
                ),
              ),
            ),
            
            // Action Buttons
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppConstants.darkBackground,
                border: Border(
                  top: BorderSide(color: Colors.white24, width: 1),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: routeProvider.waypoints.length >= 2 && !analysisProvider.isAnalyzing
                          ? () => _analyzeRoute(context, routeProvider, analysisProvider)
                          : null,
                      icon: analysisProvider.isAnalyzing
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.analytics),
                      label: Text(
                        analysisProvider.isAnalyzing
                            ? 'Analiz Ediliyor...'
                            : 'Rotayı Analiz Et',
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shadowColor: Colors.transparent,
                      ),
                    ),
                  ),
                  if (routeProvider.waypoints.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          routeProvider.clearAll();
                          analysisProvider.clearAnalysis();
                          setState(() {
                            _startTime = null;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppConstants.redColor),
                          foregroundColor: AppConstants.redColor,
                          elevation: 0,
                          shadowColor: Colors.transparent,
                        ),
                        child: const Text('Tümünü Temizle'),
                      ),
                    ),
                  ],
                  if (routeProvider.waypoints.length < 2)
                    const Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        'Analiz için en az 2 waypoint gereklidir',
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
  
  Widget _buildStartTimeSection(RouteProvider routeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.access_time, size: 16, color: Colors.white70),
            SizedBox(width: 8),
            Text(
              'Başlangıç Saati (UTC)',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => _selectStartTime(context, routeProvider),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppConstants.secondaryDark,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.white70),
                const SizedBox(width: 12),
                Text(
                  _startTime != null
                      ? _formatDateTime(_startTime!)
                      : 'Başlangıç saatini seçin',
                  style: TextStyle(
                    color: _startTime != null ? Colors.white : Colors.white54,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildHourlyPositions(RouteProvider routeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.access_time, size: 18, color: Colors.white70),
            SizedBox(width: 8),
            Text(
              'Saatlik Konumlar (UTC)',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...routeProvider.hourlyPositions.map((pos) {
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppConstants.secondaryDark,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '+${pos.hour}s',
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _formatDateTime(pos.time),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        'Lat: ${pos.lat.toStringAsFixed(4)}° | Lon: ${pos.lng.toStringAsFixed(4)}°',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 16),
        const Divider(color: Colors.white24),
        const SizedBox(height: 16),
      ],
    );
  }
  
  Future<void> _selectStartTime(BuildContext context, RouteProvider routeProvider) async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startTime ?? DateTime.now().toUtc(),
      firstDate: DateTime.now().toUtc().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().toUtc().add(const Duration(days: 365)),
    );
    
    if (date != null && context.mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_startTime ?? DateTime.now().toUtc()),
      );
      
      if (time != null) {
        final dateTime = DateTime(
          date.year,
          date.month,
          date.day,
          time.hour,
          time.minute,
        ).toUtc();
        
        setState(() {
          _startTime = dateTime;
        });
        routeProvider.setStartTime(dateTime);
      }
    }
  }
  
  Future<void> _analyzeRoute(
    BuildContext context,
    RouteProvider routeProvider,
    AnalysisProvider analysisProvider,
  ) async {
    // Segment speed'leri temizle
    final cleanedSpeeds = List<double>.generate(
      routeProvider.waypoints.length - 1,
      (index) {
        if (routeProvider.useDefaultSpeed) {
          return routeProvider.defaultSpeed;
        } else {
          return routeProvider.segmentSpeeds[index] ?? AppConstants.defaultSpeed;
        }
      },
    );
    
    await analysisProvider.analyzeRoute(
      waypoints: routeProvider.waypoints,
      segmentSpeeds: cleanedSpeeds,
      totalDistance: routeProvider.totalDistance,
      estimatedTime: routeProvider.estimatedTime,
      segments: routeProvider.segmentDetails,
      hourlyPositions: routeProvider.hourlyPositions,
    );
    
    if (context.mounted) {
      if (analysisProvider.analysisResult != null) {
        showDialog(
          context: context,
          builder: (context) => AnalysisDialog(
            result: analysisProvider.analysisResult!,
          ),
        );
      } else if (analysisProvider.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Analiz hatası: ${analysisProvider.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  
  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}.${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
