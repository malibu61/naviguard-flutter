// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherData _$WeatherDataFromJson(Map<String, dynamic> json) => WeatherData(
      time: json['time'] as String,
      temperature2m: (json['temperature_2m'] as num?)?.toDouble(),
      windspeed10m: (json['windspeed_10m'] as num?)?.toDouble(),
      winddirection10m: (json['winddirection_10m'] as num?)?.toDouble(),
      visibility: (json['visibility'] as num?)?.toDouble(),
      cloudcover: (json['cloudcover'] as num?)?.toDouble(),
      surfacePressure: (json['surface_pressure'] as num?)?.toDouble(),
      waveHeight: (json['wave_height'] as num?)?.toDouble(),
      wavePeriod: (json['wave_period'] as num?)?.toDouble(),
      waveDirection: (json['wave_direction'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$WeatherDataToJson(WeatherData instance) =>
    <String, dynamic>{
      'time': instance.time,
      'temperature_2m': instance.temperature2m,
      'windspeed_10m': instance.windspeed10m,
      'winddirection_10m': instance.winddirection10m,
      'visibility': instance.visibility,
      'cloudcover': instance.cloudcover,
      'surface_pressure': instance.surfacePressure,
      'wave_height': instance.waveHeight,
      'wave_period': instance.wavePeriod,
      'wave_direction': instance.waveDirection,
    };

WaterZoneResult _$WaterZoneResultFromJson(Map<String, dynamic> json) =>
    WaterZoneResult(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      waterZone: WaterZoneInfo.fromJson(json['waterZone'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WaterZoneResultToJson(WaterZoneResult instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
      'waterZone': instance.waterZone,
    };

WaterZoneInfo _$WaterZoneInfoFromJson(Map<String, dynamic> json) =>
    WaterZoneInfo(
      zone: json['zone'] as String,
      country: json['country'] as String?,
      countryCode: json['countryCode'] as String?,
      description: json['description'] as String,
      flag: json['flag'] as String,
      territorialSea: json['territorialSea'] as bool,
      distanceFromCoast: (json['distanceFromCoast'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$WaterZoneInfoToJson(WaterZoneInfo instance) =>
    <String, dynamic>{
      'zone': instance.zone,
      'country': instance.country,
      'countryCode': instance.countryCode,
      'description': instance.description,
      'flag': instance.flag,
      'territorialSea': instance.territorialSea,
      'distanceFromCoast': instance.distanceFromCoast,
    };
