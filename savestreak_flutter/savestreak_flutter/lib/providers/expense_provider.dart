import 'package:flutter/foundation.dart';

import '../models/expense.dart';
import '../services/database_service.dart';

class ExpenseProvider extends ChangeNotifier {
  final List<Expense> _expenses = [];
  List<Expense> get expenses => List.unmodifiable(_expenses);

  double get totalThisMonth {
    final now = DateTime.now();
    return _expenses
        .where((e) =>
            e.createdAt.year == now.year && e.createdAt.month == now.month)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  Future<void> load() async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query('expense', orderBy: 'created_at DESC', limit: 100);
    _expenses
      ..clear()
      ..addAll(rows.map(Expense.fromMap));
    notifyListeners();
  }

  Future<void> addExpenseFromSms({
    required String sender,
    required String body,
    required double amount,
  }) async {
    final expense = Expense(
      amount: amount,
      sender: sender,
      body: body,
      createdAt: DateTime.now(),
    );

    final db = await DatabaseService.instance.database;
    final id = await db.insert('expense', expense.toMap()..remove('id'));
    _expenses.insert(
      0,
      Expense(
        id: id,
        amount: expense.amount,
        sender: expense.sender,
        body: expense.body,
        createdAt: expense.createdAt,
      ),
    );
    notifyListeners();
  }

  Future<void> clearAll() async {
    final db = await DatabaseService.instance.database;
    await db.delete('expense');
    _expenses.clear();
    notifyListeners();
  }
}
