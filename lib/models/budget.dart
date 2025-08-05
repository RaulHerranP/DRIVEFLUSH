class Budget {
  double amount;
  DateTime periodStart;
  DateTime periodEnd;

  Budget({
    required this.amount,
    required this.periodStart,
    required this.periodEnd,
  });

  Map<String, dynamic> toJson() => {
    'amount': amount,
    'periodStart': periodStart.toIso8601String(),
    'periodEnd': periodEnd.toIso8601String(),
  };

  factory Budget.fromJson(Map<String, dynamic> json) => Budget(
    amount: json['amount'],
    periodStart: DateTime.parse(json['periodStart']),
    periodEnd: DateTime.parse(json['periodEnd']),
  );
}