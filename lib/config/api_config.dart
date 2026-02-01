class ApiConfig {
  static const String baseUrl = 'https://192.168.1.103:7279';
  
  // Endpoints
  static const String analyzeRoute = '/api/AiAssistant/analyze-route';
  static const String waterZoneDetect = '/api/waterzone/detect';
  static const String weatherCoordinates = '/api/weather/coordinates/combined';
  static const String navtex = '/api/Navtex';
  
  // Helper
  static String getFullUrl(String endpoint) => '$baseUrl$endpoint';
}
