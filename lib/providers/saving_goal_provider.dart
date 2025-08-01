import 'package:flutter/material.dart';
import '../models/saving_goal_model.dart';
import '../services/db_service.dart';

class SavingGoalProvider with ChangeNotifier {
  List<SavingGoalModel> _goals = [];

  List<SavingGoalModel> get goals => _goals;

  Future<void> loadGoals() async {
    _goals = await DBService().getAllSavingGoals();
    notifyListeners();
  }

  Future<void> addGoal(SavingGoalModel goal) async {
    await DBService().insertSavingGoal(goal);
    await loadGoals();
  }

  Future<void> updateGoal(SavingGoalModel goal) async {
    await DBService().updateSavingGoal(goal);
    await loadGoals();
  }

  Future<void> deleteGoal(int id) async {
    await DBService().deleteSavingGoal(id);
    await loadGoals();
  }
}
