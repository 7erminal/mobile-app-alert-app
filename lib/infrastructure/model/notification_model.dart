class NotificationModel {
  final String? alertId;
  final String? affiliateCode;
  final String? alertType;
  final String? alertDescription;
  final String? alertDate;
  final String? severityLevel;

  const NotificationModel({
    this.alertId,
    this.affiliateCode,
    this.alertType,
    this.alertDescription,
    this.alertDate,
    this.severityLevel,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      alertId: json['alertId']?.toString(),
      affiliateCode: json['affiliateCode']?.toString(),
      alertType: json['alertType']?.toString(),
      alertDescription: json['alertDescription']?.toString(),
      alertDate: json['alertDate']?.toString(),
      severityLevel: json['severityLevel']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'alertId': alertId,
      'affiliateCode': affiliateCode,
      'alertType': alertType,
      'alertDescription': alertDescription,
      'alertDate': alertDate,
      'severityLevel': severityLevel,
    };
  }
}
