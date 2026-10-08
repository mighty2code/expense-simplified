import 'package:expense_simplified/core/utils/parser.dart';

class CategoryResponse {
  final String? id;
  final String? name;
  final String? description;

  CategoryResponse({
    this.id,
    this.name,
    this.description,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      id: Parser.toStr(json['id']),
      name: Parser.toStr(json['name']),
      description: Parser.toStr(json['description']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
    };
  }
}
