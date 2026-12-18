import 'package:mobileapp_alert_app/index.dart';

class AnalysisModel {
  List<AnalyzeModel>? analysis;
  String? title;
  String? affiliateCode;
  String? comment;
  String? summary;
  List<StatsModel>? stats;

  AnalysisModel({
    this.analysis,
    this.affiliateCode,
    this.title,
    this.comment,
    this.summary,
    this.stats
  });

  factory AnalysisModel.fromJson(Map<String, dynamic> json) => AnalysisModel(
      analysis: json["analysis"] != null ? List<AnalyzeModel>.from(json["analysis"].map((x) => AnalyzeModel.fromJson(x))) : null,
      affiliateCode: json["affiliateCode"].toString(),
      title: json["title"].toString(),
      comment: json["comment"].toString(),
      summary: json["summary"].toString(),
      // stats: StatsModel.fromJson(json['stats'])
        stats: json["stats"] != null ? List<StatsModel>.from(json["stats"].map((x) => StatsModel.fromJson(x))) : null,
  );

  Map<String, dynamic> toJson()=> {
    "analysis": analysis != null ? List<dynamic>.from(analysis!.map((x) => x)) : null,
    "title": title,
    "affiliateCode": affiliateCode,
    "comment": comment,
    "summary": summary,
    // "stats": stats != null ? stats!.toJson() : null,
      "stats": stats != null ? List<dynamic>.from(stats!.map((x) => x.toJson())) : null,
  };
}