import 'package:flutter/material.dart';
import 'package:expense_simplified/app/app.dart';
import 'package:expense_simplified/data/datasources/local/shared_prefs.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise shared preferences once before the widget tree starts.
  await SharedPrefs.init();

  runApp(const App());
}
