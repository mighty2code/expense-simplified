class ExpenseRequest {
  final String purpose;
  final String? description;
  final String categoryId;
  final double amount;

  ExpenseRequest({
    required this.purpose,
    this.description,
    required this.categoryId,
    required this.amount,
  });

  Map<String, dynamic> toJson() {
    return {
      'purpose': purpose,
      'description': description,
      'categoryId': categoryId,
      'amount': amount,
    };
  }
}
