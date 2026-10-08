import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_simplified/config/routes/app_routes.dart';
import 'package:expense_simplified/core/navigation/route_helper.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';
import 'package:expense_simplified/core/utils/validators.dart';
import 'package:expense_simplified/core/widgets/app_button.dart';
import 'package:expense_simplified/core/widgets/app_scaffold.dart';
import 'package:expense_simplified/core/widgets/app_text_form_field.dart';
import 'package:expense_simplified/presentation/auth/bloc/auth_bloc.dart';
import 'package:expense_simplified/presentation/auth/widgets/auth_header.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            LoginSubmitted(
              usernameOrEmail: _usernameController.text,
              password: _passwordController.text,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          RouteHelper.pushReplacementNamed(AppRoutes.dashboard);
        }
      },
      child: AppScaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AuthHeader(
                      title: 'Welcome back',
                      subtitle: 'Sign in to access your expenses & budgets',
                    ),
                    32.verticalGap,
                    AppTextFormField(
                      label: 'Username or Email',
                      hintText: 'e.g. johndoe or john@example.com',
                      controller: _usernameController,
                      leadingIcon: Icons.person_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) => AppValidators.requiredField(
                        v,
                        fieldName: 'Username or email',
                      ),
                    ),
                    18.verticalGap,
                    AppTextFormField(
                      label: 'Password',
                      hintText: 'Enter your password',
                      controller: _passwordController,
                      leadingIcon: Icons.lock_outline_rounded,
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      validator: (v) => AppValidators.requiredField(
                        v,
                        fieldName: 'Password',
                      ),
                    ),
                    12.verticalGap,
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () => RouteHelper.pushNamed(AppRoutes.forgotPassword),
                        child: Text(
                          'Forgot Password?',
                          style: AppTextStyle.afacad500(fontSize: 14).copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    24.verticalGap,
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, state) {
                        final isLoading = state is AuthLoading;
                        return AppButton(
                          title: isLoading ? 'Signing In...' : 'Sign In',
                          onTap: isLoading ? null : _onLogin,
                        );
                      },
                    ),
                    24.verticalGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: AppTextStyle.afacad(fontSize: 15).copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => RouteHelper.pushNamed(AppRoutes.register),
                          child: Text(
                            'Sign Up',
                            style: AppTextStyle.afacad700(fontSize: 15).copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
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
