class AnalyzeModel {
  String? title;
  String? alert;
  String? severity;
  String? affiliateCode;

  AnalyzeModel({
    this.title,
    this.alert,
    this.severity,
    this.affiliateCode
  });

  factory AnalyzeModel.fromJson(Map<String, dynamic> json) => AnalyzeModel(
      title: json["title"].toString(),
      alert: json["alert"].toString(),
      severity: json["severity"].toString(),
      affiliateCode: json["affiliateCode"]?.toString()
  );

  Map<String, dynamic> toJson()=> {
    "title": title,
    "alert": alert,
    "severity": severity,
    "affiliateCode": affiliateCode
  };
}