class Transaction {
  String id;
  double amount;
  String type; // "ingreso" o "gasto"
  String category; // "Uber" o "Personal"
  DateTime date;
  String description;

  Transaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'amount': amount,
    'type': type,
    'category': category,
    'date': date.toIso8601String(),
    'description': description,
  };

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
    id: json['id'],
    amount: json['amount'],
    type: json['type'],
    category: json['category'],
    date: DateTime.parse(json['date']),
    description: json['description'],
  );
}