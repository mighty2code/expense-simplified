import 'package:flutter/material.dart';
import 'package:expense_simplified/core/navigation/route_helper.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';
import 'package:expense_simplified/core/utils/toast_utils.dart';
import 'package:expense_simplified/core/utils/validators.dart';
import 'package:expense_simplified/core/widgets/app_button.dart';
import 'package:expense_simplified/core/widgets/app_scaffold.dart';
import 'package:expense_simplified/core/widgets/app_text_form_field.dart';
import 'package:expense_simplified/presentation/auth/widgets/auth_header.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onResetPassword() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(milliseconds: 600));
      setState(() => _isLoading = false);

      ToastUtils.showToast('If the email is registered, a reset link has been sent.');
      RouteHelper.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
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
                    title: 'Reset password',
                    subtitle: 'Enter your registered email to receive recovery instructions',
                  ),
                  32.verticalGap,
                  AppTextFormField(
                    label: 'Email Address',
                    hintText: 'e.g. john@example.com',
                    controller: _emailController,
                    leadingIcon: Icons.mail_outline_rounded,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    validator: AppValidators.email,
                  ),
                  28.verticalGap,
                  AppButton(
                    title: _isLoading ? 'Sending...' : 'Send Reset Link',
                    onTap: _isLoading ? null : _onResetPassword,
                  ),
                  24.verticalGap,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Remember your password? ',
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
    );
  }
}
