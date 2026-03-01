import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracker/providers/expense_provider.dart';
import 'package:expense_tracker/pages/add_expense_screen.dart';
import 'package:expense_tracker/models/expense.dart';

class ExpenseListScreen extends StatelessWidget {
  const ExpenseListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();
    final total = expenseProvider.totalExpense;
    return Scaffold(
      appBar: AppBar(title: Center(child: const Text('Expenses Tracker in Category'))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),

            child: Text(
              "Total:₹ ${expenseProvider.totalExpense.toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: total > 10000 ? Colors.red : Colors.green,
              ),
            ),
          ),
          Expanded(
            child: expenseProvider.expenses.isEmpty
                ? const Center(
                    child: Text(
                      'No expenses yet',
                      style: TextStyle(fontSize: 30, color: Colors.red),
                    ),
                  )
                : ValueListenableBuilder(
                    valueListenable: Hive.box<Expense>('expenses').listenable(),
                    builder: (context, Box<Expense> box, _) {
                      return ListView.builder(
                        itemCount: expenseProvider.expenses.length,
                        itemBuilder: (context, index) {
                          final expense = expenseProvider.expenses[index];
                          return Card(
                            elevation: 5,

                            margin: const EdgeInsets.all(5),
                            color: Colors.limeAccent.shade200,
                            child: ListTile(
                              title: Text(
                                expense.title,
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purpleAccent,
                                ),
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AddExpenseScreen(
                                        existingExpense: expense,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              subtitle: Text(
                                '₹ ${expense.amount}',
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 20,
                                ),
                              ),
                              onLongPress: () {
                                showDialog(
                                  context: context,
                                  builder: (ctx) {
                                    return AlertDialog(
                                      title: const Text('Delete Expense'),
                                      content: const Text(
                                        'Are you sure you want to delete this expense?',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(ctx);
                                          },
                                          child: const Text('Cancel'),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            final expenseProvider = context
                                                .read<ExpenseProvider>();
                                            expenseProvider.removeExpense(
                                              expense,
                                            );
                                            Navigator.pop(ctx);
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  '${expense.title} deleted',
                                                ),
                                                backgroundColor:
                                                    Colors.redAccent,
                                                duration: const Duration(
                                                  seconds: 2,
                                                ),
                                                action: SnackBarAction(
                                                  label: 'UNDO',
                                                  onPressed: () {
                                                    expenseProvider
                                                        .restoreExpense(
                                                          expense,
                                                        );
                                                  },
                                                ),
                                              ),
                                            );
                                          },
                                          child: Text(
                                            'Delete',
                                            style: TextStyle(color: Colors.red),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.blue),
      ),
    );
  }
}
