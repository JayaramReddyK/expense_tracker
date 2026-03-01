import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:hive/hive.dart';

class ExpenseProvider extends ChangeNotifier {
  final Box<Expense> _box = Hive.box<Expense>('expenses');

  List<Expense> get expenses => _box.values.toList();

  void addExpense(Expense expense) {
    _box.add(expense);
    notifyListeners();
  }

  void removeExpense(Expense expense) {
    expense.delete();
    notifyListeners();
  }

  void restoreExpense(Expense expense) {
    _box.add(expense);
    notifyListeners();
  }

  void updateExpense(Expense expense, String newTitle, double newAmount) {
    expense.title = newTitle;
    expense.amount = newAmount;
    expense.save();
    notifyListeners();
  }

  double get totalExpense {
    return _box.values.fold(0.0, (sum, item) => sum + item.amount);
  }
}
