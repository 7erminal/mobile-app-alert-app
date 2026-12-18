class StatsModel {
  String? failurePercentage;
  String? failurePercentageComparison;
  List<String>? topFailedSubServices;

  StatsModel({
    this.failurePercentage,
    this.failurePercentageComparison,
    this.topFailedSubServices
  });

  factory StatsModel.fromJson(Map<String, dynamic> json) => StatsModel(
      topFailedSubServices: json["topFailedSubServices"] != null ? List<String>.from(json["topFailedSubServices"].map((x) => x)) : null,
      failurePercentage: json["failurePercentage"].toString(),
      failurePercentageComparison: json["failurePercentageComparison"].toString(),
  );

  Map<String, dynamic> toJson()=> {
    "topFailedSubServices": topFailedSubServices != null ? List<dynamic>.from(topFailedSubServices!.map((x) => x)) : null,
    "failurePercentage": failurePercentage,
    "failurePercentageComparison": failurePercentageComparison,
  };
}