import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _registered_expenses = [];

  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      useSafeArea: true,
        isScrollControlled: true,
        context: context,
        builder: (context) => NewExpense(
              onAddExpense: _addExpense,
            ));
  }

  void _addExpense(Expense expense) {
    setState(() {
      _registered_expenses.add(expense);
    });
  }

  void _removeExpense(Expense expense) {
    final expenseIndex = _registered_expenses.indexOf(expense);

    setState(() {
      _registered_expenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        duration: Duration(seconds: 3),
        action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              setState(() {
                _registered_expenses.insert(expenseIndex, expense);
              });
            }),
        content: Text('Expense Deleted.')));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width; //screen width
    //MediaQuery.of(context).size.height; //screen height

    Widget mainContent = Center(
      child: Text('No expenses found.Start adding some!'),
    );

    if (_registered_expenses.isNotEmpty) {
      mainContent = ExpensesList(
        expenses: _registered_expenses,
        onRemoveExpense: _removeExpense,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Expense Tracker'),
        actions: [
          IconButton(icon: Icon(Icons.add), onPressed: _openAddExpenseOverlay)
        ],
      ),
      body: width < 600
          ? Column(
              children: [
                Chart(expenses: _registered_expenses),
                Expanded(child: mainContent),
              ],
            )
          : Row(
              children: [
                Expanded(
                    child: Chart(
                        expenses:
                            _registered_expenses)), //expanded takes only available space
                Expanded(child: mainContent),
              ],
            ),
    );
  }
}
