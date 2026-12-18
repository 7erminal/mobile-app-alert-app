class BillerTransactionModel {
  String? transactionID;
  String? referenceNumber;
  String? service;
  String transactionby;
  String? amount;
  String? currency;
  String? source;
  String? destination;
  String? charge;
  String? billerName;
  String? network;
  String? commission;
  String? externalReferenceNumber;
  String? status;
  String? date;


  BillerTransactionModel({
    this.transactionID,
    this.referenceNumber,
    this.service,
    required this.transactionby,
    this.amount,
    this.currency,
    this.source,
    this.destination,
    this.charge,
    this.billerName,
    this.network,
    this.commission,
    this.externalReferenceNumber,
    this.status,
    this.date
  });

  factory BillerTransactionModel.fromJson(Map<String, dynamic> json) => BillerTransactionModel(
      transactionID: json["Transactionid"].toString(),
      referenceNumber: json["TransactionRefNumber"].toString(),
      service: json["Service"].toString(),
      transactionby: json["Transactionby"].toString(),
      amount: json["Amount"].toString(),
      currency: json["Currency"].toString(),
      source: json["Source"].toString(),
      destination: json["Destination"].toString(),
      charge: json["Charge"].toString(),
      billerName: json["BillerName"].toString(),
      network: json["Network"].toString(),
      commission: json["Commission"].toString(),
      externalReferenceNumber: json["ExternalReferenceNumber"].toString(),
      status: json["Status"].toString(),
      date: json["TransactionDate"].toString()
  );

  Map<String, dynamic> toJson()=> {
    "Transactionid": transactionID,
    "TransactionRefNumber": referenceNumber,
    "Service": service,
    "Transactionby": transactionby,
    "Amount": amount,
    "Currency": currency,
    "Source": source,
    "Destination": destination,
    "Charge": charge,
    "BillerName": billerName,
    "Network": network,
    "Commission": commission,
    "ExternalReferenceNumber": externalReferenceNumber,
    "Status": status,
    "TransactionDate": date
  };
}