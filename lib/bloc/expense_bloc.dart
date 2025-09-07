import 'package:mini_expense_splitter/model/expense.dart';
import 'package:mini_expense_splitter/model/transaction.dart';

class ExpenseBloc {
  final List<String> _people = []; 
  final List<Expense> _expenses = [];
  List<String> get people => List.unmodifiable(_people);
  List<Expense> get expenses => List.unmodifiable(_expenses);

  void addPerson(String name) {
    if (name.isNotEmpty && !_people.contains(name.trim())) {
      _people.add(name.trim());
    }
  }

  void removePerson(String name) {
    if (_people.contains(name.trim())) {
      _people.remove(name.trim());
    }
  }

  void addExpense({
    required String description,
    required double amount,
    required String paidBy,
    String? billImage,
  }) {
    if (amount <= 0 || !_people.contains(paidBy.trim())) return;
    final expense = Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      description: description.trim(),
      amount: amount,
      paidBy: paidBy.trim(),
      billImage: billImage?.trim(),
    );
    _expenses.add(expense);
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((exp) => exp.id == id);
  }

  double getTotalExpenses() {
    return _expenses.fold(0.0, (sum, exp) => sum + exp.amount);
  }

  Map<String, double> getBalances() {
    final balances = <String, double>{};
    for (var person in _people) {
      balances[person] = 0.0; 
    }
    for (var exp in _expenses) {
      if (_people.isEmpty) continue;
      final share = exp.amount / _people.length;
      for (var person in _people) {
        balances[person] = (balances[person] ?? 0.0) - share; 
      }
      balances[exp.paidBy] = (balances[exp.paidBy] ?? 0.0) + exp.amount; 
    }
    return balances;
  }

  List<Transaction> getMinTransactions() {
    final balances = getBalances();
    final transactions = <Transaction>[];
    final tempBalances = Map<String, double>.from(balances);

    const double epsilon = 0.01; 
    while (tempBalances.values.any((v) => v.abs() > epsilon)) {
      String? maxCreditor;
      String? maxDebtor;
      double maxCredit = double.negativeInfinity;
      double maxDebt = double.infinity;

      tempBalances.forEach((person, balance) {
        if (balance > maxCredit) {
          maxCredit = balance;
          maxCreditor = person;
        }
        if (balance < maxDebt) {
          maxDebt = balance;
          maxDebtor = person;
        }
      });

      if (maxCreditor == null || maxDebtor == null) break;

      final amount = maxCredit.abs() < maxDebt.abs() ? maxCredit.abs() : maxDebt.abs();
      if (amount < epsilon) break; 

      transactions.add(Transaction(from: maxDebtor!, to: maxCreditor!, amount: amount));

      tempBalances[maxCreditor!] = (tempBalances[maxCreditor!]! - amount).abs() < epsilon ? 0.0 : tempBalances[maxCreditor!]! - amount;
      tempBalances[maxDebtor!] = (tempBalances[maxDebtor!]! + amount).abs() < epsilon ? 0.0 : tempBalances[maxDebtor!]! + amount;
    }

    return transactions;
  }
}