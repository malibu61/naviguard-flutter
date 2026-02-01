// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'navtex_announcement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NavtexResponse _$NavtexResponseFromJson(Map<String, dynamic> json) =>
    NavtexResponse(
      announcements: (json['announcements'] as List<dynamic>)
          .map((e) => NavtexAnnouncement.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NavtexResponseToJson(NavtexResponse instance) =>
    <String, dynamic>{
      'announcements': instance.announcements,
    };

NavtexAnnouncement _$NavtexAnnouncementFromJson(Map<String, dynamic> json) =>
    NavtexAnnouncement(
      id: json['id'] as String,
      title: json['title'] as String?,
      content: json['content'] as String?,
      date: json['date'] as String?,
      detailUrl: json['detailUrl'] as String?,
      ltdlng: (json['ltdlng'] as List<dynamic>?)
          ?.map((e) => NavtexCoordinate.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NavtexAnnouncementToJson(
        NavtexAnnouncement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'date': instance.date,
      'detailUrl': instance.detailUrl,
      'ltdlng': instance.ltdlng,
    };

NavtexCoordinate _$NavtexCoordinateFromJson(Map<String, dynamic> json) =>
    NavtexCoordinate(
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
    );

Map<String, dynamic> _$NavtexCoordinateToJson(NavtexCoordinate instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

NavtexMapPoint _$NavtexMapPointFromJson(Map<String, dynamic> json) =>
    NavtexMapPoint(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      navtexId: json['navtexId'] as String,
      navtexTitle: json['navtexTitle'] as String?,
      navtexContent: json['navtexContent'] as String?,
      navtexDetailUrl: json['navtexDetailUrl'] as String?,
    );

Map<String, dynamic> _$NavtexMapPointToJson(NavtexMapPoint instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
      'navtexId': instance.navtexId,
      'navtexTitle': instance.navtexTitle,
      'navtexContent': instance.navtexContent,
      'navtexDetailUrl': instance.navtexDetailUrl,
    };
