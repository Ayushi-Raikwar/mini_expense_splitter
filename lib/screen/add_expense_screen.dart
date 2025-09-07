import 'package:flutter/material.dart';
import 'package:mini_expense_splitter/bloc/expense_bloc.dart';
import 'package:mini_expense_splitter/screen/settlement_screen.dart';

class AddExpenseScreen extends StatefulWidget {
  final ExpenseBloc expenseBloc;
  const AddExpenseScreen({super.key, required this.expenseBloc});

  @override
  _AddExpenseScreenState createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _descController = TextEditingController();
  final _amountController = TextEditingController();
  final _billImageController = TextEditingController();
  String? _paidBy;

  @override
  void dispose() {
    _descController.dispose();
    _amountController.dispose();
    _billImageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.expenseBloc.people.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          title: const Text(
            'Add Expense',
            style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white, fontSize: 20),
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
        body: const Center(
          child: Text(
            'No people added. Please add people first.',
            style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'Add Expense',
          style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white, fontSize: 20),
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
              Card(
                elevation: 6,
                shadowColor: Colors.black.withOpacity(0.15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: TextField(
                    controller: _descController,
                    decoration: InputDecoration(
                      labelText: 'Description (Optional)',
                      hintText: 'e.g., Dinner at Cafe',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      prefixIcon: const Icon(Icons.description, color: Color(0xFF0288D1)),
                      labelStyle: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey.shade700),
                    ),
                    textCapitalization: TextCapitalization.sentences,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 6,
                shadowColor: Colors.black.withOpacity(0.15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: TextField(
                    controller: _amountController,
                    decoration: InputDecoration(
                      labelText: 'Amount *',
                      hintText: 'e.g., 300',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      prefixIcon: const Icon(Icons.currency_rupee, color: Color(0xFF0288D1)),
                      labelStyle: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey.shade700),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 6,
                shadowColor: Colors.black.withOpacity(0.15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: DropdownButtonFormField<String>(
                    value: _paidBy,
                    decoration: InputDecoration(
                      labelText: 'Paid By *',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      prefixIcon: const Icon(Icons.person, color: Color(0xFF0288D1)),
                      labelStyle: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey.shade700),
                    ),
                    items: widget.expenseBloc.people
                        .map((person) => DropdownMenuItem(value: person, child: Text(person)))
                        .toList(),
                    onChanged: (val) => setState(() => _paidBy = val),
                    hint: const Text('Select payer'),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 6,
                shadowColor: Colors.black.withOpacity(0.15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: TextField(
                    controller: _billImageController,
                    decoration: InputDecoration(
                      labelText: 'Bill Image Path (Optional)',
                      hintText: 'e.g., assets/bill1.jpg',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      prefixIcon: const Icon(Icons.image, color: Color(0xFF0288D1)),
                      labelStyle: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey.shade700),
                    ),
                    textCapitalization: TextCapitalization.none,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    final amount = double.tryParse(_amountController.text) ?? 0;
                    if (_paidBy == null || amount <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select a payer and enter a valid amount.'),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                      return;
                    }
                    widget.expenseBloc.addExpense(
                      description: _descController.text.trim(),
                      amount: amount,
                      paidBy: _paidBy!,
                      billImage: _billImageController.text.trim().isEmpty ? null : _billImageController.text.trim(),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Expense added successfully!'),
                        backgroundColor: Color(0xFF2E7D32),
                      ),
                    );
                    _descController.clear();
                    _amountController.clear();
                    _billImageController.clear();
                    _paidBy = null;
                    setState(() {});
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24.0),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 6,
                    shadowColor: Colors.black.withOpacity(0.15),
                    minimumSize: const Size(120, 36), 
                  ),
                  child: const Text(
                    'Add Expense',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Expenses Added',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0277BD),
                ),
              ),
              const SizedBox(height: 8),
              widget.expenseBloc.expenses.isEmpty
                  ? Card(
                      elevation: 6,
                      shadowColor: Colors.black.withOpacity(0.15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.grey.shade50, Colors.grey.shade50.withOpacity(0.8)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                          child: Center(
                            child: Text(
                              'No expenses added yet.',
                              style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.expenseBloc.expenses.length,
                      itemBuilder: (ctx, i) => Card(
                        elevation: 6,
                        shadowColor: Colors.black.withOpacity(0.15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.white, Colors.white.withOpacity(0.8)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.expenseBloc.expenses[i].description.isEmpty
                                            ? 'No description'
                                            : widget.expenseBloc.expenses[i].description,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF0277BD),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '₹${widget.expenseBloc.expenses[i].amount.toStringAsFixed(2)} by ${widget.expenseBloc.expenses[i].paidBy}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey.shade700,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Delete Expense'),
                                        content: const Text('Are you sure you want to delete this expense?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(context, false),
                                            child: const Text('Cancel'),
                                          ),
                                          TextButton(
                                            onPressed: () => Navigator.pop(context, true),
                                            child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (confirm == true) {
                                      setState(() {
                                        widget.expenseBloc.deleteExpense(widget.expenseBloc.expenses[i].id);
                                      });
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Expense deleted successfully!'),
                                          backgroundColor: Colors.redAccent,
                                        ),
                                      );
                                    }
                                  },
                                  child: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                    size: 24,
                                    semanticLabel: 'Delete expense',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SettlementScreen(expenseBloc: widget.expenseBloc),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF57C00),
                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24.0),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 6,
                    shadowColor: Colors.black.withOpacity(0.15),
                    minimumSize: const Size(120, 36), 
                  ),
                  child: const Text(
                    'View Settlement',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}