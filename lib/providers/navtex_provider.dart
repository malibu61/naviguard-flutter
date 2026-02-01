import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../config/api_config.dart';
import '../models/navtex_announcement.dart';
import '../utils/navtex_utils.dart';

class NavtexProvider with ChangeNotifier {
  NavtexResponse? _navtexData;
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';
  Set<int> _selectedIndices = {};
  
  NavtexResponse? get navtexData => _navtexData;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  Set<int> get selectedIndices => Set.unmodifiable(_selectedIndices);
  
  List<NavtexAnnouncement> get announcements => _navtexData?.announcements ?? [];
  
  List<NavtexAnnouncement> get filteredAnnouncements {
    if (_searchQuery.isEmpty) return announcements;
    
    final query = _searchQuery.toLowerCase();
    return announcements.where((ann) {
      final title = (ann.title ?? '').toLowerCase();
      final content = (ann.content ?? '').toLowerCase();
      return title.contains(query) || content.contains(query);
    }).toList();
  }
  
  List<NavtexMapPoint> get selectedMapPoints {
    final points = <NavtexMapPoint>[];
    for (final index in _selectedIndices) {
      if (index < announcements.length) {
        final announcement = announcements[index];
        points.addAll(NavtexUtils.announcementToPoints(announcement));
      }
    }
    return points;
  }
  
  Future<void> loadNavtexData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final url = Uri.parse(ApiConfig.getFullUrl(ApiConfig.navtex));
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _navtexData = NavtexResponse.fromJson(data);
        _error = null;
      } else {
        throw Exception('HTTP ${response.statusCode}');
      }
    } catch (e) {
      _error = 'Navtex verileri yüklenemedi: $e';
      _navtexData = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
  
  void toggleSelection(int index) {
    if (_selectedIndices.contains(index)) {
      _selectedIndices.remove(index);
    } else {
      _selectedIndices.add(index);
    }
    notifyListeners();
  }
  
  void selectAllFiltered() {
    final filtered = filteredAnnouncements;
    for (final ann in filtered) {
      final index = announcements.indexOf(ann);
      if (index >= 0 && ann.ltdlng != null && ann.ltdlng!.isNotEmpty) {
        _selectedIndices.add(index);
      }
    }
    notifyListeners();
  }
  
  void clearSelection() {
    _selectedIndices.clear();
    notifyListeners();
  }
}
