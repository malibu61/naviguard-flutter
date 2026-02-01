import 'package:json_annotation/json_annotation.dart';

part 'navtex_announcement.g.dart';

@JsonSerializable()
class NavtexResponse {
  final List<NavtexAnnouncement> announcements;
  
  NavtexResponse({
    required this.announcements,
  });
  
  factory NavtexResponse.fromJson(Map<String, dynamic> json) => _$NavtexResponseFromJson(json);
  Map<String, dynamic> toJson() => _$NavtexResponseToJson(this);
}

@JsonSerializable()
class NavtexAnnouncement {
  final String id;
  final String? title;
  final String? content;
  final String? date;
  final String? detailUrl;
  final List<NavtexCoordinate>? ltdlng;
  
  NavtexAnnouncement({
    required this.id,
    this.title,
    this.content,
    this.date,
    this.detailUrl,
    this.ltdlng,
  });
  
  factory NavtexAnnouncement.fromJson(Map<String, dynamic> json) => _$NavtexAnnouncementFromJson(json);
  Map<String, dynamic> toJson() => _$NavtexAnnouncementToJson(this);
}

@JsonSerializable()
class NavtexCoordinate {
  final String? latitude;
  final String? longitude;
  
  NavtexCoordinate({
    this.latitude,
    this.longitude,
  });
  
  factory NavtexCoordinate.fromJson(Map<String, dynamic> json) => _$NavtexCoordinateFromJson(json);
  Map<String, dynamic> toJson() => _$NavtexCoordinateToJson(this);
}

@JsonSerializable()
class NavtexMapPoint {
  final double lat;
  final double lng;
  final String navtexId;
  final String? navtexTitle;
  final String? navtexContent;
  final String? navtexDetailUrl;
  
  NavtexMapPoint({
    required this.lat,
    required this.lng,
    required this.navtexId,
    this.navtexTitle,
    this.navtexContent,
    this.navtexDetailUrl,
  });
  
  factory NavtexMapPoint.fromJson(Map<String, dynamic> json) => _$NavtexMapPointFromJson(json);
  Map<String, dynamic> toJson() => _$NavtexMapPointToJson(this);
}
