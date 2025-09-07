class Expense {
  final String id;
  final String description;
  final double amount;
  final String paidBy;
  final String? billImage;

  Expense({
    required this.id,
    required this.description,
    required this.amount,
    required this.paidBy,
    this.billImage,
  });
}