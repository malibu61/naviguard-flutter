// Storage service için şimdilik basit bir sınıf
// İleride SharedPreferences veya Hive eklenebilir

class StorageService {
  // Rota kaydetme
  Future<void> saveRoute(String name, Map<String, dynamic> routeData) async {
    // TODO: Implement storage
  }
  
  // Rota yükleme
  Future<Map<String, dynamic>?> loadRoute(String name) async {
    // TODO: Implement storage
    return null;
  }
  
  // Kaydedilmiş rotaları listeleme
  Future<List<String>> getSavedRoutes() async {
    // TODO: Implement storage
    return [];
  }
  
  // Rota silme
  Future<void> deleteRoute(String name) async {
    // TODO: Implement storage
  }
}
