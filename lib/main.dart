import 'package:flutter/material.dart';
import 'package:mini_expense_splitter/bloc/expense_bloc.dart';
import 'package:mini_expense_splitter/screen/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseBloc = ExpenseBloc();
    return MaterialApp(
      title: 'Mini Expense Splitter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: HomeScreen(expenseBloc: expenseBloc),
    );
  }
}