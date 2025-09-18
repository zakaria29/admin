class SalaryModel {
  final String uuid, amount, paymentDate, billDate, evidence, category, club;
  final bool statusPayment;

  SalaryModel({
    required this.uuid,
    required this.amount,
    required this.paymentDate,
    required this.billDate,
    required this.evidence,
    required this.category,
    required this.club,
    required this.statusPayment,
  });

  factory SalaryModel.fromJson(Map<String, dynamic> data) {
    return SalaryModel(
      uuid: data["uuid"] ?? "",
      amount: data["amount"] ?? "",
      paymentDate: data["paymentDate"] ?? "",
      billDate: data["billDate"] ?? "",
      evidence: data["evidence"] ?? "",
      category: data["category"] ?? "",
      club: data["club"] ?? "",
      statusPayment: data["statusPayment"] ?? false,
    );
  }
}

class Salary {
  final String status;
  final List<SalaryModel> payments;

  Salary({required this.status, required this.payments});
  factory Salary.fromJson(Map<String, dynamic> data) {
    return Salary(
      status: data["status"],
      payments:
          (data["payments"] as List)
              .map((item) => SalaryModel.fromJson(item))
              .toList(),
    );
  }
}
