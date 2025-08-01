class BudgetModel {
  final int? id;
  final double amount;
  final DateTime month;

  BudgetModel({this.id, required this.amount, required this.month});

  Map<String, dynamic> toMap() {
    return {'id': id, 'amount': amount, 'month': month.toIso8601String()};
  }

  factory BudgetModel.fromMap(Map<String, dynamic> map) {
    return BudgetModel(
      id: map['id'],
      amount: map['amount'],
      month: DateTime.parse(map['month']),
    );
  }
}
