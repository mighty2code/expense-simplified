import 'package:expense_simplified/core/api/rest_client/rest_client.dart';

class Failure {
  final String message;
  final ApiErrorType? type;

  Failure({required this.message, this.type});
}
