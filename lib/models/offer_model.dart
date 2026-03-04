class OfferModel {
  final int id;
  final String source;
  final String customerName;
  final String phone;
  final String brand;
  final String model;
  final String status;
  final String date;
  final String heavyDamage;
  final double price;

  final String representative;
  final String branch;
  final String lastAssigned;
  final String leader;
  final String appointment;
  final String request;
  final String tradeIn;
  final String appraisal;

  OfferModel({
    required this.id,
    required this.source,
    required this.customerName,
    required this.phone,
    required this.brand,
    required this.model,
    required this.status,
    required this.date,
    required this.heavyDamage,
    required this.price,
    required this.representative,
    required this.branch,
    required this.lastAssigned,
    required this.leader,
    required this.appointment,
    required this.request,
    required this.tradeIn,
    required this.appraisal,
  });
}