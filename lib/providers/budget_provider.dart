import 'package:flutter/material.dart';
import '../models/budget_model.dart';
import '../services/db_service.dart';

class BudgetProvider with ChangeNotifier {
  BudgetModel? _budget;

  BudgetModel? get budget => _budget;

  Future<void> loadBudget() async {
    final now = DateTime.now();
    _budget = await DBService().getBudgetForMonth(now);
    notifyListeners();
  }

  Future<void> setBudget(double amount) async {
    final now = DateTime.now();
    final newBudget = BudgetModel(
      amount: amount,
      month: DateTime(now.year, now.month, 1),
    );

    if (_budget == null) {
      await DBService().insertBudget(newBudget);
    } else {
      await DBService().updateBudget(newBudget.copyWith(id: _budget!.id));
    }

    await loadBudget();
  }
}

extension on BudgetModel {
  BudgetModel copyWith({int? id, double? amount, DateTime? month}) {
    return BudgetModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      month: month ?? this.month,
    );
  }
}
