import 'package:flutter/material.dart';
import 'package:expense_simplified/config/routes/app_routes.dart';
import 'package:expense_simplified/presentation/auth/login/views/view.dart';
import 'package:expense_simplified/presentation/auth/register/views/view.dart';
import 'package:expense_simplified/presentation/auth/forgot_password/views/view.dart';
import 'package:expense_simplified/presentation/dashboard/views/view.dart';

/// Central route table for the app's root [Navigator].
Map<String, WidgetBuilder> get appPages => {
  AppRoutes.login: (_) => const LoginView(),
  AppRoutes.register: (_) => const RegisterView(),
  AppRoutes.forgotPassword: (_) => const ForgotPasswordView(),
  AppRoutes.dashboard: (_) => const DashboardScreen(),
};

