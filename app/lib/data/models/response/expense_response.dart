import 'package:expense_simplified/core/utils/parser.dart';
import '../../../core/utils/extensions/collection_extensions.dart';
import 'category_response.dart';

class ExpenseResponse {
  final String? id;
  final String? purpose;
  final String? description;
  final double? amount;
  final CategoryResponse? category;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ExpenseResponse({
    this.id,
    this.purpose,
    this.description,
    this.amount,
    this.category,
    this.createdAt,
    this.updatedAt,
  });

  factory ExpenseResponse.fromJson(Map<String, dynamic> json) {
    return ExpenseResponse(
      id: Parser.toStr(json['id']),
      purpose: Parser.toStr(json['purpose']),
      description: Parser.toStr(json['description']),
      amount: Parser.toDouble(json['amount']),
      category: CategoryResponse.fromJson.safeParse(json['category']),
      createdAt: Parser.toDateTime(json['createdAt'], toLocal: true),
      updatedAt: Parser.toDateTime(json['updatedAt'], toLocal: true),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'purpose': purpose,
      'description': description,
      'amount': amount,
      'category': category?.toJson(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}
