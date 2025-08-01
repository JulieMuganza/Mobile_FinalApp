import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import '../services/db_service.dart';

class ExpenseProvider with ChangeNotifier {
  List<ExpenseModel> _expenses = [];

  List<ExpenseModel> get expenses => _expenses;

  double get totalThisMonth {
    final now = DateTime.now();
    return _expenses
        .where((e) => e.date.year == now.year && e.date.month == now.month)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  Future<void> loadExpenses() async {
    _expenses = await DBService().getAllExpenses();
    notifyListeners();
  }

  Future<void> addExpense(ExpenseModel expense) async {
    await DBService().insertExpense(expense);
    await loadExpenses();
  }

  Future<void> deleteExpense(int id) async {
    await DBService().deleteExpense(id);
    await loadExpenses();
  }
}
