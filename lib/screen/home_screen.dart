import 'package:flutter/material.dart';
import 'package:mini_expense_splitter/bloc/expense_bloc.dart';
import 'package:mini_expense_splitter/screen/add_expense_screen.dart';
import 'package:mini_expense_splitter/screen/add_person_screen.dart';
import 'package:mini_expense_splitter/screen/settlement_screen.dart';

class HomeScreen extends StatefulWidget {
  final ExpenseBloc expenseBloc;
  const HomeScreen({super.key, required this.expenseBloc});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final balances = widget.expenseBloc.getBalances();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'Expense Splitter',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0288D1), Color(0xFF4FC3F7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0277BD),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Manage your group expenses with ease',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildActionCard(
                    context: context,
                    icon: Icons.person_add,
                    title: 'Add People',
                    subtitle: 'Add people to create the list',
                    color: const Color(0xFF0288D1),
                    bgColor: const Color(0xFFB3E5FC),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddPersonScreen(expenseBloc: widget.expenseBloc),
                        ),
                      );
                      setState(() {});
                    },
                  ),
                  const SizedBox(width: 12),
                  _buildActionCard(
                    context: context,
                    icon: Icons.add_circle_outline,
                    title: 'Add Expense',
                    subtitle: widget.expenseBloc.people.isEmpty
                        ? 'Add people first'
                        : 'Record expenses',
                    color: widget.expenseBloc.people.isEmpty
                        ? Colors.grey
                        : const Color(0xFF2E7D32),
                    bgColor: widget.expenseBloc.people.isEmpty
                        ? Colors.grey.shade200
                        : const Color(0xFFC8E6C9),
                    onTap: widget.expenseBloc.people.isEmpty
                        ? null
                        : () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddExpenseScreen(expenseBloc: widget.expenseBloc),
                              ),
                            );
                            setState(() {});
                          },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildActionCard(
                    context: context,
                    icon: Icons.payments_outlined,
                    title: 'Settlement',
                    subtitle: widget.expenseBloc.people.isEmpty
                        ? 'Add people first'
                        : 'See who owes whom',
                    color: widget.expenseBloc.people.isEmpty
                        ? Colors.grey
                        : const Color(0xFFF57C00),
                    bgColor: widget.expenseBloc.people.isEmpty
                        ? Colors.grey.shade200
                        : const Color(0xFFFFE0B2),
                    onTap: widget.expenseBloc.people.isEmpty
                        ? null
                        : () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SettlementScreen(expenseBloc: widget.expenseBloc),
                              ),
                            );
                            setState(() {});
                          },
                  ),
                  const Expanded(child: SizedBox()), 
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Color bgColor,
    required VoidCallback? onTap,
  }) {
    return Expanded(
      child: Tooltip(
        message: title,
        child: GestureDetector(
          onTap: onTap,
          child: Card(
            elevation: 6,
            shadowColor: Colors.black.withOpacity(0.15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    bgColor,
                    bgColor.withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 6,
                            offset: const Offset(1, 1),
                          ),
                        ],
                      ),
                      child: Icon(
                        icon,
                        size: 32,
                        color: color,
                        semanticLabel: title,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: color.withOpacity(onTap == null ? 0.6 : 1.0),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade700.withOpacity(onTap == null ? 0.6 : 1.0),
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}