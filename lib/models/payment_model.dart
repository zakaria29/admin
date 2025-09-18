class PaymentModel {
  final String uuid, amount, paymentDate, billDate, evidence, category, club;
  final bool statusPayment, statusConfirm;

  PaymentModel({
    required this.uuid,
    required this.amount,
    required this.paymentDate,
    required this.billDate,
    required this.evidence,
    required this.category,
    required this.club,
    required this.statusPayment,
    required this.statusConfirm,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> data) {
    return PaymentModel(
      uuid: data["uuid"] ?? "",
      amount: data["amount"] ?? "",
      paymentDate: data["paymentDate"] ?? "",
      billDate: data["billDate"] ?? "",
      evidence: data["evidence"] ?? "",
      category: data["category"] ?? "",
      club: data["club"],
      statusPayment: data["statusPayment"] ?? false,
      statusConfirm: data["statusConfirm"] ?? false,
    );
  }
}

class Payment {
  final String status;
  final List<PaymentModel> payments;

  Payment({required this.status, required this.payments});
  factory Payment.fromJson(Map<String, dynamic> data) {
    return Payment(
      status: data["status"],
      payments:
          (data["payments"] as List)
              .map((item) => PaymentModel.fromJson(item))
              .toList(),
    );
  }
}
