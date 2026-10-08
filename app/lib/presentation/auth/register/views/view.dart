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

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onRegister() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            RegisterSubmitted(
              name: _nameController.text,
              username: _usernameController.text,
              email: _emailController.text,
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
          RouteHelper.pushNamedAndRemoveUntil(AppRoutes.dashboard);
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
                      title: 'Create account',
                      subtitle: 'Start simplifying your expense tracking today',
                    ),
                    28.verticalGap,
                    AppTextFormField(
                      label: 'Full Name',
                      hintText: 'e.g. John Doe',
                      controller: _nameController,
                      leadingIcon: Icons.badge_outlined,
                      keyboardType: TextInputType.name,
                      validator: AppValidators.name,
                    ),
                    16.verticalGap,
                    AppTextFormField(
                      label: 'Username',
                      hintText: 'e.g. johndoe',
                      controller: _usernameController,
                      leadingIcon: Icons.alternate_email_rounded,
                      validator: (v) => AppValidators.requiredField(
                        v,
                        fieldName: 'Username',
                      ),
                    ),
                    16.verticalGap,
                    AppTextFormField(
                      label: 'Email Address',
                      hintText: 'e.g. john@example.com',
                      controller: _emailController,
                      leadingIcon: Icons.mail_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                      validator: AppValidators.email,
                    ),
                    16.verticalGap,
                    AppTextFormField(
                      label: 'Password',
                      hintText: 'Min 8 chars, Aa1@',
                      controller: _passwordController,
                      leadingIcon: Icons.lock_outline_rounded,
                      isPassword: true,
                      validator: AppValidators.password,
                    ),
                    16.verticalGap,
                    AppTextFormField(
                      label: 'Confirm Password',
                      hintText: 'Re-enter your password',
                      controller: _confirmPasswordController,
                      leadingIcon: Icons.lock_reset_rounded,
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      validator: (v) => AppValidators.confirmPassword(
                        v,
                        _passwordController.text,
                      ),
                    ),
                    28.verticalGap,
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, state) {
                        final isLoading = state is AuthLoading;
                        return AppButton(
                          title: isLoading ? 'Creating Account...' : 'Sign Up',
                          onTap: isLoading ? null : _onRegister,
                        );
                      },
                    ),
                    24.verticalGap,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: AppTextStyle.afacad(fontSize: 15).copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => RouteHelper.pop(),
                          child: Text(
                            'Log In',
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
