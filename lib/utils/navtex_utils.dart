import 'package:latlong2/latlong.dart';
import '../models/navtex_announcement.dart';

class NavtexUtils {
  /// Navtex koordinat formatı: "42 20.70 K" (derece dakika yön) -> ondalık derece
  /// K/G = Kuzey/Güney, D/B = Doğu/Batı
  static double? parseCoordPart(String? str, bool isLat) {
    if (str == null || str.isEmpty) return null;
    
    final parts = str.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) return null;
    
    final deg = double.tryParse(parts[0]);
    final min = double.tryParse(parts[1]);
    if (deg == null || min == null) return null;
    
    final dir = (parts.length > 2 ? parts[2] : '').toUpperCase();
    double sign = 1;
    
    if (isLat) {
      if (dir == 'G' || dir == 'S') sign = -1; // Güney
    } else {
      if (dir == 'B' || dir == 'W') sign = -1; // Batı
    }
    
    return (deg + min / 60) * sign;
  }
  
  /// Navtex koordinatını LatLng'ye çevir
  static LatLng? parseNavtexCoord(NavtexCoordinate coord) {
    final lat = parseCoordPart(coord.latitude, true);
    final lng = parseCoordPart(coord.longitude, false);
    
    if (lat == null || lng == null) return null;
    return LatLng(lat, lng);
  }
  
  /// Bir duyurunun tüm koordinatlarını NavtexMapPoint listesine çevir
  static List<NavtexMapPoint> announcementToPoints(NavtexAnnouncement announcement) {
    if (announcement.ltdlng == null) return [];
    
    final points = <NavtexMapPoint>[];
    for (final coord in announcement.ltdlng!) {
      final latLng = parseNavtexCoord(coord);
      if (latLng != null) {
        points.add(NavtexMapPoint(
          lat: latLng.latitude,
          lng: latLng.longitude,
          navtexId: announcement.id,
          navtexTitle: announcement.title,
          navtexContent: announcement.content,
          navtexDetailUrl: announcement.detailUrl,
        ));
      }
    }
    return points;
  }
}
