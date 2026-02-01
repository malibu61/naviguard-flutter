import 'package:json_annotation/json_annotation.dart';

part 'weather_data.g.dart';

@JsonSerializable()
class WeatherData {
  final String time; // UTC ISO string
  @JsonKey(name: 'temperature_2m')
  final double? temperature2m;
  @JsonKey(name: 'windspeed_10m')
  final double? windspeed10m;
  @JsonKey(name: 'winddirection_10m')
  final double? winddirection10m;
  final double? visibility;
  final double? cloudcover;
  @JsonKey(name: 'surface_pressure')
  final double? surfacePressure;
  @JsonKey(name: 'wave_height')
  final double? waveHeight;
  @JsonKey(name: 'wave_period')
  final double? wavePeriod;
  @JsonKey(name: 'wave_direction')
  final double? waveDirection;
  
  WeatherData({
    required this.time,
    this.temperature2m,
    this.windspeed10m,
    this.winddirection10m,
    this.visibility,
    this.cloudcover,
    this.surfacePressure,
    this.waveHeight,
    this.wavePeriod,
    this.waveDirection,
  });
  
  factory WeatherData.fromJson(Map<String, dynamic> json) => _$WeatherDataFromJson(json);
  Map<String, dynamic> toJson() => _$WeatherDataToJson(this);
}

@JsonSerializable()
class WaterZoneResult {
  final double lat;
  final double lng;
  final WaterZoneInfo waterZone;
  
  WaterZoneResult({
    required this.lat,
    required this.lng,
    required this.waterZone,
  });
  
  factory WaterZoneResult.fromJson(Map<String, dynamic> json) => _$WaterZoneResultFromJson(json);
  Map<String, dynamic> toJson() => _$WaterZoneResultToJson(this);
}

@JsonSerializable()
class WaterZoneInfo {
  final String zone;
  final String? country;
  final String? countryCode;
  final String description;
  final String flag;
  final bool territorialSea;
  final double? distanceFromCoast;
  
  WaterZoneInfo({
    required this.zone,
    this.country,
    this.countryCode,
    required this.description,
    required this.flag,
    required this.territorialSea,
    this.distanceFromCoast,
  });
  
  factory WaterZoneInfo.fromJson(Map<String, dynamic> json) => _$WaterZoneInfoFromJson(json);
  Map<String, dynamic> toJson() => _$WaterZoneInfoToJson(this);
}
