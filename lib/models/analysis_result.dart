import 'package:json_annotation/json_annotation.dart';

part 'analysis_result.g.dart';

@JsonSerializable()
class AnalysisResult {
  final String response; // Markdown formatted AI response
  
  AnalysisResult({
    required this.response,
  });
  
  factory AnalysisResult.fromJson(Map<String, dynamic> json) => _$AnalysisResultFromJson(json);
  Map<String, dynamic> toJson() => _$AnalysisResultToJson(this);
}
